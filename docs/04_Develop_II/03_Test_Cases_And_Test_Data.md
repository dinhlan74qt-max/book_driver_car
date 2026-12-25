# 03 · CarNow | Ca kiểm thử và bộ dữ liệu

**Phạm vi** — 99 ca Flutter có tên và kết quả riêng tại [mục 04](04_Unit_And_Integration_Test_Results.md). Bảng dưới bổ sung 12 kịch bản kiểm thử tích hợp theo nghiệp vụ. Không cộng hai nhóm để tính tỷ lệ đạt.

## 1. Dữ liệu có sẵn trong test tự động

| Ca | Dữ liệu đầu vào | Kỳ vọng và mã kiểm tra |
|---|---|---|
| TC-010–014 | Ảnh lỗi, ảnh hợp lệ, thao tác đóng trong khi xuất | [Cắt ảnh](../../test/core/helpers/vehicle_image_cropper_test.dart) trả null khi hủy hoặc lỗi, PNG hợp lệ có kích thước 1000 × 625 |
| TC-024–025 | Đơn 7, xe Mazda 3, hai dạng phản hồi có hoặc không có lớp bọc | [Nguồn lịch thuê](../../test/data/datasources/rental_remote_data_source_test.dart) đọc đúng xe, hai ngày, tổng 1.200.000 đồng |
| TC-026 | Đơn 17, lý do có khoảng trắng hai đầu, phản hồi giả lập 415 rồi 200 | Gửi multipart trước, thử JSON trên cùng đường dẫn với lý do “Đổi lịch” |
| TC-027–028 | Hai trạng thái có và không có phiên | [Ví](../../test/data/datasources/wallet_auth_header_test.dart) chỉ đưa thông tin xác thực vào yêu cầu khi có phiên |
| TC-053–054 | Phản hồi AI thiếu thẻ, ID lặp, lỗi kết nối | [BLoC AI](../../test/presentation/bloc/ai_assistant_bloc_test.dart) loại bản sao, cho thử lại và xóa câu hỏi khi đặt lại |
| TC-066–070 | RENT_RECEIVE, RENT_PAYMENT, DEPOSIT, WITHDRAW, REFUND | [Ví](../../test/presentation/bloc/wallet_bloc_test.dart) phân loại đúng ba khoản vào và hai khoản ra |
| TC-087–088 | Hai ngày, hai chế độ sáng và tối | [Chọn ngày](../../test/presentation/widgets/car_detail_date_picker_sheet_test.dart) trả đúng khoảng và hiển thị tổng 1.000.000 đồng |

## 2. Bộ dữ liệu tích hợp đề xuất

Đây là bí danh và giá trị để chuẩn bị trên môi trường thử, chưa tạo bản ghi trên server. Dùng mã đợt chạy riêng trước mỗi bí danh, lưu ánh xạ sang ID do API cấp. Chỉ dùng danh tính giả, hợp đồng mẫu và ví thử. Thời gian theo giờ Việt Nam. T là ngày bắt đầu cách ngày chạy ít nhất 7 ngày.

| Mã | Bí danh | Trạng thái ban đầu |
|---|---|---|
| TD-01 | K1, K2 | Hai khách khác nhau đã xác minh, đủ ví, chưa có đơn trùng kỳ thử |
| TD-02 | K0 | Khách mới, có kênh OTP thử nghiệm, ban đầu chưa xác minh |
| TD-03 | C1 | Chủ có quyền đăng xe, có ví thử với số dư đã ghi nhận |
| TD-04 | V1 | Xe C1, TP.HCM, 7 chỗ, tự động, 500.000 đồng/ngày. Trống từ T đến T+5 |
| TD-05 | V2, V3 | V2 có đơn đã duyệt từ 10 đến 12 giờ ngày T. V3 chỉ có 4 chỗ để kiểm tra loại trừ |
| TD-06 | W1 | Ví K1 có số dư đúng bằng cọc D do API báo cho đơn thử, D > 0 |
| TD-07 | W2 | Ví K2 có D − 1 đồng cho ca thiếu tiền. Khôi phục đủ tiền trước ca khác |
| TD-08 | B1, B2 | Hai đơn chờ riêng biệt dùng cho hủy và từ chối. Ghi số cọc đã thu của từng đơn |
| TD-09 | B3 | Đơn đã duyệt, chưa nhận xe, còn trong khoảng được hủy theo chính sách thử |
| TD-10 | B4 | Đơn đang thuê, đến hạn trả trong môi trường thử. Giá trị chia 1.000.000 đồng, không phụ phí |
| TD-11 | Q1 | Giao dịch nạp thử 200.000 đồng, một mã tham chiếu, chưa ghi có |

Tạo đơn độc lập theo từng ca, tránh dùng V2 đang bận cho các ca cần lịch trống. Trước mỗi ca ghi số dư, lịch và trạng thái. Sau mỗi ca dùng cơ chế đặt lại dữ liệu của môi trường thử hoặc chuyển sang bộ mã mới. Giữ lịch sử giao dịch của lượt trước để đối chiếu.

## 3. Kịch bản tích hợp

