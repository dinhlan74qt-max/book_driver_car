# 05 · CarNow | Mục tiêu kinh doanh và kết quả kỳ vọng

**Mục tiêu chính** — Tăng số phiên tìm kiếm tạo được yêu cầu phù hợp mà chủ xe xác nhận, đồng thời hạn chế việc khách phải chọn lại hoặc hủy vì hiểu sai chi phí.

Mọi con số dưới đây là mục tiêu thí điểm đề xuất. Chưa có dữ liệu nền. Tính từ ngày bắt đầu thử nghiệm, dùng tuần 1–2 làm mốc, tuần 3–4 thử thay đổi và tuần 5–6 đối chiếu cùng nhóm ngày, khu vực và điều kiện nguồn cung.

| Mã | Kết quả cần đạt vào cuối tuần 6 | Công thức và phạm vi | Phụ trách đề xuất |
|---|---|---|---|
| M0 · Toàn luồng | Tăng 5 điểm phần trăm tỷ lệ phiên có đơn được duyệt | Phiên có ít nhất một đơn được duyệt trong 24 giờ / phiên tìm có địa điểm, ngày nhận và trả hợp lệ | PO |
| M1 · OP-01 | Giảm 20% thời gian trung vị chọn đúng xe | Từ lúc nhập đủ điều kiện đến lần chọn đầu tiên đáp ứng lịch, giá, số chỗ và địa điểm trong bài thử có xe đúng | UX |
| M2 · OP-02 | Giảm 15% tỷ lệ bỏ bước hồ sơ | Phiên bắt đầu xác minh nhưng chưa gửi sau 24 giờ / phiên bắt đầu xác minh | Nhóm hồ sơ |
| M3 · OP-03 | Ít nhất 80% người thử giải thích đúng chi phí | Người nêu đúng tổng thuê, khoản trả ngay và điều kiện phát sinh / người được giao bài đọc giá | UX |
| M4 · OP-04 | Giảm 20% tỷ lệ từ chối do bận lịch | Yêu cầu bị từ chối với lý do bận / tổng yêu cầu đã có quyết định | Vận hành |
| M5 · OP-05 | Giảm 10% tỷ lệ phải hỏi lại hồ sơ | Đơn cần bổ sung thông tin trước duyệt / đơn được chủ xe xem xét | Chủ xe thử nghiệm |
| M6 · OP-06 | Ít nhất 90% đơn đối soát được lần đầu | Đơn khớp số tiền dự kiến và giao dịch ví ngay lần kiểm tra đầu / đơn đã đến hạn đối soát | Vận hành |

## Cách đo để tránh kết luận sai

- M0 là chỉ số chính. Một phiên kết thúc sau 30 phút không hoạt động. Gắn đơn với phiên phát sinh yêu cầu, loại phiên kiểm thử nội bộ, chờ đủ 24 giờ trước khi chốt số liệu. Tách riêng phiên không có xe đáp ứng để đánh giá ảnh hưởng nguồn cung.
- Ví dụ cách tính, nếu M0 từ 20% lên 25% thì tăng 5 **điểm phần trăm**. Nếu M1 từ 10 xuống 8 phút thì giảm 20%. Đây là ví dụ số học.
- Với M1, báo thêm số người không chọn được trong 10 phút trên tổng người thử. Không kết luận nhanh hơn nếu tỷ lệ thất bại tăng. Nếu mẫu số bằng 0, ghi chưa đo được. Nếu tỷ lệ nền bằng 0, theo dõi số ca thay vì tính giảm tương đối.
- Theo dõi hủy vì chi phí trên số đơn đã duyệt trong 48 giờ và số ca hai đơn cùng được duyệt cho một xe trùng giờ. Dừng mở rộng khi xuất hiện ca duyệt trùng hoặc tỷ lệ hủy vì chi phí tăng trên 2 điểm phần trăm so với nền.

## Bài thử trước khi triển khai

Dùng dữ liệu thử nghiệm cố định. Giao nhiệm vụ tìm xe 7 chỗ tại TP.HCM từ 8 giờ thứ Bảy đến 18 giờ Chủ nhật, tổng thuê tối đa 2,5 triệu đồng. Chuẩn bị xe đúng, xe bận một phần và xe vượt ngân sách. Đảo thứ tự giữa tìm thông thường và trợ lý AI, đổi bộ xe tương đương ở lượt sau. Thử thêm một lượt không có xe đúng để xem người tham gia có nhận ra hay không.

Ghi thời gian, lựa chọn, lý do loại xe và cách hiểu giá. Không cần thanh toán thật. Trước khi đo M0–M6, kiểm tra có thể ghi mã phiên ẩn danh, thời điểm, kênh vào, mã đơn, trạng thái và lý do từ chối. Không đưa ảnh giấy tờ hoặc số tài khoản vào dữ liệu nghiên cứu. Nếu chỉ có bài thử, báo cáo M1 và M3 riêng, để trống chỉ số vận hành chưa đo.

[Canvas](06_Product_Opportunity_Canvas.md)
