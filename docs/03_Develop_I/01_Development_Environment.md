# 01 · CarNow | Môi trường phát triển

**Mục tiêu** — Từ một máy Windows có Git, chạy được ứng dụng Flutter với API thử nghiệm, sau đó kiểm tra riêng từng tầng. Bản ghi ngày 25/12/2026. Phiên bản quan sát trên máy và yêu cầu khai báo trong mã được tách riêng.

| Thành phần | Căn cứ | Mục đích |
|---|---|---|
| Flutter 3.44.0 stable, Dart 3.12.0 | SDK tại D:\flutter, [pubspec.yaml](../../pubspec.yaml) yêu cầu Dart ^3.12.0 | App phiên bản 1.0.0+1 |
| flutter_bloc ^9.1.1, get_it ^9.2.1, http ^1.6.0 | [Khai báo](../../pubspec.yaml) và [khóa phiên bản](../../pubspec.lock) | Trạng thái, tiêm phụ thuộc và HTTP. Luồng gửi hợp đồng còn dùng Dio. |
| Android SDK, thiết bị hoặc emulator | [Cấu hình Android](../../android) | Chạy ứng dụng và tạo APK. Xác nhận thiết bị bằng flutter devices. |
| Java 17, Spring Boot 4.1.0, Maven Wrapper | [pom.xml](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/pom.xml) và [mvnw.cmd](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/mvnw.cmd) | Yêu cầu của backend. Chưa xác nhận JDK cục bộ hoặc dịch vụ đang chạy. |
| Spring Data JPA, MySQL Connector | [Cấu hình Maven](https://github.com/dinhlan74qt-max/book_driver_car_BE/blob/main/pom.xml) | Ánh xạ dữ liệu quan hệ. Phiên bản máy chủ và schema thực tế cần đối chiếu ở môi trường chạy. |

## 1. Chuẩn bị mã nguồn

Nếu đã có hai thư mục làm việc, bỏ qua bước clone. Để tái lập trên máy mới, chạy trong thư mục cha trống bằng PowerShell với tài khoản có quyền đọc hai kho.

```powershell
git clone https://github.com/dinhlan74qt-max/book_driver_car.git book_drive_car
git clone https://github.com/dinhlan74qt-max/book_driver_car_BE.git book_driver_car_BE
git -C book_drive_car rev-parse HEAD
git -C book_driver_car_BE rev-parse HEAD
```

Ghi hai SHA khi thử nghiệm. Bản cục bộ dùng để đối chiếu có HEAD `99bbe47` và các thay đổi chưa commit. Clone nhánh mặc định có thể khác bản này.

## 2. Chạy backend riêng nếu cần

Nếu nhóm đã có API thử nghiệm hoạt động, chuyển sang bước 3. Khi chạy local, dùng JDK 17 và một schema MySQL dành riêng cho thử nghiệm. Chuẩn bị schema theo phiên bản backend đã chọn trước khi khởi động. Các Entity ở mục 03 chỉ mô tả ánh xạ, chưa xác nhận có bộ migration khởi tạo từ database trống.

```powershell
Set-Location .\book_driver_car_BE
java -version
.\mvnw.cmd -version
$env:SPRING_DATASOURCE_URL = 'jdbc:mysql://localhost:3306/carnow_demo'
$env:SPRING_DATASOURCE_USERNAME = 'carnow_demo'
$env:SERVER_PORT = '8080'
.\mvnw.cmd spring-boot:run
```

Tên schema và tài khoản trên là ví dụ. Cấp SPRING_DATASOURCE_PASSWORD bằng cấu hình chạy riêng của máy trước khi khởi động. Cấu hình riêng dịch vụ email OTP, tệp, AI và thanh toán theo môi trường của nhóm nếu dùng. Không đưa thông tin đăng nhập hoặc dữ liệu thật vào tài liệu. Chờ log ứng dụng khởi động, xác nhận cổng và kết nối DB. Nếu thiếu bảng, đối chiếu schema với backend trước khi tiếp tục.

## 3. Chạy ứng dụng

Ở cửa sổ PowerShell khác, từ thư mục cha, kiểm tra [ApiConstants](../../lib/shared/constants/api_constants.dart). Bản khảo sát lấy baseUrl từ hằng _devicePhysical trỏ đến máy chủ cấu hình sẵn. Để chạy cục bộ, chọn địa chỉ tương ứng với thiết bị trong bản làm việc riêng.

| Đích chạy | Ví dụ khi API dùng cổng 8080 |
|---|---|
| Android Emulator chuẩn | http://10.0.2.2:8080 |
| Điện thoại cùng mạng | Địa chỉ LAN của máy chạy API, kèm cổng 8080 |
| Trình duyệt cùng máy | http://localhost:8080 nếu backend cho phép origin của ứng dụng |

Chỉ dùng dữ liệu giả khi thử HTTP nội bộ. Không gửi OTP thật, ảnh giấy tờ hoặc tiền vào môi trường demo. Một số luồng có URL dự phòng riêng, cần kiểm tra đúng máy chủ đang nhận yêu cầu.

```powershell
Set-Location .\book_drive_car
flutter --version
flutter doctor -v
flutter pub get
flutter devices
flutter run
```

Nếu có nhiều đích chạy, chọn ID từ danh sách với `flutter run -d <device-id>`. Thành công khi app qua màn khởi động, truy cập được trang chủ bằng tài khoản thử và tải được danh sách xe từ đúng API. Trường hợp danh sách rỗng cần kiểm tra dữ liệu mẫu và tiêu chí lọc.

## 4. Kiểm tra và đóng gói

Chạy tuần tự, chờ mỗi lệnh kết thúc. Giới hạn 120 giây mỗi bước khi dùng script QA của dự án theo [AGENTS.md](../../AGENTS.md).

```powershell
flutter analyze
flutter test --reporter expanded
flutter build apk --debug
```

Đọc riêng số error, warning và info cùng mã thoát của analyzer. Mở mục 04 để đối chiếu kết quả đã lưu và kiểm tra APK. Các lệnh trên là hướng dẫn tái lập, chưa được chạy lại trong đợt biên soạn này.

---

**1** · [Cấu trúc](02_Repository_And_Project_Structure.md) · [Dữ liệu và API](03_Database_And_API_Foundation.md) · [Ứng dụng](04_Initial_Working_Application.md) · [PR và review](05_Pull_Requests_And_Code_Review_Records.md)
