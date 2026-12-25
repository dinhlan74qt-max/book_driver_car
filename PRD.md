# PRODUCT REQUIREMENTS DOCUMENT (PRD) – DỰ ÁN CARNOW

# PHẦN 1: TỔNG QUAN SẢN PHẨM & YÊU CẦU

## 1. Thông tin chung & Mục tiêu sản phẩm (Product Overview & Goals)

**Tên sản phẩm:** CarNow – Nền tảng công nghệ cho thuê xe tự lái thông minh theo mô hình kết hợp P2P (Peer-to-Peer) và B2C.

**Bối cảnh & Vấn đề giải quyết (Problem Statement):** Quy trình thuê xe tự lái truyền thống còn thủ công, yêu cầu khách hàng thế chấp giấy tờ tùy thân gốc (CCCD, sổ hộ khẩu...) gây tâm lý e ngại rủi ro, thông tin về giá cả và tình trạng xe thiếu minh bạch, đồng thời người dùng mất nhiều thời gian để lọc tìm chiếc xe phù hợp với nhu cầu.

**Mục tiêu cốt lõi của sản phẩm (Product Goals):**

1. **Số hóa toàn diện (Paperless):** Loại bỏ hoàn toàn việc giữ giấy tờ tùy thân gốc thông qua quy trình định danh điện tử E-KYC 6 bước và ký kết hợp đồng điện tử 2 chiều trực tiếp trên ứng dụng.
2. **Tối ưu trải nghiệm tìm kiếm bằng AI:** Ứng dụng Trợ lý ảo AI hội thoại tiếng Việt tự nhiên để phân tích nhu cầu, ngân sách và đề xuất xe chính xác ngay trong khung chat.
3. **Minh bạch tài chính & vận hành:** Chuẩn hóa lịch trình thuê, điều khoản phụ phí và dòng tiền cọc/thanh toán/doanh thu thông qua hệ thống Ví nội bộ CarNow Wallet tích hợp VietQR.

## 2. Đối tượng người dùng mục tiêu (Target Personas)

| Nhóm người dùng | Đặc điểm & Bối cảnh | Nhu cầu & Kỳ vọng chính |
|---|---|---|
| **Khách thuê xe (Renter)** | Cá nhân có bằng lái ô tô, cần thuê xe tự lái phục vụ du lịch, công tác hoặc di chuyển ngắn ngày. | Tìm kiếm xe nhanh theo địa điểm/ngân sách, được AI gợi ý xe phù hợp, xác minh danh tính online không cần giữ giấy tờ gốc, ký hợp đồng và thanh toán cọc nhanh gọn. |
| **Chủ xe / Đơn vị cho thuê (Car Owner / Host)** | Cá nhân sở hữu ô tô nhàn rỗi hoặc đơn vị kinh doanh dịch vụ cho thuê xe tự lái. | Đăng tải thông tin và giấy tờ xe dễ dàng, kiểm soát độ tin cậy của khách thuê, duyệt hợp đồng nhanh chóng và theo dõi doanh thu minh bạch. |

## 3. Yêu cầu chức năng (Functional Requirements)

Hệ thống được chia thành 9 module chức năng chính với mức độ ưu tiên theo chuẩn MoSCoW (Must-have: Bắt buộc có, Should-have: Nên có):

| Mã | Tên Module | Mô tả yêu cầu chức năng chi tiết | Độ ưu tiên |
|---|---|---|---|
| **FR-01** | Xác thực & Quản lý tài khoản | • Hiển thị màn hình Welcome & Onboarding giới thiệu tính năng.<br>• Đăng ký tài khoản mới (Họ tên, email, SĐT, mật khẩu) kèm xác thực mã OTP gửi về email/SMS.<br>• Đăng nhập và duy trì phiên làm việc tự động bằng mã bảo mật JWT Token. | Must-have |
| **FR-02** | Khám phá & Chi tiết xe | • Hiển thị danh sách xe ở trạng thái sẵn sàng (AVAILABLE), phân loại theo hãng (Toyota, Porsche, Hyundai, Mazda, VinFast...) và phân khúc (Sedan, SUV, Hatchback, MPV).<br>• Bộ lọc tìm kiếm đa tiêu chí: Địa điểm (Tỉnh/Thành, Quận/Huyện), khoảng giá/ngày, số chỗ ngồi, hộp số (Tự động/Sàn), nhiên liệu (Xăng/Dầu/Điện).<br>• Trang chi tiết xe: Bộ ảnh đa góc phóng to toàn màn hình, thông số kỹ thuật, địa chỉ kèm tọa độ GPS, thông tin chủ xe (độ tin cậy, tỷ lệ phản hồi), điều khoản giới hạn km/phụ phí và đánh giá từ khách cũ. | Must-have |
| **FR-03** | Trợ lý AI tư vấn xe (CarNow AI) | • Khung hội thoại tiếng Việt tự nhiên tích hợp các chip gợi ý nhanh (Prompt chips).<br>• Phân tích ngữ cảnh (địa điểm, ngân sách, số chỗ...) qua Gemini AI Engine và trả về câu tư vấn kèm các thẻ xe tương tác (Interactive Car Cards) dẫn thẳng tới trang đặt xe.<br>• Cơ chế dự phòng Dual-layer Resolution: Tự động đối soát danh sách xe khả dụng trong hệ thống nếu phản hồi AI chỉ có văn bản mà rỗng danh sách thẻ xe. | Must-have |
| **FR-04** | Định danh điện tử E-KYC 6 bước | • Quy trình xác minh tuần tự gồm 6 bước: (1) Thông tin cơ bản; (2) Chụp/tải 2 mặt CCCD có công cụ cắt/xoay chuẩn tỷ lệ; (3) Chụp/tải 2 mặt GPLX kèm số, hạng bằng (B1, B2, C...) và ngày hết hạn; (4) Chụp Selfie đối chiếu khuôn mặt; (5) Thông tin liên hệ khẩn cấp; (6) Ký cam kết điều khoản.<br>• Hiển thị thẻ trạng thái hồ sơ trên Profile: Chưa xác minh, Đang xét duyệt, Đã xác minh, Bị từ chối (kèm lý do để nộp lại). | Must-have |
| **FR-05** | Đăng ký & Quản lý xe (Host) | • Form đăng xe mới yêu cầu tối thiểu 4 ảnh thực tế (trước, sau, sườn, nội thất), thông số xe, giá thuê/ngày và 3 giấy tờ pháp lý bắt buộc (Cavet, Bảo hiểm dân sự, Hợp đồng cho thuê mẫu).<br>• Trang quản lý danh sách xe của chủ xe, theo dõi trạng thái từng xe (Sẵn sàng / Đang có khách đặt). | Must-have |
| **FR-06** | Đặt xe & Hợp đồng điện tử 2 chiều | • Màn hình **Lịch thuê xe** cho phép chọn ngày nhận/trả xe, hiển thị ngày bận (ô đỏ, không cho chọn) và tự động tính tổng số ngày, tổng chi phí dự kiến, tiền cọc.<br>• Luồng ký duyệt 2 chiều: Khách thuê ký điện tử gửi yêu cầu → Chủ xe xem hợp đồng và thao tác Chấp thuận (ký chiều 2) hoặc Từ chối.<br>• Cập nhật trạng thái chuyến đi theo 5 mốc: Chờ chủ xe duyệt → Đã duyệt → Đang giao nhận xe → Đang trong chuyến đi → Đã hoàn thành. | Must-have |
| **FR-07** | Quản lý chuyến thuê | • Phân loại danh sách chuyến thuê thành 4 Tab: Chờ duyệt / Chờ thanh toán, Sắp tới & Đang thuê, Đã hoàn tất, Đã hủy.<br>• Cho phép xem lại bản hợp đồng số đã ký, thông tin xe và thông tin liên hệ chủ xe.<br>• Cho phép hủy đơn theo chính sách hủy/hoàn tiền (xem BR-03). | Must-have |
| **FR-08** | Ví điện tử CarNow Wallet | • Hiển thị số dư khả dụng phục vụ thanh toán cọc hoặc nhận doanh thu cho thuê.<br>• Nạp tiền tự động qua VietQR theo các mệnh giá định sẵn (100.000đ, 200.000đ, 500.000đ, 1.000.000đ...) kèm nội dung chuyển khoản định danh.<br>• Lưu lịch sử biến động số dư (nạp tiền, trừ cọc, hoàn cọc, nhận tiền thuê) và hỗ trợ tạo lệnh rút tiền về ngân hàng. | Must-have |
| **FR-09** | Cá nhân hóa & UI/UX hệ thống | • Bộ sưu tập avatar icon nhiều màu sắc lưu cục bộ (Offline) đảm bảo tốc độ tải tức thì và riêng tư.<br>• Hỗ trợ chuyển đổi Dynamic Dual-Theme: Light Mode (Ocean Navy & White) và Dark Mode (Midnight & Surface Navy) kèm hiệu ứng Ripple Overlay. | Should-have |

