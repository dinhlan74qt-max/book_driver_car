# CarNow · Kết quả QA sau khi sửa

**PASS · 25/12/2026** — Kết quả cuối cùng của bộ quét Flutter và kiểm thử tự động. [Báo cáo chi tiết](audit.md) · [Kết quả ban đầu](../before_fix/audit.md) · [Danh sách lỗi gốc](../before_fix/04_bug_report.md)

| Chỉ số | Trước khi sửa | Sau khi sửa |
|---|---:|---:|
| Test đạt | 63/63 | 99/99 |
| Lỗi phân tích | 0 | 0 |
| Cảnh báo | 54 | 0 |
| Ghi chú info | 169 | 0 |
| Tổng chẩn đoán | 223 | 0 |

## Kết quả xử lý lỗi

| Mã | Thay đổi | Trạng thái |
|---|---|---|
| BUG-01 | API HTTP cần HTTPS và chứng chỉ phía server. Cấu hình giữ nguyên. | Còn mở |
| BUG-02 | Kiểm tra vòng đời màn hình sau thao tác bất đồng bộ. | Đã sửa |
| BUG-03 | Kiểm tra URL và mã giao dịch VietQR trước khi mở QR. | Đã sửa |
| BUG-04 | Loại lệnh return trong finally khi tải dữ liệu thuê xe. | Đã sửa |
| BUG-05 | Chuyển phiên đăng nhập và hồ sơ KYC sang kho bảo mật khi đọc dữ liệu cũ. | Đã sửa |
| BUG-06 | Đưa bộ kiểm thử về [test/](../../test/). | Đã sửa |
| BUG-07 | Sửa dấu tiếng Việt trong thông báo ví. | Đã sửa |
| BUG-08 | Bỏ lệnh print ở đăng nhập và các log chứa dữ liệu nhạy cảm đã phát hiện. | Đã sửa |

## Kết quả tích lũy

- Bộ quét riêng ghi nhận P0, P1, P2 đều bằng 0. Đăng ký xe yêu cầu xác nhận KYC mới. Lỗi đọc và xuất ảnh trả về null, tránh đóng nhầm màn hình khi người dùng quay lại.
- Đã xử lý mã không dùng, API lỗi thời và các quy tắc phong cách Dart. Màu của 242 vị trí trong 38 tệp được đối chiếu theo [bảng ARGB](color_mapping.csv), gồm một khai báo nhiều dòng mà bộ quét không đếm.
- 10/10 phân hệ có test tham chiếu trực tiếp. Độ phủ dòng LCOV đạt 13,87% (2.018/14.552 dòng được ghi nhận). Riêng màn cắt ảnh đạt 90,48% (209/231 dòng).
- [Năm test cắt ảnh](../../test/core/helpers/vehicle_image_cropper_test.dart) kiểm tra ảnh hỏng, lỗi xuất, hủy, xuất PNG 1000 × 625 và quay lại trong khi lưu.

## Bằng chứng kiểm thử

[Phân tích tĩnh](flutter_analyze.log) · [Toàn bộ test](flutter_test.log) · [Dữ liệu JSON](flutter_test.json) · [Test cắt ảnh](focused.log) · [Log đo độ phủ](coverage.log) · [LCOV](lcov.info)

Phạm vi gồm phân tích tĩnh và unit/widget test. Chưa kiểm tra toàn bộ trên thiết bị thật hoặc xác minh HTTPS phía server. Kết quả PASS chỉ áp dụng cho các kiểm tra đã chạy.
