# 03 · CarNow | Đặc tả yêu cầu sản phẩm

**Phạm vi** — Ứng dụng di động thuê xe tự lái, tiếng Việt, khách thuê và chủ xe. Bản này dùng để chốt phạm vi thử nghiệm và nghiệm thu. Giữ nguyên mã trong [PRD chi tiết](../../PRD.md), ghi riêng khác biệt phát hiện khi đối chiếu Flutter và Figma.

## Mục tiêu và ranh giới

Giúp khách chọn đúng xe và biết rõ điều kiện trước khi gửi đơn. Giúp chủ xe kiểm tra cam kết, ký duyệt và đối soát. Quản trị viên hỗ trợ duyệt hồ sơ, xử lý ngoại lệ và giao dịch theo quy trình vận hành. Màn hình quản trị nằm ngoài phạm vi prototype di động.

**Thành công** — Trong sáu tuần, tăng M0 thêm 5 điểm phần trăm so với nền. M0 là số phiên có đơn được duyệt trong 24 giờ chia cho số phiên tìm có địa điểm và thời gian hợp lệ. Theo dõi riêng ngày lễ và kho không có xe phù hợp. Dừng mở rộng nếu duyệt trùng hoặc tỷ lệ hủy vì chi phí tăng trên 2 điểm phần trăm. [Cách đo](../01_Discover_And_Validate/05_Business_Goal_Expected_Outcome.md).

## Yêu cầu chức năng và truy vết

| Mã | Hành vi cần cung cấp | Story | Khung Figma | Điều kiện nghiệm thu chính |
|---|---|---|---|---|
| FR-01 | Đăng ký, OTP, đăng nhập, quản lý phiên | US-01 | 01–03, 23–26, 30–32, 35 | Chỉ kích hoạt sau OTP hợp lệ, đăng xuất kết thúc phiên |
| FR-02 | Tìm, lọc, xem chi tiết và lưu xe quan tâm | US-02, 13 | 04–05, 27–28 | Kết quả khớp bộ lọc, yêu thích gắn đúng tài khoản |
| FR-03 | Trợ lý tiếng Việt, thẻ xe và thử lại | US-03 | 43–44 | Mở đúng xe, không tự xác nhận lịch |
| FR-04 | Định danh sáu bước, xem trạng thái | US-04 | 17–18 | Gửi đủ hồ sơ và xử lý từ chối |
| FR-05 | Đăng, xem và quản lý xe của chủ | US-07 | 19–20, 29, 34 | Xe thuộc đúng chủ, báo rõ lỗi hồ sơ |
| FR-06 | Chọn lịch, xem giá, hợp đồng hai bên, duyệt đơn | US-05, 08 | 06–08, 21–22, 33, 41–42 | Không duyệt trùng, phân biệt gửi và duyệt |
| FR-07 | Theo dõi, hủy, hoàn và kết thúc chuyến | US-11, 12 | 09–12, 39–40 | Trạng thái nhất quán và đối soát được |
| FR-08 | Ví, VietQR, lịch sử, rút tiền | US-06, 09 | 13–16, 36–38 | Mỗi giao dịch thành công chỉ ghi nhận một lần |
| FR-09 | Giao diện sáng/tối và avatar | US-10 | 17, 35 và bảng màu | Lựa chọn còn sau khi mở lại |

US-12 và US-13 bổ sung trong bộ tài liệu này. Khung Figma là điểm tham chiếu gần nhất, có thể chỉ minh họa một phần yêu cầu.

## Quy tắc nghiệp vụ