## 4. Yêu cầu phi chức năng (Non-Functional Requirements)

**Hiệu năng & Trải nghiệm mượt mà (Performance):**
- Giao diện ứng dụng (bao gồm hiệu ứng chuyển đổi Dark/Light Mode Ripple Overlay) phải vận hành ở mức 60/120 FPS trên GPU, không gây giật lag.
- Hình ảnh xe, giấy tờ pháp lý và hợp đồng được lưu trữ, nén tối ưu và phân phối qua Cloudinary CDN để đảm bảo tốc độ tải nhanh.
- Dữ liệu phiên đăng nhập (JWT), cài đặt giao diện và avatar cá nhân hóa được lưu tại bộ nhớ cục bộ (SharedPreferences) để phản hồi tức thì ngay cả khi mạng yếu.

**Kiến trúc kỹ thuật & Bảo trì (Architecture & Maintainability):**
- Ứng dụng di động phát triển trên Flutter/Dart (hỗ trợ Android & iOS) tuân thủ cấu trúc Clean Architecture (tách biệt 3 tầng Data – Domain – Presentation) và quản lý trạng thái bằng BLoC/Cubit.
- Hệ thống màu sắc được quản lý tập trung qua AppColors và CarNowThemeColors (ThemeExtension), không khai báo mã màu cứng rải rác.
- Backend xây dựng theo chuẩn RESTful API trên nền tảng Java Spring Boot.

**Bảo mật & Toàn vẹn dữ liệu (Security & Integrity):**
- Xác thực phân quyền API bằng JWT Token, kích hoạt tài khoản qua OTP.
- Hồ sơ E-KYC yêu cầu đầy đủ 6 bước xác thực (CCCD, GPLX, Selfie, người liên hệ khẩn cấp, chữ ký cam kết) trước khi cho phép thực hiện giao dịch thuê xe.

---

# PHẦN 2: USER STORIES & TIÊU CHÍ CHẤP NHẬN (ACCEPTANCE CRITERIA)

## 1. Nhóm Khách thuê xe (Renter)

| ID | User Story | Tiêu chí chấp nhận (Acceptance Criteria) | Ưu tiên |
|---|---|---|---|
| **US-01** | Là một Khách thuê xe, tôi muốn đăng ký tài khoản bằng email/SĐT kèm mã OTP, để bảo mật thông tin cá nhân và bắt đầu sử dụng nền tảng. | • Hệ thống kiểm tra định dạng email, SĐT và độ mạnh mật khẩu.<br>• Gửi thành công mã OTP về email/SMS và chỉ kích hoạt tài khoản khi nhập đúng OTP còn hiệu lực.<br>• Sau khi đăng nhập, hệ thống lưu JWT token để tự động đăng nhập ở lần mở app tiếp theo. | Must-have |
| **US-02** | Là một Khách thuê xe, tôi muốn lọc danh sách xe theo địa điểm, mức giá, số chỗ, hộp số và nhiên liệu, để nhanh chóng tìm được chiếc xe đúng nhu cầu chuyến đi. | • Chỉ hiển thị các xe có trạng thái sẵn sàng cho thuê (AVAILABLE).<br>• Kết quả cập nhật chính xác theo tổ hợp các tiêu chí lọc (VD: Đà Nẵng, 4 chỗ, số tự động, dưới 1 triệu/ngày).<br>• Xem được đầy đủ ảnh góc xe, thông số kỹ thuật, vị trí GPS, điều khoản phụ phí km/trễ giờ và đánh giá chủ xe ở trang chi tiết. | Must-have |
| **US-03** | Là một Khách thuê xe, tôi muốn nhắn tin hỏi Trợ lý AI bằng tiếng Việt tự nhiên (VD: "Tìm xe 4 chỗ ở Đà Nẵng dưới 1 triệu"), để nhận gợi ý xe nhanh mà không cần thao tác lọc phức tạp. | • Hỗ trợ nhập văn bản tự do hoặc chọn nhanh các Prompt chips gợi ý.<br>• AI phản hồi bằng tiếng Việt tự nhiên kèm danh sách thẻ xe đề xuất (Interactive Car Cards) ngay dưới tin nhắn.<br>• Bấm vào thẻ xe chuyển thẳng đến trang chi tiết xe tương ứng; nếu AI trả về rỗng thẻ xe, cơ chế Dual-layer Resolution tự động bổ sung xe khả dụng. | Must-have |
| **US-04** | Là một Khách thuê xe, tôi muốn xác minh danh tính E-KYC 6 bước ngay trên điện thoại, để thuê xe mà không phải để lại CCCD hay giấy tờ gốc. | • Hướng dẫn hoàn thành đủ 6 bước: Thông tin cơ bản → Ảnh 2 mặt CCCD (có cắt/xoay ảnh) → Ảnh 2 mặt GPLX + hạng bằng/ngày hết hạn → Ảnh Selfie → Liên hệ khẩn cấp → Ký điều khoản.<br>• Hiển thị rõ trạng thái duyệt hồ sơ trên Profile; nếu bị từ chối phải hiển thị lý do cụ thể và cho phép cập nhật nộp lại đúng bước bị lỗi. | Must-have |
| **US-05** | Là một Khách thuê xe, tôi muốn chọn ngày nhận/trả xe trên lịch, xem tự động tổng tiền và ký hợp đồng điện tử, để gửi yêu cầu đặt xe minh bạch tới chủ xe. | • Lịch hiển thị ngày bận của xe bằng ô màu đỏ và không cho phép chọn.<br>• Hệ thống tự động tính chính xác số ngày thuê và tổng chi phí dự kiến khi chọn lịch.<br>• Bắt buộc người dùng xem điều khoản và xác nhận ký điện tử trước khi gửi yêu cầu đặt xe.<br>• Chuyến đi hiển thị trong tab Chờ duyệt / Chờ thanh toán và cập nhật trạng thái theo thời gian thực. | Must-have |
| **US-06** | Là một Khách thuê xe, tôi muốn nạp tiền vào Ví CarNow thông qua mã VietQR, để thanh toán tiền cọc thuê xe nhanh chóng và theo dõi lịch sử giao dịch. | • Cho phép chọn các mệnh giá nạp (100.000đ, 200.000đ, 500.000đ, 1.000.000đ...) và sinh mã VietQR kèm nội dung chuyển khoản định danh chính xác.<br>• Cập nhật số dư khả dụng ngay khi giao dịch thành công và ghi nhận chi tiết vào lịch sử biến động số dư. | Must-have |
| **US-11** *(mới)* | Là một Khách thuê xe, tôi muốn hủy đơn đặt xe và biết rõ số tiền được hoàn trước khi xác nhận, để chủ động thay đổi kế hoạch mà không bị bất ngờ về chi phí. | • Hủy khi đơn đang *Chờ chủ xe duyệt*: hoàn 100% cọc về Ví CarNow tức thì, phí phạt 0đ.<br>• Hủy sau khi *Đã duyệt*: hiển thị rõ cọc, phí hủy 30%, số tiền hoàn 70% trước khi xác nhận; hoàn 70% về ví tức thì.<br>• Đơn chuyển sang tab Đã hủy, ghi lịch sử biến động số dư. | Must-have |

## 2. Nhóm Chủ xe / Đơn vị cho thuê (Car Owner / Host)

| ID | User Story | Tiêu chí chấp nhận (Acceptance Criteria) | Ưu tiên |
|---|---|---|---|
| **US-07** | Là một Chủ xe, tôi muốn đăng tải thông tin xe kèm hình ảnh thực tế và giấy tờ pháp lý lên hệ thống, để cho thuê chiếc xe nhàn rỗi của mình. | • Bắt buộc tải lên tối thiểu 4 ảnh xe (trước, sau, sườn, nội thất) và đầy đủ 3 loại giấy tờ: Cavet xe, Bảo hiểm dân sự, Hợp đồng cho thuê mẫu.<br>• Khai báo đầy đủ biển số, hãng, đời xe, số chỗ, hộp số, nhiên liệu và giá thuê theo ngày.<br>• Xe sau khi đăng hiển thị trong danh sách quản lý Xe của tôi kèm trạng thái sẵn sàng. | Must-have |
| **US-08** | Là một Chủ xe, tôi muốn xem thông tin đơn đặt xe, kiểm tra hợp đồng và chọn Chấp thuận hoặc Từ chối, để kiểm soát lịch trình cho thuê xe của mình. | • Nhận thông báo khi có yêu cầu đặt xe mới từ khách thuê.<br>• Xem được chi tiết thời gian thuê, thông tin hợp đồng điện tử đã ký của khách và thực hiện thao tác Duyệt (ký chiều 2) hoặc Từ chối.<br>• Khi duyệt, trạng thái chuyến đi chuyển sang Đã duyệt và đồng bộ cho cả hai phía. | Must-have |
| **US-09** | Là một Chủ xe, tôi muốn theo dõi doanh thu cho thuê trong Ví CarNow và tạo lệnh rút tiền về ngân hàng, để quản lý thu nhập hiệu quả. | • Tiền thanh toán từ các chuyến hoàn tất được cộng minh bạch vào số dư ví.<br>• Cho phép nhập thông tin tài khoản ngân hàng và số tiền cần rút để gửi yêu cầu rút tiền thành công. | Must-have |

