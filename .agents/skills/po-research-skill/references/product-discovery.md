# Khung Khám Phá Sản Phẩm & Ưu Tiên Tính Năng (Product Discovery & Prioritization)

Tài liệu này hướng dẫn chi tiết quy trình Khám phá Sản phẩm (Product Discovery), đóng khung vấn đề của khách hàng, tạo lập giả thuyết kiểm chứng và ưu tiên tính năng dựa trên dữ liệu cho nền tảng CarNow.

---

## 1. Các Nguyên Tắc Khám Phá Sản Phẩm Cốt Lõi

Khám phá sản phẩm (Product Discovery) là quá trình *xác định đúng sản phẩm cần xây dựng* trước khi đội ngũ lập trình bắt tay vào thực thi (Delivery). Để tránh tình trạng trở thành "xưởng sản xuất tính năng" (Feature Factory) xây dựng những chức năng mà không ai dùng, cần tuân thủ 4 nguyên tắc:

1. **Tập trung vào Nỗi đau của Người dùng, không chạy theo Yêu cầu tính năng:** Người dùng hoặc các bên liên quan thường yêu cầu giải pháp cụ thể (Ví dụ: *"Hãy làm chatbot AI"*). Nhiệm vụ của Product Owner là đào sâu để hiểu vấn đề thực sự đằng sau (Ví dụ: *"Khách thuê xe lo lắng không biết xử lý thế nào khi xe bị thủng lốp lúc nửa đêm"*).
2. **Quản trị 4 Rủi ro Sản phẩm Cốt lõi (Khung Marty Cagan):**
   - *Rủi ro về Giá trị (Value Risk):* Khách hàng có thực sự muốn thuê xe hay đăng ký cho thuê xe trên CarNow không?
   - *Rủi ro về Độ khả dụng (Usability Risk):* Người dùng có dễ dàng tự mình thao tác tìm xe, ký hợp đồng số và thanh toán không?
   - *Rủi ro về Tính khả thi kỹ thuật (Feasibility Risk):* Đội ngũ kỹ thuật có khả năng xây dựng, vận hành và mở rộng giải pháp này trên Flutter và hạ tầng hiện tại không?
   - *Rủi ro về Tính khả thi kinh doanh & Pháp lý (Viability Risk):* Tính năng này có phù hợp với luật giao thông, luật an toàn thông tin và mang lại hiệu quả tài chính bền vững không?
3. **Duy trì Nhịp độ Khám phá Liên tục (Continuous Discovery Cadence):** Thực hiện ít nhất 2 cuộc trò chuyện mỗi tuần (1 khách thuê, 1 chủ xe) để liên tục nắm bắt hơi thở của thị trường.

---

## 2. Cách Đóng Khung Vấn Đề (Problem Statement Framing)

Mọi sáng kiến tính năng mới đều phải bắt đầu từ một **Tuyên bố vấn đề** có cấu trúc chuẩn mực:

```
[Nhóm Người Dùng Mục Tiêu] gặp phải [Vấn Đề / Điểm Nghẽn Cụ Thể] trong bối cảnh [Tình Huống / Quy Trình], 
dẫn đến [Tác Động Tiêu Cực Đến Cảm Xúc Hoặc Doanh Thu]. 
Hiện nay, họ giải quyết việc đó bằng [Cách Tạm Thời], nhưng cách này thất bại vì [Lý Do Thất Bại].
```

### Ví dụ Thực Tế: Tranh Chấp Vết Xước Xe Lúc Bàn Giao
- **Nhóm người dùng:** Khách thuê xe lần đầu và các chủ xe cá nhân (P2P Hosts).
- **Vấn đề cụ thể:** Tranh cãi gay gắt về việc các vết xước sơn ở cản trước và mâm xe là có từ trước hay mới phát sinh trong chuyến đi.
- **Bối cảnh:** Lúc bàn giao nhận xe và trả xe tại các tầng hầm chung cư thiếu ánh sáng.
- **Tác động tiêu cực:** Khách thuê cảm thấy bị gài bẫy, đánh giá 1 sao trên mạng xã hội; chủ xe bức xúc giữ lại toàn bộ tiền cọc, khiến đội ngũ hỗ trợ khách hàng phải can thiệp xử lý mệt mỏi.
- **Cách làm tạm thời hiện tại:** Khách tự dùng điện thoại cá nhân chụp vài tấm ảnh lưu trong máy.
- **Điểm yếu của cách tạm thời:** Ảnh chụp góc mờ, thiếu thời gian chụp được xác thực, không có định vị GPS và không có chữ ký xác nhận đồng thuận của cả hai bên.

