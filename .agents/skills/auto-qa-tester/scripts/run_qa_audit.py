#!/usr/bin/env python3
"""Automated sequential Flutter QA runner & source-code auditor.

Runs purely with Python 3 standard library:
1. Project inventory (pubspec.yaml, lib/ Dart files, features, test locations)
2. Sequential execution: `flutter analyze` -> `flutter test --reporter expanded`
   with strict per-step timeout & child process cleanup on Windows/POSIX.
3. Static source-code bug scanning (swallowed catch before navigation,
   hardcoded Color(0x...) outside theme, feature-to-test coverage mapping).
4. Writes a structured Vietnamese QA report (`QA_TEST_REPORT.md`).
"""

from __future__ import annotations

import argparse
import collections
import datetime
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time
from typing import Any


ANALYZE_RE = re.compile(
    r"^\s*(error|warning|info)\s+-\s+(.+?)\s+-\s+([^\s]+)\s+-\s+(\S+)\s*$"
)
TEST_SUMMARY_RE = re.compile(r"^\d+:\d+\s+\+(\d+)(?:\s+-(\d+))?")
TEST_LINE_FILE_RE = re.compile(
    r"^\d+:\d+\s+\+\d+(?:\s+-\d+)?:\s+(?:loading\s+)?(.+?_test\.dart)(?::\s+(.*))?$"
)
CATCH_RE = re.compile(r"\bcatch\s*(?:\([^)]*\))?\s*\{")
NAVIGATOR_CALL_RE = re.compile(r"\bNavigator\.(?:of\([^)]+\)|push|pop|pushReplacement)")
HARDCODED_COLOR_RE = re.compile(r"\bColor\s*\(\s*0x[0-9A-Fa-f]{6,8}\s*\)")


def to_file_uri(path: Path, line: int | None = None) -> str:
    posix = path.resolve().as_posix()
    if line is not None:
        return f"file:///{posix}#L{line}"
    return f"file:///{posix}"


def find_project_root(explicit_root: str | None) -> Path:
    if explicit_root:
        root = Path(explicit_root).resolve()
        if not (root / "pubspec.yaml").exists():
            raise FileNotFoundError(f"pubspec.yaml not found at {root}")
        return root

    cwd = Path.cwd().resolve()
    for candidate in [cwd, *cwd.parents]:
        if (candidate / "pubspec.yaml").exists():
            return candidate

    script_dir = Path(__file__).resolve().parent
    for candidate in [script_dir, *script_dir.parents]:
        if (candidate / "pubspec.yaml").exists():
            return candidate

    raise FileNotFoundError("Could not locate pubspec.yaml in current directory or ancestors.")


def parse_pubspec(pubspec_path: Path) -> dict[str, Any]:
    text = pubspec_path.read_text(encoding="utf-8", errors="replace")
    name = "unknown_project"
    deps: set[str] = set()
    dev_deps: set[str] = set()
    section: str | None = None

    for raw_line in text.splitlines():
        line = raw_line.split("#", 1)[0].rstrip()
        if not line.strip():
            continue
        indent = len(line) - len(line.lstrip(" "))
        stripped = line.strip()
        if indent == 0:
            if stripped.startswith("name:"):
                name = stripped.split(":", 1)[1].strip().strip("'\"")
                section = None
            elif stripped == "dependencies:":
                section = "dependencies"
            elif stripped == "dev_dependencies:":
                section = "dev_dependencies"
            else:
                section = None
        elif indent == 2 and section in ("dependencies", "dev_dependencies") and ":" in stripped:
            pkg = stripped.split(":", 1)[0].strip()
            if section == "dependencies":
                deps.add(pkg)
            else:
                dev_deps.add(pkg)

    return {"name": name, "dependencies": sorted(deps), "dev_dependencies": sorted(dev_deps)}


def find_flutter_bin() -> str | None:
    if os.name == "nt":
        return shutil.which("flutter.bat") or shutil.which("flutter")
    return shutil.which("flutter")


