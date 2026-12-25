# 04 · CarNow | Bản MVP triển khai cục bộ

**25/12/2026 · Đã build bản Web Release và mở được trên máy phát triển. Chưa có địa chỉ công khai hoặc xác nhận vận hành toàn hệ thống.**

[Phần 4](../04_Develop_II/01_Core_MVP_Features.md) xác định 12 chức năng bắt buộc và tiêu chí nghiệm thu. Phần này ghi nhận bản nào đã được dựng, ở đâu, cách truy cập và những gì đã quan sát khi chạy.

## 1. Phiếu triển khai

| Thuộc tính | Bằng chứng |
|---|---|
| Phiên bản | 1.0.0+1 theo pubspec.yaml và version.json của bản dựng mới |
| Đầu vào | Cây Flutter cục bộ trên Windows, HEAD 99bbe47 kèm thay đổi chưa commit |
| Lệnh | `flutter build web --release --no-pub --output=build/verify_release_web` |
| Kết quả | Mã thoát 0. Flutter ghi nhận biên dịch 73,8 giây và tạo build/verify_release_web |
| Đích chạy | [CarNow Web trên máy phát triển](http://127.0.0.1:8765/) · chỉ truy cập khi máy chủ cục bộ hoạt động |
| Phạm vi | Máy chủ HTTP tĩnh chỉ lắng nghe 127.0.0.1 và chỉ phục vụ thư mục build/verify_release_web |
| Backend và database | Không triển khai lại trong đợt này. Chưa xác nhận giao dịch trên server hoặc phiên bản dữ liệu |
| Kênh phân phối | Chưa có URL dùng chung. Không gửi địa chỉ 127.0.0.1 cho người khác như một đường dẫn Internet |

## 2. Kiểm tra sau triển khai

| ID | Thao tác | Kết quả thực tế | Kết luận |
|---|---|---|---|
| SM-01 | Mở trang gốc trên trình duyệt lúc chưa đăng nhập | Hiện trang giới thiệu CarNow, mục “01 · KHO XE”, có nút Bỏ qua và Tiếp tục | Đạt |
| SM-02 | Chọn Bỏ qua | Mở “Chào mừng trở lại”, có trường Địa chỉ Email, Mật khẩu, nút Đăng nhập và Đăng ký ngay | Đạt |
| SM-03 | Đăng nhập, tìm và đặt xe bằng tài khoản thử | Chưa có môi trường thử đã xác nhận. Không nhập thông tin tài khoản | Chưa chạy |
| SM-04 | Chủ xe duyệt, khách tải lại đơn, đối chiếu ví | Chưa có phiên thử hai vai trò và dữ liệu đối soát | Chưa chạy |

Nội dung quảng bá trên trang giới thiệu không xác nhận số lượng xe thực trong database. Hai ca đầu chỉ xác minh giao diện trước đăng nhập.

## 3. Mở lại trên Windows

Từ gốc repository, nếu bản dựng đã tồn tại, chạy lệnh dưới đây bằng PowerShell có Python 3. Nếu đang dùng máy chủ ở cổng 8765 thì mở trực tiếp đường dẫn ở mục 1.

```powershell
python -m http.server 8765 --bind 127.0.0.1 --directory build/verify_release_web
```

Trên máy đã kiểm tra, nếu Python chưa nằm trong PATH, có thể dùng lệnh tương đương sau.

```powershell
& "$HOME/.cache/codex-runtimes/codex-primary-runtime/dependencies/python/python.exe" -m http.server 8765 --bind 127.0.0.1 --directory build/verify_release_web
```

Giữ cửa sổ phục vụ trong lúc trình diễn. Dừng bằng Ctrl+C ở cửa sổ đã chạy lệnh. Bản clone mới có thể thiếu thư mục build. Khi đó chuẩn bị [môi trường](../03_Develop_I/01_Development_Environment.md), chạy flutter pub get rồi dùng lệnh build ở mục 1. Mở đường dẫn HTTP thay vì nhấp đúp vào index.html.

## 4. Phân biệt các bản dựng

Các giá trị SHA-256 dưới đây dùng để đối chiếu đúng tệp trên máy, không đại diện cho toàn bộ thư mục Web.

| Tệp | SHA-256 |
|---|---|
| build/verify_release_web/main.dart.js · mới | `C094F2FC1C1FD7672DDBEE074D01F0F866CDDED79425B648115C7FDDBFAC0711` |
| build/web/main.dart.js · cũ | `BD7098031A693F06B3F6B0F6D79CC43A23B3C6DC138391988BC92B76DE41DDB8` |
| build/app/outputs/flutter-apk/app-release.apk · cũ | `A16EAD9DBC94C0B673081F646B588D91413F6F3892EF63D1117A8D50686FE1E8` |

Bản Web cũ trả 200 và khớp nội dung ở index.html, flutter_bootstrap.js, main.dart.js, version.json và assets/AssetManifest.bin.json. Gói Android cũ có manifest và kiểm tra CRC thành công. Chưa cài APK trên thiết bị trong đợt này. Hai bản Web cùng phiên bản khai báo nhưng khác nội dung main.dart.js.

## 5. Điều kiện chuyển sang bản dùng chung

1. Chốt mã nguồn hai kho, cấp môi trường dùng thử tách biệt và xác nhận HTTPS cho API. Xử lý BUG-01 và kiểm tra các URL dự phòng trước khi dùng dữ liệu thật.
2. Triển khai toàn bộ thư mục Web vào đích đã được chủ dự án chọn. Ghi URL, thời gian, phiên bản backend, mã build và người phụ trách. Kiểm tra đường dẫn từ thiết bị thứ hai.
3. Thử lại SM-01 đến SM-04, [12 ca tích hợp](../04_Develop_II/03_Test_Cases_And_Test_Data.md) và [UAT](03_UAT_Results.md). Nếu có sai lệch về lịch, tiền hoặc tài khoản, dừng mở rộng.
4. Khi cần quay lại, phục vụ bản trước đã được xác nhận tương thích với backend, kiểm tra lại đăng nhập và đơn. Nếu chưa có bản tương thích đã kiểm chứng, dừng bản thử và giữ log. Không tự ý hoàn tác dữ liệu giao dịch.

---

[Kiểm thử](01_Test_Execution_Report.md) · [Nhật ký lỗi](02_Defect_Log.md) · [UAT](03_UAT_Results.md) · **4** · [Ghi chú phiên bản](05_Release_Notes.md) · [Hướng dẫn](06_Product_Usage_Guide.md)
