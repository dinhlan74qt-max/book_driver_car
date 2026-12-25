# CarNow — Bảng màu Design System

Tài liệu này tổng hợp token màu nền tảng từ `lib/core/theme/app_colors.dart` và đối chiếu cách màu được dùng trong giao diện. Phần lịch đặt xe tách riêng ngày đã kín khỏi trạng thái đơn đặt vì hai khái niệm này không đồng nghĩa.

## 1. Hướng thị giác

CarNow dùng hướng **Deep Rich Navy + Bold Amber Orange**: navy cho thương hiệu và hành động chính, cam cho điểm nhấn/chờ xử lý; nền sáng trắng và xám xanh nhẹ. Ứng dụng hỗ trợ light mode và dark mode.

## 2. Màu thương hiệu

| Token | HEX | Vai trò |
|---|---|---|
| Primary / Luxury Navy | `#0E3A5D` | CTA, ngày bắt đầu trong lịch, liên kết và đơn đã xác nhận |
| Primary Dark | `#09253A` | Navy đậm, chiều sâu và shadow |
| Primary Light | `#1B4F72` | Navy sáng |
| Primary Container | `#DCEAF5` | Nền xanh nhạt |
| Secondary | `#4A5C6F` | Slate phụ |
| Secondary Container | `#D9E1E8` | Nền phụ |
| Accent / Accent Warm | `#E86000` | Cam nhấn, trạng thái chờ ở danh sách thuê |
| Accent Light | `#FF7A00` | Cam sáng |
| Accent Container | `#FFEAD4` | Nền cam nhạt |

## 3. Nền, bề mặt, chữ và viền

| Vai trò | Light | Dark | Ghi chú |
|---|---|---|---|
| Canvas / background | `#F1F5F9` adaptive / `#FAFBFC` legacy | `#0B0E14` adaptive / `#0B0E13` legacy | Ưu tiên cặp adaptive trong trang design system |
| Surface / card | `#FFFFFF` | `#1E293B` adaptive / `#151C26` legacy | Card chính |
| Surface secondary | `#F3F5F8` | `#1D2633` | Input, vùng phụ |
| Surface subtle | `#F8FAFC` | `#0F172A` | Bề mặt ít nổi bật |
| Border | `#E2E8F0` adaptive / `#E6EBF1` legacy | `#334155` adaptive / `#263345` legacy | Viền, phân tách |
| Divider | `#EBEEF3` | `#334155` | Đường phân cách |
| Text primary | `#0F172A` adaptive / `#0F1216` legacy | `#F8FAFC` adaptive / `#F2F4F7` legacy | Tiêu đề và nội dung chính |
| Text secondary | `#475569` adaptive / `#525C68` legacy | `#94A3B8` adaptive / `#94A0B2` legacy | Nội dung phụ |
| Text muted | `#8A94A0` | `#657182` | Placeholder, nội dung ít ưu tiên |
| Text disabled | `#BCC4CE` | — | Không tương tác |

**Lưu ý nguồn:** Có hai nhóm token gần nhau nhưng không trùng hoàn toàn. `canvas/card/textMain/cardBorder` dùng trong `CarNowThemeColors`; `background/surface/textPrimary/border` là token legacy. Nên thể hiện nhóm adaptive làm bảng chính và ghi legacy là alias/biến thể để tránh hai palette cạnh tranh.

## 4. Semantic colors

| Token | Light | Dark | Ý nghĩa |
|---|---|---|---|
| Success | `#177A4C` | `#38B87C` | Thành công; màn thuê hiện dùng cho trạng thái đang thuê |
| Success light | `#E4F4EC` | — | Nền thành công |
| Warning | `#D96000` | `#F59E0B` | Cảnh báo/chờ xử lý |
| Warning light | `#FFF0E0` | — | Nền cảnh báo |
| Danger | `#C73434` | `#F05252` | Hủy, từ chối, lỗi |
| Danger light | `#FDE8E8` | — | Nền lỗi/ngày không khả dụng |
| Info | `#0E3A5D` | — | Thông tin; light trùng primary |
| Info light | `#DCEAF5` | — | Nền thông tin |

## 5. Lịch đặt xe: màu hiện tại

Trong `car_detail_date_picker_sheet.dart`, lịch dùng các màu sau. HEX tint dưới đây là xấp xỉ khi alpha được vẽ trên nền trắng; muốn tái hiện đúng cần giữ opacity trong source.

| Trạng thái ngày | Nền/viền hiện tại | Chữ | Cách thể hiện |
|---|---|---|---|
| Ngày bắt đầu được chọn | Primary `#0E3A5D` | Trắng `#FFFFFF` | Hình tròn navy, chữ đậm; đầu khoảng thuê |
| Ngày kết thúc được chọn | Danger `#C73434` | Trắng `#FFFFFF` | Hình tròn đỏ, chữ đậm; cuối khoảng thuê |
| Ngày giữa hai mốc đang chọn | Primary 12% opacity (xấp xỉ `#E3E9ED`) | Primary `#0E3A5D` | Ô bo góc, nối khoảng thuê đang chọn |
| Ngày đã có lịch / bị khóa | Danger 10% opacity (xấp xỉ `#F8E8E8`), viền Danger 35% | Danger 65% opacity | Nền đỏ rất nhạt, có viền; không thể chọn; legend “Ngày đã có lịch” |
| Hôm nay | Không tô nền, viền Primary 50% | Primary `#0E3A5D` | Viền tròn để nhận biết ngày hiện tại |
| Ngoài phạm vi / vô hiệu hóa | Không có nền riêng | Chữ bị giảm opacity 35% | Không thể chọn |

### Cách đọc lịch nhanh

