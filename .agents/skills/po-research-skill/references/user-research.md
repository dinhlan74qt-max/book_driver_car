# Phương Pháp Nghiên Cứu Người Dùng: Hệ Sinh Thái Thuê Xe Tự Lái

Tài liệu này cung cấp phương pháp luận nghiên cứu người dùng toàn diện dành cho nền tảng di chuyển hai chiều (Two-Sided Mobility Platform). Thiết lập quy chuẩn cho việc phân khúc người dùng, khung Việc cần làm (Jobs To Be Done - JTBD), bản đồ hành trình trải nghiệm, kịch bản phỏng vấn định tính và xây dựng chân dung người dùng (Persona).

---

## 1. Các Nhóm Người Dùng Trong Hệ Sinh Thái CarNow

Nền tảng CarNow kết nối nhiều bên liên quan trong một hệ sinh thái khép kín:

```mermaid
graph TD
    System["Hệ sinh thái CarNow"]
    System --> Renter["Bên Cầu: Khách thuê xe"]
    System --> Supply["Bên Cung: Chủ xe đối tác"]
    System --> Internal["Nội bộ: Vận hành & Hỗ trợ"]

    Renter --> U1["Nhóm 1: Khách du lịch nghỉ dưỡng cuối tuần"]
    Renter --> U2["Nhóm 2: Khách công tác & Doanh nhân"]
    Renter --> U3["Nhóm 3: Gia đình nhiều thế hệ"]

    Supply --> U4["Nhóm 4: Chủ xe cá nhân nhàn rỗi (P2P Host)"]
    Supply --> U5["Nhóm 5: Hộ kinh doanh & Nhà xe quy mô nhỏ"]

    Internal --> U6["Nhóm 6: Đội ngũ CSKH & Duyệt hồ sơ KYC"]
```

---

## 2. Nhu Cầu Chi Tiết, Nỗi Đau & Khung JTBD (Jobs To Be Done)

### 2.1 Nhóm 1: Khách Du Lịch Nghỉ Dưỡng Cuối Tuần (Leisure Travelers)
- **Đặc điểm:** Nhân viên văn phòng trẻ, các cặp đôi hoặc nhóm bạn bè (độ tuổi 22–35) thực hiện các chuyến đi dã ngoại ngắn ngày từ 2 đến 3 ngày.
- **Động lực chính:** Tự do lịch trình, không gian riêng tư, muốn trải nghiệm cảm giác lái các dòng xe mới (xe gầm cao, xe điện hiện đại).
- **Nỗi đau & ức chế lớn nhất (Pain Points):**
  - Nhà xe truyền thống bắt thế chấp xe máy đắt tiền kèm giấy tờ gốc (cà vẹt xe máy).
  - Xuất hiện phụ phí bất ngờ khi trả xe (phí rửa xe, phụ phí ngoài giờ, tranh chấp vết xước nhỏ).
  - Xe nhận được không đúng như hình ảnh, nội thất có mùi hôi hoặc điều hòa kém lạnh.
  - Hợp đồng giấy tờ phức tạp, phải ký tay rườm rà.
- **Khung JTBD (Jobs To Be Done):**
  - *Việc chức năng (Functional Job):* "Thuê một chiếc xe sạch sẽ, vận hành êm ái trong 48 giờ với thủ tục ký hợp đồng số nhanh chóng trên điện thoại để nhóm bạn có thể khởi hành ngay mà không cần đi lại ký giấy tờ."
  - *Việc cảm xúc (Emotional Job):* Cảm thấy an tâm, tự chủ và thoải mái, không lo sợ bị bắt đền các vết trầy xước có từ trước.
  - *Việc xã hội (Social Job):* Thể hiện phong cách sống hiện đại, năng động và tự tin trước bạn bè.

