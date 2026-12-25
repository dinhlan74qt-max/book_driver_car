# 05 · CarNow | Product Backlog và phạm vi MVP

**Mục tiêu MVP** — Một chủ xe đăng được xe, khách đủ điều kiện tìm và gửi yêu cầu, hai bên xác nhận hợp đồng, theo dõi tới khi hoàn tất hoặc hủy và kiểm tra được giao dịch. Giữ AI trong MVP theo FR-03 của PRD gốc. Phải có đường tìm thủ công nếu AI không hoạt động.

Thứ tự dưới đây phục vụ tích hợp và nghiệm thu đề xuất, không tái dựng lịch sử Sprint. Mỗi dòng là một phần chức năng có thể kiểm tra độc lập. Mã số ở cột phụ thuộc là PB tương ứng. M là bắt buộc, S là nên có, C là cân nhắc sau thí điểm.

| PB | Epic / kết quả cần bàn giao | FR / US | Mức | Đợt | Phụ thuộc | Bằng chứng và việc còn lại |
|---|---|---|---|---|---|---|
| 01 | Tài khoản · OTP và phiên | 01 / 01 | M | A | — | Có màn hình và test đăng nhập, thử OTP hết hạn |
| 02 | Tin cậy · Hồ sơ sáu bước | 04 / 04 | M | A | 01 | Có luồng xác minh, kiểm tra nộp lại |
| 03 | Nguồn cung · Đăng xe | 05 / 07 | M | A | 01 | Có form, thử thiếu giấy tờ và biển số trùng |
| 04 | Khám phá · Lọc và chi tiết | 02 / 02 | M | A | 03 | Có kết quả tìm kiếm, đối chiếu kho mẫu |
| 05 | Khám phá · Hỏi AI và mở xe | 03 / 03 | M | B | 04 | Có BLoC và thẻ xe, thử trả lời rỗng |
| 06 | Thanh toán · Nạp và xem ví | 08 / 06 | M | B | 01 | Có QR, chờ kiểm tra đối soát giao dịch |
| 07 | Đặt xe · Lịch và dự toán | 06 / 05 | M | B | 02, 04 | Có bộ chọn ngày, cần chốt biên thời gian D4 |
| 08 | Đặt xe · Khách ký và gửi | 06 / 05 | M | B | 06, 07 | Có luồng hợp đồng, thử thiếu số dư và gửi lại |
| 09 | Vận hành · Chủ ký hoặc từ chối | 06 / 08 | M | C | 08 | Có màn hình duyệt, thử hai đơn trùng đồng thời |
| 10 | Chuyến · Theo dõi và hoàn tất | 07 / 12 | M | C | 09 | Có danh sách chuyến, cần kiểm tra bàn giao và tất toán |
| 11 | Chuyến · Hủy và hoàn | 07 / 11 | M | C | 08, 09 | **Chặn nghiệm thu phí sau duyệt bởi D1** |
| 12 | Doanh thu · Lịch sử và rút | 08 / 09 | M | C | 06, 10 | Có màn hình ví, cần khớp tiền theo đơn |
| 13 | Cá nhân hóa · Theme và avatar | 09 / 10 | S | D | 01 | Đã có trong app, thử mở lại và đổi tài khoản |
| 14 | Khám phá · Yêu thích | 02 / 13 | S | D | 01, 04 | Có FavoriteManager, kiểm tra lưu và bỏ lưu |
| 15 | Phản hồi · Đánh giá sau chuyến | 07 / 12b | C | D | 10 | Có khung 40, cần xác nhận API ghi đánh giá |

## Điều kiện kết thúc từng đợt

- **A · Nền tảng** — Hai tài khoản thử tách biệt, một xe đủ dữ liệu có thể tìm thấy, hồ sơ bị từ chối có đường sửa.
- **B · Tạo yêu cầu** — Cả tìm thường và AI mở đúng chi tiết. Kiểm tra xe bận, ví thiếu và gửi thành công đúng một đơn chờ.
- **C · Kết thúc vòng thuê** — Chạy ba kịch bản duyệt đến hoàn tất, từ chối và hủy. Đối soát hợp đồng, lịch, trạng thái và số dư hai phía. Chỉ công nhận MVP sau khi D1 và các điều kiện chặn tích hợp được giải quyết.
- **D · Sau phạm vi tối thiểu** — Nghiệm thu riêng trải nghiệm bổ sung. Việc có sẵn giao diện không làm thay đổi thứ tự ưu tiên.

**Điều kiện đóng từng PB** — Chạy tiêu chí ở mục 06, ghi phiên bản, thiết bị, dữ liệu thử, kết quả mong đợi và thực tế. Đính kèm ảnh hoặc log đã ẩn danh. Chỉ gắn Done khi cả đường thành công và ngoại lệ bắt buộc đều đạt. Không đưa IoT, bản đồ, OCR tự động hay bảo hiểm theo ngày vào đợt A–C.

---

[Tầm nhìn](01_Product_Vision.md) · [Giá trị](02_Value_Proposition.md) · [PRD](03_PRD.md) · [Hành trình](04_User_Journey_Map.md) · **5** · [Nghiệm thu](06_User_Stories_Acceptance_Criteria.md) · [Figma](07_UI_UX_Prototype.md) · [Kiến trúc](08_Solution_Architecture_Database_Design.md)
