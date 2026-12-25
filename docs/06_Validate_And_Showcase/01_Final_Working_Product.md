# 01 · CarNow | Sản phẩm bàn giao cuối kỳ

**25/12/2026 · 1.0.0+1 · Phiên bản trình diễn cục bộ**

CarNow giúp khách tự tìm xe, kiểm tra lịch và gửi yêu cầu thuê. Chủ xe dùng cùng hệ thống để quản lý phương tiện, duyệt đơn và xem doanh thu. Bản Web đã được dựng và mở đến màn đăng nhập. Phần giao dịch hai tài khoản còn cần nghiệm thu.

## 1. Bản bàn giao và cách mở

| Thành phần | Vị trí | Mức xác minh |
|---|---|---|
| Flutter | [Mã ứng dụng](../../lib) và [khai báo phiên bản](../../pubspec.yaml) | Cây mã tại HEAD 99bbe47 có thay đổi chưa commit |
| Web Release | `build/verify_release_web/` | [Biên bản triển khai](../05_Verify_And_Release/04_Deployed_MVP.md) xác nhận build và hai bước giao diện |
| Android | `build/app/outputs/flutter-apk/app-release.apk` | Gói cũ đã kiểm tra cấu trúc. Chưa cài thử bản tương ứng với mã mới nhất |
| API và dữ liệu | [Spring Boot](https://github.com/dinhlan74qt-max/book_driver_car_BE) · [ma trận API](../04_Develop_II/02_Integrated_Frontend_And_Backend.md) | Đã đối chiếu mã controller, chưa đối soát giao dịch thật |
| Thiết kế | [Book-driver trên Figma](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=0-1) | [44 khung đánh số](../02_Define_And_Design/07_UI_UX_Prototype.md) để trình bày các nhánh chưa chạy |

Chạy tại thư mục gốc khi có Python 3 và bản dựng. Nếu thư mục build chưa có, thực hiện hai lệnh đầu trước. Nếu máy chủ đã chạy thì chỉ mở đường dẫn.

```powershell
flutter pub get
flutter build web --release --no-pub --output=build/verify_release_web
python -m http.server 8765 --bind 127.0.0.1 --directory build/verify_release_web
```

Mở [CarNow trên máy đang chạy dịch vụ](http://127.0.0.1:8765/). Lần đầu chọn **Bỏ qua** trên màn giới thiệu. Lần sau ứng dụng có thể vào thẳng biểu mẫu đăng nhập. Địa chỉ này chỉ dùng trên máy phục vụ. Không có URL phát hành công khai. Xem [hướng dẫn cài đặt](../03_Develop_I/01_Development_Environment.md) và [hướng dẫn sử dụng](../05_Verify_And_Release/06_Product_Usage_Guide.md).

## 2. Kịch bản kiểm tra sản phẩm

| Hành trình | Điều cần thấy | Minh chứng hoặc giới hạn |
|---|---|---|
| Vào ứng dụng | Giới thiệu → đăng nhập | SM-01 và SM-02 đã đạt trong tuần 5 |
| Khách chọn xe | Bộ lọc hoặc AI → chi tiết → lịch và dự toán | TC-053–054, TC-087–088 đã kiểm tra thành phần. Dùng Figma 27, 28, 05, 06 để minh họa |
| Hai bên ký | Khách gửi yêu cầu → chủ duyệt → khách tải lại | Phải thấy cùng mã đơn. IT-05 và IT-06 chưa chạy |
| Hủy hoặc hoàn tất | Lịch, trạng thái và khoản ghi ví khớp | IT-08–10 chưa chạy. Chưa xác nhận mức phí hủy sau duyệt |

## 3. Quyết định bàn giao

- **Đủ điều kiện trình bày nội bộ** với dữ liệu giả. [99/99 test tự động đạt](../05_Verify_And_Release/01_Test_Execution_Report.md), độ phủ dòng gần nhất 13,87%.
- **Chưa duyệt phát hành cho người dùng thật.** Còn [BUG-01, D1 và các điểm tích hợp](../05_Verify_And_Release/02_Defect_Log.md), 12 ca kiểm thử hệ thống và 8 nhiệm vụ UAT chưa chạy. Không gửi giấy tờ, OTP hay tiền thật khi trình diễn.
- **Hồ sơ đi kèm** gồm [mục lục 36 tài liệu](02_Complete_SDLC_Artifact_Repository.md), [slide PowerPoint](../CarNow_Final_Presentation.pptx) và [kịch bản bảo vệ](05_Final_Presentation.md).

---

**1** · [Hồ sơ SDLC](02_Complete_SDLC_Artifact_Repository.md) · [Bộ kỹ năng AI](03_AI_Skills_Kit.md) · [Giá trị](04_Product_Value_Assessment.md) · [Thuyết trình](05_Final_Presentation.md) · [Tổng kết](06_Team_Retrospective.md)