### 2.2 Nhóm 2: Khách Đi Công Tác & Doanh Nghiệp (Business Travelers)
- **Đặc điểm:** Quản lý kinh doanh, chuyên gia, freelancer cần di chuyển công tác giữa các tỉnh lân cận hoặc các khu công nghiệp.
- **Động lực chính:** Đúng giờ, hình ảnh lịch sự chuyên nghiệp, không gian yên tĩnh để nghe điện thoại, cần hóa đơn chứng từ hợp lệ.
- **Nỗi đau & ức chế lớn nhất (Pain Points):**
  - Không thể xuất được hóa đơn điện tử VAT hợp lệ từ các chủ xe cho thuê cá nhân tự phát.
  - Chủ xe hủy chuyến phút chót làm lỡ cuộc họp quan trọng với đối tác.
  - Xe giao trễ giờ tại sảnh khách sạn hoặc sân bay.
- **Khung JTBD (Jobs To Be Done):**
  - *Việc chức năng (Functional Job):* "Đặt nhanh một chiếc sedan lịch sự, giao nhận đúng giờ tại sân bay với đầy đủ chứng từ thanh toán điện tử để phục vụ công việc."
  - *Việc cảm xúc (Emotional Job):* Giảm bớt căng thẳng về lịch trình di chuyển, yên tâm tập trung vào công việc chuyên môn.
  - *Việc xã hội (Social Job):* Giữ gìn hình ảnh chuyên nghiệp, uy tín khi gặp gỡ đối tác và khách hàng.

### 2.3 Nhóm 3: Gia Đình Nhiều Thế Hệ (Family Travelers)
- **Đặc điểm:** Các bậc phụ huynh (30–50 tuổi) đi du lịch cùng con nhỏ và bố mẹ lớn tuổi.
- **Động lực chính:** Xe rộng rãi, an toàn cao, khoang hành lý lớn để vali và xe đẩy em bé, nội thất sạch sẽ tuyệt đối.
- **Nỗi đau & ức chế lớn nhất (Pain Points):**
  - Cốp xe quá nhỏ không chứa đủ đồ đạc cho cả gia đình 5 - 7 người.
  - Nội thất xe có mùi thuốc lá hoặc mùi hôi khiến người già và trẻ nhỏ bị say xe.
  - Chủ xe bất ngờ báo hủy xe sát ngày khởi hành cao điểm khiến cả gia đình bơ vơ.
- **Khung JTBD (Jobs To Be Done):**
  - *Việc chức năng (Functional Job):* "Thuê một chiếc xe 7 chỗ MPV rộng rãi, khoang xe thơm tho và sạch sẽ để đưa đại gia đình đi nghỉ mát an toàn."
  - *Việc cảm xúc (Emotional Job):* Cảm thấy yên tâm và làm tròn trách nhiệm chăm sóc sức khỏe, sự tiện nghi cho các thành viên trong gia đình.
  - *Việc xã hội (Social Job):* Được người thân ghi nhận là người chu đáo, biết sắp xếp chu toàn cho gia đình.

### 2.4 Nhóm 4: Chủ Xe Đối Tác Cá Nhân (P2P Vehicle Hosts)
- **Đặc điểm:** Người sở hữu xe ô tô cá nhân nhưng xe thường nằm bãi từ thứ Hai đến thứ Sáu, muốn cho thuê để kiếm thêm thu nhập bù tiền trả góp ngân hàng, tiền gửi xe và bảo hiểm.
- **Động lực chính:** Thu nhập ròng từ 5 đến 15 triệu VNĐ/tháng; nhận tiền thanh toán sòng phẳng, nhanh chóng (nhận 70% doanh thu); an toàn tuyệt đối cho chiếc xe.
- **Nỗi đau & ức chế lớn nhất (Pain Points):**
  - Nỗi sợ lớn nhất: Bị lừa đảo chiếm đoạt xe, người thuê mang xe đi cầm cố bất hợp pháp.
  - Nỗi sợ phạt nguội: Sau khi trả xe 2 - 4 tuần mới nhận được thông báo phạt nguội của Cảnh sát giao thông nhưng khách thuê đã cắt đứt liên lạc.
  - Khách làm trầy xước xe, hút thuốc trong xe, làm rách nỉ nhưng không chịu bồi thường.
  - Nền tảng giam tiền thanh toán quá lâu hoặc tính phí hoa hồng quá cao.
