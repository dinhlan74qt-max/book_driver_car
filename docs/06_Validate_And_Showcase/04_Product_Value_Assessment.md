# 04 · CarNow | Đánh giá giá trị sản phẩm

**Kết luận ngày 25/12/2026** — CarNow đã có các chức năng hỗ trợ tìm xe, xem lịch, ký và quản lý đơn. Hiện chưa thể kết luận khách tìm xe nhanh hơn hay chủ xe giảm tỷ lệ từ chối. [Hồ sơ UAT](../05_Verify_And_Release/03_UAT_Results.md) ghi 0 người tham gia và 0 lượt thực hiện.

## 1. Từ vấn đề đến kết quả cần đo

| Đối tượng | Đầu ra đã có | Lợi ích cần xác thực | Bằng chứng hiện có |
|---|---|---|---|
| Khách có lịch cố định | Bộ lọc, hội thoại, thẻ xe và bộ chọn ngày | Giảm chọn lại, tìm đúng xe nhanh hơn | Test xử lý gợi ý và lịch. Chưa đo thời gian người dùng |
| Khách chuẩn bị trả tiền | Dự toán, hợp đồng và ví | Hiểu tổng giá, tiền cần trả ngay và phí phát sinh | Có giao diện. D1 về phí hủy vẫn mở |
| Chủ xe | Danh sách yêu cầu, ký duyệt và hiển thị thực nhận | Giảm yêu cầu trùng và công đối soát | Có mã và test chiều giao dịch. Chưa đối chiếu sổ ví hai phía |
| Nền tảng | Luồng theo dõi yêu cầu | Tăng số phiên tìm dẫn tới đơn được duyệt | Chưa có tập phiên và đơn được liên kết |

## 2. Bảng đo theo mục tiêu ban đầu

Giữ nguyên định nghĩa của [M0–M6](../01_Discover_And_Validate/05_Business_Goal_Expected_Outcome.md). Cả bảy chỉ số đều chưa có số nền và kết quả sau thử nghiệm. Không điền 0% thay cho dữ liệu thiếu.

| KPI | Cách tính | Mục tiêu | Nguồn cần thu |
|---|---|---|---|
| M0 · Chuyển đổi | Phiên có đơn duyệt trong 24 giờ / phiên tìm hợp lệ | Tăng 5 điểm phần trăm | Mã phiên, mã đơn và thời điểm duyệt |
| M1 · Tốc độ | Trung vị thời gian từ đủ tiêu chí đến chọn đúng xe | Giảm 20% | Bấm giờ UAT-02 và UAT-08 |
| M2 · Hồ sơ | Phiên chưa gửi sau 24 giờ / phiên bắt đầu xác minh | Giảm 15% tương đối | Sự kiện bắt đầu và gửi hồ sơ |
| M3 · Hiểu giá | Người nêu đúng ba khoản / người làm bài đọc giá | Ít nhất 80% | Phiếu UAT-02 và UAT-06 |
| M4 · Bận lịch | Yêu cầu bị từ chối vì bận / yêu cầu có quyết định | Giảm 20% tương đối | Lý do từ chối do chủ xác nhận |
| M5 · Hồ sơ bổ sung | Đơn cần hỏi lại / đơn chủ đã xem xét | Giảm 10% tương đối | Ghi nhận của chủ tại UAT-05 và nhật ký đơn |
| M6 · Đối soát | Đơn khớp sổ ví ngay lượt đầu / đơn đến hạn đối soát | Ít nhất 90% | Mã đơn và giao dịch thử tại UAT-07 |

## 3. Phép thử có thể thực hiện trước khi có dữ liệu vận hành

1. Chuẩn bị hai bộ xe tương đương, mỗi bộ có một xe đúng, một xe bận và một xe vượt ngân sách. Dùng điều kiện 7 chỗ, TP.HCM, hai ngày cố định và tổng thuê tối đa 1,2 triệu đồng theo UAT-02.
2. Giao một lượt dùng bộ lọc và một lượt dùng AI. Đảo thứ tự giữa những người thử. Giữ cùng độ khó, đổi mã xe để tránh ghi nhớ. Tách ca không có xe phù hợp ra khỏi phép đo thời gian.
3. Ghi mã người thử, thứ tự, kênh, giờ bắt đầu, giờ chọn, số lần đổi xe, kết quả và trợ giúp. Hỏi riêng về tổng thuê, khoản trả ngay và điều kiện phát sinh. Người thử đúng cả ba mới được tính vào tử số M3.
4. Tính mức giảm M1 bằng (trung vị nền − trung vị mới) / trung vị nền. Báo cả số người không hoàn thành trong 10 phút. Nếu thời gian giảm nhưng tỷ lệ chọn sai tăng, giữ lại phương án hiện tại để điều tra.
5. Đối với M0, M2, M4–M6 cần dữ liệu vận hành có đủ thời gian quan sát. Đo nền hai tuần, thử hai tuần và đối chiếu hai tuần. Tách ngày lễ, ngày thường và phiên thiếu xe. Nếu mẫu số bằng 0 thì ghi chưa tính được.

## 4. Quyết định đề xuất

Ưu tiên kiểm chứng M1 và M3 với người dùng rồi mới mở rộng. Chỉ xem xét mở rộng khi M0, M1, M3 đạt ngưỡng, tỷ lệ hủy do chi phí không tăng quá 2 điểm phần trăm và không có hai đơn được duyệt trùng lịch. Nếu kho thật sự thiếu xe, thử gợi ý đổi ngày. Nếu kho còn xe mà người dùng bỏ sót, xem lại bộ lọc và cách hiển thị lịch. 99/99 test đạt là căn cứ về chất lượng phần mềm, không quy đổi thành mức hài lòng hay tăng trưởng.

---

[Sản phẩm](01_Final_Working_Product.md) · [Hồ sơ SDLC](02_Complete_SDLC_Artifact_Repository.md) · [Bộ kỹ năng AI](03_AI_Skills_Kit.md) · **4** · [Thuyết trình](05_Final_Presentation.md) · [Tổng kết](06_Team_Retrospective.md)
