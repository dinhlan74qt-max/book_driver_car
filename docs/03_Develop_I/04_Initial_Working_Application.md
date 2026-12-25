# 04 · CarNow | Phiên bản ứng dụng ban đầu

**Kết luận** — Có mã nguồn Flutter, bản dựng Android và Web trên máy cùng báo cáo kiểm thử thành phần. Luồng hai tài khoản dưới đây là kịch bản nghiệm thu. Chưa chạy lại ứng dụng với backend trong đợt lập hồ sơ này.

## 1. Bằng chứng hiện có ngày 25/12/2026

| Sản phẩm | Nơi kiểm tra trên máy từ gốc repo | Căn cứ |
|---|---|---|
| Android Debug | `build/app/outputs/flutter-apk/app-debug.apk` | 220.527.675 byte, sửa lần cuối 25/12/2026 |
| Android Release | `build/app/outputs/flutter-apk/app-release.apk` | 84.177.808 byte, sửa lần cuối 09/11/2026 |
| Web | `build/web/main.dart.js` | 5.441.117 byte, sửa lần cuối 12/11/2026. Chạy bản Web cần cả thư mục build/web. |
| QA | [Tổng kết](../../qa_reports/10_warning_cleanup.md) và [báo cáo tự động](../../qa_reports/after_warnings/audit.md) | 78/78 test đạt, không có test bỏ qua trong lần chạy đã lưu |
| Phân tích tĩnh | [Báo cáo analyzer](../../qa_reports/after_warnings/audit.md) | 0 lỗi, 0 cảnh báo, 117 info. Mã thoát 1, báo cáo tổng thể WARNING. |

Các tệp build cục bộ có thể không đi cùng bản clone. Ngày sửa tệp không xác nhận commit được đóng gói. Bản Debug có thời điểm sửa trước báo cáo QA 15:26 ngày 25/12. Muốn trình diễn đúng mã mới nhất, tạo bản dựng từ SHA đã chọn theo [hướng dẫn môi trường](01_Development_Environment.md).

## 2. Phạm vi có thể trình diễn

| Nhóm | Điểm kiểm tra trong ứng dụng | Mã nguồn |
|---|---|---|
| Tài khoản | Đăng ký, OTP, đăng nhập, đổi mật khẩu, xác minh hồ sơ | [Auth](../../lib/features/auth), [Profile](../../lib/features/profile) |
| Tìm xe | Danh sách, lọc, chi tiết, yêu thích, trợ lý tiếng Việt | [Home](../../lib/features/home), [Favorite](../../lib/features/favorite), [AI](../../lib/features/ai_assistant) |
| Thuê xe | Lịch bận, hợp đồng, đơn chờ, duyệt và hủy | [Hợp đồng](../../lib/features/home/presentation/view/booking_contract_flow.dart), [Chuyến](../../lib/features/rental), [Chủ xe](../../lib/features/profile/presentation/view/owner_booking) |
| Ví | Nạp QR, lịch sử và yêu cầu rút | [Wallet](../../lib/features/wallet) |
| Cá nhân hóa | Theme sáng, tối và avatar | [Theme](../../lib/core/theme), [Hồ sơ](../../lib/features/profile/presentation/view/profile_screen.dart) |

## 3. Kịch bản demo xuyên suốt

Chuẩn bị hai tài khoản thử khác nhau, khách đã xác minh, chủ có xe đang sẵn sàng, số dư thử đủ cọc và hai khoảng giờ trống. Dùng bản hợp đồng mẫu. Không chuyển tiền thật. Mã US dẫn đến [tiêu chí giai đoạn 2](../02_Define_And_Design/06_User_Stories_Acceptance_Criteria.md).

| Bước | Vai trò và thao tác | Kết quả cần quan sát | Bằng chứng cần ghi |
|---|---|---|---|
| 1 · US-01/04 | Khách đăng nhập, mở hồ sơ | Đúng tài khoản và trạng thái đã xác minh | Phiên bản app, thiết bị, trạng thái đã che thông tin |
| 2 · US-02/03 | Lọc xe theo thành phố và số chỗ, mở xe qua thẻ AI nếu có | Mã xe và thông số khớp lựa chọn | ID xe thử, tiêu chí lọc |
| 3 · US-05 | Chọn giờ, xem dự toán, ký và gửi một lần | Tạo đúng một đơn chờ, khách chưa được thông báo đã duyệt | Mã đơn, khoảng giờ, tổng tiền |
| 4 · US-08 | Chủ tải danh sách, xem hợp đồng và ký duyệt | Khách tải lại thấy cùng đơn được xác nhận | Hai trạng thái và dòng DB theo mục 03 |
| 5 · US-05b | Mở lại xe và chọn giờ giao với đơn đã duyệt | Ứng dụng cảnh báo lịch bận, không tạo thêm đơn từ thao tác đó | Ảnh cảnh báo và khoảng giờ |
| 6 · US-11a | Tạo đơn thứ hai ở khoảng trống khác rồi hủy khi còn chờ | Đơn thứ hai đã hủy, hoàn đủ phần cọc đã thu một lần | Mã đơn thứ hai, biến động ví trước và sau |
| 7 · US-10 | Đổi theme và mở lại ứng dụng | Giữ đúng lựa chọn giao diện | Ảnh cùng màn hình ở hai giao diện |

**Ngoại lệ quan trọng** — Thử thêm hồ sơ chưa đạt, ví thiếu và bộ lọc không có kết quả. Không dùng kết quả mô phỏng trên [Figma](../02_Define_And_Design/07_UI_UX_Prototype.md) thay cho giao dịch. Với đơn đã duyệt, [PRD](../02_Define_And_Design/03_PRD.md) ghi nhận khác biệt giữa 10% trên giao diện và 30% tiền cọc trong tài liệu gốc. Chưa chấm đạt phần số tiền cho đến khi xác nhận quy tắc xử lý.

## 4. Phạm vi kiểm thử đã ghi nhận

Log cục bộ `qa_reports/after_warnings/flutter_test.log` (Git bỏ qua tệp .log) và [dữ liệu JSON](../../qa_reports/after_warnings/flutter_test.json) là nguồn kiểm tra cho kết quả 78/78. Ví dụ [widget test chọn ngày](../../test/presentation/widgets/car_detail_date_picker_sheet_test.dart) kiểm tra số tiền dự kiến và khoảng chọn ở hai theme. Kiểm thử widget không xác nhận server khóa lịch đồng thời. Khi báo cáo demo, ghi đạt, không đạt hoặc chưa chạy theo từng bước kèm hai SHA và mã đơn thử.

---

[Môi trường](01_Development_Environment.md) · [Cấu trúc](02_Repository_And_Project_Structure.md) · [Dữ liệu và API](03_Database_And_API_Foundation.md) · **4** · [PR và review](05_Pull_Requests_And_Code_Review_Records.md)

