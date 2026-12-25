# 08 · CarNow | Kiến trúc giải pháp và thiết kế cơ sở dữ liệu

## 1. Ranh giới và nguồn đối chiếu

**Đã quan sát** — Mã Flutter, màn hình, mô hình dữ liệu và các lời gọi HTTP trong repository. **Thiết kế đề xuất** — Phần xử lý phía máy chủ, schema MySQL và ràng buộc giao dịch bên dưới. [Đề xuất kỹ thuật](../DE_XUAT_DE_TAI_VA_YEU_CAU_NGHIEP_VU.md) nêu Spring Boot, JPA và MySQL. Workspace này không chứa mã backend hay bản xuất schema để xác nhận tên bảng vật lý, giao dịch và cấu hình triển khai.

## 2. Sơ đồ kiến trúc tổng thể

```mermaid
flowchart TB
  R[Khách thuê] --> UI
  O[Chủ xe] --> UI
  subgraph APP[Flutter Android và iOS]
    UI[Màn hình và widget] --> B[BLoC hoặc Cubit]
    B --> U[Use case và giao diện repository]
    U --> I[Repository implementation]
    I --> D[Remote data source]
    I --> L[Lưu trữ cục bộ]
  end
  subgraph API[Spring Boot dự kiến]
    C[REST Controller] --> S[Service nghiệp vụ]
    S --> J[JPA Repository]
    S --> AI[Dịch vụ tư vấn AI]
    S --> F[Kho tài liệu và ảnh]
    S --> V[Đối soát VietQR]
    J --> DB[(MySQL)]
  end
  D -->|HTTP JSON hoặc multipart| C
```

Sơ đồ thể hiện hướng gọi điển hình. Domain định nghĩa giao diện repository, tầng Data triển khai giao diện đó. Một số màn hình gọi repository trực tiếp, ví dụ [chi tiết xe](../../lib/features/home/presentation/view/car_detail/car_detail_screen.dart). Tầng trình bày nhận trạng thái tải, thành công, rỗng hoặc lỗi. Máy chủ cần quyết định quyền truy cập, tính hợp lệ của lịch và số tiền cuối cùng.

## 3. Tích hợp theo phân hệ

Các đường dẫn dưới đây là đường dẫn client tham chiếu, bỏ phần máy chủ. [ApiConstants](../../lib/shared/constants/api_constants.dart) chứa các đường dẫn dùng chung.

| FR | Điểm tích hợp | Vai trò |
|---|---|---|
| 01 | `/api/auth/register/send-otp`, `/api/auth/register/verify-otp`, `/api/auth/login` | Tạo và xác thực tài khoản |
| 02, 05 | `/api/vehicles`, `/api/vehicles/search`, `/api/vehicles/my-vehicles`, `/api/favorites` | Danh mục, xe của chủ và yêu thích |
| 03 | `/api/ai/chat` | Trả lời, gợi ý xe. [BLoC AI](../../lib/features/ai_assistant/presentation/bloc/ai_assistant_bloc.dart) xử lý thêm trường hợp thiếu thẻ |
| 04 | `/api/users/veri`, `/api/users/veri/status`, `/api/users/checkverified` | Hồ sơ và trạng thái xác minh |
| 06 | `/api/booking/status/{vehicleId}`, `/api/booking`, `/api/contracts/upload` | Khoảng đã đặt, yêu cầu, tài liệu |
| 07 | `/api/booking/renter/list`, `/api/booking/owner/list`, `/api/booking/update-status` | Danh sách theo vai trò và cập nhật trạng thái |
| 08 | `/api/my-wallet`, `/api/my-wallet/deposit`, `/api/my-wallet/history`, `/api/withdraw` | Số dư, nạp, lịch sử và rút |
| 09 | [ThemeController](../../lib/core/theme/theme_controller.dart) | Lựa chọn giao diện cục bộ |

Đối chiếu [nguồn đặt xe](../../lib/features/home/data/datasources/booking_remote_data_source.dart), [nguồn đơn chủ xe](../../lib/features/profile/data/datasources/owner_booking_remote_data_source.dart) và [nguồn ví](../../lib/features/wallet/data/datasources/wallet_remote_data_source.dart). Client chủ xe thử nhiều đường dẫn. Cần chốt đường dẫn chuẩn trước khi công bố hợp đồng API.

## 4. Trình tự duyệt đơn đề xuất

