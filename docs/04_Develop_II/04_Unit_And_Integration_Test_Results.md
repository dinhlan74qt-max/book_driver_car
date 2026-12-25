# 04 · CarNow | Kết quả kiểm thử

**25/12/2026 · 99/99 test Flutter đạt · 0 lỗi kiểm thử · 0 bỏ qua trong log JSON.** Đã chạy lại toàn bộ bằng `flutter test --no-pub --reporter expanded`, mã thoát 0, dòng cuối “+99: All tests passed!”. Mã nguồn cục bộ có thay đổi ngoài HEAD 99bbe47. Không gán kết quả cho bản APK cũ.

## 1. Phân loại kết quả

| Phạm vi | Số ca | Kết quả | Căn cứ |
|---|---:|---|---|
| Logic, model, BLoC, repository và nguồn dữ liệu | 70 | Đạt | Các tệp không dùng testWidgets, có dùng mock ở một số ca |
| Widget, điều hướng và smoke test | 29 | Đạt | 10 tệp có testWidgets |
| Chạy lại riêng nhóm phối hợp Flutter | 13 | 13 đạt | TC-024–028, 053–054, 090–095, đã nằm trong 99 ca |
| Tích hợp Flutter với Spring Boot và MySQL | 12 kịch bản thiết kế | 0 đã chạy trên môi trường thật trong đợt này | Chưa có bộ cấu hình thử nghiệm và dữ liệu TD đã xác nhận. Không tính tỷ lệ đạt |

Nguồn đối chiếu từng ca là [log JSON](../../qa_reports/after_cropper/flutter_test.json) và [audit](../../qa_reports/after_cropper/audit.md). Đã ghép testStart với testDone theo ID và loại các sự kiện ẩn của trình chạy. Thứ tự TC được quy ước theo đường dẫn, dòng khai báo và tên trong bản ghi. Các mã này độc lập với [58 ca đặc tả trước đây](../../qa_reports/before_fix/03_test_cases.md).

## 2. Kết quả kiểm tra phối hợp giữa các thành phần

Lượt chạy riêng đầu tiên trong sandbox quá hạn 120 giây, chưa có kết quả. Chạy lại cùng lệnh ngoài sandbox trả mã 0. Lượt toàn bộ chạy sau khi lượt riêng kết thúc. Có thể tái lập nhóm 13 ca từ thư mục gốc.

```powershell
flutter test --no-pub --reporter expanded test/data/datasources/rental_remote_data_source_test.dart test/data/datasources/wallet_auth_header_test.dart test/presentation/bloc/ai_assistant_bloc_test.dart test/presentation/widgets/entry_flow_test.dart
```

| Thành phần phối hợp | Đạt | Mức xác minh |
|---|---:|---|
| RentalRemoteDataSource, Dio và model | 3/3 | Đọc hai kiểu phản hồi và gửi lại JSON khi multipart nhận 415 mô phỏng |
| Ví, phiên và HTTP | 2/2 | Header theo trạng thái đăng nhập với dữ liệu mô phỏng |
| AI BLoC và kho xe thay thế | 2/2 | Phân giải xe, gửi lại và đặt lại hội thoại |
| Splash, onboarding, welcome và điều hướng | 6/6 | Thao tác widget với tài nguyên ngoại tuyến |

**Giới hạn** — Địa chỉ HTTP xuất hiện trong log của test mock không chứng minh có kết nối đến API đang triển khai. Không thấy thư mục integration_test trong bản Flutter đã kiểm tra. Kiểm thử tích hợp thủ công vẫn có thể thực hiện theo [12 ca IT](03_Test_Cases_And_Test_Data.md).

## 3. Sổ kết quả tích hợp hệ thống

| Mã | Trạng thái | Bằng chứng còn thiếu |
|---|---|---|
| IT-01 | Chưa chạy | Kênh OTP và phiên thử |
| IT-02 | Chưa chạy | Tập xe kỳ vọng so với phản hồi thực |
| IT-03 | Chưa chạy | Trạng thái hồ sơ trước và sau khi duyệt |
| IT-04 | Chưa chạy | Cùng mã xe phía chủ và khách |
| IT-05 | Chưa chạy | Hợp đồng thử, mã đơn và dòng bookings |
| IT-06 | Chưa chạy | Hai tài khoản tải lại cùng trạng thái |
| IT-07 | Chưa chạy | Hai lần duyệt cạnh tranh. Nhánh liền kề còn chờ D4 |
| IT-08 | Chưa chạy | Sổ hoàn cọc. Nhánh tính phí sau duyệt bị chặn bởi D1 |
| IT-09 | Chưa chạy | Tất toán, chia doanh thu và yêu cầu rút thử |
| IT-10 | Chưa chạy | Đối soát với môi trường thanh toán giả lập |
| IT-11 | Chưa chạy | Phản hồi dịch vụ AI và ID xe thực trong kho thử |
| IT-12 | Chưa chạy | Trạng thái danh sách sau khi đổi phiên |

