---
name: auto-qa-tester
description: >-
  Kỹ năng QA chuyên sâu cho dự án Flutter/Dart (CarNow): tự động đọc source code,
  chạy tuần tự `flutter analyze` và `flutter test --reporter expanded` có kiểm soát timeout,
  quét bug logic/bảo mật/UI và xuất báo cáo kiểm thử hoàn chỉnh ra file `QA_TEST_REPORT.md`.
  Sử dụng khi người dùng yêu cầu kiểm thử tự động từ source code, rà soát lỗi trước khi nộp/release,
  hoặc thay thế kiểm thử giao diện phụ thuộc API ngoài.
---

# Auto QA Tester — Đọc Source Code & Kiểm Thử Tự Động (`auto-qa-tester`)

Kỹ năng này chuẩn hóa quy trình QA tự hành dành cho dự án Flutter/Dart Clean Architecture (**CarNow**): đọc mã nguồn, kiểm tra tĩnh, chạy unit/widget/integration tests **tuần tự tuyệt đối**, đối chiếu nghiệp vụ từ PRD và xuất báo cáo kiểm thử ra `QA_TEST_REPORT.md`.

---

## 1. Khi Nào Kích Hoạt Kỹ Năng Này

Kích hoạt khi người dùng yêu cầu:
- Kiểm thử tự động ứng dụng dựa trên **source code** (không phụ thuộc thiết bị thật hay LLM vision bên ngoài).
- Chạy `flutter analyze`, `flutter test --reporter expanded`, kiểm tra độ phủ (coverage gap) và rà soát bug tiềm ẩn.
- Tổng hợp lỗi, warning, lỗ hổng nghiệp vụ và xuất báo cáo QA thành file Markdown (`QA_TEST_REPORT.md`).

---

## 2. Quy Tắc Thực Thi Bắt Buộc (Strict Execution Rules)

1. **Chạy tuần tự 100%, KHÔNG chạy song song:** `flutter analyze` và `flutter test` dùng chung Flutter SDK lockfile/cache. Tuyệt đối chạy xong lệnh 1 mới chạy lệnh 2 (script hỗ trợ đã đảm bảo điều này).
2. **Bảo vệ chống treo (Timeout & Watchdog):** Mọi lệnh Flutter đều phải có `--step-timeout` (mặc định 120s). Nếu tiến trình treo hoặc bị chặn bởi sandbox trên Windows (`D:\flutter\bin\cache\lockfile`), kiểm tra log, dọn tiến trình và chạy ngoài sandbox (`BypassSandbox: true`).
3. **Không chạy lặp lại mù quáng:** Không khởi chạy lại cùng một lệnh khi lần chạy trước vẫn đang chạy.
4. **Trung thực tuyệt đối với dữ liệu thực tế:** Không bao giờ bịa số liệu pass/fail, warning hay coverage. Mọi con số trong báo cáo phải trích trực tiếp từ output thật hoặc log trong `qa_reports/`.

---

## 3. Quy Trình Kiểm Thử 5 Giai Đoạn

### Giai đoạn 1: Khám phá Bối cảnh & Kiến trúc
- Đọc [pubspec.yaml](../../../pubspec.yaml) để kiểm tra dependencies/dev_dependencies.
- Kiểm tra cấu trúc thư mục test chuẩn (`test/` ở gốc vs thư mục bị đặt nhầm như `lib/test/`).
- Nếu có tài liệu yêu cầu (như `PRD.md`), đọc nhanh các quy tắc nghiệp vụ trọng yếu (KYC, Đặt xe, Ví VietQR, Chính sách hủy đơn 100% / 30%-70%) để đối chiếu khi review code.

### Giai đoạn 2: Chạy Kiểm Thử Tự Động Tuần Tự
Chạy script tự động có sẵn trong skill (từ thư mục gốc dự án):

- **Qua PowerShell:**
  ```powershell
  powershell -ExecutionPolicy Bypass -File .agents/skills/auto-qa-tester/scripts/run_qa_audit.ps1
  ```
- **Hoặc chạy trực tiếp bằng Python 3:**
  ```powershell
  python .agents/skills/auto-qa-tester/scripts/run_qa_audit.py --step-timeout 120
  ```

Script sẽ tự động làm tuần tự:
1. Kiểm kê mã nguồn (`lib/features/*`, `pubspec.yaml`, vị trí file test).
2. Chạy `flutter analyze` và lưu full log tại `qa_reports/flutter_analyze.log`.
3. Chạy `flutter test --reporter expanded` (ưu tiên `test/`, tự động fallback sang `lib/test/` nếu `test/` chưa tồn tại nhưng gắn cờ cảnh báo cấu trúc) kèm JSON reporter tại `qa_reports/flutter_test.json` và lưu full log tại `qa_reports/flutter_test.log`.
4. Quét tĩnh bổ sung các mẫu bug nguy hiểm (nuốt exception trong `catch` trước `Navigator.push`, hardcode màu ngoài `AppColors`, thiếu test cho feature).
5. Tự động xuất báo cáo Markdown tiếng Việt ra [QA_TEST_REPORT.md](../../../QA_TEST_REPORT.md).

### Giai đoạn 3: Đọc Sâu Source Code (Deep Code Inspection)
Dựa trên kết quả từ Giai đoạn 2 và đối chiếu theo [Danh sách kiểm tra QA Flutter](./references/flutter-qa-checklist.md):
- Đọc các file bị gắn cờ **P0/P1** (ví dụ: bỏ qua kiểm tra KYC khi mạng lỗi, dùng `BuildContext` sau `await`, `return` trong `finally`, import gói ngoài chưa khai báo trong `pubspec.yaml`).
- Đọc các khối xử lý nghiệp vụ cốt lõi trong `lib/features/` (đặt xe, ví tiền, hợp đồng, eKYC) để tìm bug logic mà static analyzer không tự thấy.

### Giai đoạn 4: Hoàn thiện & Xuất Báo Cáo
- Mở và kiểm tra [QA_TEST_REPORT.md](../../../QA_TEST_REPORT.md) dựa theo [Mẫu báo cáo chuẩn](./resources/qa-report-template.md).
- Bổ sung phần nhận định logic nghiệp vụ vừa đọc ở Giai đoạn 3 (chỉ ghi những gì đã đọc trực tiếp trong code, kèm link `file:///` chính xác tới từng dòng).

### Giai đoạn 5: Hỗ trợ Khắc Phục & Tái Kiểm Thử (Khi được yêu cầu)
- Nếu người dùng yêu cầu sửa bug hoặc bổ sung test cho các feature đang 0% coverage: kết hợp với các skill từ Flutter Plugin (`dart-add-unit-test`, `flutter-add-widget-test`, `dart-run-static-analysis`), sửa code/viết test xong phải chạy lại `run_qa_audit.py` để xác nhận kết quả PASS mới nhất.

---

## 4. Tài Nguyên Kèm Theo

* Script Python tự động: [run_qa_audit.py](./scripts/run_qa_audit.py)
* Script PowerShell chạy nhanh: [run_qa_audit.ps1](./scripts/run_qa_audit.ps1)
* Checklist phát hiện bug Flutter/Dart: [flutter-qa-checklist.md](./references/flutter-qa-checklist.md)
* Mẫu báo cáo kiểm thử chuẩn: [qa-report-template.md](./resources/qa-report-template.md)
