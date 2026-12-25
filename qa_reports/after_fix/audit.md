# BÁO CÁO KIỂM THỬ TỰ ĐỘNG TỪ SOURCE CODE — CARNOW

- **Thời gian thực hiện:** `2026-12-25 16:01:36`
- **Dự án:** `book_drive_car` ([D:/DACN2/book_drive_car](../../))
- **Trạng thái tổng quan:** **PASS**
- **Agent Skill thực thi:** `auto-qa-tester` (Static Code Scanner + `flutter analyze` + `flutter test` tuần tự)

---

## 1. Tóm Tắt Điều Hành (Executive Summary)

- **Số file Dart sản phẩm (`lib/`):** `207` file
- **Số file Test (`*_test.dart`):** `27` file
- **Kết quả `flutter analyze`:** `0` issues (`0` errors, `0` warnings, `0` infos)
- **Kết quả `flutter test`:** `99/99` PASS, `0` FAIL, `0` SKIP
- **Tổng hợp phát hiện từ code:** **P0:** `0` | **P1:** `0` | **P2:** `0`

---

## 2. Kết Quả Static Analysis (`flutter analyze`)

- **Lệnh:** `D:\flutter\bin\flutter.bat analyze` | **Exit code:** `0` | **Thời gian:** `17.07s` | **Timeout:** `False`
- **Log đầy đủ:** [flutter_analyze.log](flutter_analyze.log)

| Mức độ | Rule | Số lượng |
| :---: | :--- | :---: |
| `ok` | Không có issue nào | 0 |

---

## 3. Kết Quả Kiểm Thử Tự Động (`flutter test --reporter expanded`)

- **Lệnh thực thi thực tế:** `D:\flutter\bin\flutter.bat test --reporter expanded --file-reporter json:qa_reports/after_fix/flutter_test.json` | **Exit code:** `0` | **Thời gian:** `23.98s` | **Timeout:** `False`
- **Log đầy đủ:** [flutter_test.log](flutter_test.log)

| File Test | Pass | Fail | Skip |
| :--- | :---: | :---: | :---: |
| [test/core/helpers/validator_helper_test.dart](../../test/core/helpers/validator_helper_test.dart) | 9 | 0 | 0 |
| [test/core/helpers/vehicle_image_cropper_test.dart](../../test/core/helpers/vehicle_image_cropper_test.dart) | 5 | 0 | 0 |
| [test/core/helpers/vehicle_price_formatter_helper_test.dart](../../test/core/helpers/vehicle_price_formatter_helper_test.dart) | 3 | 0 | 0 |
| [test/core/permission_test.dart](../../test/core/permission_test.dart) | 1 | 0 | 0 |
| [test/core/session_test.dart](../../test/core/session_test.dart) | 2 | 0 | 0 |
| [test/core/theme_transition_test.dart](../../test/core/theme_transition_test.dart) | 3 | 0 | 0 |
| [test/data/datasources/rental_remote_data_source_test.dart](../../test/data/datasources/rental_remote_data_source_test.dart) | 3 | 0 | 0 |
| [test/data/datasources/wallet_auth_header_test.dart](../../test/data/datasources/wallet_auth_header_test.dart) | 2 | 0 | 0 |
| [test/data/models/auth_result_model_test.dart](../../test/data/models/auth_result_model_test.dart) | 4 | 0 | 0 |
| [test/data/models/booking_model_test.dart](../../test/data/models/booking_model_test.dart) | 3 | 0 | 0 |
| [test/data/models/car_model_test.dart](../../test/data/models/car_model_test.dart) | 4 | 0 | 0 |
| [test/data/models/deposit_result_model_test.dart](../../test/data/models/deposit_result_model_test.dart) | 6 | 0 | 0 |
| [test/data/repositories/auth_repository_impl_test.dart](../../test/data/repositories/auth_repository_impl_test.dart) | 4 | 0 | 0 |
| [test/data/repositories/verification_repository_test.dart](../../test/data/repositories/verification_repository_test.dart) | 1 | 0 | 0 |
| [test/domain/usecases/login_usecase_test.dart](../../test/domain/usecases/login_usecase_test.dart) | 2 | 0 | 0 |
| [test/presentation/bloc/ai_assistant_bloc_test.dart](../../test/presentation/bloc/ai_assistant_bloc_test.dart) | 2 | 0 | 0 |
| [test/presentation/bloc/home_cubit_test.dart](../../test/presentation/bloc/home_cubit_test.dart) | 4 | 0 | 0 |
| [test/presentation/bloc/login_bloc_test.dart](../../test/presentation/bloc/login_bloc_test.dart) | 3 | 0 | 0 |
| [test/presentation/bloc/wallet_bloc_test.dart](../../test/presentation/bloc/wallet_bloc_test.dart) | 9 | 0 | 0 |
| [test/presentation/managers/favorite_manager_test.dart](../../test/presentation/managers/favorite_manager_test.dart) | 9 | 0 | 0 |
| [test/presentation/widgets/app_button_test.dart](../../test/presentation/widgets/app_button_test.dart) | 4 | 0 | 0 |
| [test/presentation/widgets/app_status_badge_test.dart](../../test/presentation/widgets/app_status_badge_test.dart) | 3 | 0 | 0 |
| [test/presentation/widgets/car_detail_date_picker_sheet_test.dart](../../test/presentation/widgets/car_detail_date_picker_sheet_test.dart) | 2 | 0 | 0 |
| [test/presentation/widgets/car_detail_spec_grid_test.dart](../../test/presentation/widgets/car_detail_spec_grid_test.dart) | 1 | 0 | 0 |
| [test/presentation/widgets/entry_flow_test.dart](../../test/presentation/widgets/entry_flow_test.dart) | 6 | 0 | 0 |
| [test/presentation/widgets/vehicle_registration_visual_test.dart](../../test/presentation/widgets/vehicle_registration_visual_test.dart) | 3 | 0 | 0 |
| [test/widget_test.dart](../../test/widget_test.dart) | 1 | 0 | 0 |
| **TỔNG CỘNG** | **99** | **0** | **0** |