## 4. Độ phủ và hồi quy

Tính lại theo bản ghi DA trong [LCOV đã lưu](../../qa_reports/after_cropper/lcov.info). Mẫu số loại các dòng không có bản ghi. Tỷ lệ đạt 100% của test không đồng nghĩa mọi dòng mã được chạy.

| Khu vực | Đã chạy | Dòng ghi nhận | Độ phủ |
|---|---:|---:|---:|
| core | 456 | 932 | 48,93% |
| shared | 100 | 560 | 17,86% |
| profile | 161 | 6320 | 2,55% |
| auth | 242 | 551 | 43,92% |
| favorite | 76 | 416 | 18,27% |
| home | 358 | 3096 | 11,56% |
| rental | 122 | 740 | 16,49% |
| wallet | 73 | 902 | 8,09% |
| ai_assistant | 78 | 659 | 11,84% |
| onboarding | 189 | 195 | 96,92% |
| welcome | 105 | 105 | 100,00% |
| splash | 57 | 58 | 98,28% |
| main.dart | 1 | 18 | 5,56% |
| **Tổng** | **2.018** | **14.552** | **13,87%** |

Ưu tiên bổ sung kiểm thử duyệt đơn và hồ sơ ở profile, luồng ví, ký hợp đồng và hủy chuyến. Các phân hệ có quy tắc tài chính cần tình huống biên dù độ phủ tổng tăng.

| Đợt kiểm tra | Đạt | Kết quả đáng chú ý |
|---|---:|---|
| [Sau sửa lỗi](../../qa_reports/after_fix/audit.md) | 76/76 | 47 cảnh báo |
| [Dọn cảnh báo](../../qa_reports/after_warnings/audit.md) | 78/78 | 117 info |
| [Dọn info](../../qa_reports/after_info/audit.md) | 83/83 | Analyzer không còn chẩn đoán |
| [Phân hệ và màu](../../qa_reports/12_feature_coverage_and_colors.md) | 94/94 | 12,44% LCOV, bộ quét riêng còn hai cờ P0 |
| [Cắt ảnh](../../qa_reports/13_cropper_qa.md) | 99/99 | 13,87% LCOV, P0/P1/P2 đều bằng 0 |

## 5. Danh mục kết quả tự động theo tệp

Mở liên kết trong tiêu đề để xem trực tiếp dữ liệu đầu vào và câu lệnh kiểm tra. Tên ca giữ nguyên theo trình chạy. Kết quả dưới đây thuộc đợt after_cropper.

### 1. [validator_helper_test.dart](../../test/core/helpers/validator_helper_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-001 | ValidatorHelper - Email Validation nên trả về true khi email đúng định dạng tiêu chuẩn | Đạt |
| TC-002 | ValidatorHelper - Email Validation nên trả về false khi email thiếu ký tự @ hoặc sai tên miền | Đạt |
| TC-003 | ValidatorHelper - Email Validation nên trả về false khi email rỗng hoặc chứa khoảng trắng | Đạt |
| TC-004 | ValidatorHelper - Phone Number Validation nên trả về true với số điện thoại Việt Nam hợp lệ (10 chữ số, bắt đầu bằng 0) | Đạt |
| TC-005 | ValidatorHelper - Phone Number Validation nên trả về false khi không bắt đầu bằng số 0 | Đạt |
| TC-006 | ValidatorHelper - Phone Number Validation nên trả về false khi độ dài khác 10 chữ số | Đạt |
| TC-007 | ValidatorHelper - Phone Number Validation nên trả về false khi chuỗi rỗng hoặc chứa ký tự đặc biệt | Đạt |
| TC-008 | ValidatorHelper - License Plate Validation nên trả về true khi biển số xe đúng định dạng | Đạt |
| TC-009 | ValidatorHelper - License Plate Validation nên trả về false khi biển số xe không hợp lệ | Đạt |

