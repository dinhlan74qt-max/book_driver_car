# 02 · CarNow | Phát biểu vấn đề

## Vấn đề trọng tâm

Khi đã chốt ngày đi, số người và ngân sách, khách thuê ô tô tự lái ở TP.HCM cần biết xe nào còn trống suốt chuyến và tổng chi phí có phù hợp hay không. Nếu chỉ phát hiện xe bận hoặc giá vượt mức sau khi mở chi tiết hay liên hệ chủ xe, khách phải tìm lại và có thể bỏ cuộc. Chủ xe cũng mất thời gian xử lý yêu cầu khó đáp ứng.

**Câu hỏi thiết kế** — Làm thế nào để khách nhận ra một lựa chọn khả thi trước khi gửi yêu cầu, kể cả khi không còn xe phù hợp?

## Phân tích 5 Whys cho OP-01

Đây là chuỗi giả thuyết. Cột cuối nêu cách kiểm tra từng mắt xích để tránh kết luận nguyên nhân từ giao diện.

| Bước | Câu hỏi | Giả thuyết | Cách kiểm tra |
|---|---|---|---|
| 1 | Vì sao khách bỏ dở? | Phải chọn lại nhiều lần. | Yêu cầu kể lại lần tìm gần nhất, kể cả lần thành công. |
| 2 | Vì sao phải chọn lại? | Xe vừa chọn bận một phần thời gian. | Ghi lý do loại từng xe, tách giá và lịch. |
| 3 | Vì sao phát hiện muộn? | Khách chỉ kiểm tra lịch sau khi đã so sánh xe. | Quan sát màn hình đầu tiên khách thấy tình trạng lịch. |
| 4 | Vì sao thông tin ở các bước có thể khác nhau? | Ngày giờ chưa được chuyển đầy đủ giữa tìm kiếm, chat và chọn ngày, hoặc có người vừa đặt. | Dùng cùng bộ xe và khoảng giờ, lặp lại qua hai đường vào. |
| 5 | Vì sao có thể vẫn trùng khi lịch trong app đúng? | Đơn điện thoại chưa được chủ xe cập nhật. | Đối chiếu trình tự nhận đơn và cập nhật lịch bằng ví dụ đã ẩn danh. |

## Phân biệt nguyên nhân để chọn cách xử lý

| Quan sát khi thử | Cách diễn giải | Hướng xử lý đề xuất |
|---|---|---|
| Kho xe thực tế không có xe phù hợp | Thiếu nguồn cung, nhất là dịp lễ | Báo hết xe và đề nghị đổi ngày nếu khách linh hoạt. |
| Kho có xe phù hợp nhưng khách chỉ thấy xe bận | Có thể do cách lọc hoặc trình bày | Kiểm tra ngày giờ và thứ tự kết quả trước khi sửa trợ lý AI. |
| Xe trống nhưng khách bỏ sau khi xem tổng tiền | Có thể do giá cao hoặc phí bất ngờ | Hỏi khách dự toán ban đầu và khoản nào làm họ đổi ý. |
| Xe phù hợp, giá đúng nhưng khách dừng ở xác minh | OP-02 có thể quan trọng hơn | Kiểm tra cách giải thích giấy tờ và thời điểm yêu cầu. |

**Giới hạn** — [S1 và S2](04_Problem_Validation.md) phản ánh cao điểm. Chưa thể quy kết thiếu xe cho giao diện CarNow. Nếu khách tìm đúng xe nhanh nhưng đơn vẫn bị từ chối, chuyển trọng tâm sang quy trình duyệt của chủ xe.

[Chân dung người dùng](03_Target_User_Persona.md)