---

## 3. Cây Giải Pháp Cơ Hội (Opportunity Solution Tree - OST)

Ứng dụng khung phương pháp luận của Teresa Torres (*Continuous Discovery Habits*), Cây Giải Pháp Cơ Hội giúp kết nối mục tiêu kinh doanh chiến lược với các đầu việc trong backlog:

```mermaid
graph TD
    Outcome["Mục Tiêu Kinh Doanh: Tăng tỷ lệ khách thuê lặp lại sau 30 ngày thêm 25%"]
    
    Outcome --> Opp1["Cơ hội 1: Khách thuê lo lắng và ức chế vì thủ tục hoàn tiền cọc quá lâu"]
    Outcome --> Opp2["Cơ hội 2: Khách thuê bất an về tranh chấp vết trầy xước có sẵn trên xe"]
    Outcome --> Opp3["Cơ hội 3: Chủ xe phản hồi duyệt đơn thuê quá chậm (trên 2 tiếng)"]

    Opp1 --> Sol1A["Giải pháp 1A: Tự động hoàn tiền cọc về ví CarNow Pay ngay khi chủ xe ký trả xe"]
    Opp1 --> Sol1B["Giải pháp 1B: Miễn cọc tiền mặt bằng cách liên kết xác thực tài khoản ngân hàng"]

    Opp2 --> Sol2A["Giải pháp 2A: Quy trình chụp ảnh 8 góc quanh xe có hướng dẫn khung chụp trên app"]
    Opp2 --> Sol2B["Giải pháp 2B: Gói bảo hiểm miễn trừ trách nhiệm vết xước nhỏ (30.000đ/ngày)"]

    Opp3 --> Sol3A["Giải pháp 3A: Huy hiệu 'Duyệt Tức Thì' cho các chủ xe uy tín tự động nhận đơn"]
    Opp3 --> Sol3B["Giải pháp 3B: Bắn thông báo đẩy tức thì qua Telegram / Zalo OA cho chủ xe"]
```

---

## 4. Thiết Lập Giả Thuyết & Thử Nghiệm Tối Thiểu (MVE)

Trước khi yêu cầu đội ngũ lập trình dành hàng tuần để viết code, PO phải thiết lập giả thuyết và kiểm chứng bằng các Thử nghiệm Khả thi Tối thiểu (Minimum Viable Experiments - MVE):

### 4.1 Cấu Trúc Giả Thuyết Chuẩn Mực
```
Chúng tôi tin rằng [Nhóm Người Dùng Mục Tiêu] đang gặp khó khăn vì [Nỗi Đau Đã Nhận Diện].
Nếu chúng tôi cung cấp [Giải Pháp Đề Xuất],
Họ sẽ đạt được [Kết Quả Người Dùng Mong Đợi],
Dẫn đến [Chỉ Số Đo Lường Kinh Doanh Thay Đổi Tích Cực].
Chúng tôi xác nhận giả thuyết này ĐÚNG khi đạt được [Ngưỡng Đo Lường Định Lượng] trong vòng [Khoảng Thời Gian Thử Nghiệm].
```

