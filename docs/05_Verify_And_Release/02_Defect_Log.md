# 02 · CarNow | Nhật ký lỗi và quyết định còn mở

**Chốt số liệu ngày 25/12/2026** — [Danh sách gốc](../../qa_reports/before_fix/04_bug_report.md) có 8 mục. [Báo cáo xử lý](../../qa_reports/before_fix/09_post_fix_report.md) ghi nhận 7 mục đã sửa trong mã, 1 mục còn mở. Tình trạng sửa mã và nghiệm thu trên thiết bị được theo dõi riêng. Các nhóm phụ trách dưới đây là đề xuất phân công.

## 1. Sổ lỗi gốc

| ID · mức độ / ưu tiên | Hiện tượng và cách tái kiểm | Xử lý, bằng chứng | Trạng thái và phụ trách |
|---|---|---|---|
| BUG-01 · S1/P0 | [Máy chủ mặc định](../../lib/shared/constants/api_constants.dart) vẫn dùng HTTP. Kiểm tra cấu hình bản triển khai và nguồn tài nguyên. | Chờ xác nhận HTTPS hoạt động cho môi trường đích và các luồng còn dùng địa chỉ dự phòng. Chỉ thử với dữ liệu giả. | **Mở · chặn dùng dữ liệu thật** · Backend và Flutter |
| BUG-02 · S1/P1 | Rời màn khi đang chờ quyền, chọn ảnh hoặc xuất tài liệu. Ứng dụng phải giữ đúng màn bên dưới. | Đã thêm kiểm tra vòng đời. [TC-018](../../test/core/permission_test.dart) và [TC-010–014](../../test/core/helpers/vehicle_image_cropper_test.dart) đạt cho quyền và cắt ảnh. | Đã sửa, cần thử thêm lúc xuất PDF · Flutter |
| BUG-03 · S2/P1 | Phản hồi tạo QR thiếu thuộc tính hoặc mã bắt đầu bằng 0. | Đã kiểm tra dữ liệu trước khi mở QR. [TC-040–045](../../test/data/models/deposit_result_model_test.dart) đạt. | Đã sửa và hồi quy model · Ví |
| BUG-04 · S2/P2 | Tải lại danh sách chuyến rồi thoát khi đang chờ. Ngoại lệ không được mất do return trong finally. | [Màn hình chuyến](../../lib/features/rental/presentation/view/rental_screen.dart) đã sửa. Analyzer đợt VR-01 không có chẩn đoán. | Đã sửa, cần kiểm tra khi mạng chậm · Flutter |
| BUG-05 · S2/P2 | Nâng cấp từ phiên lưu cũ, mở lại, đăng xuất và kiểm tra trạng thái phiên. | [SecureRecord](../../lib/core/storage/secure_record.dart) và [TC-019–020](../../test/core/session_test.dart) kiểm tra chuyển dữ liệu và xóa phiên. | Đã sửa, cần thử nâng cấp trên máy thật · Tài khoản |
| BUG-06 · S2/P2 | Mã kiểm thử từng nằm trong lib. Kiểm tra vị trí và khả năng tự tìm test. | Đã tách sang [test](../../test). VR-02 chạy 99 ca. Chưa đo chênh lệch dung lượng APK. | Đã xác minh cấu trúc · Flutter |
| BUG-07 · S3/P3 | Khi phản hồi ví thiếu thông báo, xem lỗi tiếng Việt trên màn rút tiền và lịch sử. | [Đã sửa thông báo mặc định](../../lib/features/wallet/data/datasources/wallet_remote_data_source.dart). | Đã sửa, cần kiểm tra giao diện · Ví |
| BUG-08 · S3/P3 | Đăng nhập sai, kiểm tra trạng thái thất bại và cách ghi log. | Đã bỏ print ở LoginBloc. [TC-059–061](../../test/presentation/bloc/login_bloc_test.dart) có kiểm tra LoginFailure. | Đã sửa, kiểm tra log bản phát hành riêng · Tài khoản |

Hai cờ P0 tại trình cắt ảnh là phát hiện của script ở đợt sau, đã xử lý trong [báo cáo 13](../../qa_reports/13_cropper_qa.md). Bộ quét trả 0 cờ hiện tại không đóng BUG-01.

## 2. Vấn đề cần xác minh trước phát hành

Các dòng dưới là khác biệt giữa tài liệu và mã hoặc điều kiện chưa chốt. Chưa tính chúng là lỗi đã tái hiện trên hệ thống thật.

| Mã | Câu hỏi cần quyết định | Điều kiện đóng | Phụ trách đề xuất |
|---|---|---|---|
| D1 | PRD cũ ghi 30% tiền cọc, Flutter và Figma hiển thị 10%. Căn cứ tính thực tế là gì? | Chốt công thức, làm tròn, cập nhật thông báo và so khớp số hoàn IT-08 trên ví thử | PO và backend |
| D3 | QR hoặc đơn chờ hết hạn lúc nào? | Có thời hạn và kết quả đối soát khi quá hạn, thử IT-10 | Backend |
| D4 | Có nhận xe đúng giờ chuyến trước trả không? | Thống nhất khoảng đệm và chạy IT-07 với lịch liền kề, giao nhau, hai đơn cùng giờ | PO và QA |
| API-01 | Tên route owner/list và owenr/list chưa thống nhất | Xác nhận route chính bằng IT-06, cùng đơn ở hai tài khoản | Hai nhóm phát triển |
| API-02 | Các nhánh gửi trạng thái dùng multipart hoặc JSON | Đối chiếu loại nội dung và kết quả lưu thực ở IT-06, IT-08 | Hai nhóm phát triển |
| FIN-01 | Làm tròn từng đơn có thể lệch tổng | So hai đơn 100.001 đồng với sổ ví, ghi quy tắc tính ở IT-09 | Backend và QA |

## 3. Theo dõi đến khi đóng

Gắn mỗi mục với thẻ [Frontend](https://github.com/users/dinhlan74qt-max/projects/1) hoặc [Backend](https://github.com/users/dinhlan74qt-max/projects/3) khi có quyền. Ghi mã build, dữ liệu thử, thao tác, kỳ vọng, thực tế và bằng chứng đã ẩn thông tin cá nhân. Sau khi sửa, liên kết PR, kiểm tra lại trên cùng điều kiện và lưu người xác nhận. Nếu lỗi tái hiện, mở lại cùng ID để giữ lịch sử. Không tự gán tên người duyệt hoặc trạng thái Approved.

---

[Kiểm thử](01_Test_Execution_Report.md) · **2** · [UAT](03_UAT_Results.md) · [Triển khai](04_Deployed_MVP.md) · [Ghi chú phiên bản](05_Release_Notes.md) · [Hướng dẫn](06_Product_Usage_Guide.md)
