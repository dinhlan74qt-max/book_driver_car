# 06 · CarNow | User Stories và tiêu chí chấp nhận

US-01 đến US-11 giữ mã và ý định của [PRD gốc](../../PRD.md). US-12, US-12b và US-13 bổ sung để truy vết phần hành trình còn lại. Mỗi dòng là một kịch bản Given – When – Then. Các tiêu chí là yêu cầu nghiệm thu, chưa phải kết quả chạy thử.

## Tài khoản và khám phá

**US-01 · PB-01** — Là khách mới, tôi muốn xác minh tài khoản để đăng nhập và quản lý phiên.

| Mã | Cho trước | Khi | Thì |
|---|---|---|---|
| 01a | Thông tin đăng ký hợp lệ | Nhập OTP còn hạn đúng và đăng nhập | Kích hoạt đúng tài khoản, mở lại khi phiên còn hiệu lực vẫn nhận đúng người dùng. |
| 01b | OTP sai hoặc hết hạn | Xác nhận | Không kích hoạt, báo lỗi và cho phép xin mã mới. |
| 01c | Đã đăng nhập | Đăng xuất rồi mở lại | Không hiển thị dữ liệu riêng của phiên trước. |

**US-02 · PB-04** — Là khách thuê, tôi muốn lọc xe để chỉ so sánh lựa chọn phù hợp.

| Mã | Cho trước | Khi | Thì |
|---|---|---|---|
| 02a | Kho có xe ở hai thành phố | Lọc Đà Nẵng, 4 chỗ, tự động, dưới 1 triệu đồng/ngày | Chỉ còn xe sẵn sàng khớp toàn bộ điều kiện. Mở đúng ảnh, thông số và điều khoản xe đã chọn. |
| 02b | Không xe nào khớp | Áp dụng bộ lọc | Báo rỗng, cho sửa hoặc xóa lọc, không giữ kết quả cũ. |

**US-03 · PB-05** — Là khách thuê, tôi muốn hỏi bằng tiếng Việt để mở xe được gợi ý.

| Mã | Cho trước | Khi | Thì |
|---|---|---|---|
| 03a | AI trả thẻ xe hợp lệ | Chạm thẻ | Chi tiết có cùng mã xe. |
| 03b | Danh sách gợi ý rỗng nhưng phản hồi có ID hợp lệ | Đối chiếu với kho | Hiện thẻ xe tương ứng nếu xe khả dụng. Nếu không khớp thì không hứa giữ chỗ. |
| 03c | Mạng lỗi | Chọn thử lại | Gửi lại đúng câu hỏi gần nhất, kết thúc trạng thái chờ khi có kết quả hoặc lỗi. |

**US-04 · PB-02** — Là khách thuê, tôi muốn hoàn tất hồ sơ để đủ điều kiện đặt xe.

| Mã | Cho trước | Khi | Thì |
|---|---|---|---|
| 04a | Đủ thông tin, hai mặt CCCD, GPLX, selfie, liên hệ khẩn cấp và cam kết | Gửi hồ sơ | Hiển thị trạng thái xử lý, chỉ mở quyền đặt khi đã được duyệt. |
| 04b | Hồ sơ bị từ chối vì ảnh mờ | Mở lại | Hiện lý do, cho sửa và nộp lại phần lỗi. |

## Đặt xe và vận hành

**US-05 · PB-07/08** — Là khách thuê, tôi muốn xem lịch, giá và ký hợp đồng để gửi yêu cầu đúng chuyến.

| Mã | Cho trước | Khi | Thì |
|---|---|---|---|
| 05a | Hồ sơ chưa duyệt | Bấm đặt | Hướng dẫn xác minh, không tạo đơn. |
| 05b | Xe bận từ 10 đến 12 giờ | Chọn từ 9 đến 11 giờ cùng ngày | Cảnh báo giao nhau, chặn tiếp tục. |
| 05c | Lịch trống, ví thiếu cọc | Xem dự toán và tiếp tục | Nêu số thiếu và cho nạp, không tạo đơn hợp lệ khi chưa đủ tiền. |
| 05d | Hồ sơ đạt, lịch trống, ví đủ | Kiểm tra số ngày, tổng tiền, xem hợp đồng, ký và gửi | Một yêu cầu chờ duyệt xuất hiện, xem đúng xe, thời gian và hợp đồng. |

**US-06 · PB-06** — Là khách, tôi muốn nạp VietQR để có đủ số dư.

| Mã | Cho trước | Khi | Thì |
|---|---|---|---|
| 06a | Chọn 200.000 đồng | Tạo QR | Mã và nội dung chuyển khoản khớp yêu cầu, chưa cộng chỉ vì đã sinh QR. |
| 06b | Một giao dịch thành công được thông báo hai lần | Tải lại ví | Số dư tăng đúng 200.000 đồng một lần, lịch sử có một lần ghi có. |

**US-07 · PB-03** — Là chủ xe, tôi muốn đăng xe và theo dõi trạng thái hồ sơ xe.

