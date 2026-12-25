# BÁO CÁO KIỂM THỬ TỰ ĐỘNG TỪ SOURCE CODE (`QA_TEST_REPORT.md`)

- **Thời gian thực hiện:** `{{TIMESTAMP}}`
- **Dự án:** `{{PROJECT_NAME}}` (`{{PROJECT_ROOT}}`)
- **Trạng thái tổng quan:** `{{OVERALL_STATUS}}` (`PASS` | `WARNING` | `FAIL`)
- **Phương pháp:** Đọc tĩnh mã nguồn + `flutter analyze` + `flutter test --reporter expanded` (chạy tuần tự)

---

## 1. Tóm Tắt Điều Hành (Executive Summary)
- Tổng số file Dart sản phẩm (`lib/`): `X`
- Tổng số file Test tìm thấy: `Y` (Vị trí thư mục test: `test/` hoặc `lib/test/`)
- Kết quả Static Analysis: `X errors | Y warnings | Z infos`
- Kết quả Automated Tests: `Passed / Total` (`Duration`)
- Số phát hiện theo mức độ: `P0: ... | P1: ... | P2: ...`

---

## 2. Kết Quả Phân Tích Tĩnh (`flutter analyze`)
- Lệnh thực thi, thời gian chạy, exit code, log chi tiết tại `qa_reports/flutter_analyze.log`.
- Bảng phân bố theo Severity & Lint Rule.

---

## 3. Kết Quả Kiểm Thử Tự Động (`flutter test --reporter expanded`)
- Tình trạng cấu trúc thư mục `test/` gốc.
- Tổng hợp kết quả theo từng file test (`*_test.dart`): Passed, Failed, Skipped, Thời lượng.
- Chi tiết các test case lỗi (nếu có).

---

## 4. Danh Sách Bug & Rủi Ro Phát Hiện Từ Source Code
Phân nhóm rõ ràng kèm link `file:///...` trực tiếp tới file & số dòng:
- **🔴 Mức độ P0 (Nghiêm trọng)**
- **🟠 Mức độ P1 (Cao)**
- **🟡 Mức độ P2 (Trung bình / Nợ kỹ thuật)**

---

## 5. Ma Trận Độ Phủ Test Theo Feature (`lib/features/*`)
| Feature | Số file Dart | Test liên quan | Trạng thái độ phủ |
| :--- | :---: | :--- | :---: |

---

## 6. Khuyến Nghị Hành Động Tiếp Theo & Log Tham Chiếu
- Danh sách việc cần ưu tiên xử lý theo thứ tự P0 → P1 → P2.
- Đường dẫn log thô: `qa_reports/flutter_analyze.log`, `qa_reports/flutter_test.log`.