- **Khung JTBD (Jobs To Be Done):**
  - *Việc chức năng (Functional Job):* "Cho thuê chiếc xe nhàn rỗi cho những người lái xe uy tín đã được định danh, nhận đủ 70% doanh thu về ví ngay khi kết thúc chuyến đi mà không phải tốn thời gian quản lý thủ công."
  - *Việc cảm xúc (Emotional Job):* An tâm rằng tài sản có giá trị lớn của mình được bảo vệ, có hợp đồng pháp lý bảo vệ và được theo dõi an toàn.
  - *Việc xã hội (Social Job):* Trở thành một người chủ xe thông minh, biết cách khai thác dòng tiền từ tài sản đang khấu hao.

### 2.5 Nhóm 5: Đội Ngũ Vận Hành & Chăm Sóc Khách Hàng (Support & Ops)
- **Đặc điểm:** Nhân viên vận hành xử lý hàng trăm yêu cầu xác minh danh tính và hỗ trợ các ca sự cố trên đường.
- **Nỗi đau (Pain Points):** Người dùng chụp ảnh CCCD hoặc GPLX bị mờ, lóa đèn; hai bên tranh chấp tiền cọc bồi thường xước xe mà không có hình ảnh bằng chứng lúc bàn giao.

---

## 3. Bản Đồ Hành Trình Trải Nghiệm 5 Bước (User Journey Map)

```mermaid
journey
    title Hành Trình Thuê Xe 5 Giai Đoạn Trên CarNow
    section 1. Tìm kiếm & Lựa chọn
      Lọc xe theo vị trí, ngày thuê, dòng xe: 5: Khách thuê
      Xem ảnh thực tế, thông số và chi tiết giá: 4: Khách thuê
      Kiểm tra lịch bận rỗi của xe: 4: Khách thuê
    section 2. Đặt xe & Ký hợp đồng
      Chụp ảnh CCCD & GPLX định danh eKYC: 4: Khách thuê
      Đọc hợp đồng điện tử & ký tên trên màn hình: 5: Khách thuê
      Thanh toán tiền thuê qua VietQR: 5: Khách thuê
      Chủ xe duyệt yêu cầu thuê xe: 4: Chủ xe
    section 3. Giao nhận xe (Check-in)
      Hai bên gặp mặt tại điểm giao xe: 4: Khách thuê, Chủ xe
      Chụp 8 góc ảnh xe kiểm tra vết xước cũ: 4: Khách thuê, Chủ xe
      Ghi nhận số km đồng hồ & vạch xăng vào app: 4: Khách thuê, Chủ xe
      Bàn giao chìa khóa khởi hành: 5: Khách thuê
    section 4. Trải nghiệm chuyến đi
      Lái xe du lịch an toàn: 5: Khách thuê
      Hỗ trợ sự cố trên đường khi cần: 3: Khách thuê, CSKH
      Chủ xe theo dõi trạng thái xe an tâm: 4: Chủ xe
    section 5. Trả xe & Quyết toán (Check-out)
      Kiểm tra lại ngoại thất và mức nhiên liệu: 4: Khách thuê, Chủ xe
      Ký xác nhận biên bản hoàn tất bàn giao: 5: Khách thuê, Chủ xe
      Hoàn trả tiền cọc về ví khách thuê: 5: Khách thuê
      Cộng 70% doanh thu thực nhận vào ví chủ xe: 5: Chủ xe
```

---

## 4. Phương Pháp Phỏng Vấn Người Dùng (User Interview Protocol)

Khi phỏng vấn khám phá, **tuyệt đối không đặt câu hỏi mớm cung** như *"Bạn có thích một ứng dụng thuê xe giá rẻ không?"* (100% người được hỏi sẽ trả lời Có). Hãy tập trung khai thác hành vi và trải nghiệm đã từng diễn ra trong quá khứ.

### 4.1 Kịch Bản Phỏng Vấn Khách Thuê Xe
1. **Tiêu chí chọn mẫu:** Đã từng thuê xe tự lái ít nhất 1 lần trong 12 tháng qua hoặc có kế hoạch thuê xe trong 3 tháng tới; sở hữu GPLX hạng B1/B2.
2. **Khai thác hành vi thực tế:**
   - *"Hãy kể lại lần gần nhất bạn thuê xe tự lái cho một chuyến đi. Mọi chuyện diễn ra thế nào từ lúc bạn nảy ra ý định thuê xe?"*
   - *"Bạn đã tìm xe qua kênh nào (hỏi người quen, nhóm Facebook, ứng dụng)? Điều gì khiến bạn quyết định chọn chiếc xe đó?"*