| Mã | Cho trước | Khi | Thì |
|---|---|---|---|
| 07a | Đủ thông số, giá, bốn ảnh xe, đăng ký xe, bảo hiểm và hợp đồng mẫu theo FR-05 | Gửi thành công | Xe hiện trong danh sách đúng chủ với trạng thái do máy chủ trả về. |
| 07b | Thiếu ảnh bắt buộc hoặc biển số đã tồn tại | Gửi | Chỉ rõ mục cần sửa, không tạo xe trùng. |

**US-08 · PB-09** — Là chủ xe, tôi muốn quyết định từng yêu cầu để đảm bảo lịch giao xe.

| Mã | Cho trước | Khi | Thì |
|---|---|---|---|
| 08a | Đơn đang chờ, lịch trống | Xem bản khách ký và ký duyệt | Hai bên thấy đã xác nhận, có bản hợp đồng hai chữ ký và lịch được khóa. |
| 08b | Hai đơn cùng xe trùng giờ | Hai phiên cùng duyệt | Tối đa một đơn được duyệt, bên còn lại nhận trạng thái mới, không ghi thu trùng. |
| 08c | Đơn chờ có cọc đã thu | Chủ từ chối | Đơn bị từ chối, khách nhận đủ cọc một lần. |

**US-09 · PB-12** — Là chủ xe, tôi muốn đối soát doanh thu và yêu cầu rút tiền.

| Mã | Cho trước | Khi | Thì |
|---|---|---|---|
| 09a | Khoản làm cơ sở chia là 1 triệu đồng, không có điều chỉnh, áp dụng 70/30 | Tất toán | Hiện thực nhận 700.000 đồng và phí 300.000 đồng, khớp giao dịch của đơn. |
| 09b | Số tiền rút vượt số dư khả dụng | Gửi yêu cầu | Báo thiếu, số dư không đổi. Khi nhập mức hợp lệ và đủ thông tin, tạo một yêu cầu có trạng thái. |

## Cá nhân hóa và sau đặt xe

| Story và mục đích | Cho trước | Khi | Thì |
|---|---|---|---|
| US-10 · PB-13 · Tôi muốn giữ giao diện và avatar yêu thích | Đã chọn theme tối và avatar | Mở lại app cùng tài khoản | Giữ lựa chọn, nội dung vẫn đọc được ở cả hai theme. |
| US-11a · PB-11 · Tôi muốn hủy khi còn chờ | Đã thu cọc, đơn PENDING | Xác nhận hủy | Hiện phí 0 đồng, hoàn đủ một lần, chuyển đã hủy. |
| US-11b · PB-11 · Tôi muốn biết giá hủy trước khi quyết định | Đơn APPROVED | Mở hộp thoại và chọn giữ đơn | Hiện căn cứ, phí và số hoàn. Đóng hộp thoại không thay đổi lịch, đơn hoặc ví. |
| US-11c · PB-11 · Tôi muốn nhận đúng tiền hoàn | Đã chốt D1, cọc đã thu là D, phí được xác nhận là F | Xác nhận hủy sau duyệt | Hoàn D − F theo chính sách được duyệt, mở lịch và ghi giao dịch đúng một lần. Nếu trạng thái vừa đổi, yêu cầu xem lại. |
| US-12 · PB-10 · Tôi muốn theo dõi chuyến đến khi trả xe | Đã nhận xe | Mở chuyến rồi hoàn tất bàn giao trả | Đang thuê không còn nút tự hủy. Khi hoàn tất, xem lại hợp đồng và các khoản quyết toán. |
| US-12b · PB-15 · Tôi muốn đánh giá sau chuyến | Chuyến của tôi đã hoàn tất | Gửi đánh giá hợp lệ | Gắn với đúng chuyến, không tạo đánh giá trùng khi gửi lại. |
| US-13 · PB-14 · Tôi muốn lưu xe để so sánh sau | Đã đăng nhập | Lưu xe rồi bỏ lưu | Danh sách yêu thích thêm rồi bỏ đúng xe, không ảnh hưởng tài khoản khác. |

## Bằng chứng kiểm thử có thể tái sử dụng

Đối chiếu [test đăng nhập](../../test/presentation/bloc/login_bloc_test.dart), [bộ chọn ngày](../../test/presentation/widgets/car_detail_date_picker_sheet_test.dart), [ví](../../test/presentation/bloc/wallet_bloc_test.dart), [hồ sơ](../../test/data/repositories/verification_repository_test.dart) và [yêu thích](../../test/presentation/managers/favorite_manager_test.dart). Các test thành phần không thay thế kịch bản hai tài khoản và giao dịch thật trên môi trường thử nghiệm.

---

[Tầm nhìn](01_Product_Vision.md) · [Giá trị](02_Value_Proposition.md) · [PRD](03_PRD.md) · [Hành trình](04_User_Journey_Map.md) · [Backlog](05_Product_Backlog.md) · **6** · [Figma](07_UI_UX_Prototype.md) · [Kiến trúc](08_Solution_Architecture_Database_Design.md)
