# BÁO CÁO KIỂM THỬ TỰ ĐỘNG TỪ SOURCE CODE — CARNOW

- **Thời gian thực hiện:** `2026-11-21 19:59:02`
- **Dự án:** `book_drive_car` ([D:/DACN2/book_drive_car](file:///D:/DACN2/book_drive_car))
- **Trạng thái tổng quan:** **WARNING**
- **Agent Skill thực thi:** `auto-qa-tester` (Static Code Scanner + `flutter analyze` + `flutter test` tuần tự)

---

## 1. Tóm Tắt Điều Hành (Executive Summary)

- **Số file Dart sản phẩm (`lib/`):** `206` file
- **Số file Test (`*_test.dart`):** `15` file *(đang đặt trong `lib/test/` thay vì `test/` ở root)*
- **Kết quả `flutter analyze`:** `223` issues (`0` errors, `54` warnings, `169` infos)
- **Kết quả `flutter test`:** `63/63` PASS, `0` FAIL, `0` SKIP
- **Tổng hợp phát hiện từ code:** **P0:** `14` | **P1:** `14` | **P2:** `52`

---

## 2. Kết Quả Static Analysis (`flutter analyze`)

- **Lệnh:** `D:\flutter\bin\flutter.bat analyze` | **Exit code:** `1` | **Thời gian:** `14.73s` | **Timeout:** `False`
- **Log đầy đủ:** [flutter_analyze.log](flutter_analyze.log)

| Mức độ | Rule | Số lượng |
| :---: | :--- | :---: |
| `info` | `deprecated_member_use` | 51 |
| `info` | `unnecessary_underscores` | 39 |
| `info` | `depend_on_referenced_packages` | 27 |
| `warning` | `unused_element` | 22 |
| `info` | `use_null_aware_elements` | 21 |
| `warning` | `unused_local_variable` | 12 |
| `info` | `use_build_context_synchronously` | 9 |
| `info` | `unnecessary_import` | 7 |
| `warning` | `unused_import` | 7 |
| `warning` | `unused_element_parameter` | 7 |
| `info` | `curly_braces_in_flow_control_structures` | 6 |
| `info` | `avoid_print` | 5 |
| `warning` | `unused_field` | 3 |
| `info` | `prefer_final_fields` | 2 |
| `warning` | `unnecessary_cast` | 2 |
| `info` | `no_leading_underscores_for_local_identifiers` | 1 |
| `warning` | `unnecessary_non_null_assertion` | 1 |
| `info` | `control_flow_in_finally` | 1 |

---

## 3. Kết Quả Kiểm Thử Tự Động (`flutter test --reporter expanded`)

- **Kiểm tra lệnh chuẩn `flutter test`:** ❌ **THẤT BẠI** (`exit code 1`) — `Test directory "test" not found.`
- **Lệnh thực thi thực tế:** `D:\flutter\bin\flutter.bat test lib/test --reporter expanded --file-reporter json:D:/DACN2/book_drive_car/qa_reports/flutter_test.json` | **Exit code:** `0` | **Thời gian:** `11.4s` | **Timeout:** `False`
- **Log đầy đủ:** [flutter_test.log](flutter_test.log)

| File Test | Pass | Fail | Skip |
| :--- | :---: | :---: | :---: |
| lib/test/core/helpers/validator_helper_test.dart | 9 | 0 | 0 |
| lib/test/core/helpers/vehicle_price_formatter_helper_test.dart | 3 | 0 | 0 |
| lib/test/data/models/auth_result_model_test.dart | 4 | 0 | 0 |
| lib/test/data/models/booking_model_test.dart | 3 | 0 | 0 |
| lib/test/data/models/car_model_test.dart | 4 | 0 | 0 |
| lib/test/data/repositories/auth_repository_impl_test.dart | 4 | 0 | 0 |
| lib/test/domain/usecases/login_usecase_test.dart | 2 | 0 | 0 |
| lib/test/presentation/bloc/home_cubit_test.dart | 4 | 0 | 0 |
| lib/test/presentation/bloc/login_bloc_test.dart | 3 | 0 | 0 |
| lib/test/presentation/bloc/wallet_bloc_test.dart | 9 | 0 | 0 |
| lib/test/presentation/managers/favorite_manager_test.dart | 9 | 0 | 0 |
| lib/test/presentation/widgets/app_button_test.dart | 4 | 0 | 0 |
| lib/test/presentation/widgets/app_status_badge_test.dart | 3 | 0 | 0 |
| lib/test/presentation/widgets/car_detail_spec_grid_test.dart | 1 | 0 | 0 |
| lib/test/widget_test.dart | 1 | 0 | 0 |
| **TỔNG CỘNG** | **63** | **0** | **0** |

---

## 4. Danh Sách Bug & Rủi Ro Phát Hiện Từ Source Code

### 🔴 Mức độ P0 (Nghiêm trọng — Nghiệp vụ / Crash Runtime / Cấu trúc Test)
- **[Sai cấu trúc thư mục Test]** Thư mục `test/` ở root không tồn tại; `15` file test đang nằm trong [lib/test/](file:///D:/DACN2/book_drive_car/lib/test), khiến `flutter test` chuẩn báo lỗi và sinh cảnh báo `depend_on_referenced_packages` trong `lib/`.
- **[Nuốt Exception trước Navigation — Rủi ro bỏ qua bước kiểm tra]** [lib/core/helper/vehicle_image_cropper.dart:134](file:///D:/DACN2/book_drive_car/lib/core/helper/vehicle_image_cropper.dart#L134): Khối `} catch (_) {` không `return`/`throw`, để luồng chạy tiếp xuống `Navigator`.
- **[Nuốt Exception trước Navigation — Rủi ro bỏ qua bước kiểm tra]** [lib/core/helper/vehicle_image_cropper.dart:218](file:///D:/DACN2/book_drive_car/lib/core/helper/vehicle_image_cropper.dart#L218): Khối `} catch (_) {` không `return`/`throw`, để luồng chạy tiếp xuống `Navigator`.
- **[Nuốt Exception trước Navigation — Rủi ro bỏ qua bước kiểm tra]** [lib/features/profile/presentation/view/vehicle_management/rental_management_screen.dart:83](file:///D:/DACN2/book_drive_car/lib/features/profile/presentation/view/vehicle_management/rental_management_screen.dart#L83): Khối `} catch (e) {` không `return`/`throw`, để luồng chạy tiếp xuống `Navigator`.
- **[Rủi ro Crash `BuildContext` sau `await` (`use_build_context_synchronously` — 9 vị trí)]:**
  - [lib/core/helper/vehicle_media_permission_helper.dart:49](file:///D:/DACN2/book_drive_car/lib/core/helper/vehicle_media_permission_helper.dart#L49)
  - [lib/core/helper/vehicle_media_picker_helper.dart:43](file:///D:/DACN2/book_drive_car/lib/core/helper/vehicle_media_picker_helper.dart#L43)
  - [lib/core/helper/vehicle_media_picker_helper.dart:56](file:///D:/DACN2/book_drive_car/lib/core/helper/vehicle_media_picker_helper.dart#L56)
  - [lib/core/helper/vehicle_media_picker_helper.dart:84](file:///D:/DACN2/book_drive_car/lib/core/helper/vehicle_media_picker_helper.dart#L84)
  - [lib/core/helper/vehicle_media_picker_helper.dart:97](file:///D:/DACN2/book_drive_car/lib/core/helper/vehicle_media_picker_helper.dart#L97)
  - [lib/features/onboarding/presentation/view/onboarding_screen.dart:63](file:///D:/DACN2/book_drive_car/lib/features/onboarding/presentation/view/onboarding_screen.dart#L63)
  - [lib/features/profile/presentation/view/owner_booking_contract_approval_screen.dart:350](file:///D:/DACN2/book_drive_car/lib/features/profile/presentation/view/owner_booking_contract_approval_screen.dart#L350)
  - [lib/features/profile/presentation/view/vehicle_management/rental_management_screen.dart:87](file:///D:/DACN2/book_drive_car/lib/features/profile/presentation/view/vehicle_management/rental_management_screen.dart#L87)
  - [lib/features/wallet/presentation/view/wallet_screen.dart:354](file:///D:/DACN2/book_drive_car/lib/features/wallet/presentation/view/wallet_screen.dart#L354)
- **[`return` trong khối `finally` (`control_flow_in_finally`)]** [lib/features/rental/presentation/view/rental_screen.dart:124](file:///D:/DACN2/book_drive_car/lib/features/rental/presentation/view/rental_screen.dart#L124)

### 🟠 Mức độ P1 (Cao — Phụ thuộc gói, State bỏ dở & Thiếu Test Coverage)
- **[Import gói ngoài chưa khai báo trong `pubspec.yaml` (`depend_on_referenced_packages` — 5 vị trí)]:**
  - [lib/features/home/data/datasources/booking_remote_data_source.dart:10](file:///D:/DACN2/book_drive_car/lib/features/home/data/datasources/booking_remote_data_source.dart#L10): The imported package 'http_parser' isn't a dependency of the importing package. Try adding a dependency for 'http_parser' in the 'pubspec.yaml' file
  - [lib/features/profile/data/datasources/owner_booking_remote_data_source.dart:8](file:///D:/DACN2/book_drive_car/lib/features/profile/data/datasources/owner_booking_remote_data_source.dart#L8): The imported package 'http_parser' isn't a dependency of the importing package. Try adding a dependency for 'http_parser' in the 'pubspec.yaml' file
  - [lib/features/profile/data/datasources/vehicle_remote_data_source.dart:11](file:///D:/DACN2/book_drive_car/lib/features/profile/data/datasources/vehicle_remote_data_source.dart#L11): The imported package 'http_parser' isn't a dependency of the importing package. Try adding a dependency for 'http_parser' in the 'pubspec.yaml' file
  - [lib/features/profile/data/datasources/verification_remote_data_source.dart:7](file:///D:/DACN2/book_drive_car/lib/features/profile/data/datasources/verification_remote_data_source.dart#L7): The imported package 'http_parser' isn't a dependency of the importing package. Try adding a dependency for 'http_parser' in the 'pubspec.yaml' file
  - [lib/features/rental/data/datasources/rental_remote_data_source.dart:9](file:///D:/DACN2/book_drive_car/lib/features/rental/data/datasources/rental_remote_data_source.dart#L9): The imported package 'http_parser' isn't a dependency of the importing package. Try adding a dependency for 'http_parser' in the 'pubspec.yaml' file
- **[Field quản lý state/lỗi chưa sử dụng (`unused_field` — 3 vị trí)]:**
  - [lib/features/home/presentation/widget/car_search_sheet.dart:134](file:///D:/DACN2/book_drive_car/lib/features/home/presentation/widget/car_search_sheet.dart#L134): The value of the field '_searchRequestId' isn't used. Try removing the field, or using it
  - [lib/features/home/presentation/widget/car_search_sheet.dart:203](file:///D:/DACN2/book_drive_car/lib/features/home/presentation/widget/car_search_sheet.dart#L203): The value of the field '_searchError' isn't used. Try removing the field, or using it
  - [lib/features/profile/presentation/view/vehicle_management/vehicle_registration_screen.dart:69](file:///D:/DACN2/book_drive_car/lib/features/profile/presentation/view/vehicle_management/vehicle_registration_screen.dart#L69): The value of the field '_errorMessage' isn't used. Try removing the field, or using it
- **[Các Feature chưa có Unit/Widget Test (6/10)]:** `ai_assistant`, `onboarding`, `profile`, `rental`, `splash`, `welcome`

### 🟡 Mức độ P2 (Trung bình — Nợ kỹ thuật & Design System)
- **Tổng hợp 54 Compiler Warnings:** `unused_element`: 22, `unused_local_variable`: 12, `unused_import`: 7, `unused_element_parameter`: 7, `unused_field`: 3, `unnecessary_cast`: 2, `unnecessary_non_null_assertion`: 1
- **API lỗi thời (`deprecated_member_use`):** `51` chỗ (chủ yếu `.withOpacity()` nên chuyển sang `.withValues()`).
- **Gọi `print()` trong production (`avoid_print`):** `5` chỗ.
- **Hardcode màu `Color(0x...)` ngoài `lib/core/theme/`:** `260` lần trên `38` file.
  - [lib/features/home/presentation/widget/car_search_sheet.dart:627](file:///D:/DACN2/book_drive_car/lib/features/home/presentation/widget/car_search_sheet.dart#L627): `42` dòng dùng `Color(0x...)`
  - [lib/features/profile/presentation/view/profile_screen.dart:32](file:///D:/DACN2/book_drive_car/lib/features/profile/presentation/view/profile_screen.dart#L32): `26` dòng dùng `Color(0x...)`
  - [lib/features/ai_assistant/presentation/view/ai_assistant_screen.dart:191](file:///D:/DACN2/book_drive_car/lib/features/ai_assistant/presentation/view/ai_assistant_screen.dart#L191): `17` dòng dùng `Color(0x...)`
  - [lib/features/profile/presentation/view/identity_verification/identity_verification_screen.dart:345](file:///D:/DACN2/book_drive_car/lib/features/profile/presentation/view/identity_verification/identity_verification_screen.dart#L345): `14` dòng dùng `Color(0x...)`
  - [lib/features/rental/presentation/view/rental_screen.dart:750](file:///D:/DACN2/book_drive_car/lib/features/rental/presentation/view/rental_screen.dart#L750): `11` dòng dùng `Color(0x...)`

---

## 5. Ma Trận Độ Phủ Test Theo Feature (`lib/features/*`)

| Feature | Số file Dart | Test liên quan | Trạng thái |
| :--- | :---: | :--- | :---: |
| `ai_assistant` | 11 | — | ❌ Chưa có test |
| `auth` | 21 | auth_result_model_test.dart, auth_repository_impl_test.dart, login_usecase_test.dart, login_bloc_test.dart | ✅ Đã có test |
| `favorite` | 3 | favorite_manager_test.dart | ✅ Đã có test |
| `home` | 40 | booking_model_test.dart, car_model_test.dart, home_cubit_test.dart, favorite_manager_test.dart, car_detail_spec_grid_test.dart | ✅ Đã có test |
| `onboarding` | 3 | — | ❌ Chưa có test |
| `profile` | 56 | — | ❌ Chưa có test |
| `rental` | 12 | — | ❌ Chưa có test |
| `splash` | 1 | — | ❌ Chưa có test |
| `wallet` | 24 | wallet_bloc_test.dart | ✅ Đã có test |
| `welcome` | 1 | — | ❌ Chưa có test |

---

## 6. Đề Xuất Hành Động Ưu Tiên

1. **[P0] Khắc phục logic `catch` bỏ qua kiểm tra KYC** và bảo vệ `context.mounted` sau các lời gọi `await`.
2. **[P0] Di chuyển `lib/test/` ra thư mục gốc `test/`** để `flutter test` chuẩn chạy trực tiếp và xóa 23 cảnh báo `depend_on_referenced_packages`.
3. **[P1] Khai báo `http_parser` trong `pubspec.yaml`** (hoặc dùng `DioMediaType`) và xử lý các field lỗi/tìm kiếm chưa dùng.
4. **[P1] Bổ sung test nghiệp vụ** cho các feature đang trống: `rental`, `ai_assistant`, `profile` (E-KYC & Quản lý xe chủ xe).