```mermaid
sequenceDiagram
  actor K as Khách
  participant A as Flutter
  participant S as API
  participant D as MySQL
  actor O as Chủ xe
  K->>A: Chọn xe và thời gian
  A->>S: Lấy lịch bận
  S-->>A: Các khoảng đã đặt
  K->>A: Xem giá và ký
  A->>S: Gửi yêu cầu có mã chống lặp
  S->>D: Kiểm tra hồ sơ, lịch, ví và ghi yêu cầu hợp lệ
  alt Không đủ điều kiện
    S-->>A: Báo nguyên nhân và không ghi cọc
  else Đủ điều kiện
    S-->>A: Trả mã đơn PENDING
    O->>S: Ký duyệt qua ứng dụng chủ xe
    S->>D: Khóa xe, đọc lại lịch và trạng thái đơn
    alt Lịch trống và đơn còn chờ
      S->>D: Ghi APPROVED và hợp đồng đã ký
      S-->>O: Xác nhận duyệt
      S-->>A: Trạng thái mới khi tải lại
    else Trùng hoặc trạng thái đã đổi
      S-->>O: Từ chối thay đổi và trả trạng thái hiện tại
    end
  end
```

Theo [màn hình chuyến thuê](../../lib/features/rental/presentation/view/rental_screen.dart), năm nhóm giao diện là Chờ xác nhận (PENDING), Đã xác nhận (APPROVED), Đang thuê (RENTING hoặc ONGOING), Hoàn thành (COMPLETED), Đã hủy (CANCELLED hoặc REJECTED). Trong mô hình đề xuất, chuẩn hóa ONGOING thành RENTING ở biên API.

```mermaid
stateDiagram-v2
  [*] --> PENDING
  PENDING --> APPROVED : Chủ ký
  PENDING --> REJECTED : Chủ từ chối
  PENDING --> CANCELLED : Khách hủy
  APPROVED --> CANCELLED : Hủy trước nhận
  APPROVED --> RENTING : Giao xe
  RENTING --> COMPLETED : Trả và tất toán
  REJECTED --> [*]
  CANCELLED --> [*]
  COMPLETED --> [*]
```

## 5. ERD logic đề xuất

```mermaid
erDiagram
  USERS ||--o{ VERIFICATIONS : submits
  USERS ||--o{ VEHICLES : owns
  VEHICLES ||--o{ VEHICLE_MEDIA : has
  USERS ||--o{ FAVORITES : saves
  VEHICLES ||--o{ FAVORITES : appears_in
  USERS ||--o{ BOOKINGS : rents
  USERS ||--o{ BOOKINGS : hosts
  VEHICLES ||--o{ BOOKINGS : reserved_for
  BOOKINGS ||--o{ CONTRACTS : versions
  BOOKINGS ||--o{ BOOKING_EVENTS : records
  USERS o|--o{ BOOKING_EVENTS : acts
  USERS ||--o| WALLETS : owns
  WALLETS ||--o{ WALLET_ENTRIES : posts
  BOOKINGS o|--o{ WALLET_ENTRIES : relates_to
  WALLETS ||--o{ PAYMENT_REQUESTS : initiates
  PAYMENT_REQUESTS o|--o{ WALLET_ENTRIES : settles
  BOOKINGS ||--o| REVIEWS : receives
```

Một người có thể vừa thuê vừa sở hữu xe. Quan hệ nhiều–nhiều người dùng và xe yêu thích đi qua FAVORITES. Một xe có nhiều đơn theo thời gian. Chủ của đơn được lưu tại lúc đặt để giữ lịch sử khi chuyển chủ.

## 6. Từ điển dữ liệu rút gọn

Quy ước MySQL đề xuất cho toàn bộ bảng là khóa chính `id BIGINT`, thời điểm `created_at DATETIME(3)` theo UTC. Khóa ngoại cùng kiểu BIGINT, dấu ? cho phép NULL. Tiền VND dùng DECIMAL(18,0), không dùng số thực. Mã trạng thái VARCHAR(32) giới hạn theo tập giá trị nghiệp vụ. Tham chiếu tệp VARCHAR(512) trỏ tới đối tượng có kiểm soát quyền đọc.

