# 06 · CarNow | Tổng kết và cải tiến quy trình nhóm

**Tổng hợp từ hồ sơ dự án ngày 25/12/2026** · Đây là bản đánh giá dựa trên Git, QA và tài liệu năm giai đoạn. Chưa có biên bản họp hoặc biểu quyết của nhóm. Vai trò và thời hạn dưới đây là đề xuất cho vòng tiếp theo.

## 1. Điều đã làm tốt

| Thực hành | Bằng chứng | Điều nên giữ |
|---|---|---|
| Tách mã theo chức năng và hai kho | [Cấu trúc dự án](../03_Develop_I/02_Repository_And_Project_Structure.md) lần theo một yêu cầu từ bộ chọn ngày đến BookingEntity | Gắn mã PB, US và API vào mỗi thay đổi có liên quan |
| Chạy hồi quy sau sửa | [QA sau sửa](../../qa_reports/after_fix/audit.md) ghi 76/76, [đợt cắt ảnh](../../qa_reports/13_cropper_qa.md) ghi 99/99 | Giữ log từng đợt, thêm ca tái hiện trước khi đóng lỗi |
| Đối chiếu thiết kế và mã | [Figma](../02_Define_And_Design/07_UI_UX_Prototype.md) và [PRD](../02_Define_And_Design/03_PRD.md) phát hiện khác biệt phí hủy | Kiểm tra cả nội dung hiển thị, phép tính và dữ liệu ghi nhận |
| Quản lý thay đổi | [Hồ sơ PR](../03_Develop_I/05_Pull_Requests_And_Code_Review_Records.md) có liên kết thẻ, PR và review AI | Phân biệt thẻ Done, PR đã merge, kết quả kiểm thử và người phê duyệt |

## 2. Điểm vướng và bài học

**Phí hủy chưa thống nhất.** PRD cũ đề cập 30% tiền cọc trong khi giao diện ghi 10%. Hai con số không thể tự quyết định quy tắc vận hành. Cần một ví dụ bằng tiền do PO và backend xác nhận, rồi đối chiếu UI và sổ ví theo cùng một mã đơn.

**Có nhiều kiểm thử thành phần nhưng thiếu giao dịch trọn vòng.** Độ phủ dòng toàn bộ bản ghi LCOV là 13,87%. Chưa có kết quả IT-05 đến IT-10 với hai vai trò. Một ca tạo đơn, duyệt và tải lại từ database cần được ưu tiên trước khi thêm tính năng phụ.

**Phản hồi người dùng đến muộn.** Đã chuẩn bị câu hỏi và UAT nhưng chưa có người tham gia. Chưa biết liệu người dùng hiểu trạng thái chờ duyệt và khoản trả ngay hay không. Có thể quan sát hai câu hỏi này trên prototype trước khi hệ thống thanh toán sẵn sàng, ghi riêng kết quả thử thiết kế.

**Hồ sơ và bản dựng chưa cùng mốc.** Hai bản Web cùng nhãn 1.0.0+1 có nội dung khác nhau. Gắn SHA, mã build và đường dẫn báo cáo vào từng lần giao. Kiểm tra bộ tài liệu từ bản clone sạch trước khi gửi.

## 3. Hành động cho chu kỳ tiếp theo

| Ưu tiên | Việc cần làm | Phụ trách dự kiến | Hạn tính từ đầu chu kỳ | Dấu hiệu hoàn thành |
|---|---|---|---|---|
| P0 | Xác nhận HTTPS và môi trường thử riêng | Backend, vận hành | Ngày 2 | Đủ căn cứ kiểm tra lại BUG-01, có tài khoản và ví thử |
| P0 | Chốt D1 và biên thời gian D4 | PO, backend, Flutter | Ngày 3 | Có bảng ví dụ phí, giờ giao nhận và tiêu chí được xác nhận |
| P1 | Chạy vòng đặt, duyệt, hủy và đối soát | QA, hai nhóm phát triển | Ngày 5 | IT-05–10 có mã đơn, kết quả và bằng chứng hai phía, ghi cả lỗi |
| P1 | Mời khách và chủ xe thử | PO, UX | Ngày 7 | Có phản hồi ẩn danh theo vai trò, ghi số lượt và điểm cần sửa |
| P1 | Ghi nhận review và liên kết PR | Người phát triển, người rà soát | Mỗi PR | Có nhận xét, cách xử lý và kết quả chạy lại |
| P2 | Chuẩn hóa gói bàn giao | Người quản lý phiên bản | Trước buổi demo | Kiểm tra 36 tài liệu, quyền truy cập, slide, SHA và đường dẫn chạy |

## 4. Cách tổ chức buổi tổng kết 20 phút

1. **5 phút** — Mỗi người nêu một việc nên duy trì và một cản trở, kèm ví dụ từ PR, báo cáo hoặc lần chạy.
2. **5 phút** — Chọn vấn đề có tác động lớn nhất đến khách và chủ xe. Phân biệt điều đã quan sát với nguyên nhân giả định.
3. **7 phút** — Chọn hai thay đổi có thể hoàn thành trong chu kỳ, thống nhất người nhận, hạn và cách đo.
4. **3 phút** — Đọc lại quyết định và ghi lịch kiểm tra tiến độ.

Khi họp, bổ sung ngày, thành viên, nhận xét đã được đồng ý, quyết định, người nhận việc và liên kết issue. Ở buổi sau, mở lại từng issue và đối chiếu tiêu chí hoàn thành trước khi kết luận cải tiến có hiệu quả.

---

[Sản phẩm](01_Final_Working_Product.md) · [Hồ sơ SDLC](02_Complete_SDLC_Artifact_Repository.md) · [Bộ kỹ năng AI](03_AI_Skills_Kit.md) · [Giá trị](04_Product_Value_Assessment.md) · [Thuyết trình](05_Final_Presentation.md) · **6**