1. **BR-01** — Hồ sơ phải được duyệt và ví đủ cọc trước khi gửi. [Flutter hiện kiểm tra hồ sơ trước khi chọn lịch](../../lib/features/home/presentation/view/car_detail/car_detail_screen.dart). Nếu ví thiếu, nêu số thiếu và cho phép nạp.
2. **BR-02** — Trạng thái xe sẵn sàng chưa đảm bảo khung giờ trống. Kiểm tra khoảng đã đặt khi chọn lịch và kiểm tra lại lúc duyệt. Hai người có thể cùng xem một xe, chỉ một đơn được duyệt cho cùng khoảng giờ.
3. **BR-03** — Theo PRD gốc, khách hủy khi chờ hoặc chủ từ chối thì hoàn đủ cọc đã thu. Sau duyệt áp dụng quyết định D1 bên dưới. Không cho khách tự hủy khi đang thuê hoặc đã kết thúc. Hiển thị phí và tiền hoàn trước khi xác nhận.
4. **BR-04** — Khi kết thúc, đối chiếu thời gian, quãng đường và phụ phí theo điều khoản tại lúc đặt. Ghi riêng doanh thu chủ xe, phí nền tảng và biến động ví. Màn hình chủ xe thể hiện thực nhận 70%, phí nền tảng 30%.
5. **BR-05** — Khi không có kết quả, cho đổi tiêu chí. Khi AI thiếu thẻ, thử đối chiếu kho xe. Nếu không khớp, nói rõ giới hạn. Khi mất kết nối lúc ghi giao dịch, kiểm tra trạng thái trước khi gửi lại.

## Yêu cầu phi chức năng và cách kiểm tra

| Thuộc tính | Cách đánh giá trước nghiệm thu |
|---|---|
| Trải nghiệm | Trên thiết bị 60 Hz và 120 Hz, ghi frame timing ở chế độ profile khi đổi theme và cuộn danh sách. Đối chiếu ngân sách 16,7 ms và 8,3 ms theo thiết bị. Chưa có kết quả đo. |
| Khả dụng | Thử chữ lớn, hai theme, màn hình hẹp. Trạng thái lịch bận có lời giải thích ngoài màu sắc. Lỗi nhập liệu chỉ đúng trường. |
| Dữ liệu | Kiểm tra đăng xuất, chuyển tài khoản, quyền xem hợp đồng và lịch sử ví của đúng bên. Chỉ dùng hồ sơ giả trong demo. |
| Tin cậy | Mô phỏng mạng ngắt sau khi gửi, phản hồi lặp và hai yêu cầu đồng thời. Không tạo bản ghi tài chính trùng. |
| Bảo trì | Tách giao diện, nghiệp vụ và truy cập dữ liệu. Kiểm tra ánh xạ API, trạng thái lỗi và luồng giao diện bằng các lớp kiểm thử phù hợp. |

## Những quyết định ảnh hưởng nghiệm thu

| Mã | Khác biệt hoặc khoảng trống | Cách xử lý |
|---|---|---|
| D1 | PRD BR-03 ghi **30% tiền cọc**. [Figma 11](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=22-1242) và [Flutter](../../lib/features/rental/presentation/view/rental_screen.dart) hiển thị **10%**, chưa rõ căn cứ tính thực tế. | PO và backend xác nhận tỷ lệ, số tiền làm cơ sở, làm tròn và thời điểm hoàn. Trước đó chỉ nghiệm thu nhánh không mất phí và luồng hiển thị, chưa chốt số tiền sau duyệt. |
| D2 | PRD mô tả bốn tab, Flutter có năm nhóm trạng thái nghiệp vụ. | Dùng năm nhóm trong tài liệu demo theo Flutter, ánh xạ ở mục 08. |
| D3 | PRD chưa chốt khi nào lịch hết hiệu lực, xử lý đơn chờ quá hạn, cọc và VietQR hết hạn. | Backend cung cấp thời điểm hết hạn và kết quả xử lý. Không suy ra thành công từ việc đã tạo QR. |
| D4 | API cập nhật trạng thái và lịch bận trong mã khác mô tả cũ. | Dùng đường dẫn quan sát được ở mục 08 khi kiểm tra tích hợp. Xác nhận hợp đồng API và quy tắc giao giờ trước phát hành. |

**Ngoài MVP** — IoT mở khóa xe, thẻ quốc tế, đa ngôn ngữ, nhận diện khuôn mặt tự động, bản đồ tương tác và bảo hiểm theo ngày. Xem thứ tự triển khai ở mục 05.

---

[Tầm nhìn](01_Product_Vision.md) · [Giá trị](02_Value_Proposition.md) · **3** · [Hành trình](04_User_Journey_Map.md) · [Backlog](05_Product_Backlog.md) · [Nghiệm thu](06_User_Stories_Acceptance_Criteria.md) · [Figma](07_UI_UX_Prototype.md) · [Kiến trúc](08_Solution_Architecture_Database_Design.md)