| Bảng | Khóa ngoại | Cột nghiệp vụ chính | Ràng buộc |
|---|---|---|---|
| USERS | — | email VARCHAR(254), phone VARCHAR(20), display_name VARCHAR(120), status | Email và điện thoại chuẩn hóa, duy nhất theo từng trường |
| VERIFICATIONS | user_id → USERS | status, dossier_ref, reject_reason TEXT?, submitted_at DATETIME | Giữ lịch sử nộp lại, lý do bắt buộc khi từ chối |
| VEHICLES | owner_id → USERS | plate VARCHAR(20), model VARCHAR(100), city VARCHAR(100), seats SMALLINT, transmission VARCHAR(24), fuel VARCHAR(24), daily_rate, status | Biển số chuẩn hóa duy nhất, giá và số chỗ dương |
| VEHICLE_MEDIA | vehicle_id → VEHICLES | kind VARCHAR(32), file_ref, sort_order INT | Phân biệt ảnh công khai và giấy tờ riêng |
| FAVORITES | user_id → USERS, vehicle_id → VEHICLES | created_at | Duy nhất theo cặp người và xe |
| BOOKINGS | vehicle_id → VEHICLES, renter_id và owner_id → USERS | start_at, end_at DATETIME(3), status, rental_total, deposit, cancellation_fee, refund, terms_ref, note TEXT?, request_key VARCHAR(80), version INT | start_at < end_at, cọc và phí không âm, duy nhất theo renter_id và request_key |
| CONTRACTS | booking_id → BOOKINGS | revision INT, pdf_ref, renter_signed_at và owner_signed_at DATETIME? | Duy nhất theo đơn và phiên bản, giữ bản đã ký |
| BOOKING_EVENTS | booking_id → BOOKINGS, actor_id? → USERS | old_status?, new_status, reason TEXT?, event_key VARCHAR(80) | event_key duy nhất, tác nhân rỗng cho sự kiện hệ thống |
| WALLETS | user_id → USERS | available, held, version INT | Mỗi người tối đa một ví VND, số dư không âm |
| PAYMENT_REQUESTS | wallet_id → WALLETS | kind, amount, status, external_ref VARCHAR(100)?, request_key VARCHAR(80) | Nạp hoặc rút, số tiền dương, mã yêu cầu duy nhất |
| WALLET_ENTRIES | wallet_id → WALLETS, booking_id? → BOOKINGS, payment_request_id? → PAYMENT_REQUESTS | kind, delta_available, delta_held, balance_after, event_key VARCHAR(100) | Mã bút toán duy nhất, ghi điều chỉnh bằng dòng mới |
| REVIEWS | booking_id → BOOKINGS | stars TINYINT, body TEXT? | Một đánh giá của khách mỗi đơn đã hoàn tất, từ 1 đến 5 sao |

**Ánh xạ mẫu** — [BookingModel](../../lib/features/home/data/models/booking_model.dart) nhận vehicleId, startDate, endDate, note và status. Ánh xạ lần lượt sang vehicle_id, start_at, end_at, note TEXT? và status của BOOKINGS. Không tự diễn giải thời gian thiếu múi giờ khi chưa thống nhất với backend.

## 7. Ràng buộc và kiểm tra tính nhất quán

- **Lịch** — Đề xuất khoảng nửa mở [nhận, trả). Hai khoảng giao nhau nếu giờ nhận mới nhỏ hơn giờ trả cũ và giờ trả mới lớn hơn giờ nhận cũ. Khóa cùng bản ghi xe trong giao dịch duyệt rồi đọc lại các đơn APPROVED và RENTING. Chỉ mục (vehicle_id, status, start_at, end_at) hỗ trợ truy vấn. Cần chốt có thời gian chuẩn bị giữa hai chuyến hay không.
- **Duyệt và hủy đồng thời** — So khớp trạng thái và version trong giao dịch. Nếu một bên vừa đổi trạng thái, bên còn lại phải tải lại. Không dùng mức phí cũ cho trạng thái mới.
- **Tiền** — Khi giữ cọc D, giảm available và tăng held cùng D. Khi hủy và phí F được phép áp dụng, giảm held đi D và hoàn D − F về available một lần. Khi thu cọc trực tiếp thay vì giữ, phải chọn một cơ chế ghi sổ nhất quán. D1 vẫn mở. Không đồng nhất phí hủy với tỷ lệ chia doanh thu.
- **Truy vấn** — Bổ sung chỉ mục (renter_id, created_at), (owner_id, created_at) cho đơn và (wallet_id, created_at) cho lịch sử. Không xóa dây chuyền hợp đồng hoặc bút toán khi ẩn xe.
- **Kiểm thử tích hợp** — Thử hai lượt duyệt trùng, một lần hủy cùng lúc duyệt, thông báo nạp lặp, hai giao dịch rút cùng số dư và hai khoảng liền kề. Kiểm tra trạng thái cuối, số bản ghi, số dư và lịch sử của cả hai vai trò. Đây là kế hoạch kiểm chứng cho thiết kế, chưa phải báo cáo kết quả.

---

[Tầm nhìn](01_Product_Vision.md) · [Giá trị](02_Value_Proposition.md) · [PRD](03_PRD.md) · [Hành trình](04_User_Journey_Map.md) · [Backlog](05_Product_Backlog.md) · [Nghiệm thu](06_User_Stories_Acceptance_Criteria.md) · [Figma](07_UI_UX_Prototype.md) · **8**

