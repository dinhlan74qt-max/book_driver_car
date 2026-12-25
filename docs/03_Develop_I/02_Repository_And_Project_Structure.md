# 02 · CarNow | Repository và cấu trúc dự án

| Kho | Trách nhiệm | Điểm bắt đầu |
|---|---|---|
| [book_driver_car](https://github.com/dinhlan74qt-max/book_driver_car) | Flutter dành cho khách thuê và chủ xe | [main.dart](../../lib/main.dart), [pubspec.yaml](../../pubspec.yaml) |
| [book_driver_car_BE](https://github.com/dinhlan74qt-max/book_driver_car_BE) | REST API, nghiệp vụ, lưu trữ và quản trị | [Maven](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/pom.xml), [gói com.booking.car](https://github.com/dinhlan74qt-max/book_driver_car_BE/tree/main/src/main/java/com/booking/car) |

Tên thư mục local là book_drive_car, khác tên repository book_driver_car trên GitHub. Mọi liên kết tương đối trong bộ tài liệu được tính từ docs/03_Develop_I.

## 1. Frontend theo chức năng

```text
book_drive_car/
├── android/  ios/  web/       Cấu hình nền tảng
├── assets/                    Tài nguyên giao diện
├── lib/
│   ├── main.dart              Khởi động ứng dụng
│   ├── core/                  DI, theme, lưu trữ, quyền, hàm hỗ trợ
│   ├── shared/                Widget và hằng số dùng chung
│   └── features/              Mã nghiệp vụ
├── test/                      Kiểm thử thành phần và giao diện
├── qa_reports/                Báo cáo và log các lần kiểm tra
├── docs/                      Hồ sơ từng giai đoạn
└── .agents/skills/             Công cụ hỗ trợ phát triển
```

| Nhóm | Thư mục trong [features](../../lib/features) | Trách nhiệm |
|---|---|---|
| Bắt đầu phiên | splash, onboarding, welcome, auth | Khởi động, giới thiệu, đăng ký, xác thực |
| Khám phá | home, favorite, ai_assistant | Tìm xe, lưu xe, gợi ý, xem lịch và tạo yêu cầu |
| Tài khoản và vận hành | profile, rental, wallet | Xác minh, quản lý xe, duyệt đơn, chuyến và giao dịch |

Các feature nghiệp vụ chính tách Presentation, Domain và Data. [DI](../../lib/core/di/injection_container.dart) kết nối các phụ thuộc. Widget hiển thị trạng thái do BLoC/Cubit quản lý. Domain giữ hợp đồng repository, Data thực hiện lời gọi API và chuyển JSON về model. Một số màn hình như [chi tiết xe](../../lib/features/home/presentation/view/car_detail/car_detail_screen.dart) truy cập repository trực tiếp.

## 2. Truy vết yêu cầu qua hai kho

Ví dụ FR-06, US-05 trong [đặc tả giai đoạn 2](../02_Define_And_Design/03_PRD.md). Khi khách chọn giờ, kiểm tra các tệp dưới đây theo thứ tự để xác định bước nào chịu trách nhiệm.

| Bước | Mã nguồn | Kết quả |
|---|---|---|
| Chọn ngày | [Date picker](../../lib/features/home/presentation/view/car_detail/widgets/car_detail_date_picker_sheet.dart) | Lấy khoảng bận, chặn lựa chọn giao nhau |
| Truy xuất | [BookingRepository](../../lib/features/home/domain/repositories/booking_repository.dart) và [triển khai](../../lib/features/home/data/repositories/booking_repository_impl.dart) | Chuyển yêu cầu xuống nguồn dữ liệu |
| Giao tiếp | [BookingRemoteDataSource](../../lib/features/home/data/datasources/booking_remote_data_source.dart) | Lấy lịch theo vehicleId, gửi yêu cầu kèm hợp đồng |
| Tiếp nhận | [BookingController](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/controller/BookingController.java) | Đọc DTO, người thực hiện và tệp nếu có |
| Nghiệp vụ | [IBooKing](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/service/IBooKing.java) | Giao diện xử lý tạo, cập nhật và truy vấn đơn |
| Dữ liệu | [BookingRepository](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/repository/BookingRepository.java) và [BookingEntity](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/src/main/java/com/booking/car/entity/BookingEntity.java) | Spring Data JPA ánh xạ dữ liệu đơn vào bookings |

## 3. Quy ước làm việc

Lịch sử Git có các nhánh feat, fix, test và docs. Ví dụ `feat/change-password`, `fix/search-functionality`, `test/automated-tests` và `docs/qa-software-quality-audit-reports`. Nhánh đang kiểm tra là `fix/wallet-history-and-owner-booking-revenue`. Quy trình đề xuất cho thay đổi mới như sau.

1. Chọn issue trên Projects, nêu tiêu chí chấp nhận và tạo nhánh từ nhánh tích hợp của đúng kho.
2. Đặt tên nhánh theo loại thay đổi và phạm vi. Dùng commit có mục đích cụ thể, ví dụ commit có thật [99bbe47](https://github.com/dinhlan74qt-max/book_driver_car/commit/99bbe47) xử lý giao dịch RENT_RECEIVE và doanh thu chủ xe.
3. Giữ cấu hình chung trong core và shared. Thêm test phù hợp dưới test. Khi đổi API, ghi cả hai PR và phiên bản tương thích.
4. Chạy phân tích và kiểm thử tuần tự, ghi kết quả, yêu cầu review, xử lý phản hồi rồi liên kết commit cuối với thẻ. Xem [hồ sơ review](05_Pull_Requests_And_Code_Review_Records.md).

**Vai trò AI** — [AGENTS.md](../../AGENTS.md) mô tả các skill hỗ trợ nghiên cứu, giao diện và QA. Khi dùng AI để sửa mã, lưu yêu cầu, phạm vi diff, nhận xét của người kiểm tra và kết quả chạy lại. Trợ lý trong app là một tính năng riêng của sản phẩm.

---

[Môi trường](01_Development_Environment.md) · **2** · [Dữ liệu và API](03_Database_And_API_Foundation.md) · [Ứng dụng](04_Initial_Working_Application.md) · [PR và review](05_Pull_Requests_And_Code_Review_Records.md)