---

## 4. Danh Sách Bug & Rủi Ro Phát Hiện Từ Source Code

### 🔴 Mức độ P0 (Nghiêm trọng — Nghiệp vụ / Crash Runtime / Cấu trúc Test)
- Không phát hiện lỗi P0 nào.

### 🟠 Mức độ P1 (Cao — Phụ thuộc gói, State bỏ dở & Thiếu Test Coverage)
- Không phát hiện vấn đề P1 nào.

### 🟡 Mức độ P2 (Trung bình — Nợ kỹ thuật & Design System)
- **Hardcode màu `Color(0x...)` ngoài `lib/core/theme/`:** `0` lần trên `0` file.

---

## 5. Ma Trận Độ Phủ Test Theo Feature (`lib/features/*`)

| Feature | Số file Dart | Test liên quan | Trạng thái |
| :--- | :---: | :--- | :---: |
| `ai_assistant` | 11 | [ai_assistant_bloc_test.dart](../../test/presentation/bloc/ai_assistant_bloc_test.dart) | ✅ Đã có test |
| `auth` | 21 | [auth_result_model_test.dart](../../test/data/models/auth_result_model_test.dart), [auth_repository_impl_test.dart](../../test/data/repositories/auth_repository_impl_test.dart), [login_usecase_test.dart](../../test/domain/usecases/login_usecase_test.dart), [login_bloc_test.dart](../../test/presentation/bloc/login_bloc_test.dart), [entry_flow_test.dart](../../test/presentation/widgets/entry_flow_test.dart) | ✅ Đã có test |
| `favorite` | 3 | [favorite_manager_test.dart](../../test/presentation/managers/favorite_manager_test.dart) | ✅ Đã có test |
| `home` | 40 | [booking_model_test.dart](../../test/data/models/booking_model_test.dart), [car_model_test.dart](../../test/data/models/car_model_test.dart), [verification_repository_test.dart](../../test/data/repositories/verification_repository_test.dart), [ai_assistant_bloc_test.dart](../../test/presentation/bloc/ai_assistant_bloc_test.dart), [home_cubit_test.dart](../../test/presentation/bloc/home_cubit_test.dart), [favorite_manager_test.dart](../../test/presentation/managers/favorite_manager_test.dart), [car_detail_date_picker_sheet_test.dart](../../test/presentation/widgets/car_detail_date_picker_sheet_test.dart), [car_detail_spec_grid_test.dart](../../test/presentation/widgets/car_detail_spec_grid_test.dart) | ✅ Đã có test |
| `onboarding` | 3 | [entry_flow_test.dart](../../test/presentation/widgets/entry_flow_test.dart) | ✅ Đã có test |
| `profile` | 56 | [session_test.dart](../../test/core/session_test.dart), [verification_repository_test.dart](../../test/data/repositories/verification_repository_test.dart), [vehicle_registration_visual_test.dart](../../test/presentation/widgets/vehicle_registration_visual_test.dart) | ✅ Đã có test |
| `rental` | 12 | [rental_remote_data_source_test.dart](../../test/data/datasources/rental_remote_data_source_test.dart) | ✅ Đã có test |
| `splash` | 1 | [entry_flow_test.dart](../../test/presentation/widgets/entry_flow_test.dart) | ✅ Đã có test |
| `wallet` | 24 | [wallet_auth_header_test.dart](../../test/data/datasources/wallet_auth_header_test.dart), [deposit_result_model_test.dart](../../test/data/models/deposit_result_model_test.dart), [wallet_bloc_test.dart](../../test/presentation/bloc/wallet_bloc_test.dart) | ✅ Đã có test |
| `welcome` | 1 | [entry_flow_test.dart](../../test/presentation/widgets/entry_flow_test.dart) | ✅ Đã có test |

---

## 6. Đối chiếu sau kiểm thử

Đã thay phần khuyến nghị mặc định của script bằng kết quả [đối chiếu hai cảnh báo P0](README.md). Không có phát hiện P0, P1 hoặc P2 trong lần quét này. Kết quả phân tích, số liệu kiểm thử và quy tắc quét được giữ nguyên.