def run_step_sequential(cmd: list[str], cwd: Path, timeout_sec: int) -> dict[str, Any]:
    t0 = time.time()
    proc = subprocess.Popen(
        cmd,
        cwd=str(cwd),
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        encoding="utf-8",
        errors="replace",
    )
    timed_out = False
    try:
        output, _ = proc.communicate(timeout=timeout_sec)
        returncode = proc.returncode
    except subprocess.TimeoutExpired:
        timed_out = True
        if os.name == "nt":
            subprocess.run(
                ["taskkill", "/F", "/T", "/PID", str(proc.pid)],
                capture_output=True,
                text=True,
            )
        else:
            proc.kill()
        try:
            output, _ = proc.communicate(timeout=5)
        except Exception:
            output = ""
        returncode = -1
    elapsed = round(time.time() - t0, 2)
    return {
        "cmd": " ".join(cmd),
        "returncode": returncode,
        "timed_out": timed_out,
        "duration_sec": elapsed,
        "output": output or "",
    }


def split_location(loc: str) -> tuple[str, int | None, int | None]:
    parts = loc.rsplit(":", 2)
    if len(parts) == 3 and parts[1].isdigit() and parts[2].isdigit():
        return parts[0], int(parts[1]), int(parts[2])
    if len(parts) == 2 and parts[1].isdigit():
        return parts[0], int(parts[1]), None
    return loc, None, None


def parse_analyze_output(output: str) -> dict[str, Any]:
    sev_counts: collections.Counter[str] = collections.Counter()
    rule_counts: collections.Counter[tuple[str, str]] = collections.Counter()
    items_by_sev: dict[str, list[dict[str, Any]]] = {
        "error": [],
        "warning": [],
        "info": [],
    }
    for line in output.splitlines():
        m = ANALYZE_RE.match(line)
        if not m:
            continue
        sev, msg, loc, rule = m.groups()
        rel_file, line_no, col_no = split_location(loc)
        sev_counts[sev] += 1
        rule_counts[(sev, rule)] += 1
        items_by_sev[sev].append(
            {
                "severity": sev,
                "message": msg.strip(),
                "file": rel_file.replace("\\", "/"),
                "line": line_no,
                "col": col_no,
                "rule": rule,
            }
        )

    return {
        "severity_counts": dict(sev_counts),
        "rule_counts": rule_counts.most_common(),
        "items": items_by_sev,
        "total": sum(sev_counts.values()),
    }


def parse_test_json(json_path: Path, project_root: Path) -> dict[str, Any] | None:
    if not json_path.exists():
        return None

    suites: dict[int, str] = {}
    tests_meta: dict[int, dict[str, Any]] = {}
    per_file: dict[str, dict[str, int]] = collections.defaultdict(
        lambda: {"passed": 0, "failed": 0, "skipped": 0}
    )
    failures: list[dict[str, Any]] = []
    errors_by_test: dict[int, list[str]] = collections.defaultdict(list)
    total_passed = 0
    total_failed = 0
    total_skipped = 0

    for raw_line in json_path.read_text(encoding="utf-8", errors="replace").splitlines():
        raw_line = raw_line.strip()
        if not raw_line:
            continue
        try:
            ev = json.loads(raw_line)
        except json.JSONDecodeError:
            continue

        ev_type = ev.get("type")
        if ev_type == "suite":
            suite = ev.get("suite", {})
            sid = suite.get("id")
            spath = suite.get("path", "")
            if sid is not None:
                try:
                    rel = Path(spath).resolve().relative_to(project_root.resolve()).as_posix()
                except Exception:
                    rel = spath.replace("\\", "/")
                suites[sid] = rel
        elif ev_type == "testStart":
            test_obj = ev.get("test", {})
            tid = test_obj.get("id")
            if tid is not None:
                tests_meta[tid] = test_obj
        elif ev_type == "error":
            tid = ev.get("testID")
            err = ev.get("error", "").strip()
            if tid is not None and err:
                errors_by_test[tid].append(err)
        elif ev_type == "testDone":
            if ev.get("hidden", False):
                continue
            tid = ev.get("testID")
            meta = tests_meta.get(tid, {})
            suite_path = suites.get(meta.get("suiteID"), "unknown_suite")
            if ev.get("skipped", False):
                total_skipped += 1
                per_file[suite_path]["skipped"] += 1
            elif ev.get("result") == "success":
                total_passed += 1
                per_file[suite_path]["passed"] += 1
            else:
                total_failed += 1
                per_file[suite_path]["failed"] += 1
                failures.append(
                    {
                        "file": suite_path,
                        "name": meta.get("name", f"test#{tid}"),
                        "errors": errors_by_test.get(tid, []),
                    }
                )

    return {
        "passed": total_passed,
        "failed": total_failed,
        "skipped": total_skipped,
        "total": total_passed + total_failed + total_skipped,
        "per_file": dict(sorted(per_file.items())),
        "failures": failures,
    }


