# 05 · CarNow | Cập nhật tài liệu kỹ thuật

**Bản ghi Develop II · 25/12/2026**  
Bản cập nhật này nối yêu cầu sản phẩm với mã nguồn và bằng chứng mới. Giữ nguyên các báo cáo trước để truy vết. Với kết quả kiểm thử Flutter, dùng [mục 04](04_Unit_And_Integration_Test_Results.md) làm mốc mới. Các số liệu cũ chỉ phản ánh lần chạy tương ứng.

## 1. Thay đổi so với Develop I

| Chủ đề | Mốc trước | Mốc dùng trong Develop II |
|---|---|---|
| MVP | [Backlog](../02_Define_And_Design/05_Product_Backlog.md) gồm 15 PB | [Ma trận 12 PB bắt buộc](01_Core_MVP_Features.md) liên kết US, test thành phần, ca hệ thống và điều kiện đóng |
| Giao tiếp | [Nền tảng API](../03_Develop_I/03_Database_And_API_Foundation.md) | [Ma trận tích hợp](02_Integrated_Frontend_And_Backend.md) thêm truy vết yêu thích, nạp, rút, AI và các khác biệt khi gửi Dto |
| Test Case | [Danh sách 58 ca](../../qa_reports/before_fix/03_test_cases.md) | 99 ca tự động dẫn tới tệp nguồn, [11 bộ dữ liệu và 12 kịch bản tích hợp](03_Test_Cases_And_Test_Data.md) |
| Kiểm thử | [Bản ứng dụng ban đầu](../03_Develop_I/04_Initial_Working_Application.md) ghi 78/78, còn 117 info | 99/99 ở lần chạy lại, analyzer đã lưu 0 lỗi, 0 cảnh báo, 0 info |
| Độ phủ | [Đợt bảng màu](../../qa_reports/12_feature_coverage_and_colors.md) ghi 12,44% | [Đợt cắt ảnh](../../qa_reports/13_cropper_qa.md) ghi 13,87%, tăng 1,43 điểm phần trăm theo tỷ lệ đã làm tròn |
| Giao diện | Màu khai báo rải rác và hai vị trí cắt ảnh cần xem xét | [AppColors](../../lib/core/theme/app_colors.dart) tập trung màu. [Trình cắt ảnh](../../lib/core/helper/vehicle_image_cropper.dart) xử lý kết quả muộn và giải phóng tài nguyên |
| Phát hành | Có APK Debug, Release và Web ghi nhận trước đợt QA này | Chưa dựng lại bản phát hành trong đợt viết tài liệu. Không gắn kết quả 99 test với APK cũ |

## 2. Quyết định nghiệp vụ và kỹ thuật

| Mã | Hiện trạng | Điều kiện để đóng | Phụ trách đề xuất |
|---|---|---|---|
| D1 · Phí hủy | PRD gốc ghi 30% cọc. [Flutter](../../lib/features/rental/presentation/view/rental_screen.dart) và [Figma 11](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=22-1242) ghi 10%. | Xác nhận căn cứ, tỷ lệ, cách làm tròn và số hoàn rồi đối chiếu IT-08. Tách khỏi phí nền tảng. | PO và backend |
| D2 · Trạng thái | Giao diện hiện nhóm PENDING, APPROVED, RENTING hoặc ONGOING, COMPLETED, CANCELLED hoặc REJECTED thành năm nhóm | Dùng năm nhóm khi demo, giữ mã gốc khi đối chiếu API. Kiểm tra IT-06 và IT-09. | Flutter |
| D3 · Hết hạn | Chưa có bằng chứng về thời hạn QR và đơn chờ trong hồ sơ thử | Ghi thời điểm, trạng thái hết hạn và xử lý tiền theo kết quả server. IT-10 phải phân biệt tạo QR và tiền đã về. | Backend và QA |
| D4 · Lịch | Cả hai phía có đường dẫn lấy lịch. Quy tắc nhận xe đúng lúc chuyến trước kết thúc chưa chốt. | Xác nhận có khoảng đệm hay không, thử giao một phần, liền kề và duyệt đồng thời tại IT-07. | PO và backend |
| API-01 · Đơn chủ | Controller khai báo owenr/list, Flutter có thêm owner/list | Chốt route chính và ghi lần tải thành công đúng người dùng tại IT-06. | Hai nhóm phát triển |
| API-02 · Cập nhật đơn | Có cả multipart và map trong các nhánh client | Xác nhận nhánh thực tế, kiểu nội dung và kết quả lưu của IT-06 và IT-08. | Hai nhóm phát triển |
| FIN-01 · Làm tròn | [Review R1](../03_Develop_I/05_Pull_Requests_And_Code_Review_Records.md) chỉ ra làm tròn từng đơn có thể khác làm tròn tổng | Dùng thêm hai đơn 100.001 đồng, đối chiếu app với sổ ví ở IT-09. | Backend và QA |

