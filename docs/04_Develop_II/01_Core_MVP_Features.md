# 01 · CarNow | Phạm vi và nghiệm thu MVP

**Develop II · 25/12/2026**  
Phiên bản tối thiểu cần cho phép chủ xe đăng xe, khách tìm đúng xe và ký yêu cầu, chủ xe duyệt, hai bên theo dõi chuyến đến khi đóng đơn và đối soát. Cả 12 mục bắt buộc đều có dấu vết triển khai. Chưa đủ bằng chứng để nghiệm thu trọn vòng thuê trên hệ thống thật.

**Cách đọc** — PB và US giữ mã của [Product Backlog](../02_Define_And_Design/05_Product_Backlog.md) và [tiêu chí chấp nhận](../02_Define_And_Design/06_User_Stories_Acceptance_Criteria.md). TC là test tự động đã ghi nhận ở [mục 04](04_Unit_And_Integration_Test_Results.md). IT là ca xác minh với dịch vụ ở [mục 03](03_Test_Cases_And_Test_Data.md). Một test liên quan có thể chỉ kiểm tra một thành phần của PB.

## 1. Ma trận nghiệm thu

| PB · US | Năng lực và bằng chứng Flutter | Đã kiểm tra ở cấp thành phần | Điều kiện còn phải chứng minh |
|---|---|---|---|
| 01 · 01 | [Tài khoản](../../lib/features/auth) | TC-001–009, 019–020, 046–049, 051–052, 059–061 kiểm tra dữ liệu, phiên và đăng nhập | IT-01 · OTP hợp lệ cho vào app, mã hết hạn không kích hoạt |
| 02 · 04 | [Hồ sơ sáu bước](../../lib/features/profile/presentation/view/identity_verification) | TC-050 phân biệt hiển thị hồ sơ lưu tạm và quyền đăng ký xe | IT-03 · Hồ sơ chưa duyệt bị chặn, sau duyệt được tiếp tục |
| 03 · 07 | [Đăng xe](../../lib/features/profile/presentation/view/vehicle_management/vehicle_registration_screen.dart) | TC-010–014 xử lý ảnh, TC-096–098 giao diện | IT-04 · Đúng chủ xe, xuất hiện sau khi đủ điều kiện |
| 04 · 02 | [Khám phá](../../lib/features/home) | TC-036–039, 055–058, 089 về dữ liệu xe, trạng thái và thông số | IT-02 · Xe trả về thỏa các tiêu chí trên kho thử |
| 05 · 03 | [Trợ lý](../../lib/features/ai_assistant) | TC-053–054 xử lý ID lặp, gửi lại và đặt lại chat | IT-11 · Thẻ mở đúng xe, có đường tìm thủ công khi AI lỗi |
| 06 · 06 | [Ví và VietQR](../../lib/features/wallet) | TC-027–028, 040–045, 062–070 về header, QR và giao dịch | IT-10 · Chỉ cộng một lần khi có xác nhận thanh toán |
| 07 · 05 | [Chọn lịch](../../lib/features/home/presentation/view/car_detail/widgets/car_detail_date_picker_sheet.dart) | TC-087–088 về khoảng ngày và tổng tiền ở hai theme | IT-07 · Kiểm tra cả giao một phần lẫn hai yêu cầu đồng thời |
| 08 · 05 | [Hợp đồng](../../lib/features/home/presentation/view/booking_contract_flow.dart) | TC-033–035 kiểm tra model, chưa chứng minh PDF đến server | IT-05 · Một lần gửi sinh đúng một đơn chờ, ví thiếu bị chặn |
| 09 · 08 | [Duyệt đơn](../../lib/features/profile/presentation/view/owner_booking) | Có mã giao diện và API, chưa có ca tự động xác minh hai phía cùng lúc | IT-06 · Cả duyệt và từ chối đều đồng bộ đúng khách và chủ |
| 10 · 12 | [Chuyến thuê](../../lib/features/rental) | TC-024–025 đọc hai dạng phản hồi lịch sử | IT-09 · Nhận xe, đang thuê, trả xe và tất toán đúng trình tự |
| 11 · 11 | [Hủy đơn](../../lib/features/rental/presentation/view/rental_screen.dart) | TC-026 kiểm tra gửi lại khi nhận HTTP 415 | IT-08 · Hoàn đủ khi chờ. Phí sau duyệt còn vướng D1 |
| 12 · 09 | [Doanh thu](../../lib/features/profile/presentation/view/owner_booking/owner_booking_detail_screen.dart) | TC-062–070 có kiểm tra chiều tiền vào và ra | IT-09 · Tiền thực nhận khớp đơn và sổ ví, yêu cầu rút hợp lệ |

## 2. Quyết định phạm vi

- **Đợt A, PB-01–04** — Chuẩn bị hai vai trò, hồ sơ và nguồn xe. Đủ điều kiện chuyển bước khi khách tìm được chính xe do chủ thử nghiệm đăng.
- **Đợt B, PB-05–08** — Giữ AI trong MVP. Nghiệm thu bằng cùng mã xe và mã đơn từ tìm kiếm đến màn chờ. Chat không được hứa giữ chỗ thay cho xác nhận của chủ.
- **Đợt C, PB-09–12** — Dùng các đơn riêng cho nhánh hoàn thành, từ chối và hủy. Đối chiếu từng đơn với lịch và ví. Không lấy tỷ lệ thu phí nền tảng làm phí hủy.
- **Bổ sung** — PB-13 giao diện và PB-14 yêu thích đã có TC-021–023 và TC-071–079. IT-12 kiểm tra lưu xuyên phiên. PB-15 đánh giá sau chuyến nằm ngoài phạm vi tối thiểu.

## 3. Điều kiện đóng một mục

Một PB được nghiệm thu khi thỏa từng điều kiện sau, kể cả khi thẻ công việc đã ở Done.

- [ ] Có mã Flutter và API phù hợp, ghi rõ phiên bản hai bên.
- [ ] Đã kiểm tra đường thành công và ngoại lệ của US tương ứng.
- [ ] Màn hình phản ánh đúng trạng thái tải, rỗng, lỗi và sau khi tải lại.
- [ ] Có kết quả IT, dữ liệu trước và sau, mã đơn thử hoặc minh chứng tương đương đã ẩn danh.
- [ ] Đã xử lý sai lệch ảnh hưởng đến kết quả, liên kết với thẻ và PR.

**Quyết định hiện tại** — Tiếp tục nghiệm thu trên môi trường thử. Ưu tiên IT-05 đến IT-10 trước khi công nhận hoàn thành MVP. Theo dõi D1 và các điểm giao tiếp còn mở tại [mục 05](05_Updated_Technical_Documentation.md).

---

**1** · [Tích hợp](02_Integrated_Frontend_And_Backend.md) · [Ca và dữ liệu](03_Test_Cases_And_Test_Data.md) · [Kết quả](04_Unit_And_Integration_Test_Results.md) · [Cập nhật kỹ thuật](05_Updated_Technical_Documentation.md)
