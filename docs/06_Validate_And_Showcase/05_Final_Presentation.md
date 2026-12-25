# 05 · CarNow | Kịch bản bảo vệ đồ án

**[Mở PowerPoint 11 slide](../CarNow_Final_Presentation.pptx)** · Thời lượng đề xuất 8 phút, sau đó hỏi đáp. Mỗi slide có ghi chú nguồn. Sáu hình đầu lấy từ [Figma Book-driver](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=0-1). Xe và giá trong ảnh chỉ minh họa giao diện. Số liệu của tình huống thử được xác định riêng.

## 1. Kịch bản theo thời gian

| Thời gian | Slide | Lời trình bày gợi ý và thao tác |
|---|---|---|
| 0:00–0:25 | 1 · CarNow | “Một gia đình đã chốt ngày đi. Làm sao họ biết xe mình vừa chọn thực sự còn trống và đủ ngân sách? Đó là câu hỏi CarNow muốn giải quyết.” |
| 0:25–1:00 | 2 · Chuyến cuối tuần | “Trong bài thử, gia đình cần xe 7 chỗ ở TP.HCM cho hai ngày, chi tối đa 1,2 triệu đồng. Nếu chỉ biết xe bận sau khi liên hệ, họ phải tìm lại.” Nêu rõ đây là tình huống giả định. |
| 1:00–1:50 | 3 · Tìm xe | Mở [Figma 43](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=81-730) và [44](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=86-757) riêng. “Khách hỏi bằng tiếng Việt hoặc dùng bộ lọc. Gợi ý xe chưa giữ chỗ.” |
| 1:50–2:35 | 4 · Chọn lịch | “Ví dụ xe giá 500.000 đồng mỗi ngày thì tiền thuê cơ bản hai ngày là 1 triệu. Khách cần xem thêm điều kiện cọc và phụ phí.” Mở [lịch](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=21-802) và phân biệt xe bận với xe vượt giá. |
| 2:35–3:15 | 5 · Duyệt đơn | “Sau khi khách ký, chủ xe kiểm tra lịch và hợp đồng. Chỉ sau khi chủ duyệt, hai bên mới có thể đối chiếu trạng thái đã xác nhận.” Trình bày khung 21 → 22 → 33. |
| 3:15–3:50 | 6 · Ví | “Chủ xe đối chiếu số thực nhận với lịch sử ví. Tỷ lệ chia doanh thu và phí hủy là hai quy tắc khác nhau. Phí hủy sau duyệt vẫn cần chốt.” |
| 3:50–4:40 | 7 · Kiến trúc | Theo một mã đơn từ Flutter đến Spring Boot, JPA và MySQL. Mở [sơ đồ trình tự](../04_Develop_II/02_Integrated_Frontend_And_Backend.md) nếu có câu hỏi về đồng bộ. |
| 4:40–5:25 | 8 · AI trong phát triển | “Bốn skill hỗ trợ nghiên cứu, giao diện, QA và demo. Trợ lý tư vấn xe là một phần riêng trong ứng dụng.” Dùng ca cắt ảnh làm ví dụ kiểm chứng đầu ra AI. |
| 5:25–6:35 | 9 · Kiểm thử | Trình diễn bản Web theo mục 2 bên dưới. “99 ca tự động đều đạt, nhưng độ phủ dòng là 13,87%. Chưa chạy 12 ca tích hợp với hệ thống đầy đủ.” |
| 6:35–7:20 | 10 · Giá trị | “Mục tiêu là giảm 20% thời gian trung vị chọn đúng xe. Để đo, nhóm sẽ so sánh hai nhiệm vụ tương đương và ghi cả số người không hoàn thành.” |
| 7:20–8:00 | 11 · Bước tiếp theo | “Việc ưu tiên là thống nhất phí hủy, xác nhận HTTPS và kiểm tra một giao dịch hai tài khoản. Sau đó mới có cơ sở nghiệm thu với khách và chủ xe.” Mời câu hỏi. |

## 2. Demo trực tiếp trong 70 giây của slide 9

- **0–20 giây** — Mở [Web cục bộ](http://127.0.0.1:8765/) sau khi thực hiện [hướng dẫn triển khai](../05_Verify_And_Release/04_Deployed_MVP.md). Nếu phiên mới, bấm Bỏ qua. Nếu đã có cờ giới thiệu, trình duyệt có thể vào thẳng đăng nhập.
- **20–40 giây** — Chỉ biểu mẫu đăng nhập và đăng ký. Dừng tại đây khi chưa có tài khoản thử. Không gửi dữ liệu thật. Nếu localhost không hoạt động, dùng [prototype](../02_Define_And_Design/07_UI_UX_Prototype.md) và nói rõ đang xem thiết kế.
- **40–70 giây** — Mở [báo cáo thực thi](../05_Verify_And_Release/01_Test_Execution_Report.md) và [test chọn ngày](../../test/presentation/widgets/car_detail_date_picker_sheet_test.dart). Nêu rõ kiểm tra widget chưa xác nhận máy chủ khóa lịch.

## 3. Câu hỏi dự kiến

**Vì sao có 99 test đạt mà vẫn chưa phát hành?** Bộ test hiện tại có mô phỏng. Chưa có bằng chứng hai tài khoản thao tác trên cùng bản triển khai, giao dịch được lưu đúng và người dùng chấp nhận.

**Nếu AI gợi ý sai thì sao?** Khách có thể quay lại bộ lọc. Trước khi gửi, vẫn cần đối chiếu ID, lịch và giá tại chi tiết xe. Đo tỷ lệ chọn đúng bên cạnh thời gian.

**Dự án có gì để chứng minh giá trị?** Đã có thiết kế thử nghiệm và chỉ số, chưa có dữ liệu trực tiếp chứng minh thời gian giảm. Có thể mở [bảng đánh giá](04_Product_Value_Assessment.md) để giải thích cách tính.

**Có thể xem sản phẩm từ máy khác không?** Địa chỉ loopback chỉ dùng được trên máy chạy dịch vụ. Chưa có URL phát hành chung. Bản PowerPoint đã nhúng hình nên phần trình bày chính vẫn dùng được khi ngoại tuyến.

---

[Sản phẩm](01_Final_Working_Product.md) · [Hồ sơ SDLC](02_Complete_SDLC_Artifact_Repository.md) · [Bộ kỹ năng AI](03_AI_Skills_Kit.md) · [Giá trị](04_Product_Value_Assessment.md) · **5** · [Tổng kết](06_Team_Retrospective.md)
