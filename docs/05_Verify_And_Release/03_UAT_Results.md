# 03 · CarNow | Kết quả nghiệm thu người dùng

**25/12/2026 · Chưa tổ chức UAT · Chưa có quyết định chấp nhận của người dùng.** Chủ dự án xác nhận chưa có phản hồi hoặc biên bản. Hồ sơ này ghi trạng thái ban đầu và quy trình nghiệm thu có thể áp dụng cho bản dùng thử.

| Chỉ số | Kết quả đến ngày lập hồ sơ |
|---|---|
| Người tham gia đã ghi nhận | 0 khách thuê, 0 chủ xe |
| Kịch bản chuẩn bị | 8 |
| Lượt thực hiện | 0 |
| Đạt / không đạt / bị chặn khi chạy | 0 / 0 / 0 |
| Tỷ lệ hoàn thành, thời gian, hài lòng | Chưa đo, không tính tỷ lệ khi mẫu bằng 0 |
| Phản hồi, chữ ký hoặc xác nhận | Chưa có |

[99 test Flutter](01_Test_Execution_Report.md) kiểm tra hành vi phần mềm. UAT cần người đóng vai khách và chủ xe thực hiện nhiệm vụ, giải thích điều họ hiểu và quyết định có chấp nhận kết quả hay không.

## 1. Chuẩn bị buổi thử

- Mời người từng tìm thuê và người từng xử lý đơn cho thuê. Đề xuất vòng đầu có ba khách và hai chủ xe, không phải yêu cầu số lượng của giảng viên.
- Chuẩn bị [dữ liệu TD-01 đến TD-11](../04_Develop_II/03_Test_Cases_And_Test_Data.md) trên môi trường thử. Dùng hai tài khoản riêng, hồ sơ giả, hợp đồng mẫu, số dư và QR mô phỏng. Nếu chưa có môi trường phù hợp, chỉ đánh giá thao tác giao diện.
- Ghi mã người tham gia, vai trò, ngày, thiết bị, mã bản dựng và môi trường. Xin phép trước khi ghi chú hoặc ghi hình. Không ghi OTP, tài khoản ngân hàng, ảnh định danh hoặc chữ ký thật.
- Đọc cột nhiệm vụ, không đọc trước tiêu chí đạt. Quan sát người dùng tự thao tác. Ghi thời gian và lần cần hỗ trợ. Nếu chỉ dùng Figma, ghi rõ đây là đánh giá prototype.

## 2. Phiếu nghiệm thu

| Mã | Nhiệm vụ giao cho người dùng | Tiêu chí quan sát | Hiện trạng |
|---|---|---|---|
| UAT-01 · Khách | Đăng nhập và tìm hiểu vì sao tài khoản mới chưa thể đặt xe. | Chỉ đúng trạng thái hồ sơ và cách bắt đầu xác minh. | Chưa chạy |
| UAT-02 · Khách | Tìm xe 7 chỗ tại TP.HCM cho hai ngày với tổng thuê tối đa 1,2 triệu đồng. | Chọn đúng xe, kiểm tra lịch, giải thích tổng tiền và khoản trả ngay. | Chưa chạy |
| UAT-03 · Khách | Thử một giờ xe đã bận, sau đó tìm giờ khác và gửi đơn mẫu. | Nhận ra lịch trùng, ký đúng hợp đồng mẫu và phân biệt chờ duyệt với đã xác nhận. | Chưa chạy |
| UAT-04 · Chủ | Thêm xe bằng hồ sơ mẫu và xác định xe đã sẵn sàng cho thuê chưa. | Nhận ra trường thiếu, tìm lại xe và đọc đúng trạng thái duyệt. | Chưa chạy |
| UAT-05 · Chủ và khách | Kiểm tra cùng một yêu cầu. Chủ duyệt, khách xem kết quả. | Hai bên đối chiếu cùng mã xe, đơn, giờ và trạng thái. | Chưa chạy |
| UAT-06 · Khách | Hủy một đơn khác còn chờ và kiểm tra tiền trong ví thử. | Nêu được hệ quả trước khi xác nhận, tìm đúng khoản hoàn đã thu. | Chưa chạy |
| UAT-07 · Chủ | Đối chiếu tiền của chuyến mẫu đã hoàn tất. | Giải thích được giá đơn, phí, thực nhận và giao dịch liên quan. | Chưa chạy |
| UAT-08 · Khách | Hỏi trợ lý bằng tiếng Việt rồi kiểm tra xe gợi ý. | Mở đúng xe, xác minh ngày và giá, biết cách tìm thủ công nếu không có thẻ. | Chưa chạy |

## 3. Mẫu ghi cho từng lượt

| Trường | Nội dung người điều phối ghi |
|---|---|
| Phiên thử | Mã người tham gia, vai trò, UAT-ID, thời điểm, thiết bị, build |
| Quá trình | Giờ bắt đầu và kết thúc, đường đi, chỗ dừng, trợ giúp đã cung cấp |
| Kết quả | Đạt / Không đạt / Bị chặn, kèm hành vi quan sát được và mã đơn thử |
| Phản hồi | Điều dễ nhất, điều gây nhầm, thay đổi mong muốn, điểm dễ sử dụng từ 1 đến 5 |
| Xử lý | Mã lỗi hoặc đề xuất, ưu tiên, người nhận, bản sửa, kết quả thử lại |
| Xác nhận | Người tham gia đồng ý với nội dung ghi nhận hay cần sửa, ngày xác nhận |

**Chấm kết quả** — Đạt khi người dùng hoàn thành và hiểu đúng kết quả theo tiêu chí. Ghi riêng nếu cần trợ giúp. Không đạt khi đã có đủ điều kiện nhưng hành vi sai kỳ vọng. Bị chặn khi chưa thể kết luận vì dữ liệu hoặc môi trường. Tỷ lệ đạt = số lượt đạt / (đạt + không đạt), công bố riêng số lượt bị chặn và chưa chạy.

## 4. Quyết định của vòng UAT

Người phụ trách sản phẩm đối chiếu phản hồi với [nhật ký lỗi](02_Defect_Log.md). Thử lại sau khi sửa với kịch bản tương ứng. Chỉ đề nghị chấp nhận khi có đại diện cả hai vai trò xác nhận, các luồng bắt buộc đã hoàn tất và không còn vấn đề làm sai đơn, sai tiền hoặc mất dữ liệu. Chưa có người ký duyệt tại thời điểm lập hồ sơ.

---

[Kiểm thử](01_Test_Execution_Report.md) · [Nhật ký lỗi](02_Defect_Log.md) · **3** · [Triển khai](04_Deployed_MVP.md) · [Ghi chú phiên bản](05_Release_Notes.md) · [Hướng dẫn](06_Product_Usage_Guide.md)