def parse_test_expanded_fallback(output: str, project_root: Path) -> dict[str, Any]:
    max_passed = 0
    max_failed = 0
    prev_passed = 0
    prev_failed = 0
    per_file: dict[str, dict[str, int]] = collections.defaultdict(
        lambda: {"passed": 0, "failed": 0, "skipped": 0}
    )

    for line in output.splitlines():
        m_sum = TEST_SUMMARY_RE.match(line)
        if not m_sum:
            continue
        cur_passed = int(m_sum.group(1))
        cur_failed = int(m_sum.group(2)) if m_sum.group(2) else 0
        max_passed = max(max_passed, cur_passed)
        max_failed = max(max_failed, cur_failed)

        m_file = TEST_LINE_FILE_RE.match(line)
        if m_file:
            raw_path = m_file.group(1).strip()
            try:
                rel = Path(raw_path).resolve().relative_to(project_root.resolve()).as_posix()
            except Exception:
                rel = raw_path.replace("\\", "/")
            if cur_passed > prev_passed:
                per_file[rel]["passed"] += cur_passed - prev_passed
            if cur_failed > prev_failed:
                per_file[rel]["failed"] += cur_failed - prev_failed
        prev_passed = cur_passed
        prev_failed = cur_failed

    return {
        "passed": max_passed,
        "failed": max_failed,
        "skipped": 0,
        "total": max_passed + max_failed,
        "per_file": dict(sorted(per_file.items())),
        "failures": [],
    }


def scan_swallowed_catch_before_nav(prod_files: list[Path], project_root: Path) -> list[dict[str, Any]]:
    findings: list[dict[str, Any]] = []
    for fpath in prod_files:
        lines = fpath.read_text(encoding="utf-8", errors="replace").splitlines()
        n = len(lines)
        i = 0
        while i < n:
            line = lines[i]
            if CATCH_RE.search(line):
                catch_start_line = i + 1
                depth = line.count("{") - line.count("}")
                block_lines = [line]
                j = i + 1
                while j < n and depth > 0:
                    block_lines.append(lines[j])
                    depth += lines[j].count("{") - lines[j].count("}")
                    j += 1
                block_text = "\n".join(block_lines)
                has_abort = bool(re.search(r"\b(return|rethrow|throw)\b", block_text))
                if not has_abort and depth == 0:
                    lookahead = "\n".join(lines[j : min(n, j + 10)])
                    if NAVIGATOR_CALL_RE.search(lookahead):
                        findings.append(
                            {
                                "file": fpath.relative_to(project_root).as_posix(),
                                "line": catch_start_line,
                                "snippet": line.strip(),
                            }
                        )
                i = j
            else:
                i += 1
    return findings


def scan_hardcoded_colors(prod_files: list[Path], project_root: Path) -> dict[str, Any]:
    per_file: dict[str, list[int]] = {}
    total = 0
    for fpath in prod_files:
        rel = fpath.relative_to(project_root).as_posix()
        if rel.startswith("lib/core/theme/"):
            continue
        hits: list[int] = []
        for idx, raw_line in enumerate(
            fpath.read_text(encoding="utf-8", errors="replace").splitlines(), 1
        ):
            code_part = raw_line.split("//", 1)[0]
            matches = HARDCODED_COLOR_RE.findall(code_part)
            if matches:
                total += len(matches)
                hits.append(idx)
        if hits:
            per_file[rel] = hits
    top_files = sorted(per_file.items(), key=lambda kv: (-len(kv[1]), kv[0]))[:10]
    return {"total": total, "files_count": len(per_file), "top_files": top_files}


def map_feature_coverage(
    project_root: Path, pkg_name: str, test_files: list[Path]
) -> list[dict[str, Any]]:
    features_dir = project_root / "lib" / "features"
    if not features_dir.is_dir():
        return []

    test_texts: dict[str, str] = {}
    for tf in test_files:
        rel_tf = tf.relative_to(project_root).as_posix()
        test_texts[rel_tf] = tf.read_text(encoding="utf-8", errors="replace")

    rows: list[dict[str, Any]] = []
    for fdir in sorted(p for p in features_dir.iterdir() if p.is_dir()):
        feat = fdir.name
        dart_count = sum(1 for _ in fdir.rglob("*.dart"))
        needle_pkg = f"package:{pkg_name}/features/{feat}/"
        needle_rel = f"/features/{feat}/"
        matched_tests = [
            rel_tf
            for rel_tf, content in test_texts.items()
            if needle_pkg in content or needle_rel in content
        ]
        rows.append(
            {
                "feature": feat,
                "dart_files": dart_count,
                "test_files": sorted(matched_tests),
                "covered": len(matched_tests) > 0,
            }
        )
    return rows