### 4.2 Các Phương Pháp Thử Nghiệm Tối Thiểu (MVE)
- **Thử nghiệm Cửa Giả (Fake Door Test):** Đặt một nút bấm trên giao diện (Ví dụ: *"Mua thêm gói bảo hiểm trầy xước - 30.000đ/ngày"*). Khi người dùng bấm vào, ứng dụng ghi nhận số lượt click và hiện thông báo: *"Tính năng sắp ra mắt trong tuần tới! Bạn chưa bị trừ khoản tiền này."* Đo lường chính xác tỷ lệ chuyển đổi trước khi viết backend.
- **Thử nghiệm Đóng vai (Concierge Test):** Đội ngũ vận hành tự tra cứu thủ công biển số xe vi phạm trên cổng CSGT cho 50 chuyến đi đầu tiên để đo lường tỷ lệ vi phạm thực tế và thời gian đối soát trước khi đầu tư xây dựng API tự động hóa.

---

## 5. Các Khung Ưu Tiên Tính Năng (Prioritization Frameworks)

### 5.1 Mô Hình Chấm Điểm RICE
Khung tính điểm RICE giúp loại bỏ cảm tính cá nhân của các bên liên quan:

$$\text{Điểm RICE} = \frac{\text{Độ Phủ (Reach)} \times \text{Mức Tác Động (Impact)} \times \text{Độ Tự Tin (Confidence)}}{\text{Công Sức Kỹ Thuật (Effort)}}$$

| Yếu tố | Ý nghĩa | Thang điểm quy ước |
| :--- | :--- | :--- |
| **Độ Phủ (Reach - R)** | Số lượng người dùng hoặc giao dịch được hưởng lợi trong 1 quý. | Số lượng cụ thể (Ví dụ: 1.500 lượt đặt xe). |
| **Mức Tác Động (Impact - I)** | Mức độ cải thiện trải nghiệm hoặc tăng trưởng doanh thu. | Tối cao = 3.0, Cao = 2.0, Trung bình = 1.0, Thấp = 0.5, Rất thấp = 0.25. |
| **Độ Tự Tin (Confidence - C)** | Mức độ chắc chắn của nhóm dựa trên số liệu thực chứng. | Rất cao (đã thử nghiệm thực tế) = 100%, Khá cao (phỏng vấn sâu) = 80%, Thấp (phán đoán) = 50%. |
| **Công Sức (Effort - E)** | Tổng nhân-tuần (person-weeks) của lập trình viên, designer và tester. | Số tuần làm việc (Ví dụ: 2 dev làm trong 2 tuần = 4 nhân-tuần). |

#### Bảng Chấm Điểm RICE Mẫu Cho CarNow:
| Tính năng ứng viên | Độ Phủ (R) | Tác Động (I) | Tự Tin (C) | Công Sức (E) | Điểm RICE | Thứ hạng |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Chụp ảnh 8 góc kiểm tra xe khi bàn giao** | 2.000 | 2.0 (Cao) | 80% (Khá cao) | 3 nhân-tuần | **1.066** | **1** |
| **Nạp tiền VietQR tự động & Hoàn cọc tức thì**| 2.500 | 1.0 (TB) | 100% (Rất cao)| 2 nhân-tuần | **1.250** | **1** |
| **Trợ lý ảo AI giải đáp thắc mắc thuê xe** | 800 | 0.5 (Thấp) | 50% (Thấp) | 4 nhân-tuần | **50** | **4** |
| **Tự động tra cứu phạt nguội Cục CSGT** | 1.200 | 2.0 (Cao) | 80% (Khá cao) | 4 nhân-tuần | **480** | **2** |

### 5.2 Khung Phân Loại MoSCoW
Dùng để xác định ranh giới phát hành rõ ràng cho từng phiên bản:
- **Must Have (Bắt buộc phải có):** Các tính năng cốt lõi không thể thiếu, nếu thiếu thì sản phẩm vi phạm pháp luật hoặc không thể hoạt động (Ví dụ: Định danh eKYC CCCD/GPLX, ký hợp đồng điện tử, thanh toán đặt xe qua VietQR).
- **Should Have (Nên có):** Các tính năng mang lại giá trị cao, nếu thiếu thì vẫn có thể giải quyết tạm bằng quy trình thủ công (Ví dụ: Ví rút tiền tự động cho chủ xe, bộ lọc chi tiết hộp số/nhiên liệu).
- **Could Have (Có thể có):** Các tính năng hữu ích nếu còn thời gian (Ví dụ: Danh sách xe yêu thích, giao diện tối Dark Mode, hiệu ứng Ripple).
- **Won't Have (Chưa làm trong đợt này):** Thống nhất dứt khoát không đưa vào đợt phát hành này để tránh phình to phạm vi (Ví dụ: Hệ thống quản lý đội xe doanh nghiệp quy mô lớn, thanh toán đa ngoại tệ quốc tế).