## 3. Nhóm Trải nghiệm chung (All Users)

| ID | User Story | Tiêu chí chấp nhận (Acceptance Criteria) | Ưu tiên |
|---|---|---|---|
| **US-10** | Là một Người dùng ứng dụng, tôi muốn chuyển đổi qua lại giữa giao diện Sáng (Light Mode) và Tối (Dark Mode) cũng như chọn avatar cá nhân hóa, để sử dụng app thoải mái cả ban ngày lẫn ban đêm. | • Hỗ trợ chuyển đổi mượt mà giữa Light Mode (Ocean Navy & White) và Dark Mode (Midnight & Surface Navy) với hiệu ứng Ripple Overlay đạt 60/120 FPS.<br>• Trạng thái theme và avatar đã chọn được lưu cục bộ (SharedPreferences) và giữ nguyên sau khi thoát/mở lại ứng dụng. | Should-have |

---

# PHẦN 3: USER FLOW (SƠ ĐỒ LUỒNG NGƯỜI DÙNG)

> **Quy ước đọc tài liệu**
> - Sơ đồ Mermaid: `[Chữ nhật]` = Màn hình UI · `{Thoi}` = Điều kiện rẽ nhánh · `((Elip))` = Hành động người dùng.
> - Màu: 🟢 xanh lá = nhánh thành công · 🔴 đỏ = lỗi / từ chối / hủy · 🟠 cam = cảnh báo / cần hành động bổ sung · 🔵 navy = màn hình chuẩn.
> - Thuật ngữ thống nhất: **Ví CarNow**, trạng thái chuyến: *Chờ chủ xe duyệt → Đã duyệt (nhãn hiển thị: "Đã xác nhận") → Đang giao nhận xe → Đang trong chuyến đi → Đã hoàn thành / Đã hủy*.

---

## LUỒNG 1: ĐỊNH DANH ĐIỆN TỬ E-KYC 6 BƯỚC

**Mục tiêu:** Xác minh danh tính và năng lực lái xe của khách thuê hoàn toàn trên điện thoại, thay thế việc giữ giấy tờ gốc.
**Actor:** Khách thuê (Renter) · **Liên quan:** FR-04, US-04, BR-01, BR-05.

### 1.1 Sơ đồ luồng (Mermaid)

```mermaid
flowchart TD
    classDef screen fill:#0B2A4A,stroke:#0B2A4A,color:#fff
    classDef action fill:#E8F0FA,stroke:#0B2A4A,color:#0B2A4A
    classDef ok fill:#2E9E5B,stroke:#1F7A43,color:#fff
    classDef err fill:#D64545,stroke:#A83232,color:#fff
    classDef warn fill:#F5A623,stroke:#C98516,color:#000
    classDef decision fill:#fff,stroke:#0B2A4A,color:#0B2A4A

    START[Profile: Thẻ trạng thái xác minh]:::screen
    START --> S0{Trạng thái hồ sơ?}:::decision
    S0 -- Chưa xác minh --> A0((Chạm thẻ Xác minh ngay)):::action
    S0 -- Bị từ chối --> RJ
    S0 -- Đang xét duyệt --> PEND[Màn hình Đang xét duyệt - chỉ xem]:::warn
    S0 -- Đã xác minh --> DONE

    A0 --> INTRO[Màn hình Giới thiệu E-KYC: 6 bước, ước tính 3 phút]:::screen
    INTRO --> B1[B1 Thông tin cơ bản]:::screen
    B1 --> V1{Hợp lệ các trường bắt buộc?}:::decision
    V1 -- Không --> E1[Lỗi inline dưới từng trường]:::err
    E1 --> B1
    V1 -- Có --> B2[B2 Ảnh 2 mặt CCCD]:::screen

    B2 --> A2((Chụp hoặc tải ảnh mặt trước / sau)):::action
    A2 --> CROP2[Màn hình Cắt / Xoay / Căn tỷ lệ]:::screen
    CROP2 --> V2{Đủ 2 mặt và đúng định dạng?}:::decision
    V2 -- Không --> E2[Báo thiếu mặt hoặc ảnh lỗi]:::err
    E2 --> B2
    V2 -- Có --> B3[B3 Ảnh 2 mặt GPLX + Số / Hạng / Hạn]:::screen

    B3 --> A3((Chụp / tải ảnh + nhập số, hạng B1-B2-C, ngày hết hạn)):::action
    A3 --> CROP3[Màn hình Cắt / Xoay]:::screen
    CROP3 --> V3{Hợp lệ và bằng còn hạn?}:::decision
    V3 -- Không --> E3[Lỗi: thiếu ảnh / sai định dạng / bằng hết hạn]:::err
    E3 --> B3
    V3 -- Có --> B4[B4 Selfie trực diện]:::screen

    B4 --> P4{Đã cấp quyền camera?}:::decision
    P4 -- Chưa --> PERM[Dialog xin quyền camera]:::warn
    PERM -- Từ chối --> PERMERR[Màn hình hướng dẫn mở Cài đặt hoặc tải ảnh]:::err
    PERMERR --> B4
    PERM -- Cho phép --> CAM
    P4 -- Rồi --> CAM[Camera trước + khung oval hướng dẫn]:::screen
    CAM --> A4((Chụp ảnh)):::action
    A4 --> PREV4[Xem lại ảnh: Dùng ảnh / Chụp lại]:::screen
    PREV4 -- Chụp lại --> CAM
    PREV4 -- Dùng ảnh --> B5[B5 Liên hệ khẩn cấp]:::screen

    B5 --> V5{Họ tên, Mối quan hệ, SĐT hợp lệ?}:::decision
    V5 -- Không --> E5[Lỗi inline]:::err
    E5 --> B5
    V5 -- Có --> B6[B6 Đọc điều khoản + Ký cam kết]:::screen

    B6 --> A6((Cuộn hết điều khoản và ký điện tử)):::action
    A6 --> CF[Màn hình Xác nhận lại thông tin trước khi gửi]:::screen
    CF --> SUBMIT((Chạm Hoàn tất)):::action
    SUBMIT --> NET{Gửi thành công?}:::decision
    NET -- Lỗi mạng --> ENET[Toast lỗi + giữ nguyên dữ liệu + nút Thử lại]:::err
    ENET --> SUBMIT
    NET -- OK --> REV[Trạng thái: Đang xét duyệt]:::warn

    REV --> AD{Kết quả xét duyệt}:::decision
    AD -- Đạt --> DONE[Đã xác minh - Mở khóa đặt xe]:::ok
    AD -- Không đạt --> RJ[Bị từ chối + Lý do cụ thể]:::err
    RJ --> A7((Chạm Cập nhật hồ sơ)):::action
    A7 --> JUMP[Mở thẳng bước bị lỗi - giữ dữ liệu các bước đúng]:::warn
    JUMP --> CF
```

### 1.2 Bảng phân rã chi tiết (Step-by-step UX Matrix)