3. **Khai thác điểm ức chế và nỗi sợ:**
   - *"Khoảnh khắc nào trong suốt quá trình thuê xe làm bạn cảm thấy khó chịu, lo lắng hoặc mất thời gian nhất?"*
   - *"Có khoản phí phát sinh hoặc yêu cầu nào lúc nhận/trả xe làm bạn bất ngờ không?"*
   - *"Thủ tục cọc xe diễn ra như thế nào? Bạn mất bao lâu để nhận lại toàn bộ tiền cọc sau chuyến đi?"*
4. **Đánh giá về Hợp đồng và Độ tin cậy:**
   - *"Lúc nhận xe bạn có đọc kỹ hợp đồng giấy không? Điều khoản nào làm bạn băn khoăn nhất?"*
   - *"Làm sao bạn chắc chắn rằng những vết trầy xước cũ sẽ không bị tính lỗi cho bạn khi trả xe?"*

### 4.2 Kịch Bản Phỏng Vấn Chủ Xe (Host)
1. **Tiêu chí chọn mẫu:** Sở hữu ô tô cá nhân tại Việt Nam; xe không sử dụng ít nhất 2 ngày/tuần.
2. **Khai thác rào cản tâm lý:**
   - *"Bạn đã từng nghĩ đến việc cho người khác thuê chiếc xe của mình khi không dùng đến chưa? Điều gì khiến bạn ngần ngại nhất?"*
   - *"Nếu có nền tảng đảm bảo người thuê có bằng lái thật và đền bù hư hỏng, bạn có sẵn sàng cho thuê xe không?"*
3. **Khai thác kỳ vọng tài chính:**
   - *"Một tháng chiếc xe mang lại cho bạn thu nhập ròng khoảng bao nhiêu tiền thì bạn cảm thấy xứng đáng với hao mòn của xe?"*
   - *"Bạn đánh giá thế nào về tỷ lệ chia sẻ: Chủ xe nhận 70%, nền tảng thu 30% để lo bảo hiểm, hệ thống và khách hàng?"*
4. **Khai thác kịch bản rủi ro:**
   - *"Nếu khách thuê bị phạt nguội sau khi trả xe 2 tuần, bạn mong muốn nền tảng giải quyết trường hợp này như thế nào?"*

---

## 5. Tiêu Chuẩn Thiết Kế Khảo Sát Định Lượng (Survey Standards)

- **Quy mô mẫu khảo sát tối thiểu:** $N \ge 100$ đối với khách thuê xe có bằng lái; $N \ge 30$ đối với chủ sở hữu ô tô.
- **Thang đo Likert chuẩn hóa:** Sử dụng thang đo 5 mức độ (1 = Hoàn toàn không đồng ý đến 5 = Hoàn toàn đồng ý).
- **Cách đặt câu hỏi tần suất:** Hỏi *"Trong 12 tháng qua bạn đã thực hiện bao nhiêu chuyến đi..."* thay vì *"Bạn có thường xuyên đi du lịch không..."*.

---

## 6. Phân Biệt Giữa Nghiên Cứu Thực Tế Và Chân Dung Giả Định

Khi tài liệu hóa chân dung người dùng (Persona):
- **Chân dung giả định (Proto-Persona):** Được đội ngũ dự án phác thảo ban đầu dựa trên trực giác và quan sát sơ khởi. Bắt buộc phải gắn nhãn: `[PROTO-PERSONA: CHƯA KIỂM CHỨNG]`.
- **Chân dung thực chứng (Empirical Persona):** Được tổng hợp từ tối thiểu 5 cuộc phỏng vấn sâu có biên bản và được số liệu khảo sát chứng thực. Phải dẫn mã phỏng vấn, trích dẫn lời nói thật và các số liệu hành vi cụ thể.