### 2. [vehicle_image_cropper_test.dart](../../test/core/helpers/vehicle_image_cropper_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-010 | Back during export cannot dismiss a second route | Đạt |
| TC-011 | Cancel discards the image and keeps the picker | Đạt |
| TC-012 | Confirm returns a 1000 x 625 PNG at the default ratio | Đạt |
| TC-013 | Export failure returns null without popping the picker | Đạt |
| TC-014 | Invalid image closes only the cropper and returns null | Đạt |

### 3. [vehicle_price_formatter_helper_test.dart](../../test/core/helpers/vehicle_price_formatter_helper_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-015 | VehiclePriceFormatterHelper parsePriceInput nên bóc tách chính xác số từ chuỗi định dạng tiền tệ | Đạt |
| TC-016 | VehiclePriceFormatterHelper formatPriceInput nên định dạng số thành chuỗi phân cách hàng nghìn | Đạt |
| TC-017 | VehiclePriceFormatterHelper formatCurrency nên trả về "0" khi đầu vào rỗng hoặc bằng 0 | Đạt |

### 4. [permission_test.dart](../../test/core/permission_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-018 | Leaving screen cancels pending camera permission flow | Đạt |

### 5. [session_test.dart](../../test/core/session_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-019 | Migrates legacy session and KYC, logout retains welcome flag | Đạt |
| TC-020 | Updating profile preserves secure token and logout wins concurrent update | Đạt |

### 6. [theme_transition_test.dart](../../test/core/theme_transition_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-021 | reveals both themes and removes the old frame | Đạt |
| TC-022 | skips the reveal when system mode has the same brightness | Đạt |
| TC-023 | switches instantly when animations are disabled | Đạt |

### 7. [rental_remote_data_source_test.dart](../../test/data/datasources/rental_remote_data_source_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-024 | Rental history parses dates, price and vehicle (wrapped: false) | Đạt |
| TC-025 | Rental history parses dates, price and vehicle (wrapped: true) | Đạt |
| TC-026 | Cancellation retries unsupported multipart as JSON with trimmed reason | Đạt |

### 8. [wallet_auth_header_test.dart](../../test/data/datasources/wallet_auth_header_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-027 | Wallet includes Authorization only when present (signed in: false) | Đạt |
| TC-028 | Wallet includes Authorization only when present (signed in: true) | Đạt |

### 9. [auth_result_model_test.dart](../../test/data/models/auth_result_model_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-029 | UserModel - fromJson nên deserialize thành công từ JSON đầy đủ | Đạt |
| TC-030 | UserModel - fromJson nên tương thích khi key là userId hoặc user_id và role mặc định là user | Đạt |
| TC-031 | AuthResultModel - fromJson nên deserialize trọn vẹn đối tượng auth chứa token và user lồng nhau | Đạt |
| TC-032 | AuthResultModel - fromJson nên gán token_type mặc định Bearer khi trường này bị thiếu | Đạt |

### 10. [booking_model_test.dart](../../test/data/models/booking_model_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-033 | BookingModel - fromJson nên deserialize thành công với JSON hợp lệ | Đạt |
| TC-034 | BookingModel - fromJson nên sử dụng các fallback khi các trường quan trọng bị null hoặc rỗng | Đạt |
| TC-035 | BookingModel - fromJson nên ép kiểu an toàn khi id hoặc vehicleId là chuỗi ký tự | Đạt |

### 11. [car_model_test.dart](../../test/data/models/car_model_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-036 | CarModel - fromJson nên deserialize thành công với JSON đầy đủ dữ liệu và nested address Map | Đạt |
| TC-037 | CarModel - fromJson nên gán giá trị mặc định (fallback) cho seats, rating và chuỗi rỗng khi JSON thiếu trường | Đạt |
| TC-038 | CarModel - fromJson nên xử lý address dạng String thay vì Map | Đạt |
| TC-039 | CarModel - fromJson nên tự động ép kiểu linh hoạt khi id, pricePerDay hoặc distance là chuỗi số | Đạt |


