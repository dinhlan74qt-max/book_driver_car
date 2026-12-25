# Checklist Kiểm Thử & Soát Lỗi Source Code Flutter/Dart

Tài liệu hướng dẫn QA Agent phân loại mức độ nghiêm trọng khi đọc mã nguồn và phân tích kết quả `flutter analyze` / `flutter test`.

---

## 🔴 P0 — Lỗi Nghiêm Trọng (Security, Logic Bypass, Crash Runtime, Broken Test Suite)

1. **Vượt rào kiểm tra quyền/xác thực khi có ngoại lệ (`Swallowed Exception Before Navigation`):**
   - Dấu hiệu: Trong khối `try { checkKyc/checkAuth... } catch (e) { debugPrint(...); }` không có `return` hoặc `throw`/`rethrow`, và ngay sau khối `catch` lại gọi `Navigator.push(...)` hoặc thực thi hành động nhạy cảm.
   - Hậu quả: Khi mất mạng hoặc API lỗi, người dùng chưa định danh vẫn vào được màn hình tạo xe / đặt xe / thanh toán.
2. **Dùng `BuildContext` sau `await` không kiểm tra `mounted` (`use_build_context_synchronously`):**
   - Hậu quả: Crash app với lỗi *"Looking up a deactivated widget's ancestor is unsafe"* nếu người dùng thoát màn hình trong lúc API/Picker đang xử lý.
   - Chuẩn sửa: Luôn thêm `if (!context.mounted) return;` (hoặc `if (!mounted) return;` trong `State`) ngay sau `await` trước khi đụng tới `context`, `Navigator`, `AppToast.show`, `context.read`.
3. **Dùng `return` bên trong khối `finally` (`control_flow_in_finally`):**
   - Hậu quả: Có thể nuốt mất exception thật hoặc gây hành vi thoát hàm bất thường.
   - Chuẩn sửa: Dùng `if (mounted) { setState(...); }` thay vì `if (!mounted) return;`.
4. **Đặt nhầm thư mục test bên trong `lib/` (`lib/test/` thay vì `test/` ở root):**
   - Hậu quả: Lệnh chuẩn `flutter test` thất bại (`Test directory "test" not found.`), tăng kích thước bundle và gây hàng loạt lỗi `depend_on_referenced_packages` do code `lib/` import `flutter_test`/`mocktail`.
5. **Lỗi biên dịch hoặc Test case thất bại (`analyze error` / `test FAIL`).**

---

## 🟠 P1 — Lỗi Cao (Rủi ro Build, Sai lệch Dữ liệu, Thiếu Độ Phủ Nghiệp Vụ)

1. **Import ngầm thư viện chưa khai báo trong `pubspec.yaml` (`depend_on_referenced_packages`):**
   - Ví dụ: `import 'package:http_parser/http_parser.dart';` khi `http_parser` chỉ là dependency gián tiếp của `dio`/`http`. Rất dễ vỡ build khi cập nhật package.
2. **Biến/field quản lý lỗi hoặc chống race-condition không được sử dụng (`unused_field`):**
   - Ví dụ: `_searchRequestId`, `_searchError`, `_errorMessage` khai báo nhưng không đọc → chức năng chống trùng request tìm kiếm hoặc hiển thị lỗi thực chất đang bị bỏ dở.
3. **Thiếu độ phủ test ở các luồng nghiệp vụ sinh tiền & pháp lý (đối chiếu PRD):**
   - Đặt xe & Hợp đồng điện tử 2 chiều (`booking_contract_flow.dart`, `owner_booking_contract_approval_screen.dart`).
   - Chính sách hủy đơn & hoàn tiền (hủy trước duyệt hoàn 100%, hủy sau duyệt phạt 30% hoàn 70%).
   - Xác thực E-KYC 6 bước & Nạp ví VietQR.
   - Trợ lý AI tìm xe (bao gồm fallback Dual-layer Resolution).
4. **Thiếu `timeout` hoặc parse kiểu số không an toàn trên Remote DataSource:**
   - API trả về `int`/`double`/`String` không đồng nhất hoặc không có fallback khi JSON null.

---

## 🟡 P2 — Nợ Kỹ Thuật & Bảo Trì (Code Quality & Design System)

1. **Code thừa (`unused_element`, `unused_local_variable`, `unused_import`, `unused_element_parameter`):**
   - Làm phình kích thước codebase, gây hiểu nhầm cho lập trình viên mới bảo trì.
2. **API đã lỗi thời (`deprecated_member_use`):**
   - Ví dụ: `.withOpacity()` (nên thay bằng `.withValues(alpha: ...)`), `axisAlignment` (dùng `alignment`).
3. **Hardcode màu sắc (`Color(0x...)`) ngoài thư mục `lib/core/theme/`:**
   - Phá vỡ tính nhất quán Dual-Theme (Light/Dark Mode) đã thiết kế trong `AppColors` / `CarNowThemeColors`.
4. **Gọi `print()` trong production code (`avoid_print`):**
   - Nên thay bằng `debugPrint()` hoặc logger có điều kiện để tránh rò rỉ log nhạy cảm ở bản release.
