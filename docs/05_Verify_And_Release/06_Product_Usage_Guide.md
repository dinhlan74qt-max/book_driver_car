# 06 · CarNow | Hướng dẫn sử dụng cho khách thuê và chủ xe

**Dành cho bản dùng thử 1.0.0+1.** Hướng dẫn dựa trên nhãn hiện có trong Flutter và [thiết kế màn hình](../02_Define_And_Design/07_UI_UX_Prototype.md). Chỉ dùng tài khoản, hồ sơ, hợp đồng và số dư thử do nhóm chuẩn bị. Không tải giấy tờ thật, ký hợp đồng thật hoặc chuyển tiền trong bản demo.

## 1. Bắt đầu

1. Mở bản ứng dụng do nhóm cung cấp. Nếu đang xem trên máy phát triển, xem [cách mở bản Web](04_Deployed_MVP.md). Ở lần đầu, xem phần giới thiệu hoặc chọn bỏ qua.
2. Chọn **Đăng nhập** nếu đã có tài khoản thử. Nếu thử đăng ký, nhập thông tin mẫu, yêu cầu mã OTP và nhập mã còn hiệu lực do kênh thử cung cấp.
3. Mở **Tài khoản** để kiểm tra đúng hồ sơ. Không chia sẻ mã OTP. Khi đổi vai trò trên cùng máy, chọn **Đăng xuất tài khoản** và đăng nhập bằng tài khoản còn lại.

| Mục trên thanh điều hướng | Dùng khi bạn muốn |
|---|---|
| Khám phá | Lọc xe, xem ảnh, giá và lịch |
| Đơn thuê | Kiểm tra yêu cầu bạn đã gửi, xem hoặc hủy chuyến đủ điều kiện |
| Trợ lý AI | Mô tả nhu cầu bằng tiếng Việt và mở xe được gợi ý |
| Ví CarNow | Xem số dư, yêu cầu nạp, rút và lịch sử |
| Tài khoản | Xác minh hồ sơ, quản lý xe, duyệt đơn của khách, đổi giao diện và đăng xuất |

## 2. Khách thuê xe

### Xác minh trước khi đặt

Vào **Tài khoản → Xác minh ngay**. Làm theo sáu bước trên màn hình gồm thông tin cơ bản, hai mặt giấy tờ định danh, giấy phép lái xe, ảnh khuôn mặt, liên hệ khẩn cấp và xác nhận cam kết. Dùng hồ sơ mẫu. Sau khi gửi, quay lại **Tài khoản** để xem trạng thái. Nếu bị từ chối, đọc lý do và sửa phần được yêu cầu. Chờ duyệt hồ sơ trước khi đặt.

### Tìm xe và kiểm tra lịch

1. Vào **Khám phá**, chọn địa điểm, số chỗ, mức giá và tiêu chí khác. Nếu chưa có kết quả, bỏ bớt một điều kiện rồi tìm lại.
2. Hoặc vào **Trợ lý AI** và nhập “Tôi cần xe 7 chỗ ở TP.HCM trong hai ngày, ngân sách tổng 1,2 triệu đồng”. Chạm thẻ xe để xem chi tiết. Nếu không có thẻ, quay lại bộ lọc.
3. Đọc thông số, giá theo ngày và điều kiện phát sinh. Chọn **Đặt xe ngay**, chọn thời điểm nhận và trả. Nếu hệ thống báo bận, chọn lại giờ hoặc đổi xe.
4. So sánh tổng tiền cả chuyến với ngân sách. Ví dụ hai ngày với giá 500.000 đồng/ngày có tiền thuê cơ bản 1 triệu đồng trước điều chỉnh. Kiểm tra riêng tiền cần trả ngay, cọc và phụ phí.

### Gửi đơn và theo dõi

Mở hợp đồng mẫu, kiểm tra tên xe, ngày giờ, số tiền và điều khoản. Chỉ ký thử khi thông tin đúng. Chọn **Ký & Xác nhận Đặt xe**, sau đó mở **Đơn thuê** và ghi mã đơn.

| Trạng thái | Bạn cần làm gì? |
|---|---|
| Chờ xác nhận | Chủ xe chưa duyệt. Không gửi lại cùng yêu cầu chỉ vì chưa có phản hồi. |
| Đã xác nhận | Mở chi tiết để kiểm tra lịch và nội dung hai bên đã thống nhất. |
| Đang thuê | Theo dõi giờ trả. Nếu thay đổi kế hoạch, liên hệ chủ xe. |
| Hoàn thành | Đối chiếu chi phí cuối cùng với lịch sử ví. |
| Đã huỷ | Xem lý do, phân biệt từ chối của chủ xe với hủy của khách, kiểm tra khoản hoàn nếu có. |