---

## 6. Định Hình MVP & Lộ Trình Phát Hành (Release Roadmap)

```mermaid
gantt
    title Lộ Trình Khám Phá & Phát Hành Sản Phẩm CarNow
    dateFormat  YYYY-MM
    section MVP Khởi Động (Tháng 1-2)
    Định danh danh tính eKYC (CCCD/GPLX)    :done, 2026-11, 2026-12
    Luồng tìm kiếm xe & Đặt lịch thuê        :done, 2026-11, 2026-12
    Cổng nạp tiền VietQR & Ví CarNow Pay    :active, 2026-12, 2027-01
    Hợp đồng điện tử PDF & Chữ ký số        :active, 2026-12, 2027-01
    section Giai Đoạn Tiếp Theo (Tháng 3-4)
    Chụp ảnh hướng dẫn 8 góc bàn giao xe    :2027-01, 2027-02
    Cơ chế ký quỹ giữ tiền phạt nguội 15 ngày:2027-02, 2027-03
    Tính năng Đặt xe duyệt tức thì cho Host :2027-02, 2027-03
    section Giai Đoạn Tương Lai (Tháng 5-7)
    Tích hợp thiết bị định vị GPS & OBD-II  :2027-03, 2027-05
    Xuất hóa đơn điện tử VAT tự động        :2027-04, 2027-06
    Bản đồ trạm sạc & Gợi ý lịch trình EV   :2027-05, 2027-07
```

---

## 7. Các Chỉ Số Đo Lường Thành Công (AARRR Metrics)

Theo dõi sự thành công của sản phẩm thông qua phễu **AARRR (Pirate Metrics)**:

```
Thu hút (Acquisition) ──> Kích hoạt (Activation) ──> Giữ chân (Retention) ──> Doanh thu (Revenue) ──> Lan tỏa (Referral)
```

1. **Thu hút (Acquisition):**
   - Chi phí để có một khách thuê đã xác thực (CAC).
   - Tỷ lệ chủ xe hoàn tất đăng tải xe thành công trên tổng số lượt bắt đầu đăng ký.
2. **Kích hoạt (Activation):**
   - Tỷ lệ chuyển đổi từ tìm kiếm xe sang gửi yêu cầu đặt xe (Mục tiêu: $> 12\%$).
   - Tỷ lệ vượt qua định danh eKYC ngay trong lần đầu tiên (Mục tiêu: $> 85\%$).
3. **Giữ chân (Retention):**
   - Tỷ lệ khách thuê quay lại đặt xe sau 60 ngày (Mục tiêu: $> 20\%$).
   - Tỷ lệ chủ xe duy trì mở lịch nhận xe vào dịp cuối tuần (Mục tiêu: $> 70\%$).
4. **Doanh thu (Revenue):**
   - Tổng giá trị giao dịch đơn thuê trên sàn (GMV).
   - Tỷ lệ hoa hồng thực tế sàn thu về (Target: $30\%$).
   - Thời gian thuê trung bình mỗi đơn (Mục tiêu: 2.2 ngày).
5. **Lan tỏa & An toàn (Referral & Trust):**
   - Điểm số hài lòng của khách hàng NPS ($> 50$ đối với khách, $> 40$ đối với chủ xe).
   - Tỷ lệ chuyến đi xảy ra tranh chấp bồi thường xước xe (Mục tiêu: $< 2\%$).
   - Thời gian hoàn tất giải ngân tiền cọc về tài khoản khách (Mục tiêu: $< 2$ giờ sau khi trả xe).
