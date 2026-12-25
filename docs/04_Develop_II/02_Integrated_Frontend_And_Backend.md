# 02 · CarNow | Tích hợp Flutter, Spring Boot và MySQL

**Mức xác minh** — Đã đọc mã của [Flutter](https://github.com/dinhlan74qt-max/book_driver_car) và các controller của [Spring Boot](https://github.com/dinhlan74qt-max/book_driver_car_BE) trên nhánh main. Đã chạy kiểm thử Flutter có mô phỏng. Chưa thực hiện giao dịch trên bản triển khai có database thật.

## 1. Đường đi của một đơn thuê

Sơ đồ thể hiện hành vi cần kiểm chứng khi nghiệm thu. Các thao tác đọc lại giúp phát hiện trường hợp giao diện đổi trạng thái cục bộ nhưng server chưa lưu.

```mermaid
sequenceDiagram
    actor K as Khách
    participant F as Flutter
    participant B as Spring Boot
    participant M as MySQL
    actor C as Chủ xe
    K->>F: Chọn xe và giờ nhận trả
    F->>B: GET /api/booking/status/{vehicleid}
    B-->>F: Khoảng đã đặt
    alt Có giao nhau
        F-->>K: Đề nghị chọn lại lịch
    else Lịch phù hợp và ví đủ
        K->>F: Xác nhận giá và ký
        F->>B: POST /api/booking với Dto và PDF
        B->>M: Lưu đơn sau khi kiểm tra
        B-->>F: Trả mã đơn và trạng thái
        C->>B: Tải danh sách qua ứng dụng chủ xe
        C->>B: POST /api/booking/update-status
        B->>M: Kiểm tra lại lịch và cập nhật đơn
        F->>B: GET /api/booking/renter/list
        B-->>F: Trạng thái mới của cùng mã đơn
        F-->>K: Hiển thị kết quả
    end
```

## 2. Ma trận tích hợp

Đường dẫn trong bảng có tiền tố `/api`. Xem [ApiConstants](../../lib/shared/constants/api_constants.dart) để xác định máy chủ phía Flutter. Các ký hiệu IT liên kết theo số với [bộ ca kiểm thử](03_Test_Cases_And_Test_Data.md).

| Luồng | Flutter | HTTP và route | Căn cứ phía server | Ca |
|---|---|---|---|---|
| Tài khoản | [Auth](../../lib/features/auth) | POST auth/register/send-otp, auth/register/verify-otp, auth/login | [PR 11](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/11) · đường dẫn theo client | IT-01 |
| Xác minh | [Hồ sơ](../../lib/features/profile/data) | users/veri, users/veri/status, users/checkverified | [PR 12](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/12) · cần xác nhận từng bước | IT-03 |
| Tìm xe | [Home](../../lib/features/home/data/datasources/home_remote_data_source.dart) | GET vehicles, POST vehicles/search | [VehicleController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/VehicleController.java) | IT-02 |
| Quản lý xe | [Vehicle](../../lib/features/profile/data/datasources/vehicle_remote_data_source.dart) | POST vehicles, GET vehicles/my-vehicles | [VehicleController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/VehicleController.java) | IT-04 |
| Lịch và đơn | [Booking](../../lib/features/home/data/datasources/booking_remote_data_source.dart) | GET booking/status/{vehicleid}, POST booking | [BookingController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/BookingController.java) | IT-05, 07 |
| Chủ xe | [Owner](../../lib/features/profile/data/datasources/owner_booking_remote_data_source.dart) | GET booking/owenr/list, POST booking/update-status | [BookingController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/BookingController.java) | IT-06 |
| Khách thuê | [Rental](../../lib/features/rental/data/datasources/rental_remote_data_source.dart) | GET booking/renter/list, POST booking/update-status | [BookingController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/BookingController.java) | IT-08, 09 |
| Số dư | [Wallet](../../lib/features/wallet/data/datasources/wallet_remote_data_source.dart) | GET my-wallet, GET my-wallet/history | [WalletController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/WalletController.java) | IT-09, 10 |
| Nạp và rút | [Wallet](../../lib/features/wallet/data/datasources/wallet_remote_data_source.dart) | POST my-wallet/deposit, POST withdraw | [DepositController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/DepositController.java) và [WithdrawController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/WithdrawController.java) | IT-09, 10 |
| AI | [AI](../../lib/features/ai_assistant/data/datasources/ai_remote_data_source.dart) | POST ai/chat | [PR 18](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/18) · đường dẫn theo client | IT-11 |
| Xe yêu thích | [Favorite](../../lib/features/favorite) | GET và POST favorites, DELETE favorites/{vehicleId} | [FavoriteController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/FavoriteController.java) | IT-12 |

## 3. Hợp đồng dữ liệu và điểm cần kiểm tra

**Tạo đơn** — Flutter dùng multipart/form-data. Phần `Dto` chứa JSON theo [BookingRequestDto](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/dto/BookingRequestDto.java), phần `contractPdf` chứa PDF. Ví dụ dưới dùng ID giả, cần thay theo TD-04. Thời gian không có offset, hai phía cần hiểu cùng múi giờ.

```json
{"vehicleId":26,"startDate":"2027-01-09T08:00:00","endDate":"2027-01-11T08:00:00","note":"Đơn thử IT-05"}
```

**Đổi trạng thái** — [UpdateStatusDto](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/dto/UpdateStatusDto.java) có id và status. Controller đọc phần Dto của multipart. Phía chủ và luồng hủy của khách có nhánh gửi dạng này. Hàm updateBookingStatus của home còn gửi map trực tiếp. TC-026 cho thấy client có thể thử lại bằng JSON khi mô phỏng 415, chưa chứng minh server chấp nhận JSON. Cần kiểm tra cả mã HTTP và trạng thái được lưu.

**Tải danh sách chủ** — Client có nhánh thử owner/list trước owenr/list. Controller được đọc khai báo owenr/list. Giữ nguyên cách viết trong tài liệu này để tái hiện chính xác.

**Đối soát** — Dùng mã thử do server trả về. Đọc lại danh sách khách, danh sách chủ và dòng tương ứng theo [câu truy vấn ở giai đoạn 3](../03_Develop_I/03_Database_And_API_Foundation.md). So sánh booking_code, vehicle_id, start_date, end_date, total_amount và status với [BookingEntity](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/entity/BookingEntity.java). Kiểm tra biến động ví trước và sau theo cùng đơn. Không dùng dữ liệu dự phòng từ model làm bằng chứng lưu thành công.

## 4. Các điều kiện cần trước khi ký nghiệm thu

- Dùng cùng một môi trường cho cả hai tài khoản và cơ sở dữ liệu, xác nhận các URL dự phòng không làm thay đổi môi trường giữa lượt chạy.
- Lưu SHA hai kho, thời điểm, mã đơn, trạng thái, mã phản hồi và kết quả đọc lại. Loại thông tin đăng nhập, ảnh định danh và hợp đồng khỏi log chia sẻ.
- Trường hợp kết nối đứt sau khi gửi đơn, tra cứu kết quả trước khi thử lại. Chưa chấm đạt nếu có đơn trùng hoặc trạng thái giữa các bên mâu thuẫn.

---

[MVP](01_Core_MVP_Features.md) · **2** · [Ca và dữ liệu](03_Test_Cases_And_Test_Data.md) · [Kết quả](04_Unit_And_Integration_Test_Results.md) · [Cập nhật kỹ thuật](05_Updated_Technical_Documentation.md)
