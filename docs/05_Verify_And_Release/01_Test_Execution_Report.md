# 01 · CarNow | Báo cáo thực thi kiểm thử

**Ngày 25/12/2026 · Mã nguồn Flutter đạt kiểm tra tự động. Chưa đủ bằng chứng để duyệt phát hành cho người dùng thật.**

## 1. Đợt kiểm tra Verify & Release

| Dữ kiện | Giá trị |
|---|---|
| Đối tượng | Bản làm việc tại book_drive_car, [pubspec.yaml](../../pubspec.yaml) khai báo 1.0.0+1 |
| Mốc Git | HEAD 99bbe47, có thay đổi chưa commit. Kết quả áp dụng cho cây mã lúc chạy |
| Môi trường | Windows, Flutter 3.44.0 stable, Dart 3.12.0, phụ thuộc đã cài |
| Cách thực thi | Chạy tuần tự, giới hạn 120 giây mỗi lệnh Flutter, không tải lại gói |
| Ngoài phạm vi | Giao dịch thật, đo tải máy chủ, cài APK trên thiết bị người dùng, xác nhận UAT |

| ID | Thao tác | Kết quả quan sát | Kết luận |
|---|---|---|---|
| VR-01 | `flutter analyze --no-pub` | “No issues found!” sau 15,1 giây, mã thoát 0 | Đạt |
| VR-02 | `flutter test --no-pub --reporter expanded` | Dòng cuối “00:11 +99: All tests passed!”, mã thoát 0 | 99/99 đạt |
| VR-03 | Kiểm tra CRC toàn bộ mục trong APK Release và tìm AndroidManifest.xml | Không có mục lỗi CRC, có manifest | Đạt kiểm tra cấu trúc |
| VR-04 | Phục vụ build/web qua HTTP loopback và so nội dung với tệp gốc | 5/5 tài nguyên trả HTTP 200, khớp từng byte | Đạt kiểm tra tệp tĩnh |
| VR-05 | 12 ca Flutter – API – database | Chưa có môi trường thử và bộ dữ liệu đã xác nhận cho đợt này | Chưa chạy |
| VR-06 | Nghiệm thu với khách thuê và chủ xe | Chưa có biên bản người tham gia | Chưa đánh giá |

Đợt kiểm tra tiếp theo trên **bản Web mới** gồm build Release thành công và 2/2 thao tác trước đăng nhập đạt (SM-01, SM-02). SM-03 và SM-04 chưa chạy. Xem [phạm vi triển khai](04_Deployed_MVP.md).

**Tỷ lệ đạt tự động** bằng 99 / 99 = 100%. VR-03 và VR-04 đánh giá các bản dựng cũ, không nằm trong 99 ca. Các ca chưa chạy không tính vào mẫu số. [Chi tiết bản dựng](04_Deployed_MVP.md).

## 2. Đối chiếu hồi quy

| Phiên kiểm tra đã lưu | Test đạt | Phát hiện hoặc thay đổi |
|---|---:|---|
| [Sau sửa lỗi](../../qa_reports/after_fix/audit.md) | 76/76 | 47 cảnh báo, 123 info |
| [Dọn cảnh báo](../../qa_reports/after_warnings/audit.md) | 78/78 | Còn 117 info |
| [Dọn info](../../qa_reports/after_info/audit.md) | 83/83 | Analyzer không còn chẩn đoán |
| [Màu và phân hệ](../../qa_reports/12_feature_coverage_and_colors.md) | 94/94 | LCOV 12,44%, còn 2 cờ của bộ quét riêng |
| [Cắt ảnh](../../qa_reports/13_cropper_qa.md) | 99/99 | Bổ sung 5 ca, bộ quét không còn cờ P0/P1/P2 |

[JSON lần after_cropper](../../qa_reports/after_cropper/flutter_test.json) chứa kết quả từng ca của lần chạy trước, gồm 0 lỗi và 0 bỏ qua. Đợt tuần 5 chạy lại bằng reporter expanded, không ghi đè JSON cũ. [Danh mục TC-001 đến TC-099](../04_Develop_II/04_Unit_And_Integration_Test_Results.md) phân nhóm 70 ca logic, dữ liệu và trạng thái cùng 29 ca widget, điều hướng và smoke test.

## 3. Mức bảo đảm theo nghiệp vụ

| Nghiệp vụ | Bằng chứng đã có | Điều chưa được chứng minh |
|---|---|---|
| Đăng nhập, xác minh | TC-019–020, 046–052, 059–061 | OTP và chuyển trạng thái hồ sơ với server |
| Tìm xe và AI | TC-053–058, 089 | Thẻ xe đúng với kho còn trống theo giờ thực |
| Lịch, hợp đồng, hủy | TC-024–026, 033–035, 087–088 | Đơn đã lưu, hai bên đồng bộ, không duyệt trùng, hoàn đúng tiền |
| Ví | TC-027–028, 040–045, 062–070 | Đối soát nạp, rút và chia doanh thu với sổ giao dịch |
| Đăng xe | TC-010–014, 018, 096–098 | Đăng, duyệt và hiển thị xe trên thiết bị thật |

[LCOV gần nhất](../../qa_reports/after_cropper/lcov.info) ghi nhận 2.018/14.552 dòng, tương ứng **13,87%**. Chưa đo lại coverage tuần 5. Cần ưu tiên Profile, Wallet, Home và Rental. Chưa có số đo FPS, RAM hoặc độ trễ API trên thiết bị. Không dùng thời gian chạy test làm số đo trải nghiệm.

## 4. Quyết định

Có thể tiếp tục thử nội bộ bằng dữ liệu giả. Trước khi duyệt bản phát hành, cần xác minh [các mục mở](02_Defect_Log.md), chạy [IT-01 đến IT-12](../04_Develop_II/03_Test_Cases_And_Test_Data.md) trên cùng bản ứng viên, đính kèm [kết quả người dùng](03_UAT_Results.md) và kiểm tra lại bản đã triển khai. Nếu mã thay đổi sau lần kiểm tra, chạy lại ca liên quan và toàn bộ hồi quy trên phiên bản mới.

---

**1** · [Nhật ký lỗi](02_Defect_Log.md) · [UAT](03_UAT_Results.md) · [Triển khai](04_Deployed_MVP.md) · [Ghi chú phiên bản](05_Release_Notes.md) · [Hướng dẫn](06_Product_Usage_Guide.md)