### 12. [deposit_result_model_test.dart](../../test/data/models/deposit_result_model_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-040 | VietQR preserves codes with leading zeros | Đạt |
| TC-041 | Reject malformed VietQR {} | Đạt |
| TC-042 | Reject malformed VietQR {qrCodeUrl: 42, transactionCode: a} | Đạt |
| TC-043 | Reject malformed VietQR {qrCodeUrl: broken, transactionCode: a} | Đạt |
| TC-044 | Reject malformed VietQR {qrCodeUrl: https://example.org/qr.png, transactionCode:  } | Đạt |
| TC-045 | Reject malformed VietQR {qrCodeUrl: null, transactionCode: a} | Đạt |

### 13. [auth_repository_impl_test.dart](../../test/data/repositories/auth_repository_impl_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-046 | AuthRepositoryImpl - login nên trả về AuthResultEntity khi DataSource gọi đăng nhập thành công | Đạt |
| TC-047 | AuthRepositoryImpl - login nên ném ngoại lệ khi DataSource đăng nhập thất bại | Đạt |
| TC-048 | AuthRepositoryImpl - sendOtp & verifyOtp nên chuyển đổi Entity thành Model và trả về thông điệp OTP thành công | Đạt |
| TC-049 | AuthRepositoryImpl - sendOtp & verifyOtp nên truyền đúng tham số email và otpCode khi xác thực OTP | Đạt |

### 14. [verification_repository_test.dart](../../test/data/repositories/verification_repository_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-050 | Offline cached verification can be displayed but cannot authorize registration | Đạt |

### 15. [login_usecase_test.dart](../../test/domain/usecases/login_usecase_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-051 | nên gọi login từ repository và trả về AuthResultEntity | Đạt |
| TC-052 | nên chuyển tiếp exception khi repository thất bại | Đạt |

### 16. [ai_assistant_bloc_test.dart](../../test/presentation/bloc/ai_assistant_bloc_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-053 | Empty recommendations resolve repeated car IDs only once | Đạt |
| TC-054 | Retry clears the connection error, reset clears the query | Đạt |

### 17. [home_cubit_test.dart](../../test/presentation/bloc/home_cubit_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-055 | trạng thái ban đầu phải là HomeInitial | Đạt |
| TC-056 | HomeCubit - fetchCars nên phát ra [HomeLoading, HomeLoaded] với danh sách đã sắp xếp đúng khoảng cách và đánh giá | Đạt |
| TC-057 | HomeCubit - fetchCars nên phát ra [HomeLoading, HomeError] khi repository ném ngoại lệ | Đạt |
| TC-058 | HomeCubit - searchCars nên phát ra [HomeLoading, HomeLoaded] khi tìm kiếm thành công | Đạt |

### 18. [login_bloc_test.dart](../../test/presentation/bloc/login_bloc_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-059 | trạng thái ban đầu phải là LoginInitial | Đạt |
| TC-060 | nên phát ra [LoginLoading, LoginSuccess] và lưu session khi đăng nhập thành công | Đạt |
| TC-061 | nên phát ra [LoginLoading, LoginFailure] khi usecase ném ngoại lệ | Đạt |

### 19. [wallet_bloc_test.dart](../../test/presentation/bloc/wallet_bloc_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-062 | trạng thái ban đầu phải là WalletInitial | Đạt |
| TC-063 | nên phát ra [WalletLoading, WalletLoaded] khi lấy ví và lịch sử thành công | Đạt |
| TC-064 | nên phát ra [WalletLoading, WalletLoaded] với history rỗng khi getMyWalletHistory lỗi | Đạt |
| TC-065 | nên phát ra [WalletLoading, WalletFailure] khi getMyWallet ném ngoại lệ | Đạt |
| TC-066 | WalletTransactionEntity type and credit tests RENT_RECEIVE (Chủ xe nhận tiền thuê) phải là isCredit = true (Cộng tiền) | Đạt |
| TC-067 | WalletTransactionEntity type and credit tests RENT_PAYMENT (Khách thanh toán tiền thuê) phải là isCredit = false (Trừ tiền) | Đạt |
| TC-068 | WalletTransactionEntity type and credit tests DEPOSIT (Nạp tiền) phải là isCredit = true (Cộng tiền) | Đạt |
| TC-069 | WalletTransactionEntity type and credit tests WITHDRAW (Rút tiền) phải là isCredit = false (Trừ tiền) | Đạt |
| TC-070 | WalletTransactionEntity type and credit tests REFUND (Hoàn tiền) phải là isCredit = true (Cộng tiền) | Đạt |

### 20. [favorite_manager_test.dart](../../test/presentation/managers/favorite_manager_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-071 | FavoriteManager - isFavorite nên trả về false khi vehicleId là null hoặc không hợp lệ | Đạt |
| TC-072 | FavoriteManager - isFavorite nên trả về true khi xe đã nằm trong danh sách yêu thích | Đạt |
| TC-073 | FavoriteManager - loadFavorites nên nạp danh sách xe và cập nhật favoriteIds thành công | Đạt |
| TC-074 | FavoriteManager - loadFavorites nên bắt lỗi và lưu errorMessage khi API getFavorites ném ngoại lệ | Đạt |
| TC-075 | FavoriteManager - toggleFavorite & removeFavorite nên thêm xe vào yêu thích ngay tức thì (Optimistic UI) | Đạt |
| TC-076 | FavoriteManager - toggleFavorite & removeFavorite nên xóa xe khỏi yêu thích khi gọi toggleFavorite lần 2 | Đạt |
| TC-077 | FavoriteManager - toggleFavorite & removeFavorite nên xóa xe trực tiếp khi gọi removeFavorite | Đạt |
| TC-078 | FavoriteManager - toggleFavorite & removeFavorite nên giữ lại trạng thái optimistic khi server lỗi nếu persistOptimisticOnFailure = true | Đạt |
| TC-079 | FavoriteManager - toggleFavorite & removeFavorite nên rollback trạng thái optimistic và ném lỗi khi server lỗi nếu persistOptimisticOnFailure = false | Đạt |

### 21. [app_button_test.dart](../../test/presentation/widgets/app_button_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-080 | AppButton Widget Test không nên trigger callback khi nút ở trạng thái disabled (onPressed null) | Đạt |
| TC-081 | AppButton Widget Test nên hiển thị CircularProgressIndicator và không thể nhấn khi isLoading = true | Đạt |
| TC-082 | AppButton Widget Test nên hiển thị đúng icon khi truyền vào | Đạt |
| TC-083 | AppButton Widget Test nên hiển thị đúng text và trigger callback khi được nhấn | Đạt |

### 22. [app_status_badge_test.dart](../../test/presentation/widgets/app_status_badge_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-084 | AppStatusBadge Widget Test hiển thị badge "Chờ duyệt" khi trạng thái là PENDING | Đạt |
| TC-085 | AppStatusBadge Widget Test hiển thị badge "Khả dụng" khi trạng thái là AVAILABLE | Đạt |
| TC-086 | AppStatusBadge Widget Test hiển thị badge fallback "Đang chờ duyệt" khi trạng thái là null hoặc chuỗi rỗng | Đạt |

### 23. [car_detail_date_picker_sheet_test.dart](../../test/presentation/widgets/car_detail_date_picker_sheet_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-087 | Date picker preserves price and selected range in Brightness.dark | Đạt |
| TC-088 | Date picker preserves price and selected range in Brightness.light | Đạt |

### 24. [car_detail_spec_grid_test.dart](../../test/presentation/widgets/car_detail_spec_grid_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-089 | CarDetailSpecGrid Widget Test nên render đầy đủ danh sách thông số kỹ thuật xe | Đạt |

### 25. [entry_flow_test.dart](../../test/presentation/widgets/entry_flow_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-090 | Onboarding advances to last page before saving completion | Đạt |
| TC-091 | Skip records onboarding once and replaces the route | Đạt |
| TC-092 | Splash routes signed-out users by welcome history (seen: false) | Đạt |
| TC-093 | Splash routes signed-out users by welcome history (seen: true) | Đạt |
| TC-094 | Welcome opens the selected form and supports back (register: false) | Đạt |
| TC-095 | Welcome opens the selected form and supports back (register: true) | Đạt |

### 26. [vehicle_registration_visual_test.dart](../../test/presentation/widgets/vehicle_registration_visual_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-096 | Registration title retains original border and shadow alpha | Đạt |
| TC-097 | Vehicle illustration mirrors only the horizontal axis (flip: false) | Đạt |
| TC-098 | Vehicle illustration mirrors only the horizontal axis (flip: true) | Đạt |

### 27. [widget_test.dart](../../test/widget_test.dart)

| Mã | Tên ca | Kết quả |
|---|---|---|
| TC-099 | App smoke test | Đạt |

---

[MVP](01_Core_MVP_Features.md) · [Tích hợp](02_Integrated_Frontend_And_Backend.md) · [Ca và dữ liệu](03_Test_Cases_And_Test_Data.md) · **4** · [Cập nhật kỹ thuật](05_Updated_Technical_Documentation.md)