| Bước & Màn hình UI | Hành động người dùng (Action / Input) | Phản hồi hệ thống (Response / Validation) | Trạng thái UI & Kịch bản ngoại lệ |
|---|---|---|---|
| **0. Profile – Thẻ trạng thái xác minh** | Chạm thẻ trạng thái (Chưa xác minh / Bị từ chối). | Điều hướng theo trạng thái (`GET /api/users/veri/status`): Chưa xác minh → Intro; Bị từ chối → mở bước lỗi; Đang xét duyệt → màn hình chỉ xem. | **Loading:** skeleton thẻ trạng thái. **Error:** không lấy được trạng thái → thẻ xám + "Thử lại". **4 biến thể thẻ:** Chưa xác minh (xám/cam), Đang xét duyệt (vàng), Đã xác minh (xanh lá), Bị từ chối (đỏ + lý do rút gọn). |
| **0b. Giới thiệu E-KYC** | Chạm **Bắt đầu**. | Hiển thị checklist cần chuẩn bị (CCCD, GPLX, nơi đủ sáng) và thanh tiến trình 6 bước. | Có thể thoát; hỏi lưu nháp khi chạm Back. |
| **B1. Thông tin cơ bản** | Nhập Họ tên, Ngày sinh (date picker), SĐT liên lạc, Địa chỉ thường trú → **Tiếp tục**. | Validate: không để trống, tuổi ≥ 18, SĐT đúng định dạng VN. | **Disabled:** nút Tiếp tục xám khi thiếu trường. **Error:** viền đỏ + text lỗi dưới từng trường. |
| **B2. Ảnh 2 mặt CCCD** | Chụp hoặc tải ảnh mặt trước, mặt sau → chỉnh bằng công cụ **Cắt / Xoay / Tỷ lệ** → **Tiếp tục**. | Kiểm tra đủ 2 ảnh, dung lượng và định dạng (JPG/PNG), upload lên Cloudinary kèm progress. | **Loading:** progress % trên mỗi ảnh. **Empty:** ô ảnh trống với icon máy ảnh. **Error:** upload lỗi → overlay đỏ trên ảnh + "Tải lại". **Ngoại lệ:** ảnh quá lớn → tự nén; sai tỷ lệ → khung crop khóa theo tỷ lệ thẻ. |
| **B3. Ảnh 2 mặt GPLX + thông tin bằng** | Chụp / tải 2 mặt; nhập **Số GPLX**; chọn **Hạng** (B1, B2, C…) bằng dropdown; chọn **Ngày hết hạn**. | Kiểm tra bằng còn hạn (ngày hết hạn > hôm nay); hạng bằng hợp lệ để lái ô tô; số GPLX đúng định dạng. | **Error:** "Bằng đã hết hạn" chặn Tiếp tục; "Hạng bằng không phù hợp lái ô tô". **Disabled:** Tiếp tục khi thiếu ảnh / thông tin. |
| **B4. Selfie trực diện** | Cho phép camera → căn mặt trong khung oval → chạm **Chụp** → chọn **Dùng ảnh** hoặc **Chụp lại**. | Mở camera trước; hiển thị hướng dẫn (đủ sáng, bỏ khẩu trang / kính râm, nhìn thẳng). Ghi chú: v1.0 chưa auto face-matching, ảnh được đối chiếu thủ công khi xét duyệt. | **Permission denied:** màn hình giải thích + nút "Mở Cài đặt" + phương án tải ảnh. **Loading:** khởi động camera. **Error:** camera không khả dụng. |
| **B5. Liên hệ khẩn cấp** | Nhập Họ tên người thân, Mối quan hệ (dropdown), SĐT liên hệ → **Tiếp tục**. | Validate không trống; SĐT hợp lệ; **SĐT người thân ≠ SĐT của khách**. | **Error inline.** Trùng SĐT → báo "Vui lòng dùng số của người khác". |
| **B6. Ký cam kết điều khoản** | Cuộn đọc điều khoản an toàn & bảo mật dữ liệu → tick đồng ý → **ký điện tử** trên vùng cảm ứng → **Hoàn tất**. | Nút Hoàn tất chỉ bật sau khi cuộn hết + có chữ ký; hiện màn hình **xác nhận lại** toàn bộ thông tin; gửi hồ sơ. | **Disabled:** Hoàn tất khi chưa cuộn hết / chưa ký. **Loading:** nút spinner khi submit. **Error mạng:** toast + giữ nguyên dữ liệu + "Thử lại". Có nút **Xóa chữ ký**. |
| **Sau nộp: Đang xét duyệt** | Chờ; có thể xem hồ sơ đã nộp (chỉ đọc). | Trạng thái → *Đang xét duyệt*; gửi push khi có kết quả. | Thẻ Profile màu vàng; **không** cho sửa trong lúc xét duyệt. |
| **Nhánh A: Đã xác minh** | Nhận thông báo, quay lại ứng dụng. | Trạng thái → *Đã xác minh*; mở khóa nút **Đặt xe** (BR-01). | **Toast / modal thành công** (tick xanh). Thẻ Profile xanh lá. |
| **Nhánh B: Bị từ chối** | Đọc lý do → chạm **Cập nhật hồ sơ**. | Hiển thị lý do cụ thể (ảnh GPLX mờ, CCCD hết hạn, sai hạng bằng…); mở **đúng bước bị lỗi**, giữ dữ liệu các bước còn lại (BR-05). | Thẻ Profile đỏ + lý do. Bước lỗi hiển thị **banner đỏ** nhắc lý do. Các bước hợp lệ có dấu ✓. |

### 1.3 Chỉ dẫn thiết kế cho Designer (UI/UX Notes)

- **Stepper:** thanh tiến trình cố định ở đầu màn hình, 6 chấm / đoạn, bước hoàn thành màu Ocean Navy + ✓, bước hiện tại viền Amber Orange. Hiển thị nhãn "Bước X/6".
- **Thumb-zone:** nút CTA **Tiếp tục** luôn dính đáy (sticky bottom, cao ≥ 52dp, full-width trừ lề 16dp). Nút Quay lại ở góc trái trên, **không** đặt CTA phụ ở góc trên phải.
- **Màu sắc:** Ocean Navy cho header/stepper/tiêu đề; **Amber Orange chỉ dùng cho CTA chính** (Tiếp tục, Hoàn tất, Gửi lại); Red cho lỗi và trạng thái Bị từ chối; Green cho Đã xác minh.
- **Camera / Crop:** overlay khung hướng dẫn (CCCD hình chữ nhật bo góc, Selfie hình oval), nút chụp tròn lớn ở giữa đáy, thanh công cụ crop (Xoay 90°, Tỷ lệ khóa, Đặt lại) nằm vùng ngón cái.
- **Ô ảnh:** 4 trạng thái cần vẽ: *Empty*, *Uploading (progress)*, *Uploaded (thumbnail + nút Thay / Xóa)*, *Error*.
- **Cần thiết kế:** Dialog xin quyền camera (pre-permission), màn hình Permission denied, Dialog "Thoát và lưu nháp?", màn hình Xác nhận trước khi gửi, Toast lỗi mạng, Banner lý do từ chối, Modal chúc mừng "Đã xác minh".
- **Dark Mode:** vẽ cả 2 theme cho 4 biến thể thẻ trạng thái; nền vùng ký dùng Surface Navy, nét ký màu trắng trong Dark Mode.

---

## LUỒNG 2: TÌM KIẾM, ĐẶT XE, KIỂM TRA VÍ & HỢP ĐỒNG ĐIỆN TỬ 2 CHIỀU

**Mục tiêu:** Kết nối Khách thuê và Chủ xe từ lúc tìm xe đến khi hợp đồng 2 chiều có hiệu lực.
**Actor:** Khách thuê, Chủ xe, Hệ thống · **Liên quan:** FR-02, FR-03, FR-06, FR-08, US-02, US-03, US-05, US-06, US-08, BR-01, BR-02, BR-05.

### 2.1 Sơ đồ luồng (Mermaid)

```mermaid
flowchart TD
    classDef screen fill:#0B2A4A,stroke:#0B2A4A,color:#fff
    classDef action fill:#E8F0FA,stroke:#0B2A4A,color:#0B2A4A
    classDef ok fill:#2E9E5B,stroke:#1F7A43,color:#fff
    classDef err fill:#D64545,stroke:#A83232,color:#fff
    classDef warn fill:#F5A623,stroke:#C98516,color:#000
    classDef decision fill:#fff,stroke:#0B2A4A,color:#0B2A4A

    HOME[Trang chủ: danh mục hãng / phân khúc]:::screen
    HOME --> CH{Cách tìm xe?}:::decision

    CH -- Bộ lọc --> F((Mở Bộ lọc nâng cao)):::action
    F --> FS[Bottom Sheet Bộ lọc: Địa điểm, Giá, Số chỗ, Hộp số, Nhiên liệu]:::screen
    FS --> LIST[Danh sách xe AVAILABLE]:::screen
    LIST --> EMP{Có kết quả?}:::decision
    EMP -- Không --> EMPTY[Empty: Không tìm thấy xe - Xóa bộ lọc / Hỏi Trợ lý AI]:::warn
    EMPTY -- Xóa bộ lọc --> LIST
    EMPTY -- Hỏi AI --> CHAT
    EMP -- Có --> PICK((Chọn một xe)):::action

    CH -- Trợ lý AI --> CHAT[Chat CarNow AI + Prompt chips]:::screen
    CHAT --> Q((Gõ câu hỏi hoặc chạm Prompt chip)):::action
    Q --> AIR{AI trả về thẻ xe?}:::decision
    AIR -- Có --> CARDS[Interactive Car Cards]:::screen
    AIR -- Rỗng thẻ --> DL[Dual-layer Resolution: tự truy vấn xe AVAILABLE]:::warn
    DL --> CARDS
    AIR -- Lỗi API / timeout --> AIERR[Bubble lỗi + nút Gửi lại + link Dùng bộ lọc]:::err
    AIERR --> Q
    CARDS --> TAP((Chạm thẻ xe)):::action
    TAP --> DETAIL
    PICK --> DETAIL[Chi tiết xe: ảnh, thông số, GPS, chủ xe, phụ phí, đánh giá]:::screen

    DETAIL --> BOOK((Chạm Đặt xe)):::action
    BOOK --> KYC{E-KYC = Đã xác minh?}:::decision
    KYC -- Chưa / Bị từ chối / Đang duyệt --> BLOCK[Dialog chặn + nút Xác minh ngay]:::err
    BLOCK --> EKYC[[Luồng 1: E-KYC]]:::warn
    KYC -- Đã xác minh --> CAL[Màn hình Lịch thuê xe]:::screen

    CAL --> DATE((Chọn ngày nhận và trả)):::action
    DATE --> BUSY{Khoảng chọn có ngày bận?}:::decision
    BUSY -- Có --> BERR[Ô đỏ Disabled - Toast: Xe đã có người thuê ngày này]:::err
    BERR --> CAL
    BUSY -- Không --> CALC[Tự tính số ngày + tổng chi phí + tiền cọc]:::screen

    CALC --> WAL{Số dư Ví CarNow >= tiền cọc?}:::decision
    WAL -- Không --> TOP[Bottom Sheet Nạp tiền VietQR]:::warn
    TOP --> AMT((Chọn mệnh giá 100k - 1tr+)):::action
    AMT --> QR[Màn hình mã VietQR + nội dung CK định danh]:::screen
    QR --> SCAN((Quét và chuyển khoản)):::action
    SCAN --> MATCH{Khớp lệnh?}:::decision
    MATCH -- Thành công --> BAL[Cập nhật số dư tức thì]:::ok
    BAL --> WAL
    MATCH -- Hết hạn mã / lỗi --> QERR[Mã hết hạn: Tạo mã mới]:::err
    QERR --> QR
    WAL -- Đủ --> CT[Màn hình Hợp đồng điện tử PDF]:::screen

    CT --> SIGN((Cuộn hết hợp đồng và ký tay trên màn hình)):::action
    SIGN --> SEND((Gửi yêu cầu đặt xe)):::action
    SEND --> CHK{Xe còn trống và đủ cọc?}:::decision
    CHK -- Không --> CERR[Dialog: Xe vừa được đặt / số dư không đủ]:::err
    CERR --> CAL
    CHK -- Có --> PEND[Trạng thái: Chờ chủ xe duyệt + tạm giữ cọc]:::warn

    PEND --> NOTI[Chủ xe nhận Push thông báo]:::screen
    NOTI --> HD[Chi tiết đơn: lịch thuê + hợp đồng khách đã ký]:::screen
    HD --> DEC{Chủ xe quyết định}:::decision
    DEC -- Từ chối --> REJ[Đơn sang Đã hủy + hoàn 100% cọc vào ví khách]:::err
    DEC -- Chấp thuận --> SG2((Ký điện tử chiều 2)):::action
    SG2 --> LOCK[Hợp đồng có hiệu lực + khóa lịch xe]:::ok
    LOCK --> APPR[Đã duyệt - nhãn Đã xác nhận + Push cho khách]:::ok
```