- **Navy tròn:** ngày bắt đầu.
- **Đỏ tròn:** ngày kết thúc.
- **Nền navy nhạt:** các ngày ở giữa khoảng đang chọn.
- **Nền đỏ rất nhạt + viền đỏ:** ngày đã có lịch, không chọn được.
- **Viền navy, không tô nền:** hôm nay.
- Ngày đã có lịch được xét trước start/end trong code; vì vậy ngày bị khóa vẫn giữ kiểu đỏ nhạt và disabled.

### Quy tắc trình bày đề xuất

Giữ họ màu lịch đang dùng nhưng tách **availability** khỏi **booking status**:

1. Lịch availability: ngày đã có lịch dùng nền `Danger Light #FDE8E8`, viền `Danger #C73434` khoảng 35%, kèm legend/nhãn và disabled. Mã hiện tại dùng `Danger` ở opacity 10% (xấp xỉ `#F8E8E8`), do đó dùng token light đặc sẽ nhất quán hơn với bảng semantic nhưng không giống pixel hiện tại.
2. Booking status: dùng màu theo bước xử lý ở mục kế tiếp, luôn kèm nhãn và icon. Không tô toàn bộ khoảng ngày bằng màu trạng thái của đơn.

Ngày đã kín không phải một đơn “đang thuê”; đơn hoàn tất cũng không tự động có nghĩa ngày đó còn hay hết chỗ. Availability biểu thị khả năng đặt xe, còn status biểu thị vòng đời đơn.

## 6. Trạng thái đơn đặt và cách phân biệt

Source có hai palette đang tồn tại:

- `owner_booking_status.dart` enum: pending `#FFA000`, approved `#1976D2`, rejected `#D32F2F`, renting `#7B1FA2`, completed `#388E3C`, cancelled `#757575`.
- `rental_screen.dart` danh sách thuê: pending `AppColors.accent #E86000`, approved `primary #0E3A5D`, renting/ongoing `success #177A4C`, completed `textSecondary #525C68`, cancelled/rejected `danger #C73434`.

Để mô tả giao diện danh sách thuê hiện tại, dùng cột thứ ba. Cột cuối là hướng chuẩn hóa design system, giữ ý nghĩa semantic nhất quán.

| Backend status | Nhãn UI | Đang hiện ở màn thuê | Token đề xuất | Cách phân biệt |
|---|---|---|---|---|
| `PENDING` | Chờ xác nhận | Accent `#E86000` | Warning `#D96000`, nền `#FFF0E0` | Cam + icon đồng hồ; chờ chủ xe xử lý |
| `APPROVED` | Đã xác nhận | Primary `#0E3A5D` | Info/Primary `#0E3A5D`, nền `#DCEAF5` | Navy + icon check; đã chấp thuận |
| `RENTING` / `ONGOING` | Đang thuê | Success `#177A4C` | Success `#177A4C`, nền `#E4F4EC` | Xanh lá + icon xe; xe đang được sử dụng |
| `COMPLETED` | Hoàn thành | Text secondary `#525C68` | Success `#177A4C`, nền `#E4F4EC` | Nên dùng nhãn riêng và icon verified; source hiện tại xám ít nổi bật |
| `CANCELLED` | Đã hủy | Danger `#C73434` | Danger `#C73434`, nền `#FDE8E8` | Đỏ + icon block/cancel |
| `REJECTED` | Đã hủy ở màn thuê; enum ghi “Đã từ chối” | Danger `#C73434` | Danger `#C73434`, nền `#FDE8E8` | Dùng nhãn “Đã từ chối” khi cần phân biệt với người dùng hủy |

Badge nên dùng nền semantic tint khoảng 8–12%, chữ và icon semantic đậm, kèm nhãn. Trong lịch ngày, bổ sung shape/viền và disabled; không dựa vào màu đơn độc. Màu trong enum và màn thuê hiện **không nhất quán** (đáng chú ý: RENTING tím so với xanh lá, COMPLETED xanh lá so với xám); nên chọn một mapping duy nhất khi triển khai.

## 7. Màu bổ trợ và hiệu ứng

| Token | HEX | Vai trò |
|---|---|---|
| Page accent amber | `#F59E0B` | Onboarding |
| Page accent green | `#2E9E6B` | Onboarding |
| Page accent blue | `#2B6CB0` | Onboarding |
| Page accent coral | `#F05252` | Onboarding |
| Shimmer base / highlight | `#DCE1E8` / `#EEF2F7` | Skeleton light |
| Dark shimmer base / highlight | `#1D2633` / `#283446` | Skeleton dark |
| Shadow | `#09253A` với alpha tùy cấp | Elevation sm/md/lg |

## 8. Bố cục swatch gợi ý

Sắp xếp trang: **Brand** → **Neutral / Surfaces** → **Semantic** → **Calendar availability** → **Booking status** → **Dark theme**. Mỗi swatch nên có tên token, HEX, vai trò và cặp chữ/nền. Trong phần lịch, đặt cạnh nhau năm mẫu: bắt đầu navy, ngày giữa navy tint, kết thúc đỏ, đã kín đỏ tint + viền + disabled, hôm nay viền navy.

## 9. File nguồn đối chiếu

- `lib/core/theme/app_colors.dart`, `lib/core/theme/app_theme.dart` — token và theme sáng/tối.
- `lib/features/home/presentation/view/car_detail/widgets/car_detail_date_picker_sheet.dart` — ngày bắt đầu/kết thúc, ngày giữa, ngày đã có lịch và legend.
- `lib/features/profile/domain/entities/owner_booking_status.dart` — màu enum trạng thái đơn.
- `lib/features/rental/presentation/view/rental_screen.dart` — nhãn/màu ở danh sách thuê.
- `lib/features/profile/presentation/view/owner_booking/` — lọc và giao diện đơn phía chủ xe.