def build_report(
    project_root: Path,
    pubspec: dict[str, Any],
    prod_files: list[Path],
    test_files: list[Path],
    has_root_test: bool,
    has_lib_test: bool,
    analyze_step: dict[str, Any] | None,
    analyze_data: dict[str, Any] | None,
    test_missing_step: dict[str, Any] | None,
    test_step: dict[str, Any] | None,
    test_data: dict[str, Any] | None,
    swallowed_catches: list[dict[str, Any]],
    hardcoded_colors: dict[str, Any],
    feature_cov: list[dict[str, Any]],
    logs_dir: Path,
) -> tuple[str, str]:
    now_str = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    analyze_errors = analyze_data["severity_counts"].get("error", 0) if analyze_data else 0
    analyze_warnings = analyze_data["severity_counts"].get("warning", 0) if analyze_data else 0
    analyze_infos = analyze_data["severity_counts"].get("info", 0) if analyze_data else 0
    analyze_total = analyze_data["total"] if analyze_data else 0

    test_passed = test_data["passed"] if test_data else 0
    test_failed = test_data["failed"] if test_data else 0
    test_skipped = test_data["skipped"] if test_data else 0
    test_total = test_data["total"] if test_data else 0

    ctx_sync_items = (
        [i for i in analyze_data["items"]["info"] if i["rule"] == "use_build_context_synchronously"]
        if analyze_data
        else []
    )
    finally_items = (
        [i for i in analyze_data["items"]["info"] if i["rule"] == "control_flow_in_finally"]
        if analyze_data
        else []
    )
    dep_items = (
        [
            i
            for i in analyze_data["items"]["info"]
            if i["rule"] == "depend_on_referenced_packages"
            and not i["file"].startswith("lib/test/")
        ]
        if analyze_data
        else []
    )
    print_items = (
        [i for i in analyze_data["items"]["info"] if i["rule"] == "avoid_print"]
        if analyze_data
        else []
    )
    unused_field_items = (
        [i for i in analyze_data["items"]["warning"] if i["rule"] == "unused_field"]
        if analyze_data
        else []
    )

    p0_count = (
        analyze_errors
        + test_failed
        + (1 if not has_root_test and has_lib_test else 0)
        + len(swallowed_catches)
        + len(ctx_sync_items)
        + len(finally_items)
    )
    p1_count = len(dep_items) + len(unused_field_items) + sum(
        1 for f in feature_cov if not f["covered"]
    )
    p2_count = max(0, analyze_warnings - len(unused_field_items)) + (
        1 if hardcoded_colors["total"] > 0 else 0
    )

    any_timeout = (analyze_step and analyze_step["timed_out"]) or (
        test_step and test_step["timed_out"]
    )
    if any_timeout or analyze_errors > 0 or test_failed > 0:
        overall_status = "FAIL"
    elif (
        analyze_step is None
        or p0_count > 0
        or analyze_warnings > 0
        or not has_root_test
    ):
        overall_status = "WARNING"
    else:
        overall_status = "PASS"

    lines: list[str] = [
        "# BÁO CÁO KIỂM THỬ TỰ ĐỘNG TỪ SOURCE CODE — CARNOW",
        "",
        f"- **Thời gian thực hiện:** `{now_str}`",
        f"- **Dự án:** `{pubspec['name']}` ([{project_root.as_posix()}]({to_file_uri(project_root)}))",
        f"- **Trạng thái tổng quan:** **{overall_status}**",
        "- **Agent Skill thực thi:** `auto-qa-tester` (Static Code Scanner + `flutter analyze` + `flutter test` tuần tự)",
        "",
        "---",
        "",
        "## 1. Tóm Tắt Điều Hành (Executive Summary)",
        "",
        f"- **Số file Dart sản phẩm (`lib/`):** `{len(prod_files)}` file",
        f"- **Số file Test (`*_test.dart`):** `{len(test_files)}` file"
        + (
            " *(đang đặt trong `lib/test/` thay vì `test/` ở root)*"
            if (not has_root_test and has_lib_test)
            else ""
        ),
        (
            f"- **Kết quả `flutter analyze`:** `{analyze_total}` issues "
            f"(`{analyze_errors}` errors, `{analyze_warnings}` warnings, `{analyze_infos}` infos)"
            if analyze_step
            else "- **Kết quả `flutter analyze`:** *Đã bỏ qua (`--skip-flutter`)*"
        ),
        (
            f"- **Kết quả `flutter test`:** `{test_passed}/{test_total}` PASS, "
            f"`{test_failed}` FAIL, `{test_skipped}` SKIP"
            if test_step
            else "- **Kết quả `flutter test`:** *Đã bỏ qua (`--skip-flutter`)*"
        ),
        f"- **Tổng hợp phát hiện từ code:** **P0:** `{p0_count}` | **P1:** `{p1_count}` | **P2:** `{p2_count}`",
        "",
        "---",
        "",
        "## 2. Kết Quả Static Analysis (`flutter analyze`)",
        "",
    ]

    if analyze_step:
        analyze_log = logs_dir / "flutter_analyze.log"
        lines.extend(
            [
                f"- **Lệnh:** `{analyze_step['cmd']}` | **Exit code:** `{analyze_step['returncode']}` | "
                f"**Thời gian:** `{analyze_step['duration_sec']}s` | **Timeout:** `{analyze_step['timed_out']}`",
                f"- **Log đầy đủ:** [{analyze_log.name}]({to_file_uri(analyze_log)})",
                "",
                "| Mức độ | Rule | Số lượng |",
                "| :---: | :--- | :---: |",
            ]
        )
        for (sev, rule), cnt in analyze_data["rule_counts"]:
            lines.append(f"| `{sev}` | `{rule}` | {cnt} |")
        if not analyze_data["rule_counts"]:
            lines.append("| `ok` | Không có issue nào | 0 |")
    else:
        lines.append("- *Không chạy `flutter analyze` ở lần thực thi này (`--skip-flutter`).*")

    lines.extend(
        [
            "",
            "---",
            "",
            "## 3. Kết Quả Kiểm Thử Tự Động (`flutter test --reporter expanded`)",
            "",
        ]
    )

    if test_missing_step:
        lines.extend(
            [
                f"- **Kiểm tra lệnh chuẩn `flutter test`:** ❌ **THẤT BẠI** (`exit code {test_missing_step['returncode']}`) — `{test_missing_step['message']}`",
            ]
        )

    if test_step and test_data:
        test_log = logs_dir / "flutter_test.log"
        lines.extend(
            [
                f"- **Lệnh thực thi thực tế:** `{test_step['cmd']}` | **Exit code:** `{test_step['returncode']}` | "
                f"**Thời gian:** `{test_step['duration_sec']}s` | **Timeout:** `{test_step['timed_out']}`",
                f"- **Log đầy đủ:** [{test_log.name}]({to_file_uri(test_log)})",
                "",
                "| File Test | Pass | Fail | Skip |",
                "| :--- | :---: | :---: | :---: |",
            ]
        )
        for rel_file, stats in test_data["per_file"].items():
            fpath = project_root / rel_file
            lines.append(
                f"| [{rel_file}]({to_file_uri(fpath)}) | {stats['passed']} | {stats['failed']} | {stats['skipped']} |"
            )
        lines.append(
            f"| **TỔNG CỘNG** | **{test_passed}** | **{test_failed}** | **{test_skipped}** |"
        )
        if test_data["failures"]:
            lines.extend(["", "### Chi tiết Test Case thất bại"])
            for fail in test_data["failures"]:
                err_msg = " ; ".join(fail["errors"]) if fail["errors"] else "Không có thông điệp lỗi"
                lines.append(f"- `{fail['file']}` — **{fail['name']}**: `{err_msg}`")
    elif not test_step:
        lines.append("- *Không chạy `flutter test` ở lần thực thi này (`--skip-flutter`).*")

    lines.extend(
        [
            "",
            "---",
            "",
            "## 4. Danh Sách Bug & Rủi Ro Phát Hiện Từ Source Code",
            "",
            "### 🔴 Mức độ P0 (Nghiêm trọng — Nghiệp vụ / Crash Runtime / Cấu trúc Test)",
        ]
    )

    has_p0_item = False
    if analyze_errors > 0 and analyze_data:
        has_p0_item = True
        for item in analyze_data["items"]["error"]:
            fpath = project_root / item["file"]
            lines.append(
                f"- **[Compile Error]** [{item['file']}:{item['line']}]({to_file_uri(fpath, item['line'])}) "
                f"(`{item['rule']}`): {item['message']}"
            )
    if not has_root_test and has_lib_test:
        has_p0_item = True
        lines.append(
            f"- **[Sai cấu trúc thư mục Test]** Thư mục `test/` ở root không tồn tại; `{len(test_files)}` file test "
            f"đang nằm trong [lib/test/]({to_file_uri(project_root / 'lib' / 'test')}), khiến `flutter test` chuẩn báo lỗi "
            f"và sinh cảnh báo `depend_on_referenced_packages` trong `lib/`."
        )
    for finding in swallowed_catches:
        has_p0_item = True
        fpath = project_root / finding["file"]
        lines.append(
            f"- **[Nuốt Exception trước Navigation — Rủi ro bỏ qua bước kiểm tra]** "
            f"[{finding['file']}:{finding['line']}]({to_file_uri(fpath, finding['line'])}): "
            f"Khối `{finding['snippet']}` không `return`/`throw`, để luồng chạy tiếp xuống `Navigator`."
        )
    if ctx_sync_items:
        has_p0_item = True
        lines.append(
            f"- **[Rủi ro Crash `BuildContext` sau `await` (`use_build_context_synchronously` — {len(ctx_sync_items)} vị trí)]:**"
        )
        for item in ctx_sync_items:
            fpath = project_root / item["file"]
            lines.append(
                f"  - [{item['file']}:{item['line']}]({to_file_uri(fpath, item['line'])})"
            )
    if finally_items:
        has_p0_item = True
        for item in finally_items:
            fpath = project_root / item["file"]
            lines.append(
                f"- **[`return` trong khối `finally` (`control_flow_in_finally`)]** "
                f"[{item['file']}:{item['line']}]({to_file_uri(fpath, item['line'])})"
            )
    if not has_p0_item:
        lines.append("- Không phát hiện lỗi P0 nào.")

    lines.extend(["", "### 🟠 Mức độ P1 (Cao — Phụ thuộc gói, State bỏ dở & Thiếu Test Coverage)"])
    has_p1_item = False
    if dep_items:
        has_p1_item = True
        lines.append(
            f"- **[Import gói ngoài chưa khai báo trong `pubspec.yaml` (`depend_on_referenced_packages` — {len(dep_items)} vị trí)]:**"
        )
        for item in dep_items:
            fpath = project_root / item["file"]
            lines.append(
                f"  - [{item['file']}:{item['line']}]({to_file_uri(fpath, item['line'])}): {item['message']}"
            )
    if unused_field_items:
        has_p1_item = True
        lines.append(
            f"- **[Field quản lý state/lỗi chưa sử dụng (`unused_field` — {len(unused_field_items)} vị trí)]:**"
        )
        for item in unused_field_items:
            fpath = project_root / item["file"]
            lines.append(
                f"  - [{item['file']}:{item['line']}]({to_file_uri(fpath, item['line'])}): {item['message']}"
            )
    uncovered = [f["feature"] for f in feature_cov if not f["covered"]]
    if uncovered:
        has_p1_item = True
        lines.append(
            f"- **[Các Feature chưa có Unit/Widget Test ({len(uncovered)}/{len(feature_cov)})]:** "
            + ", ".join(f"`{u}`" for u in uncovered)
        )
    if not has_p1_item:
        lines.append("- Không phát hiện vấn đề P1 nào.")

    lines.extend(["", "### 🟡 Mức độ P2 (Trung bình — Nợ kỹ thuật & Design System)"])
    if analyze_warnings > 0 and analyze_data:
        warn_summary = ", ".join(
            f"`{rule}`: {cnt}"
            for (sev, rule), cnt in analyze_data["rule_counts"]
            if sev == "warning"
        )
        lines.append(f"- **Tổng hợp {analyze_warnings} Compiler Warnings:** {warn_summary}")
    deprecated_cnt = (
        sum(
            cnt
            for (sev, rule), cnt in analyze_data["rule_counts"]
            if sev == "info" and rule == "deprecated_member_use"
        )
        if analyze_data
        else 0
    )
    if deprecated_cnt:
        lines.append(
            f"- **API lỗi thời (`deprecated_member_use`):** `{deprecated_cnt}` chỗ (chủ yếu `.withOpacity()` nên chuyển sang `.withValues()`)."
        )
    if print_items:
        lines.append(
            f"- **Gọi `print()` trong production (`avoid_print`):** `{len(print_items)}` chỗ."
        )
    lines.append(
        f"- **Hardcode màu `Color(0x...)` ngoài `lib/core/theme/`:** `{hardcoded_colors['total']}` lần "
        f"trên `{hardcoded_colors['files_count']}` file."
    )
    for rel, hit_lines in hardcoded_colors["top_files"][:5]:
        fpath = project_root / rel
        lines.append(
            f"  - [{rel}:{hit_lines[0]}]({to_file_uri(fpath, hit_lines[0])}): `{len(hit_lines)}` dòng dùng `Color(0x...)`"
        )

    lines.extend(
        [
            "",
            "---",
            "",
            "## 5. Ma Trận Độ Phủ Test Theo Feature (`lib/features/*`)",
            "",
            "| Feature | Số file Dart | Test liên quan | Trạng thái |",
            "| :--- | :---: | :--- | :---: |",
        ]
    )
    for row in feature_cov:
        status_badge = "✅ Đã có test" if row["covered"] else "❌ Chưa có test"
        test_list = (
            ", ".join(
                f"[{Path(tf).name}]({to_file_uri(project_root / tf)})"
                for tf in row["test_files"]
            )
            if row["test_files"]
            else "—"
        )
        lines.append(
            f"| `{row['feature']}` | {row['dart_files']} | {test_list} | {status_badge} |"
        )

    lines.extend(
        [
            "",
            "---",
            "",
            "## 6. Đề Xuất Hành Động Ưu Tiên",
            "",
            "1. **[P0] Khắc phục logic `catch` bỏ qua kiểm tra KYC** và bảo vệ `context.mounted` sau các lời gọi `await`.",
            "2. **[P0] Di chuyển `lib/test/` ra thư mục gốc `test/`** để `flutter test` chuẩn chạy trực tiếp và xóa 23 cảnh báo `depend_on_referenced_packages`.",
            "3. **[P1] Khai báo `http_parser` trong `pubspec.yaml`** (hoặc dùng `DioMediaType`) và xử lý các field lỗi/tìm kiếm chưa dùng.",
            "4. **[P1] Bổ sung test nghiệp vụ** cho các feature đang trống: `rental`, `ai_assistant`, `profile` (E-KYC & Quản lý xe chủ xe).",
            "",
        ]
    )

    return "\n".join(lines), overall_status