### 2.2 Bảng phân rã chi tiết (Step-by-step UX Matrix)

| Bước & Màn hình UI | Hành động người dùng | Phản hồi hệ thống | Trạng thái UI & Kịch bản ngoại lệ |
|---|---|---|---|
| **1. Trang chủ** | Chọn hãng / phân khúc, hoặc mở Bộ lọc, hoặc mở Trợ lý AI. | `GET /api/vehicles` trả xe trạng thái AVAILABLE. | **Loading:** skeleton thẻ xe. **Error:** banner "Không tải được" + Thử lại. |
| **2a. Bottom Sheet Bộ lọc nâng cao** | Chọn Tỉnh/Quận, khoảng giá/ngày (slider), số chỗ, hộp số, nhiên liệu → **Áp dụng**. | Lọc theo **tổ hợp** tiêu chí; hiển thị số kết quả trên nút ("Xem 12 xe"). | **Disabled:** nút Áp dụng nếu bộ lọc không đổi. Có chip bộ lọc đang áp dụng, nút **Xóa tất cả**. |
| **2b. Danh sách kết quả** | Cuộn, chọn xe. | Hiển thị xe khớp bộ lọc. | **Empty (BR-05):** minh họa + "Không tìm thấy xe phù hợp" + nút **Xóa bộ lọc** / **Hỏi Trợ lý AI**. **Loading:** skeleton. |
| **3. Chat CarNow AI** | Gõ tiếng Việt tự nhiên hoặc chạm **Prompt chip**. | `POST /api/ai/chat` → câu tư vấn + thẻ xe. **Dual-layer Resolution:** nếu thẻ rỗng, tự lấy xe AVAILABLE bổ sung để luôn có thẻ bấm. | **Loading:** bubble "đang gõ" (3 chấm). **Error / timeout:** bubble lỗi + **Gửi lại**. **Disabled:** ô nhập khi đang chờ phản hồi. Chạm thẻ → trang Chi tiết xe. |
| **4. Chi tiết xe** | Xem ảnh toàn màn hình, thông số, GPS, chủ xe, phụ phí, đánh giá → **Đặt xe**. | Kiểm tra điều kiện E-KYC khi chạm Đặt xe. | **Loading:** skeleton ảnh. **Xe không còn AVAILABLE:** nút Đặt xe disabled + nhãn "Tạm hết xe". |
| **5. Kiểm tra E-KYC (Decision)** | – | Chưa **Đã xác minh** → chặn (BR-01). | **Dialog chặn:** nội dung theo trạng thái (Chưa xác minh / Đang xét duyệt / Bị từ chối) + CTA **Xác minh ngay** (đi Luồng 1) hoặc **Để sau**. Với *Đang xét duyệt*, chỉ hiện nút **Đã hiểu**. |
| **6. Màn hình Lịch thuê xe** | Chạm ngày nhận → ngày trả. | Lấy lịch bận của xe; **ô đỏ = ngày đã có người thuê (Disabled)**; ngày quá khứ xám. Tự tính: số ngày × giá + tiền cọc (BR-02). | **Disabled:** ô đỏ không chạm được. Chọn khoảng chứa ngày bận → toast "Xe đã có người thuê ngày này" + reset ngày trả. **Loading:** skeleton lịch. Thanh tổng kết sticky đáy: số ngày, tổng tiền, tiền cọc. |
| **7. Kiểm tra số dư Ví CarNow** | – | So số dư với tiền cọc (BR-01). | Hiển thị số dư hiện tại và số còn thiếu trên thanh tổng kết. |
| **7a. Bottom Sheet Nạp tiền (khi thiếu)** | Chọn mệnh giá 100k / 200k / 500k / 1tr+ (hoặc nhập số khác). | Gợi ý sẵn mệnh giá **đủ phần còn thiếu**; sinh mã VietQR + nội dung CK định danh. | Mệnh giá đủ tiền được **làm nổi bật**. **Error:** không tạo được mã → Thử lại. |
| **7b. Màn hình mã VietQR** | Quét bằng app ngân hàng, chuyển khoản. | Hệ thống khớp lệnh; thành công → cập nhật số dư **tức thì**, ghi lịch sử, tự quay về luồng đặt xe. | **Waiting:** "Đang chờ thanh toán" + đếm ngược hiệu lực mã. **Hết hạn:** nút **Tạo mã mới**. **Thành công:** animation tick + toast "Nạp +X đ". Có nút **Sao chép** nội dung CK. |
| **8. Hợp đồng điện tử PDF** | Cuộn đọc toàn bộ → tick đồng ý → **ký tay trên cảm ứng** → **Gửi yêu cầu đặt xe**. | Chỉ bật nút Gửi sau khi cuộn hết + có chữ ký. Kiểm tra lần cuối xe còn trống và đủ cọc. Tạm giữ tiền cọc. | **Loading:** tải PDF. **Disabled:** nút Gửi. **Error:** xe vừa bị đặt → dialog "Xe vừa được đặt" → về Lịch; mạng lỗi → toast + giữ chữ ký. Có **Xóa chữ ký**. |
| **9. Trạng thái: Chờ chủ xe duyệt** | Khách xem đơn tại tab **Chờ duyệt / Chờ thanh toán**. | Đơn xuất hiện với badge *Chờ chủ xe duyệt*; gửi push cho chủ xe. | Đơn cập nhật trạng thái theo thời gian thực. Có nút **Hủy đơn** (xem Luồng 3). |
| **10. Chủ xe: Thông báo → Chi tiết đơn** | Mở push → xem lịch thuê, thông tin khách, hợp đồng đã ký. | Hiển thị đủ thông tin; nút **Chấp thuận / Từ chối**. | **Loading:** skeleton. **Đơn quá hạn / khách đã hủy:** nút thao tác disabled + banner giải thích. |
| **11a. Từ chối** | Chạm **Từ chối** → (tùy chọn) chọn lý do → xác nhận. | Đơn → **Đã hủy**; **hoàn 100% cọc** vào ví khách; push cho khách (BR-03). | **Dialog xác nhận** màu đỏ. Khách thấy đơn ở tab Đã hủy kèm lý do. |
| **11b. Chấp thuận** | Chạm **Chấp thuận** → **ký điện tử chiều 2** → xác nhận. | Hợp đồng 2 chiều có hiệu lực; **khóa khung thời gian** của xe, tự từ chối các yêu cầu trùng lịch (BR-02); đơn → *Đã duyệt* (nhãn "Đã xác nhận"); push tức thì cho khách. | **Toast thành công** cho chủ xe. Đơn khách chuyển sang tab **Sắp tới & Đang thuê**. Race condition: nếu đã có đơn khác được duyệt trùng lịch → dialog "Lịch đã bị khóa". |

