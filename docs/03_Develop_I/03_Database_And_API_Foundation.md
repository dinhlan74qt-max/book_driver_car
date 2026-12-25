# 03 · CarNow | Cơ sở dữ liệu và API

**Phạm vi xác minh** — Đọc mã Flutter và nhánh main của backend. Bảng dưới mô tả ánh xạ JPA và các route của controller. Chưa truy vấn máy chủ MySQL hoặc thực hiện giao dịch mạng. Dùng [thiết kế giai đoạn 2](../02_Define_And_Design/08_Solution_Architecture_Database_Design.md) để so với các tên trường đã triển khai.

## 1. Dữ liệu đơn thuê

[BookingEntity](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/entity/BookingEntity.java) ánh xạ bảng `bookings`. [BookingRepository](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/repository/BookingRepository.java) kế thừa `JpaRepository<BookingEntity, Long>`. Mỗi đơn tham chiếu một xe và một người thuê. Một xe hoặc khách có thể xuất hiện trên nhiều đơn.

| Cột | Kiểu Java | Vai trò hoặc giới hạn |
|---|---|---|
| id, booking_code | Long, String | Khóa định danh và mã nghiệp vụ duy nhất, mã dài tối đa 50 ký tự |
| vehicle_id, renter_id | Quan hệ ManyToOne | Hai tham chiếu bắt buộc |
| start_date, end_date | LocalDateTime | Ngày giờ nhận và trả bắt buộc, không mang thông tin múi giờ |
| total_days | Integer | Số ngày tính phí |
| price_per_day, total_amount | Long | Đơn giá và tổng tiền lưu trên đơn |
| note, status | String | Ghi chú dạng văn bản và trạng thái bắt buộc |
| contract_image | String | Tham chiếu hợp đồng theo tên cột thực tế |
| created_at, updated_at | LocalDateTime | Thời gian tạo, cập nhật. Entity không trực tiếp ghi hai trường này. |

So với ERD đề xuất, dùng start_date và end_date khi đọc bảng thay cho start_at và end_at. Chưa có căn cứ từ Entity này để sử dụng cột owner_id hoặc bảng hợp đồng phiên bản riêng. [PR Backend 16](https://github.com/dinhlan74qt-max/book_driver_car_BE/pull/16) có thêm ánh xạ deposits và wallet_transactions cho nghiệp vụ ví.

## 2. Tra cứu API

Đường dẫn tương đối so với máy chủ được chọn tại [ApiConstants](../../lib/shared/constants/api_constants.dart). Các dòng có liên kết đến controller phía server. Tài khoản và dữ liệu mẫu phải thuộc cùng môi trường.

| HTTP | Đường dẫn | Mục đích và nguồn |
|---|---|---|
| GET | /api/vehicles | [Danh sách xe](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/VehicleController.java) |
| POST | /api/vehicles/search | [Tìm theo tiêu chí](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/VehicleController.java) |
| POST | /api/vehicles | [Đăng xe](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/VehicleController.java) |
| GET | /api/vehicles/my-vehicles | [Xe của chủ](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/VehicleController.java) |
| GET | /api/booking/status/{vehicleid} | [Lịch đã đặt theo xe](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/BookingController.java) |
| POST | /api/booking | [Tạo đơn](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/BookingController.java) |
| POST | /api/booking/update-status | [Cập nhật trạng thái](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/BookingController.java) |
| GET | /api/booking/renter/list | [Đơn của khách](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/BookingController.java) |
| GET | /api/booking/owenr/list | [Đơn của chủ, đúng chính tả hiện có trong mã](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/BookingController.java) |
| GET | /api/my-wallet | [Số dư](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/WalletController.java) |
| GET | /api/my-wallet/history | [Lịch sử ví](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/WalletController.java) |
| POST | /api/my-wallet/deposit | [Tạo yêu cầu nạp](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/DepositController.java) |

Các nhóm OTP, đăng nhập, xác minh, yêu thích và AI cũng có hằng số phía Flutter. Không coi sự có mặt của hằng số là bằng chứng endpoint đã phản hồi thành công.

## 3. Hợp đồng gửi đơn

[Flutter](../../lib/features/home/data/datasources/booking_remote_data_source.dart) gửi multipart/form-data. Phần **Dto** mang JSON theo [BookingRequestDto](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/dto/BookingRequestDto.java). Ví dụ với mã xe giả, cần đổi thành mã có trong kho thử.

```json
{
  "vehicleId": 26,
  "startDate": "2027-01-09T08:00:00",
  "endDate": "2027-01-10T18:00:00",
  "note": "Nhận tại điểm hẹn thử nghiệm"
}
```

Phần **contractPdf** nhận tệp PDF. Controller cho phép thiếu phần tệp ở mức khai báo, trong khi quy trình sản phẩm yêu cầu khách ký trước khi gửi. Server lấy người dùng từ Principal. Client xử lý HTTP 200 hoặc 201 ở bước tạo, đọc dữ liệu trả về và ánh xạ [BookingModel](../../lib/features/home/data/models/booking_model.dart). Cần xác nhận đơn qua danh sách tải lại vì model có giá trị dự phòng.

Khi đổi trạng thái, [UpdateStatusDto](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/dto/UpdateStatusDto.java) có id và status. Controller cũng đọc phần Dto của multipart. [Nguồn đơn chủ](../../lib/features/profile/data/datasources/owner_booking_remote_data_source.dart) và [luồng hủy của khách](../../lib/features/rental/data/datasources/rental_remote_data_source.dart) có nhánh gửi multipart. Hàm updateBookingStatus trong nguồn đặt xe của home gửi trực tiếp một map. Cần kiểm tra chính xác nhánh được gọi khi tích hợp.

## 4. Đối chiếu dữ liệu khi demo

Trên MySQL thử nghiệm đã chọn đúng schema, thay mã dưới đây bằng mã đơn vừa tạo. Chỉ lấy trường cần so, không xuất hồ sơ người dùng.

```sql
SELECT booking_code, vehicle_id, start_date, end_date,
       total_days, price_per_day, total_amount, status
FROM bookings
WHERE booking_code = 'DEMO-001';
```

1. Sau khi gửi, đối chiếu đúng một dòng với mã đơn, xe, giờ, giá hiển thị và trạng thái chờ.
2. Sau khi duyệt, tải lại cả hai danh sách và lịch bận. Thử chọn khoảng giao nhau, kiểm tra thông báo và trạng thái DB.
3. Với đơn khác đang chờ, hủy và đối chiếu khoản đã thu, số hoàn và lịch sử ví. Không suy diễn tỷ lệ hủy sau duyệt khi chính sách chưa thống nhất.

**Điểm cần theo dõi** — Flutter thử owner/list rồi đến owenr/list. Controller đã kiểm tra khai báo owenr/list. Nếu yêu cầu đầu thất bại, ghi lại endpoint thực sự trả dữ liệu trước khi kết luận chủ xe không có đơn. Đây là nhận xét từ mã, chưa phải lỗi tái hiện trên môi trường chạy.

---

[Môi trường](01_Development_Environment.md) · [Cấu trúc](02_Repository_And_Project_Structure.md) · **3** · [Ứng dụng](04_Initial_Working_Application.md) · [PR và review](05_Pull_Requests_And_Code_Review_Records.md)
