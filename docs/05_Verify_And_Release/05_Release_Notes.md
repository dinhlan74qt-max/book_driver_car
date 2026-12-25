# 05 · CarNow 1.0.0+1 | Ghi chú phiên bản dùng thử

**25/12/2026 · Flutter Web · Dùng thử cục bộ**  
Bản này dành cho nhóm dự án kiểm tra và trình diễn. Chưa phát hành công khai. Mã phiên bản lấy từ [pubspec.yaml](../../pubspec.yaml). Bản Web mới dùng cùng số phiên bản với bản cũ, có thể phân biệt theo [mã tệp và vị trí bản dựng](04_Deployed_MVP.md).

## Chức năng trong phạm vi phiên bản

- **Khách thuê** có thể bắt đầu tìm xe bằng bộ lọc hoặc trợ lý tiếng Việt, xem chi tiết xe, chọn giờ thuê, xem hợp đồng và theo dõi yêu cầu.
- **Chủ xe** có giao diện đăng xe, xem yêu cầu, kiểm tra lịch, ký duyệt hoặc từ chối và xem doanh thu.
- **Hai vai trò** sử dụng hồ sơ, giao diện sáng/tối, ví và lịch sử giao dịch. Tính năng có dữ liệu trực tuyến phụ thuộc dịch vụ được cấu hình.

## Thay đổi đã ghi nhận trong mã

| Khu vực | Thay đổi đáng chú ý |
|---|---|
| Ảnh xe | Khi ảnh không đọc được hoặc xuất thất bại, màn cắt trả về kết quả rỗng. Thao tác quay lại trong lúc lưu không làm đóng thêm màn hình chọn ảnh. |
| Lịch thuê | Bổ sung kiểm thử khoảng ngày, tổng dự kiến và giao diện ở cả hai chế độ sáng và tối. |
| Trợ lý AI | Có kiểm thử cho gợi ý thiếu thẻ, loại mã xe trùng, gửi lại và đặt lại trò chuyện. |
| Ví | Giữ số 0 đầu mã giao dịch dạng chuỗi, xử lý phản hồi QR thiếu dữ liệu và phân loại tiền thuê chủ xe nhận là tiền vào. |
| Phiên đăng nhập | Có cơ chế chuyển dữ liệu phiên và hồ sơ đã lưu, xóa khi đăng xuất. |
| Giao diện | Màu sắc được tập trung trong AppColors. Luồng mở app, giới thiệu và chuyển sang đăng nhập có kiểm thử hồi quy. |

Tham chiếu [PR ví và doanh thu](https://github.com/dinhlan74qt-max/book_driver_car/pull/76), [báo cáo phân hệ và màu](../../qa_reports/12_feature_coverage_and_colors.md) và [báo cáo cắt ảnh](../../qa_reports/13_cropper_qa.md).

## Đã kiểm tra

- Flutter Analyze không phát hiện vấn đề. 99/99 test tự động đạt trong đợt chạy lại.
- Build Web Release thành công. Đã mở trang giới thiệu và đi đến màn đăng nhập trên trình duyệt cục bộ.
- Chưa nghiệm thu với khách và chủ xe. Chưa kiểm tra giao dịch toàn hệ thống trên bản Web này.

## Giới hạn cần biết

- Chỉ dùng dữ liệu giả. Cấu hình API hiện còn HTTP. Chưa sử dụng phiên bản này cho giấy tờ hoặc thanh toán thật.
- Chưa chốt mức phí hủy sau khi chủ xe duyệt. Nếu phí hiển thị chưa rõ, không xác nhận hủy.
- Đặt xe, xác minh, trả tiền và nhận doanh thu cần kiểm tra trên môi trường tích hợp. Bản Android cũ không đại diện cho bản Web vừa dựng.

## Bắt đầu và phản hồi

Xem [cách mở bản Web](04_Deployed_MVP.md) và [hướng dẫn từng vai trò](06_Product_Usage_Guide.md). Khi gặp lỗi, ghi bước xảy ra, thời điểm, thiết bị, kết quả mong đợi và ảnh đã che dữ liệu cá nhân. Chuyển cho người điều phối để đối chiếu [nhật ký lỗi](02_Defect_Log.md).

---

[Kiểm thử](01_Test_Execution_Report.md) · [Nhật ký lỗi](02_Defect_Log.md) · [UAT](03_UAT_Results.md) · [Triển khai](04_Deployed_MVP.md) · **5** · [Hướng dẫn](06_Product_Usage_Guide.md)