### 2.3 Chỉ dẫn thiết kế cho Designer (UI/UX Notes)

- **Lịch thuê xe:** ô **đỏ (Red)** = ngày bận, Disabled, giảm độ tương phản chữ nhưng vẫn đọc được; ô quá khứ **xám** (khác đỏ để không nhầm nghĩa); khoảng đã chọn tô **Ocean Navy nhạt**, hai đầu **Ocean Navy đậm**. Chú giải màu (Legend) ngay dưới lịch: *Trống / Bận / Đã chọn*.
- **Thanh tổng kết sticky đáy (thumb-zone):** hiển thị số ngày, tổng tiền, tiền cọc + CTA **Amber Orange** "Tiếp tục". Khi thiếu ví, CTA đổi thành **"Nạp thêm X đ"** và có chấm cảnh báo.
- **Bottom Sheet Nạp tiền:** chiều cao ~60% màn hình, các chip mệnh giá dạng lưới 2 cột, kích thước chạm ≥ 48dp. Mã VietQR **phóng lớn** ở giữa, nút "Sao chép nội dung CK" nằm dưới mã.
- **Hợp đồng PDF:** thanh tiến độ cuộn; vùng ký cố định ở đáy với nút **Xóa / Ký lại**; khóa cuộn ngang. Hỗ trợ zoom pinch.
- **Chat AI:** Prompt chips dạng cuộn ngang phía trên ô nhập; Interactive Car Cards có ảnh, tên, giá/ngày, vị trí, nút **Xem xe**; vùng chạm cả thẻ.
- **Cần thiết kế (modal / toast / dialog):** Dialog chặn E-KYC (3 biến thể), Toast "Xe đã có người thuê", Dialog "Xe vừa được đặt", Toast nạp tiền thành công, Màn hình mã VietQR hết hạn, Dialog xác nhận Từ chối (đỏ), Toast Chấp thuận thành công, Dialog "Lịch đã bị khóa", Empty state bộ lọc, bubble lỗi AI.
- **Phân cấp màu:** Amber Orange = CTA chính **duy nhất** mỗi màn hình; Red chỉ cho ô lịch bận, từ chối, lỗi; Green cho thành công.

---

## LUỒNG 3: QUẢN LÝ CHUYẾN THUÊ & CHÍNH SÁCH HỦY ĐƠN / HOÀN TIỀN

**Mục tiêu:** Theo dõi chuyến theo trạng thái, xử lý hủy đơn minh bạch và tất toán sau chuyến.
**Actor:** Khách thuê, Chủ xe, Hệ thống · **Liên quan:** FR-06, FR-07, FR-08, US-05, US-08, US-09, US-11, BR-03, BR-04.

### 3.1 Sơ đồ luồng (Mermaid)

```mermaid
flowchart TD
    classDef screen fill:#0B2A4A,stroke:#0B2A4A,color:#fff
    classDef action fill:#E8F0FA,stroke:#0B2A4A,color:#0B2A4A
    classDef ok fill:#2E9E5B,stroke:#1F7A43,color:#fff
    classDef err fill:#D64545,stroke:#A83232,color:#fff
    classDef warn fill:#F5A623,stroke:#C98516,color:#000
    classDef decision fill:#fff,stroke:#0B2A4A,color:#0B2A4A

    MT[Chuyến của tôi: 4 Tab]:::screen
    MT --> TAB{Tab đang xem}:::decision
    TAB -- Chờ duyệt / Chờ thanh toán --> T1[Danh sách đơn chờ]:::screen
    TAB -- Sắp tới & Đang thuê --> T2[Danh sách đơn đã duyệt / đang đi]:::screen
    TAB -- Đã hoàn tất --> T3[Danh sách đơn hoàn tất]:::screen
    TAB -- Đã hủy --> T4[Danh sách đơn đã hủy]:::screen

    T1 --> D1[Chi tiết đơn: Chờ chủ xe duyệt]:::screen
    D1 --> C1((Chạm Hủy đơn)):::action
    C1 --> CF1[Dialog xác nhận: Hoàn 100% cọc - Phí phạt 0đ]:::warn
    CF1 -- Giữ đơn --> D1
    CF1 -- Xác nhận hủy --> R1[Hoàn 100% cọc về Ví CarNow tức thì]:::ok
    R1 --> CANC[Đơn sang tab Đã hủy]:::err

    D1 --> OWN{Chủ xe xử lý}:::decision
    OWN -- Từ chối --> R1
    OWN -- Chấp thuận --> APR[Đã duyệt - nhãn Đã xác nhận + Push tức thì]:::ok

    T2 --> D2[Chi tiết đơn: Đã duyệt]:::screen
    APR --> D2
    D2 --> C2((Chạm Hủy chuyến)):::action
    C2 --> CF2[Dialog cảnh báo: Phí hủy 30% - hoàn 70% cọc]:::warn
    CF2 -- Giữ chuyến --> D2
    CF2 -- Xác nhận hủy --> R2[Trừ phí 30% - Hoàn 70% cọc về ví tức thì]:::ok
    R2 --> NOTI2[Push cho cả 2 bên + mở lại lịch xe]:::warn
    NOTI2 --> CANC

    D2 --> HAND[Đến giờ nhận xe: Đang giao nhận xe]:::screen
    HAND --> CHKX((Hai bên kiểm tra xe thực tế và xác nhận bàn giao)):::action
    CHKX --> TRIP[Đang trong chuyến đi]:::screen
    TRIP --> RET((Trả xe: Chủ xe kiểm tra tình trạng và số km)):::action
    RET --> SET{Có phụ phí phát sinh?}:::decision
    SET -- Có: vượt km / trễ giờ --> FEE[Tính phụ phí theo điều khoản xe]:::warn
    SET -- Không --> FIN
    FEE --> FIN[Chủ xe xác nhận Hoàn thành chuyến]:::screen
    FIN --> PAY[Cộng doanh thu vào Ví CarNow của Host]:::ok
    PAY --> DONE[Đã hoàn thành - Đơn sang tab Đã hoàn tất]:::ok
    DONE --> RATE((Khách gửi đánh giá sao)):::action
    RATE --> T3
    T3 --> VIEW[Xem lại hợp đồng số đã ký]:::screen
    T4 --> VIEW
```

### 3.2 Bảng phân rã chi tiết (Step-by-step UX Matrix)

| Bước & Màn hình UI | Hành động người dùng | Phản hồi hệ thống | Trạng thái UI & Kịch bản ngoại lệ |
|---|---|---|---|
| **1. Chuyến của tôi (4 Tab)** | Chuyển Tab: *Chờ duyệt / Chờ thanh toán · Sắp tới & Đang thuê · Đã hoàn tất · Đã hủy*. | `GET /api/booking` phân loại theo trạng thái; hiển thị badge số lượng trên từng Tab. | **Loading:** skeleton. **Empty (mỗi Tab một nội dung riêng):** ví dụ "Chưa có chuyến nào" + CTA **Tìm xe**. **Error:** Thử lại. Hỗ trợ kéo để làm mới. |
| **2. Chi tiết đơn: Chờ chủ xe duyệt** | Xem thông tin; chạm **Hủy đơn**. | Hiển thị timeline trạng thái, tiền cọc đang tạm giữ, thông tin chủ xe. | Badge vàng *Chờ chủ xe duyệt*. Nút **Hủy đơn** dạng phụ (outline đỏ). |
| **3. Dialog hủy khi chờ duyệt** | Chạm **Xác nhận hủy** hoặc **Giữ đơn**. | Hiển thị rõ **hoàn 100% cọc, phí phạt 0đ**. Khi xác nhận: `PUT /api/booking/status` → đơn *Đã hủy*, hoàn cọc **tức thì** vào Ví CarNow, ghi lịch sử "Hoàn cọc". | **Loading:** nút spinner. **Toast thành công:** "Đã hoàn X đ vào Ví CarNow". **Race condition:** chủ xe vừa duyệt trong lúc khách hủy → dialog "Đơn vừa được duyệt, áp dụng phí hủy 30%" để khách xác nhận lại. |
| **4. Chủ xe xử lý đơn** | Chấp thuận (ký chiều 2) hoặc Từ chối. | *Chấp thuận:* đơn → **Đã duyệt** (nhãn "Đã xác nhận"), push tức thì cho khách. *Từ chối:* hoàn 100% cọc, đơn sang Đã hủy (BR-03). | Badge xanh lá khi Đã duyệt; đơn chuyển Tab **Sắp tới & Đang thuê**. |
| **5. Chi tiết đơn: Đã duyệt** | Xem hợp đồng, liên hệ chủ xe; chạm **Hủy chuyến** nếu cần. | Hiển thị đếm ngược đến ngày nhận xe, địa chỉ nhận xe, nút gọi / nhắn chủ xe. | Badge xanh lá "Đã xác nhận". |
| **6. Dialog hủy sau khi đã duyệt** | Đọc cảnh báo → **Xác nhận hủy** hoặc **Giữ chuyến**. | Hiển thị **minh bạch số tiền**: Cọc X đ → Phí hủy 30% (−Y đ) → Hoàn 70% (+Z đ). Khi xác nhận: trừ 30%, **hoàn 70% về ví tức thì**, mở lại lịch xe, push cho cả 2 bên. | Dialog **tông cam/đỏ**, yêu cầu **tick "Tôi hiểu sẽ bị trừ 30% phí hủy"** trước khi bật nút xác nhận. **Toast:** "Đã hoàn Z đ vào Ví CarNow". Đơn sang tab Đã hủy kèm dòng chi tiết phí. |
| **7. Giao nhận xe** | Đến giờ nhận, hai bên gặp mặt, kiểm tra xe, **xác nhận bàn giao** trên app. | Trạng thái → *Đang giao nhận xe* → *Đang trong chuyến đi*. | Badge xanh dương / xanh lá. **Ngoại lệ:** quá giờ nhận không bên nào xác nhận → nhắc push cho cả hai. |
| **8. Đang trong chuyến đi** | Xem thông tin chuyến, giới hạn km, thời hạn trả xe. | Hiển thị đếm ngược giờ trả, nhắc phụ phí nếu sắp trễ giờ. | Banner cam khi còn < 2 giờ đến hạn trả (đề xuất). |
| **9. Trả xe & Tất toán** | Chủ xe kiểm tra tình trạng và số km → nhập **số km thực tế** và thời gian trả → **Xác nhận hoàn thành**. | Đối chiếu với điều khoản trang Chi tiết xe (giới hạn km/ngày, đơn giá vượt km / trễ giờ) → tính khoản tất toán cuối → **cộng doanh thu vào Ví CarNow của Host** (BR-04). | **Màn hình Quyết toán:** bảng chi tiết (tiền thuê, phụ phí vượt km, phụ phí trễ giờ, tổng). **Loading** khi tính. **Error:** Thử lại, không cộng tiền khi chưa xác nhận. Khách nhận push "Chuyến đã hoàn thành" kèm phụ phí (nếu có). |
| **10. Đánh giá & Xem lại hợp đồng** | Khách chọn số sao, viết nhận xét; mở xem lại hợp đồng số. | Lưu đánh giá, hiển thị ở trang xe; hợp đồng PDF đã ký 2 chiều có thể xem lại ở cả tab Đã hoàn tất và Đã hủy. | **Skip được** đánh giá. **Disabled:** nút Gửi khi chưa chọn sao. |

