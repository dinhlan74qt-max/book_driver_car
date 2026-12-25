# 07 · CarNow | Hồ sơ UI/UX Prototype

**[Mở thiết kế Book-driver trên Figma](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=0-1&t=xnaXamuKYtqHRU6e-1)** · [Bắt đầu từ SplashScreen](https://www.figma.com/proto/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=39-117&starting-point-node-id=39%3A117) · [Bắt đầu từ Onboarding](https://www.figma.com/proto/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=45-148&starting-point-node-id=45%3A148)

Thiết kế do tác giả dự án cung cấp. Đã đọc cấu trúc Page 1, gồm 44 khung đánh số, hai điểm bắt đầu và 75 lớp hoặc khung có tương tác. Các đường đi dưới đây dựa trên liên kết đích trong file, chưa chạy thử thủ công từng thao tác. Nếu link trình chiếu yêu cầu quyền, mở file thiết kế bằng tài khoản có quyền rồi chọn Present.

## Kịch bản trình bày

| Nhiệm vụ | Đường đi theo số khung | Kết quả cần chỉ ra |
|---|---|---|
| Khách mới tạo tài khoản | 25 → 30 → 31 → 32 → 26 → 02 → 03 → 04 | OTP dẫn về trang chủ. |
| Tìm và gửi yêu cầu | 04 → 27 → 28 → 05 → 06 → 07 → 08 → 41 → 09 | Phân biệt chọn lịch, xác nhận hợp đồng và theo dõi yêu cầu. Giả định khách đã xác minh, ví đủ. |
| Xem hoặc hủy chuyến | 09 → 10 → 09 → 11 → 09 | Đọc phí trước khi quyết định. Figma ghi 10%, xem D1 trong PRD. |
| Nạp ví | Mở 13 → 14 → 15 → 38 → 13 | Minh họa nạp và trở lại ví. Màn hình thành công là mô phỏng. |
| Chủ thêm xe | Mở 17 → 19 → 18 → 20 → 34 → 19 | Trình bày hồ sơ xe và hợp đồng. |
| Chủ duyệt | Mở 17 → 21 → 22 → 33 → 21 | Kiểm tra đơn và ký phía chủ xe. |

**Các khung mở riêng khi demo** — 42 minh họa ví thiếu, 12 và 36 minh họa trạng thái rỗng. 43 và 44 trình bày AI. Không thấy liên kết đích trực tiếp giữa hai khung AI trong dữ liệu đọc được. Dùng Flutter để minh họa tương tác chat và chọn thẻ xe. Chưa chỉnh sửa Figma.

## Danh mục khung và liên kết trực tiếp

| Số | Mở khung thiết kế | Khung đích trực tiếp |
|---|---|---|
| 1 | [Login](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=13-170) | 4, 2 |
| 2 | [Register](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=18-3) | 3, 1 |
| 3 | [OTP preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=18-74) | 4 |
| 4 | [Home preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=18-121) | 27, 5 |
| 5 | [Detail car](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=18-296) | 6 |
| 6 | [car_detail_date_picker_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=21-802) | 5, 7 |
| 7 | [car_detail_booking_modal_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=21-952) | 6, 8 |
| 8 | [booking_contract_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=21-1013) | 7, 41 |
| 9 | [rental_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=18-540) | 39, 10, 11 |
| 10 | [trip_detail_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=22-1125) | 9 |
| 11 | [trip_cancel_dialog_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=22-1242) | 9 |
| 12 | [trip_empty_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=22-1292) | — |
| 13 | [wallet](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=18-691) | 14, 16, 37 |
| 14 | [wallet_topup_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=23-1461) | 13, 15 |
| 15 | [wallet_deposit_qr_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=23-1530) | 38 |
| 16 | [wallet_withdraw_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=23-1599) | 13 |
| 17 | [profile](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=18-425) | 35, 19, 21, 23, 24 |
| 18 | [profile_verification_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=24-1664) | 19, 20 |
| 19 | [profile_my_vehicles_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=24-1755) | 29, 18 |
| 20 | [profile_vehicle_registration_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=24-1840) | 18, 34 |
| 21 | [owner_booking_list_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=24-1930) | 17, 22 |
| 22 | [owner_detail_booking_list_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=22-1356) | 21, 33 |
| 23 | [profile_change_password_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=30-3) | — |
| 24 | [profile_logout_dialog_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=30-93) | 17, 26 |
| 25 | [splash_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=39-117) | 30 |
| 26 | [welcome_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=39-146) | 1, 2 |
| 27 | [car_search_sheet_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=39-176) | 4, 28 |
| 28 | [search_results_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=39-259) | 4, 27, 5 |
| 29 | [vehicle_detail_owner_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=42-70) | 19 |
| 30 | [onboarding_1_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=45-148) | 26, 31 |
| 31 | [onboarding_2_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=45-211) | 26, 32 |
| 32 | [onboarding_3_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=45-255) | 26 |
| 33 | [owner_booking_contract_approval_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=46-307) | 22, 21 |
| 34 | [vehicle_contract_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=46-452) | 20, 19 |
| 35 | [profile_account_detail_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=46-609) | 17 |
| 36 | [wallet_empty_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=47-748) | — |
| 37 | [wallet_transaction_detail_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=47-860) | — |
| 38 | [wallet_deposit_success_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=47-938) | 4, 13 |
| 39 | [trip_ongoing_active_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=47-1008) | — |
| 40 | [trip_completed_rating_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=47-1129) | — |
| 41 | [booking_success_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=47-1265) | 9, 4 |
| 42 | [booking_insufficient_balance_preview](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=47-1357) | — |
| 43 | [AI_CarNow](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=81-730) | — |
| 44 | [AI_CarNow_Search](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=86-757) | — |

Dấu — nghĩa là không thấy đích điều hướng cụ thể, vẫn có thể có thao tác quay lại hoặc hiệu ứng. Bảng màu [Main_color](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=88-1042) và [Button_color](https://www.figma.com/design/l6ud3EVs4ccncfOm3l8ETd/Book-driver?node-id=88-1382) đối chiếu với [tài liệu màu](../design_system_color_palette.md) và [AppTheme](../../lib/core/theme/app_theme.dart).

**Kiểm tra trước buổi demo** — Xác nhận người xem có quyền truy cập. Trên Flutter, đối chiếu hai theme, chữ lớn, lỗi mạng, ngày bận và thao tác quay lại. Với mỗi sai lệch, ghi số khung, thiết bị, hành vi mong đợi và thực tế.

---

[Tầm nhìn](01_Product_Vision.md) · [Giá trị](02_Value_Proposition.md) · [PRD](03_PRD.md) · [Hành trình](04_User_Journey_Map.md) · [Backlog](05_Product_Backlog.md) · [Nghiệm thu](06_User_Stories_Acceptance_Criteria.md) · **7** · [Kiến trúc](08_Solution_Architecture_Database_Design.md)