| ID · PB | Điều kiện | Thao tác | Tiêu chí đạt |
|---|---|---|---|
| IT-01 · 01 | TD-02, OTP thử | Đăng ký, nhập mã hết hạn, xin mã mới, xác nhận và đăng nhập | Lần đầu không kích hoạt. Mã còn hạn tạo phiên đúng K0 và mở trang chủ |
| IT-02 · 04 | TD-01, 04, 05 | Lọc TP.HCM, 7 chỗ, tự động, dưới 600.000 đồng/ngày. Sau đó đổi tiêu chí để không có kết quả | V1 xuất hiện và V3 bị loại. Tập rỗng không giữ xe cũ |
| IT-03 · 02 | K0 đăng nhập | Thử đặt khi chưa xác minh, nộp hồ sơ giả, duyệt trên môi trường thử và tải lại | Chưa đạt thì không tạo đơn. Sau duyệt hiển thị đúng trạng thái và mở được lịch |
| IT-04 · 03 | TD-03, bộ ảnh và giấy tờ mẫu | Đăng xe mới, thử thiếu ảnh rồi bổ sung. Sau khi xe sẵn sàng, K1 tìm theo địa điểm | Chặn hồ sơ thiếu theo quy định. Đơn đăng hợp lệ tạo đúng một xe của C1, K1 mở đúng ID |
| IT-05 · 07, 08 | V1, W2 rồi W1 | Chọn 08:00 ngày T đến 08:00 ngày T+2. Thử ví thiếu một đồng, sau đó đủ D, xem giá, ký và gửi | Không tạo đơn khi thiếu. Khi đủ, tổng thuê cơ bản 1.000.000 đồng nếu đúng hai ngày, một đơn PENDING xuất hiện ở hai phía |
| IT-06 · 09 | Đơn chờ từ IT-05 hoặc tương đương và B2 | C1 xem hợp đồng rồi duyệt đơn đầu, từ chối B2. K1 tải lại | Đơn đầu APPROVED, lịch bị khóa, B2 REJECTED và hoàn đủ cọc đã thu một lần |
| IT-07 · 07, 09 | V2 và một khoảng trống khác trên V1 | Với V2 thử 09–11 giờ, 10–12 giờ, 12–13 giờ. Với V1 cho hai khách gửi cùng khoảng, thử duyệt cả hai | Hai khoảng giao nhau bị chặn. Khoảng liền kề theo D4. Tối đa một đơn được duyệt trên V1 |
| IT-08 · 11 | B1, B3 | Mở hộp thoại rồi giữ đơn. Sau đó hủy B1, tải lại ví hai lần. Kiểm tra riêng báo giá hủy B3 | Giữ đơn không đổi dữ liệu. B1 hoàn đủ một lần. B3 chỉ chấm phần tiền sau khi chốt D1 |
| IT-09 · 10, 12 | TD-10, ví C1 | Kiểm tra không thể tự hủy khi đang thuê. Hoàn tất bàn giao, đối soát ví, thử rút vượt số dư và rút hợp lệ trong sandbox | COMPLETED. Nếu chia 70/30, chủ nhận 700.000 đồng một lần. Chặn rút vượt, yêu cầu hợp lệ có mã riêng |
| IT-10 · 06 | TD-11 | Tạo QR, ghi số dư trước xác nhận. Hoàn tất qua công cụ thanh toán thử, tải lại lịch sử hai lần | Không cộng khi chỉ tạo QR. Sau xác nhận tăng 200.000 đồng và có đúng một giao dịch ghi có |
| IT-11 · 05 | V1, dịch vụ AI thử | Hỏi xe 7 chỗ tại TP.HCM, mở thẻ, đối chiếu ID và thử lại khi dịch vụ không sẵn sàng | Thẻ dẫn đúng xe. Khi lỗi vẫn tìm được qua bộ lọc |
| IT-12 · 14 | K1, K2, V1 | K1 lưu V1, mở lại cùng tài khoản, chuyển sang K2 rồi quay lại K1 và bỏ lưu | K1 giữ lựa chọn qua phiên, K2 không nhận danh sách của K1, bỏ lưu cập nhật sau tải lại |

## 4. Quy tắc ghi nhận

Ghi một dòng cho mỗi lần chạy và mỗi nhánh có kết quả khác nhau. Bao gồm mã IT, thời gian, SHA ứng dụng và server, thiết bị, bí danh TD, hành động, kỳ vọng, thực tế, trạng thái, mã đơn, link ảnh hoặc log đã che thông tin. Không đánh dấu đạt bằng ảnh prototype. Dùng **chưa chạy** nếu thiếu môi trường, **bị chặn** khi có điều kiện cụ thể ngăn đánh giá, **không đạt** khi hành vi thực tế khác yêu cầu đã chốt.

---

[MVP](01_Core_MVP_Features.md) · [Tích hợp](02_Integrated_Frontend_And_Backend.md) · **3** · [Kết quả](04_Unit_And_Integration_Test_Results.md) · [Cập nhật kỹ thuật](05_Updated_Technical_Documentation.md)