### 3.3 Chỉ dẫn thiết kế cho Designer (UI/UX Notes)

- **Hệ badge trạng thái (thống nhất toàn app):** Chờ chủ xe duyệt = vàng · Đã duyệt / Đã xác nhận = xanh lá · Đang giao nhận / Đang trong chuyến = Ocean Navy · Đã hoàn thành = xanh lá đậm · Đã hủy = đỏ / xám. Luôn kèm **icon + chữ**, không chỉ dựa vào màu.
- **Tab bar 4 mục:** scroll ngang nếu chữ dài; Tab đang chọn gạch chân **Amber Orange**, chữ Ocean Navy; badge số lượng bán kính nhỏ ở góc.
- **Thumb-zone:** nút **Hủy** là hành động nguy hiểm, đặt dạng **outline đỏ, thấp hơn CTA chính**, không đặt sát CTA chính để tránh chạm nhầm. CTA chính (Liên hệ chủ xe / Xem hợp đồng) dùng Amber Orange nằm dưới cùng.
- **Dialog hủy:** chia **2 biến thể** rõ rệt: (a) *Hủy miễn phí*: tông trung tính, ghi "0đ phí phạt"; (b) *Hủy có phí 30%*: tông đỏ/cam, **bảng tính tiền 3 dòng** (Cọc → Phí hủy → Hoàn lại), ô tick xác nhận. Nút chính trong dialog là **"Xác nhận hủy"** màu đỏ, nút phụ **"Giữ chuyến"** màu Ocean Navy.
- **Màn hình Quyết toán (Host):** bảng chi tiết dạng list, dòng tổng in đậm cỡ lớn; phụ phí hiển thị màu cam; có nút **Xác nhận hoàn thành** Amber Orange sticky đáy.
- **Cần thiết kế (modal / toast / empty):** 2 biến thể Dialog hủy, Dialog race-condition "Đơn vừa được duyệt", Toast hoàn tiền thành công, 4 Empty state theo Tab, Màn hình Quyết toán, Banner nhắc trả xe, Màn hình Đánh giá sao (có Skip), Màn hình xem hợp đồng đã ký (read-only, có nút tải).
- **Timeline trạng thái:** thanh dọc 5 mốc (*Chờ chủ xe duyệt → Đã duyệt → Đang giao nhận xe → Đang trong chuyến đi → Đã hoàn thành*), mốc hiện tại tô đậm, mốc đã qua có ✓, nhánh hủy hiển thị mốc đỏ cuối.

---

### Phụ lục Phần 3: Checklist Toast / Modal / Empty cần thiết kế

| Loại | Tên | Luồng |
|---|---|---|
| Dialog | Pre-permission camera · Permission denied · Thoát và lưu nháp · Xác nhận trước khi gửi E-KYC | 1 |
| Dialog | Chặn đặt xe do chưa E-KYC (3 biến thể) · Xe vừa được đặt · Lịch đã bị khóa · Xác nhận từ chối | 2 |
| Dialog | Hủy miễn phí (0đ) · Hủy có phí 30% · Đơn vừa được duyệt (race condition) | 3 |
| Toast | Lỗi mạng khi gửi E-KYC · Xe đã có người thuê · Nạp tiền thành công · Chấp thuận thành công · Hoàn tiền thành công | 1, 2, 3 |
| Empty | Không tìm thấy xe (bộ lọc) · Chuyến theo 4 Tab · Ô ảnh E-KYC trống | 1, 2, 3 |
| Error | Bubble lỗi AI · Mã VietQR hết hạn · Upload ảnh lỗi · Không tải được danh sách | 1, 2, 3 |

---

# PHẦN 4: QUY TẮC NGHIỆP VỤ, CHỈ SỐ ĐO LƯỜNG & MA TRẬN TRUY VẾT

## 1. Quy tắc nghiệp vụ & Xử lý ngoại lệ (Business Rules & Edge Cases)

**BR-01 – Điều kiện bắt buộc để đặt xe:** Khách thuê chỉ được phép gửi yêu cầu đặt xe khi hồ sơ E-KYC đạt trạng thái *Đã xác minh* và số dư khả dụng trong Ví CarNow lớn hơn hoặc bằng mức tiền cọc quy định của chuyến đi.

**BR-02 – Chống trùng lịch đặt xe (Double-Booking Prevention):** Khi một yêu cầu đặt xe được Chủ xe chuyển sang trạng thái *Đã duyệt*, hệ thống tự động khóa khung thời gian từ ngày nhận đến ngày trả của chiếc xe đó. Các ngày đã khóa hiển thị **ô đỏ, không cho chọn** trên Lịch thuê xe. Các yêu cầu đặt xe khác trùng khoảng thời gian này sẽ bị chặn hoặc tự động từ chối.

**BR-03 – Quy tắc hủy chuyến & Hoàn cọc vào Ví CarNow** *(đã cập nhật v1.1)*:

| Tình huống | Phí hủy | Hoàn về Ví CarNow của khách | Thời điểm hoàn |
|---|---|---|---|
| Khách hủy khi đơn đang *Chờ chủ xe duyệt* | 0đ | 100% tiền cọc | Tức thì |
| Chủ xe *Từ chối* đơn đặt xe | 0đ | 100% tiền cọc; đơn chuyển tab *Đã hủy* | Tức thì |
| Khách hủy sau khi đơn *Đã duyệt* | **30%** tiền cọc | **70%** tiền cọc | Tức thì |

- Hệ thống hiển thị rõ số tiền (cọc, phí hủy, hoàn lại) **trước khi** khách xác nhận hủy.
- Khi hủy sau khi *Đã duyệt*, lịch xe được mở lại và gửi thông báo cho cả hai bên.
- Mọi biến động được ghi vào lịch sử số dư Ví CarNow.

**BR-04 – Tất toán & Phụ phí phát sinh sau chuyến đi:** Khi kết thúc chuyến đi (*Đã hoàn thành*), hệ thống đối chiếu số km thực tế và thời gian trả xe so với quy định trên trang chi tiết xe (giới hạn km tối đa/ngày, đơn giá phụ phí vượt km hoặc trễ giờ) để tính toán khoản tất toán cuối cùng và cộng doanh thu cho thuê vào Ví CarNow của Chủ xe.