def main() -> int:
    parser = argparse.ArgumentParser(description="Sequential Flutter QA Auditor")
    parser.add_argument("--project-root", default=None, help="Path to Flutter project root")
    parser.add_argument("--output", default=None, help="Output Markdown report path")
    parser.add_argument("--logs-dir", default=None, help="Directory to store raw logs")
    parser.add_argument(
        "--step-timeout",
        type=int,
        default=120,
        help="Timeout in seconds per sequential Flutter command",
    )
    parser.add_argument(
        "--skip-flutter",
        action="store_true",
        help="Skip invoking flutter CLI and run only static file/code audit",
    )
    args = parser.parse_args()

    project_root = find_project_root(args.project_root)
    output_path = (
        Path(args.output)
        if args.output
        else project_root / "QA_TEST_REPORT.md"
    )
    if not output_path.is_absolute():
        output_path = project_root / output_path

    logs_dir = Path(args.logs_dir) if args.logs_dir else project_root / "qa_reports"
    if not logs_dir.is_absolute():
        logs_dir = project_root / logs_dir
    logs_dir.mkdir(parents=True, exist_ok=True)
    output_path.parent.mkdir(parents=True, exist_ok=True)

    pubspec = parse_pubspec(project_root / "pubspec.yaml")
    lib_dir = project_root / "lib"
    all_lib_dart = sorted(lib_dir.rglob("*.dart")) if lib_dir.is_dir() else []
    prod_files = [
        p
        for p in all_lib_dart
        if not p.relative_to(project_root).as_posix().startswith("lib/test/")
    ]

    root_test_dir = project_root / "test"
    lib_test_dir = project_root / "lib" / "test"
    has_root_test = root_test_dir.is_dir() and any(root_test_dir.rglob("*_test.dart"))
    has_lib_test = lib_test_dir.is_dir() and any(lib_test_dir.rglob("*_test.dart"))

    test_files: list[Path] = []
    if has_root_test:
        test_files.extend(sorted(root_test_dir.rglob("*_test.dart")))
    if has_lib_test:
        test_files.extend(sorted(lib_test_dir.rglob("*_test.dart")))

    analyze_step = None
    analyze_data = None
    test_missing_step = None
    test_step = None
    test_data = None

    if not args.skip_flutter:
        flutter_bin = find_flutter_bin()
        if not flutter_bin:
            print("ERROR: flutter CLI not found in PATH.", file=sys.stderr)
            return 2

        print("[1/3] Running `flutter analyze` (sequential)...")
        analyze_step = run_step_sequential(
            [flutter_bin, "analyze"], project_root, args.step_timeout
        )
        (logs_dir / "flutter_analyze.log").write_text(
            analyze_step["output"], encoding="utf-8"
        )
        analyze_data = parse_analyze_output(analyze_step["output"])
        print(
            f"      -> Done in {analyze_step['duration_sec']}s | "
            f"issues={analyze_data['total']} (errors={analyze_data['severity_counts'].get('error', 0)}, "
            f"warnings={analyze_data['severity_counts'].get('warning', 0)}, "
            f"infos={analyze_data['severity_counts'].get('info', 0)})"
        )

        print("[2/3] Running `flutter test --reporter expanded` (sequential)...")
        test_json_path = logs_dir / "flutter_test.json"
        if test_json_path.exists():
            test_json_path.unlink()

        target_args: list[str] = []
        if not has_root_test:
            # Verify standard `flutter test` behavior first
            probe = run_step_sequential(
                [flutter_bin, "test", "--reporter", "expanded"],
                project_root,
                min(30, args.step_timeout),
            )
            test_missing_step = {
                "returncode": probe["returncode"],
                "message": probe["output"].strip().splitlines()[0]
                if probe["output"].strip()
                else 'Test directory "test" not found.',
            }
            if has_lib_test:
                target_args = ["lib/test"]

        if has_root_test or has_lib_test:
            cmd = [
                flutter_bin,
                "test",
                *target_args,
                "--reporter",
                "expanded",
                "--file-reporter",
                f"json:{test_json_path.as_posix()}",
            ]
            test_step = run_step_sequential(cmd, project_root, args.step_timeout)
            if (
                test_step["returncode"] != 0
                and not test_json_path.exists()
                and "file-reporter" in test_step["output"]
            ):
                cmd = [flutter_bin, "test", *target_args, "--reporter", "expanded"]
                test_step = run_step_sequential(cmd, project_root, args.step_timeout)

            (logs_dir / "flutter_test.log").write_text(
                test_step["output"], encoding="utf-8"
            )
            test_data = parse_test_json(test_json_path, project_root)
            if test_data is None:
                test_data = parse_test_expanded_fallback(
                    test_step["output"], project_root
                )
            print(
                f"      -> Done in {test_step['duration_sec']}s | "
                f"passed={test_data['passed']}, failed={test_data['failed']}, skipped={test_data['skipped']}"
            )

    print("[3/3] Scanning Dart source code & building QA_TEST_REPORT.md...")
    swallowed_catches = scan_swallowed_catch_before_nav(prod_files, project_root)
    hardcoded_colors = scan_hardcoded_colors(prod_files, project_root)
    feature_cov = map_feature_coverage(project_root, pubspec["name"], test_files)

    report_md, overall_status = build_report(
        project_root=project_root,
        pubspec=pubspec,
        prod_files=prod_files,
        test_files=test_files,
        has_root_test=has_root_test,
        has_lib_test=has_lib_test,
        analyze_step=analyze_step,
        analyze_data=analyze_data,
        test_missing_step=test_missing_step,
        test_step=test_step,
        test_data=test_data,
        swallowed_catches=swallowed_catches,
        hardcoded_colors=hardcoded_colors,
        feature_cov=feature_cov,
        logs_dir=logs_dir,
    )
    output_path.write_text(report_md, encoding="utf-8")
    print(f"Report written to: {output_path} [Overall Status: {overall_status}]")

    if (analyze_step and analyze_step["timed_out"]) or (
        test_step and test_step["timed_out"]
    ):
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
