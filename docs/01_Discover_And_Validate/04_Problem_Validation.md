# 04 · CarNow | Bằng chứng kiểm chứng vấn đề

**Ngày tổng hợp 25/12/2026 · 4 nguồn công khai · 0 phiếu trực tiếp · 0 cuộc phỏng vấn của nhóm**

Đã ghi nhận trường hợp khách khó tìm xe dịp lễ ở TP.HCM. Chưa đủ căn cứ để nói nguyên nhân chính là lịch cập nhật chậm, để ước lượng tỷ lệ khách gặp khó khăn ngày thường hay để kết luận CarNow đã cải thiện kết quả.

## 1. Khảo sát nguồn công khai

Chọn hai bài phản ánh tình huống thuê xe tự lái tại Việt Nam năm 2026 và hai trang quy trình của cùng một nền tảng. Đơn vị quan sát là tài liệu. Hai trang Mioto cùng một nhà cung cấp, không tính như hai mẫu người dùng độc lập.

| Nguồn | Ghi nhận | Phạm vi kết luận |
|---|---|---|
| [S1 · Thanh Niên, 26/08/2026](https://thanhnien.vn/dip-nghi-le-29-chat-vat-thue-o-to-tu-lai-gia-cao-van-kho-tim-xe-185260826095926395.htm) | Trước lễ 2/9 tại TP.HCM, có khách phải hỏi nhiều nơi dù chấp nhận giá cao. Một khách so sánh mức 600.000 đồng/ngày trước đó với báo giá từ 900.000 đến 1.100.000 đồng/ngày. | Có tình huống khó tìm xe vào cao điểm. Không xác định tỷ lệ trùng lịch hay giá trung bình. |
| [S2 · Dân trí, Tết 2026](https://dantri.com.vn/o-to-xe-may/khao-gia-thue-o-to-tu-lai-tet-2026-tung-phan-khuc-re-nhat-10-trieu-dong-20260211085103571.htm) | Gói thuê 10 ngày có mức tham khảo khác nhau theo mẫu xe. VF 3 khoảng 10 triệu, VF 5 khoảng 13 triệu, Sonet 2024 có báo giá 18 triệu đồng. | Cần so sánh cùng kỳ hạn. Không dùng làm bảng giá CarNow hoặc bằng chứng thu phí sai. |
| [S3 · Mioto, hướng dẫn đặt xe](https://www.mioto.vn/howitwork) | Khách xem giấy tờ, phụ phí, điều kiện riêng và kiểm tra thời gian trước khi gửi yêu cầu. | Có nhiều điều kiện cần xem. Chưa biết khách hiểu hay bỏ sót điều nào. |
| [S4 · Mioto, câu hỏi khi thuê xe](https://www.mioto.vn/faq/A.%20Xem%20v%C3%A0%20%C4%91%E1%BA%B7t%20xe/ktdatxe) | Hướng dẫn phân biệt đối chiếu bằng lái, điều kiện thế chấp tùy xe và thanh toán phát sinh khi trả. | Không thể mặc định mọi chủ xe đều giữ giấy tờ hay mọi khách đều lo ngại. |

![Ba mức giá gói thuê 10 ngày dịp Tết theo S2](evidence/charts/gia_tet_2026.svg)

**Cách đọc** — Chênh lệch giữa các mẫu xe cho thấy vì sao câu hỏi về ngân sách phải ghi cả thời lượng thuê. Không cộng ba báo giá, không dùng chúng làm số người trả lời.

## 2. Đối chiếu với CarNow

Đây là kết quả đọc mã Flutter tại thời điểm tổng hợp. Chưa chạy giao dịch thật hoặc xác nhận hành vi máy chủ.

| Mã | Dấu vết trong dự án | Điều cần kiểm tra thêm |
|---|---|---|
| C1 | [Bộ chọn ngày](../../lib/features/home/presentation/view/car_detail/widgets/car_detail_date_picker_sheet.dart) lấy khoảng đã đặt và cảnh báo giao nhau. [Nguồn dữ liệu](../../lib/features/home/data/datasources/booking_remote_data_source.dart) có getBookedRanges. | Khách biết lịch bận ở bước nào? Khi hai người đặt đồng thời, máy chủ xử lý ra sao? |
| C2 | [BLoC trợ lý](../../lib/features/ai_assistant/presentation/bloc/ai_assistant_bloc.dart) có cơ chế tìm xe từ phản hồi hoặc câu hỏi khi cần. | Xe được gợi ý có khớp cả lịch, giá và số chỗ không? Thẻ xe chưa phải xác nhận giữ chỗ. |
| C3 | [Bước xác minh](../../lib/features/profile/presentation/view/identity_verification/widgets/step6_agreement_section.dart) và [luồng hợp đồng](../../lib/features/home/presentation/view/booking_contract_flow.dart) có nội dung về hồ sơ và cọc. | Khách có phân biệt được xác minh, khoản trả trước và tài sản bảo đảm không? |
| C4 | [Chi tiết đơn của chủ xe](../../lib/features/profile/presentation/view/owner_booking/owner_booking_detail_screen.dart) hiển thị phí 30% và thực nhận 70%. | Cần đối chiếu giao dịch thực tế. Tỷ lệ hiển thị không chứng minh chủ xe chấp nhận mức phí. |

## 3. Kết luận theo cơ hội

| Mã | Mức bằng chứng | Điều có thể làm thay đổi quyết định |
|---|---|---|
| OP-01 | Có trường hợp khó tìm dịp lễ (S1). Phát hiện muộn còn là giả thuyết. | Nếu chỉ thiếu nguồn cung, ưu tiên gợi ý ngày khác. |
| OP-03 | Có khác biệt giá và điều kiện (S2–S4). Chưa chứng minh khách hiểu sai. | Nếu khách biết đủ tiền nhưng thấy đắt, tách khỏi vấn đề trình bày phí. |
| OP-02 | Có thủ tục (S3–S4). Chưa xác nhận khách bỏ vì giấy tờ. | Phân biệt khách không đủ hồ sơ với khách chưa hiểu yêu cầu. |
| OP-04 | Chỉ có dấu vết nội bộ C1. | Cần ví dụ hai yêu cầu trên cùng xe, cùng thời gian và nguồn nhận đơn. |
| OP-05 | Chỉ có dấu vết nội bộ C3. | Xác định thông tin nào khiến chủ xe phải hỏi lại. |
| OP-06 | Chỉ có dấu vết nội bộ C4. | Xem một lần đối soát đã che dữ liệu cá nhân và lý do chênh lệch. |

## 4. Quy tắc cho đợt thu thập đầu tiên

1. Dùng [phiếu hai nhánh](evidence/survey_questions.md), tuyển thuận tiện 30–50 khách có trải nghiệm tìm xe và 5–10 chủ xe tại TP.HCM trong 12 tháng qua. Phỏng vấn sâu 5–8 khách và 2–3 chủ xe, có thể chọn trong mẫu trên. Không cộng hai lần.
2. Nhập phiếu hợp lệ vào [Excel](evidence/survey_results.xlsx). Báo cáo số Có trên số Có + Không từng câu. Phân tách ngày thường và lễ, ghi rõ mẫu nhỏ hoặc thiếu câu trả lời.
3. Ngưỡng quyết định đề xuất cho từng vấn đề phía khách là ít nhất 30 câu trả lời xác định, ít nhất 30% trả lời Có và hai câu chuyện độc lập mô tả hậu quả cụ thể. Đạt ngưỡng thì thử giải pháp nhỏ. Nếu thiếu mẫu, ghi chưa đủ dữ liệu. Nếu đủ mẫu nhưng dưới ngưỡng, hạ ưu tiên và kiểm tra phân nhóm.
4. Với chủ xe, yêu cầu hai trường hợp độc lập có trình tự rõ trước khi mở rộng thử nghiệm. Một sự cố hứa giao trùng xe đã xác nhận cần được xem xét ngay. Không suy rộng tỷ lệ từ nhóm nhỏ.
5. Đính kèm [biên bản](evidence/interview_notes.md), ghi cả bằng chứng trái chiều và cập nhật [backlog](01_Opportunity_Backlog.md). Các ngưỡng này phục vụ quyết định thử nghiệm, không phải kiểm định thống kê.

[Chỉ số đo hiệu quả giải pháp](05_Business_Goal_Expected_Outcome.md)