**BR-05 – Xử lý trạng thái rỗng & Lỗi kết nối (Empty & Error States):**
- *Trợ lý AI không trả về danh sách xe:* Kích hoạt cơ chế dự phòng Dual-layer Resolution để tự động truy vấn và hiển thị các xe đang sẵn sàng (AVAILABLE) trong hệ thống, đảm bảo người dùng luôn có thẻ xe tương tác để bấm xem.
- *Bộ lọc tìm kiếm không có kết quả:* Hiển thị màn hình thông báo không tìm thấy xe phù hợp kèm nút gợi ý **Xóa bộ lọc** hoặc **Hỏi Trợ lý AI**.
- *Hồ sơ E-KYC không đạt:* Chuyển trạng thái sang *Bị từ chối* kèm lý do cụ thể từ hệ thống (ảnh mờ, sai hạng bằng, giấy tờ hết hạn...) và cho phép khách thuê chỉnh sửa lại đúng bước bị lỗi mà không cần nhập lại từ đầu.

## 2. Chỉ số đo lường thành công (Success Metrics / KPIs)

| Nhóm chỉ số | Tên chỉ số (Metric) | Mục tiêu kỳ vọng (Target) | Ý nghĩa đánh giá |
|---|---|---|---|
| Số hóa quy trình | Tỷ lệ hoàn tất quy trình thuê xe không giấy tờ gốc (Paperless) | 100% giao dịch thực hiện qua E-KYC & Hợp đồng số | Chứng minh giải quyết triệt để rủi ro giữ CCCD/giấy tờ gốc của khách. |
| Trải nghiệm E-KYC | Thời gian trung bình hoàn thành 6 bước định danh E-KYC | < 3 phút / hồ sơ | Đảm bảo luồng 6 bước trực quan, công cụ cắt/xoay ảnh hoạt động mượt mà. |
| Hiệu quả Trợ lý AI | Thời gian từ lúc gửi tin nhắn AI đến khi bấm vào thẻ xe đề xuất | < 30 giây | Đánh giá khả năng hiểu ngữ cảnh tiếng Việt và độ chính xác của gợi ý xe. |
| Hiệu năng hệ thống | Tốc độ khung hình chuyển đổi Dark/Light Mode (Ripple Overlay) | Ổn định 60 / 120 FPS | Đảm bảo trải nghiệm UI/UX mượt mà, không giật lag trên cả Android và iOS. |
| Độ tin cậy API | Thời gian phản hồi trung bình của các REST API (Spring Boot) | < 500 ms (trừ tác vụ xử lý AI) | Đảm bảo tốc độ tải danh sách xe, ví tiền và cập nhật trạng thái đơn nhanh chóng. |

## 3. Phạm vi giới hạn & Hướng phát triển (Out of Scope & Future Roadmap)

**Ngoài phạm vi phiên bản hiện tại (Out of Scope v1.0):**
- Chưa tích hợp thiết bị phần cứng IoT trên ô tô (định vị GPS thời gian thực của xe đang di chuyển hoặc mở khóa cửa xe từ xa qua Bluetooth/4G).
- Chưa tích hợp cổng thanh toán thẻ tín dụng quốc tế (Visa/Mastercard) và ví điện tử bên thứ ba (MoMo, ZaloPay); mọi giao dịch thực hiện qua Ví nội bộ CarNow Wallet và chuyển khoản VietQR.
- Chưa hỗ trợ đa ngôn ngữ (phiên bản hiện tại tập trung tối ưu giao diện và Trợ lý AI tiếng Việt).
- Chưa tự động đối chiếu khuôn mặt (Selfie được duyệt thủ công).

**Hướng phát triển tiếp theo (Future Roadmap v2.0):**
- Tích hợp công nghệ AI OCR & Face Matching tự động để quét trích xuất thông tin CCCD/GPLX và đối chiếu khuôn mặt Selfie theo thời gian thực ngay khi chụp.
- Tích hợp Bản đồ tương tác (Interactive Map View) cho phép khách thuê tìm kiếm và xem vị trí các xe sẵn sàng xung quanh bán kính gần nhất.
- Bổ sung gói Bảo hiểm chuyến đi tự lái theo ngày tích hợp trực tiếp vào bước tính phí trong Booking.

## 4. Ma trận ánh xạ Tính năng – Màn hình UI – Backend API (Traceability Matrix)

Bảng dưới đây liên kết trực tiếp giữa Yêu cầu chức năng (PRD) với các Màn hình thiết kế (nhóm UI/UX) và Hệ thống API (nhóm Lập trình):

| Mã FR | Tên Module | Màn hình UI/UX tương ứng | Endpoint API Backend (Spring Boot) |
|---|---|---|---|
| **FR-01** | Xác thực & Tài khoản | • Màn hình Welcome & Onboarding<br>• Màn hình Đăng ký & Xác thực OTP<br>• Màn hình Đăng nhập | • `POST /api/auth/register/send-otp`<br>• `POST /api/auth/register/verify-otp`<br>• `POST /api/auth/login` |
| **FR-02** | Khám phá & Chi tiết xe | • Màn hình Trang chủ (Danh mục hãng/phân khúc)<br>• Bottom Sheet / Màn hình Bộ lọc nâng cao<br>• Màn hình Chi tiết xe & Xem ảnh toàn màn hình | • `GET /api/vehicles` (kèm query params lọc địa điểm, giá, số chỗ, hộp số, nhiên liệu) |
| **FR-03** | Trợ lý AI tư vấn xe | • Màn hình Chat CarNow AI Assistant (Prompt chips + Interactive Car Cards) | • `POST /api/ai/chat` |
| **FR-04** | Định danh E-KYC 6 bước | • Màn hình Hồ sơ (Profile & Thẻ trạng thái xác minh)<br>• Luồng 6 màn hình E-KYC (Thông tin, CCCD, GPLX, Selfie, Liên hệ khẩn cấp, Cam kết)<br>• Màn hình Giới thiệu & Xác nhận trước khi gửi | • `GET /api/users/veri/status` (và các API cập nhật hồ sơ định danh) |
| **FR-05** | Quản lý xe (Host) | • Màn hình Đăng ký xe mới (Upload 4 ảnh + 3 giấy tờ)<br>• Màn hình Quản lý xe của tôi (Host Dashboard) | • `POST /api/vehicles`<br>• `GET /api/vehicles/my-vehicles` |
| **FR-06** | Đặt xe & Hợp đồng 2 chiều | • Màn hình Lịch thuê xe (ô đỏ = ngày bận)<br>• Màn hình Xem & Ký hợp đồng điện tử PDF<br>• Màn hình Chi tiết đơn đặt xe (Duyệt/Từ chối) | • `POST /api/booking`<br>• `PUT /api/booking/status` |
| **FR-07** | Quản lý chuyến thuê | • Màn hình Chuyến của tôi (4 Tabs trạng thái)<br>• Dialog Hủy đơn (2 biến thể)<br>• Màn hình Quyết toán & Đánh giá<br>• Màn hình Xem lại hợp đồng số đã ký | • `GET /api/booking` (phân loại theo trạng thái chuyến đi)<br>• `PUT /api/booking/status` (hủy / hoàn thành) |
| **FR-08** | Ví điện tử CarNow Wallet | • Màn hình Ví CarNow (Số dư & Lịch sử giao dịch)<br>• Bottom Sheet / Màn hình Nạp tiền VietQR<br>• Màn hình Yêu cầu rút tiền ngân hàng | • `GET /api/my-wallet`<br>• `POST /api/my-wallet/deposit`<br>• `POST /api/withdraw` |
| **FR-09** | Cá nhân hóa & UI/UX | • Màn hình Cài đặt giao diện (Light/Dark Mode Ripple Overlay)<br>• Cửa sổ chọn Avatar cá nhân hóa | • Lưu trữ cục bộ qua SharedPreferences (không gọi API mạng) |

---

# PHỤ LỤC: CÂU HỎI MỞ CẦN CHỐT VỚI TEAM DEV / BA

Các điểm dưới đây được **đề xuất thêm** trong Phần 3 để Designer đủ trạng thái màn hình, chưa có trong PRD gốc:

1. **Validate E-KYC:** tuổi ≥ 18 ở B1; SĐT người thân ≠ SĐT khách ở B5.
2. **VietQR:** thời hạn hiệu lực mã và cách khớp lệnh (webhook ngân hàng hay polling).
3. **Race condition:** khách hủy cùng lúc chủ xe duyệt; hai đơn trùng lịch cùng chờ duyệt.
4. **Banner nhắc trả xe** khi còn dưới 2 giờ đến hạn.
5. **Tự động hết hạn đơn** nếu chủ xe không phản hồi: PRD chưa quy định thời hạn và cách hoàn cọc.
6. **Đồng bộ thuật ngữ:** backend dùng `Đã duyệt` hay `Đã xác nhận` cho cùng một trạng thái (PRD đang dùng "Đã duyệt", nhãn hiển thị "Đã xác nhận").
7. **API:** cần xác nhận endpoint lấy lịch bận của xe (hiện chưa có trong ma trận truy vết) và endpoint nộp / cập nhật hồ sơ E-KYC theo từng bước.
8. **Luồng riêng cho Chủ xe** (đăng xe, quản lý xe, rút tiền): Phần 3 hiện tập trung vào Khách thuê; có thể bổ sung Luồng 4 ở phiên bản sau.