## 3. Chất lượng và vận hành

- **Dữ liệu và phiên** — TC-019–020 và TC-027–028 kiểm tra một phần hành vi phiên và header. Khi demo chỉ dùng dữ liệu thử và tách hai vai trò. Không đưa token, OTP, số tài khoản hay giấy tờ vào minh chứng. Cần xác nhận môi trường HTTPS trước khi dùng thông tin thật.
- **Hiệu năng** — Chưa có phép đo mới trên thiết bị. Khi chạy profile, ghi thiết bị, tần số quét và thời gian khung hình khi cuộn danh sách, đổi theme, cắt ảnh. Với API tìm xe và lịch, ghi số mẫu và trung vị thời gian phản hồi, tách lần đầu khỏi các lần tải lại. Không dùng thời gian chạy test làm số đo trải nghiệm.
- **Hồi quy cắt ảnh** — Năm test mới bao gồm ảnh hỏng, lỗi xuất, đóng, xuất PNG và quay lại khi đang lưu. [Báo cáo QA](../../qa_reports/after_cropper/audit.md) không còn cờ P0/P1/P2 trong phạm vi bộ quét. Đây là kết quả của bộ quy tắc hiện có.
- **Môi trường** — Áp dụng [hướng dẫn chạy](../03_Develop_I/01_Development_Environment.md). Ghi lại commit Frontend và Backend, phiên bản ứng dụng, thiết bị và cấu hình môi trường trước khi so sánh các lần chạy. Các lệnh Flutter chạy tuần tự với giới hạn 120 giây mỗi bước.

## 4. Liên kết quản lý thay đổi

Tra [Projects Flutter](https://github.com/users/dinhlan74qt-max/projects/1) và [Projects Backend riêng tư](https://github.com/users/dinhlan74qt-max/projects/3) theo hồ sơ giai đoạn 3. Trạng thái Done của thẻ phản ánh tiến độ công việc, còn kết luận nghiệm thu dựa vào kết quả ca tương ứng. Khi thay đổi nghiệp vụ, cập nhật chuỗi PB → US → API → TC/IT → PR và ghi kết quả chạy lại. Nếu dùng AI hỗ trợ, phân biệt nhận xét AI, xác nhận của người rà soát và dữ liệu do trình chạy test tạo.

**Phạm vi bàn giao** — Năm tài liệu và kết quả Flutter đã đối chiếu. Chưa xác nhận sẵn sàng phát hành cho người dùng thật. Điều kiện tiếp theo là có môi trường thử được xác định, dữ liệu đã chuẩn bị và biên bản thực hiện cho các luồng cốt lõi.

---

[MVP](01_Core_MVP_Features.md) · [Tích hợp](02_Integrated_Frontend_And_Backend.md) · [Ca và dữ liệu](03_Test_Cases_And_Test_Data.md) · [Kết quả](04_Unit_And_Integration_Test_Results.md) · **5**