### Hủy đơn

Mở **Đơn thuê**, chọn đúng đơn và mở thao tác hủy nếu có. Đọc hộp thoại. Chọn **Không** để giữ đơn hoặc **Có, hủy đơn** nếu đồng ý. Kiểm tra lại trạng thái và ví. Nếu đơn đã được duyệt, chính sách phí đang được đối chiếu. Khi số tiền chưa rõ, dừng trước khi xác nhận. Không tự hủy chuyến đang thuê.

## 3. Chủ xe

1. Vào **Tài khoản → Đăng ký & Quản lý xe**. Khi danh sách trống, chọn **Đăng ký xe ngay**.
2. Nhập biển số mẫu, dòng xe, đời xe, số chỗ, hộp số, nhiên liệu và giá thuê. Thêm ảnh theo các vị trí yêu cầu. Cắt ảnh, xác nhận và kiểm tra lại hình trước khi gửi.
3. Bổ sung giấy tờ mẫu theo biểu mẫu. Sau khi gửi, mở danh sách xe và xem trạng thái. Xe chờ duyệt có thể chưa xuất hiện với khách.
4. Để xử lý yêu cầu của khách, vào **Tài khoản → Đơn đặt xe của tôi**. Mục này dành cho việc duyệt đơn trên xe bạn cho thuê. Tab **Đơn thuê** dùng khi chính bạn là khách.
5. Mở yêu cầu, kiểm tra xe, giờ nhận và trả, thông tin người thuê, chi phí và hợp đồng. Nếu có thể giao đúng lịch, chọn **Duyệt & Ký HĐ** và hoàn tất chữ ký mẫu. Nếu không, chọn **Từ chối** và điền lý do khi được hỏi.
6. Sau khi xử lý, tải lại danh sách và kiểm tra đúng mã đơn. Khi kết thúc chuyến thử, đối chiếu khoản thực nhận ở chi tiết đơn với **Ví CarNow → Lịch sử giao dịch**.

## 4. Ví CarNow

- **Nạp tiền** — Chọn số tiền thử và mở mã QR. Tạo QR chưa có nghĩa số dư đã tăng. Chỉ dùng kênh mô phỏng do nhóm vận hành cung cấp. Nếu chưa có, dừng tại màn hình QR.
- **Lịch sử giao dịch** — Kiểm tra chiều tiền vào hoặc ra, số tiền, thời gian và mã tham chiếu. Nếu đang chờ ghi nhận, tải lại trước khi thử thao tác khác.
- **Rút tiền** — Chỉ thử khi có môi trường giả lập. Chọn số tiền trong giới hạn khả dụng, nhập dữ liệu mẫu và xem lại trước khi xác nhận. Kiểm tra trạng thái yêu cầu sau khi gửi.

## 5. Xử lý tình huống thường gặp

| Tình huống | Cách xử lý |
|---|---|
| Không nhận OTP | Kiểm tra kênh nhận của tài khoản thử và thời hạn. Xin mã mới khi được phép. |
| Không mở được lịch | Kiểm tra trạng thái xác minh trong Tài khoản và kết nối mạng. |
| Gửi đơn xong nhưng chưa thấy kết quả | Tải lại Đơn thuê, kiểm tra thời gian và xe. Không gửi lại khi chưa xác định lần đầu có được ghi nhận hay chưa. |
| Chủ xe không thấy yêu cầu | Kiểm tra đúng tài khoản chủ, mục Đơn đặt xe của tôi, mã xe và trạng thái lọc. |
| Ảnh không lưu được | Chọn lại ảnh hợp lệ, kiểm tra quyền ảnh, chờ xử lý xong trước khi quay lại. |
| Số dư hoặc khoản hoàn chưa đúng | Dừng thao tác lặp, ghi mã đơn, thời điểm và số tiền dự kiến. Báo người điều phối dùng thử. |

Khi gửi phản hồi, ghi thiết bị, thao tác, kết quả mong đợi và kết quả thực tế. Che thông tin cá nhân trong ảnh. Có thể dùng [phiếu nghiệm thu](03_UAT_Results.md) để ghi lại trải nghiệm.

---

[Kiểm thử](01_Test_Execution_Report.md) · [Nhật ký lỗi](02_Defect_Log.md) · [UAT](03_UAT_Results.md) · [Triển khai](04_Deployed_MVP.md) · [Ghi chú phiên bản](05_Release_Notes.md) · **6**
