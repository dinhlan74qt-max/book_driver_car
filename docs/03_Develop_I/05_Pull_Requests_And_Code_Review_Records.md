# 05 · CarNow | Pull Request và hồ sơ rà soát mã nguồn

**Ngày đối chiếu 25/12/2026** · Nguồn gồm GitHub Projects, lịch sử PR hai repository, thay đổi mã và báo cáo QA. Các nhận xét kỹ thuật trong mục 3 do Codex thực hiện khi lập tài liệu, không đại diện cho phê duyệt của thành viên khác.

## 1. Quản lý công việc trên GitHub Projects

| Bảng | Trạng thái tại thời điểm xem | Ví dụ truy vết |
|---|---|---|
| [booking_drive_car · Frontend](https://github.com/users/dinhlan74qt-max/projects/1) | 25 Done, 0 In review | [Issue 70](https://github.com/dinhlan74qt-max/book_driver_car/issues/70) về avatar có [mô tả yêu cầu](https://github.com/dinhlan74qt-max/book_driver_car/issues/70#issuecomment-6877023241) và [ghi nhận Merged](https://github.com/dinhlan74qt-max/book_driver_car/issues/70#issuecomment-6877455094) |
| [book_drive_car_BE · Backend](https://github.com/users/dinhlan74qt-max/projects/3) | 9 Done, 0 In review, bảng riêng tư | [Issue 4](https://github.com/dinhlan74qt-max/book_driver_car_BE/issues/4) về đặt xe và [issue 5](https://github.com/dinhlan74qt-max/book_driver_car_BE/issues/5) về ví tương ứng với PR 15 và 16 |

Cả hai bảng có các cột Backlog → Ready → In progress → In review → Done. Số thẻ là ảnh chụp trạng thái tại thời điểm kiểm tra. Không thể từ đó suy ra từng thẻ đã đi qua tất cả các cột. Người xem cần có quyền riêng với bảng Backend.

**Cách đọc minh chứng** — Thẻ ghi công việc và trạng thái. PR cho biết thay đổi nào được tích hợp. Review ghi nhận xét hoặc quyết định về mã. Trạng thái Done hoặc Merged không tự xác nhận Approved. Khi đối chiếu trực tiếp Frontend #74, #75 và Backend #15, danh sách review chính thức trên PR trống. Không suy rộng kết quả đó cho mọi thẻ Projects.

## 2. Danh sách PR đã merge

Mỗi số dẫn tới PR của đúng repository. Chọn Files changed để xem thay đổi, Conversation để xem thảo luận, Commits để xem lịch sử.

| Frontend | Nội dung | Đối chiếu |
|---|---|---|
| [#71](https://github.com/dinhlan74qt-max/book_driver_car/pull/71) | Sửa tìm kiếm | FR-02, US-02 |
| [#72](https://github.com/dinhlan74qt-max/book_driver_car/pull/72) | Đổi mật khẩu | FR-01 |
| [#73](https://github.com/dinhlan74qt-max/book_driver_car/pull/73) | Bổ sung kiểm thử tự động | Bộ test Flutter |
| [#74](https://github.com/dinhlan74qt-max/book_driver_car/pull/74) | Cải thiện test case | Kiểm thử hồi quy |
| [#75](https://github.com/dinhlan74qt-max/book_driver_car/pull/75) | Báo cáo QA và test ví | Hồ sơ kiểm định |
| [#76](https://github.com/dinhlan74qt-max/book_driver_car/pull/76) | Phân loại tiền thuê nhận được, doanh thu 70% | FR-08, US-09, nhận xét R1 |

| Backend | Nội dung | Truy vết |
|---|---|---|
| [#10](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/10), [#11](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/11), [#12](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/12), [#13](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/13) | Khởi tạo Spring Boot, xác thực, người dùng và cấu hình hạ tầng | FR-01, FR-04 |
| [#14](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/14) | Đăng và tìm xe | FR-02, FR-05 |
| [#15](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/15) | Quản lý đặt xe | Issue 4, FR-06 và FR-07 |
| [#16](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/16) | Ví, nạp và rút | Issue 5, FR-08 |
| [#17](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/17), [#18](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/18) | Yêu thích và trợ lý AI | US-13, US-03 |
| [#19](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/19) | Quản trị và duyệt xe | FR-05 |
| [#20](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/20), [#21](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/21), [#22](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/22) | Định giá, ghép theo vị trí, trạng thái đơn, thông báo, đánh giá và doanh thu | Phần mở rộng backend, chưa xác nhận tích hợp đầy đủ trên mobile |

## 3. Biên bản rà soát kỹ thuật

### R1 · Frontend #76 · Tiền thuê và doanh thu

- **Phạm vi** — [Diff PR](https://github.com/dinhlan74qt-max/book_driver_car/pull/76/files), [phân loại giao dịch](../../lib/features/wallet/domain/entities/wallet_transaction_entity.dart), [chi tiết đơn chủ xe](../../lib/features/profile/presentation/view/owner_booking/owner_booking_detail_screen.dart), [test ví](../../test/presentation/bloc/wallet_bloc_test.dart).
- **Kết quả đọc mã** — RENT_RECEIVE được phân loại tiền vào. Test có các trường hợp RENT_PAYMENT, DEPOSIT, WITHDRAW và REFUND. Trong diff, số thực nhận được làm tròn theo từng đơn trước khi cộng.
- **Điểm cần đối soát** — Với hai đơn giả trị giá 100.001 đồng mỗi đơn, làm tròn 70% từng đơn rồi cộng được 140.002 đồng, còn làm tròn một lần trên tổng được 140.001 đồng. Cần thống nhất cách làm tròn với sổ giao dịch của server.
- **Kết luận** — Có test cho chiều giao dịch. Chưa có kết quả kiểm thử liên hệ giữa phép làm tròn trên app và số tiền backend ghi có trong bộ minh chứng này.

### R2 · Backend #15 · Hợp đồng API đặt xe

- **Phạm vi** — [BookingController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/BookingController.java), [client chủ xe](../../lib/features/profile/data/datasources/owner_booking_remote_data_source.dart) và [client phía home](../../lib/features/home/data/datasources/booking_remote_data_source.dart).
- **Nhận xét** — Server định nghĩa owenr/list còn client thử owner/list trước. Controller cập nhật trạng thái yêu cầu phần Dto, trong khi một hàm phía home gửi map. Các luồng chủ xe và hủy chuyến đã có nhánh multipart.
- **Đề xuất** — Xác định đường gọi thực tế, thống nhất tên route và định dạng. Kiểm tra lấy danh sách, duyệt, từ chối và hủy trên cùng bộ phiên bản.
- **Kết luận** — Khác biệt đã xác nhận bằng đọc mã. Để xác nhận tác động khi chạy, cần lưu mã phản hồi cùng trạng thái đơn trước và sau.

### R3 · Backend #16 · Nạp và kiểm tra lịch sử ví

- **Phạm vi** — [PR 16](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/16/files), [WalletController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/WalletController.java), [nguồn dữ liệu ví](../../lib/features/wallet/data/datasources/wallet_remote_data_source.dart).
- **Nhận xét** — Hai phía có đường dẫn tương ứng cho ví, lịch sử và tạo yêu cầu nạp. Tạo mã QR mới chỉ là một bước của giao dịch.
- **Kiểm tra tiếp** — Dùng môi trường thử nghiệm, đối chiếu số dư đầu, giao dịch thành công, số dư cuối và số dòng lịch sử khi tải lại. Với một giao dịch nạp thành công 200.000 đồng, kỳ vọng tăng đúng 200.000 đồng một lần.
- **Kết luận** — Đã đối chiếu đường dẫn. Chưa có chứng cứ tất toán đầu cuối trong lần đọc mã này.

## 4. Vòng phản hồi QA có số liệu

[Báo cáo trước](../../qa_reports/after_fix/audit.md) ghi 47 cảnh báo và 76/76 test đạt. [Báo cáo sau](../../qa_reports/10_warning_cleanup.md) ghi 0 cảnh báo và 78/78 test đạt, còn 117 info. Hai test giao diện bổ sung tập trung vào bộ chọn ngày. Đây là bằng chứng hồi quy theo đợt QA, không gán kết quả này cho từng PR khi chưa có SHA tương ứng.

## 5. Quy trình cho lần thay đổi tiếp theo

1. Liên kết thẻ với PR đúng repository, nêu vấn đề và tiêu chí chấp nhận.
2. Đưa thẻ vào In review, đọc diff và kiểm tra luồng thành công, ngoại lệ, dữ liệu hiển thị và tương thích API.
3. Ghi nhận xét tại dòng liên quan, phân biệt nhận xét của thành viên, tự rà soát và hỗ trợ từ AI. Liên kết commit xử lý từng nhận xét.
4. Chạy lại test phù hợp, ghi phiên bản và kết quả. Chỉ ghi Approved khi có quyết định tương ứng. Sau khi tích hợp, cập nhật thẻ và liên kết tới commit cuối.

---

[Môi trường](01_Development_Environment.md) · [Cấu trúc](02_Repository_And_Project_Structure.md) · [Dữ liệu và API](03_Database_And_API_Foundation.md) · [Ứng dụng](04_Initial_Working_Application.md) · **5**
