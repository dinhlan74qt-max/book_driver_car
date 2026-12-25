# Danh Mục Kiểm Tra Chất Lượng Nghiên Cứu (Research Quality Checklist)

**Mục đích tài liệu:** Danh mục này đóng vai trò là cổng kiểm soát chất lượng bắt buộc (Quality Gate) cho tất cả các báo cáo nghiên cứu sản phẩm, nghiên cứu thị trường, đối chuẩn đối thủ và hồ sơ đánh giá cơ hội do AI Agent tạo ra bằng kỹ năng `po-research-skill`.

Trước khi bàn giao bất kỳ tài liệu nào cho người dùng hoặc nhóm phát triển, AI Agent phải tự rà soát từng mục dưới đây.

---

## 1. Danh Mục Kiểm Tra Từng Hạng Mục (24 Tiêu Chí)

### Phần 1: Độ Rõ Ràng Của Mục Tiêu & Ranh Giới Nghiên Cứu
- [ ] **1.1. Mục tiêu kinh doanh rõ ràng:** Báo cáo có gắn liền với một kết quả kinh doanh hoặc trải nghiệm cụ thể (ví dụ: giảm tranh chấp, tăng tỷ lệ xe hoạt động cuối tuần) thay vì chỉ thu thập thông tin chung chung không?
- [ ] **1.2. Giới hạn phạm vi cụ thể:** Nghiên cứu có được giới hạn đúng phân khúc người dùng, địa bàn địa lý (Việt Nam) và phạm vi ứng dụng CarNow (`book_drive_car`) không?
- [ ] **1.3. Câu hỏi nghiên cứu có thể kiểm chứng:** Các câu hỏi nghiên cứu có được đặt dưới dạng các giả thuyết có thể chứng minh đúng/sai bằng dữ liệu thực nghiệm không?

### Phần 2: Căn Cứ Bằng Chứng & Phân Định Bản Chất Thông Tin
- [ ] **2.1. Gắn nhãn định danh rạch ròi:** Toàn bộ các câu nhận định trong tài liệu đã được gắn nhãn đầy đủ: `[FACT]`, `[ASSUMPTION]`, `[HYPOTHESIS]`, hoặc `[RECOMMENDATION]` chưa?
- [ ] **2.2. Tuyệt đối không bịa đặt số liệu:** Đã bảo đảm KHÔNG CÓ bất kỳ số liệu phần trăm khảo sát, quy mô thị trường hay trích dẫn phát biểu nào tự sinh vô căn cứ?
- [ ] **2.3. Dẫn nguồn minh bạch:** Mọi sự thật khách quan đều có trích dẫn nguồn uy tín (văn bản quy phạm pháp luật, điều khoản chính thức của đối thủ, đường dẫn file code cụ thể)?
- [ ] **2.4. Tính cập nhật của dữ liệu:** Dữ liệu về biểu phí, cơ cấu hoa hồng và chính sách đối thủ có được xác nhận là còn hiệu lực trong vòng 6 tháng gần nhất không?

### Phần 3: Thấu Cảm Người Dùng & Xác Thực Vấn Đề
- [ ] **3.1. Thấu cảm thị trường hai chiều:** Nghiên cứu đã cân bằng hài hòa giữa nhu cầu của khách thuê (giá rẻ, nhận xe nhanh) với nhu cầu sống còn của chủ xe (an toàn xe, không bị cầm cố, phạt nguội được giải quyết)?
- [ ] **3.2. Đầy đủ các khía cạnh JTBD:** Mỗi chân dung người dùng đã có đủ 3 khía cạnh: Việc chức năng (Functional), Việc cảm xúc (Emotional) và Việc xã hội (Social) chưa?
- [ ] **3.3. Yêu vấn đề hơn giải pháp:** Nỗi đau của người dùng có được mô tả dưới dạng những bất tiện đời thực (lo sợ bị vu khống vết xước) thay vì đòi hỏi phần mềm sớm (khách muốn có camera AI)?
- [ ] **3.4. Phân biệt chân dung thực chứng:** Đã phân định rõ giữa Chân dung thực chứng `[EMPIRICAL PERSONA]` (dựa trên phỏng vấn thật) và Chân dung giả định ban đầu `[PROTO-PERSONA]` chưa?

### Phần 4: Tính Khách Quan Khi Đối Chuẩn Đối Thủ
- [ ] **4.1. Đánh giá theo tiêu chí chuẩn hóa:** Tất cả các đối thủ có được đối chiếu đồng bộ qua 12 tiêu chí chuẩn hóa được định nghĩa trong tài liệu `references/competitor-analysis.md` không?
- [ ] **4.2. Nhìn nhận công tâm:** Các ưu điểm và thế mạnh của đối thủ có được thừa nhận một cách khách quan, tránh dùng từ ngữ miệt thị hoặc phán đoán phiến diện không?
- [ ] **4.3. Kiểm chứng chính sách đối thủ:** Quy định hủy chuyến, tỷ lệ chiết khấu và mức tiền cọc của đối thủ đã được đối soát với bản điều khoản dịch vụ công khai của họ chưa?
- [ ] **4.4. Nhận diện khoảng trống khác biệt:** Kết quả đối chuẩn có chỉ ra được những cơ hội cụ thể để CarNow tạo ra sự khác biệt vượt trội không?

### Phần 5: Tính Khả Thi Kỹ Thuật & Bối Cảnh Thực Tế Việt Nam
- [ ] **5.1. Phù hợp kiến trúc mã nguồn:** Các đề xuất kỹ thuật có ăn khớp với nền tảng Flutter, kiến trúc Clean Architecture, BLoC và Dio hiện có của `book_drive_car` không?
- [ ] **5.2. Công khai các ràng buộc kỹ thuật:** Các hạn chế về phần cứng di động (quyền camera, nén ảnh nền, tiêu hao pin khi định vị GPS) đã được nêu rõ chưa?
- [ ] **5.3. Bám sát thực tế Việt Nam:** Nghiên cứu đã tính toán kỹ lưỡng các vấn đề đặc thù tại Việt Nam (Nghị định 10/2020/NĐ-CP, phạt nguội camera giao thông, rủi ro tiệm cầm đồ, thanh toán VietQR) chưa?

### Phần 6: Tính Thực Thi & Đo Lường Giá Trị Kinh Doanh
- [ ] **6.1. Chấm điểm ưu tiên có cơ sở:** Các cơ hội sản phẩm đã được chấm điểm bằng công thức khách quan (RICE hoặc MoSCoW) kèm các biến số giải trình rõ ràng chưa?
- [ ] **6.2. Cắt lát phạm vi MVP tinh gọn:** Đề xuất tính năng có được chia nhỏ thành các lát cắt dọc mỏng có thể kiểm chứng ngay (Now / Next / Later) thay vì một khối tính năng đồ sộ không?
- [ ] **6.3. Chỉ số thành công đo lường được:** Mỗi cơ hội đề xuất đã có đủ chỉ số cơ sở (baseline), chỉ số mục tiêu (target) và chỉ số đối trọng (counter-metric) chưa?
- [ ] **6.4. Công khai các hạn chế:** Các giả định chưa thể kiểm chứng, các khoản nợ kỹ thuật và khoảng trống dữ liệu đã được công khai minh bạch trong báo cáo chưa?

---

## 2. Thang Điểm Đánh Giá Chất Lượng Nghiên Cứu (Thang 100 Điểm)

Đánh giá chất lượng của báo cáo nghiên cứu dựa trên 5 hạng mục có trọng số:

| Hạng mục đánh giá | Trọng số | Điểm tối thiểu đạt yêu cầu | Tiêu chí đạt điểm tối đa |
| :--- | :---: | :---: | :--- |
| **1. Căn cứ bằng chứng & Độ tin cậy nguồn tin** | 30% | 24 / 30 | 100% nhận định đều có nguồn dẫn chứng; gắn nhãn bản chất thông tin chuẩn xác; tuyệt đối không có số liệu tự sinh. |
| **2. Đóng khung vấn đề & Thấu cảm người dùng** | 20% | 16 / 20 | Đầy đủ 3 khía cạnh JTBD; thấu hiểu sâu sắc cả khách thuê và chủ xe; làm rõ nỗi đau thực tế trước khi bàn giải pháp. |
| **3. Đối chuẩn đối thủ khách quan & toàn diện** | 20% | 16 / 20 | Đánh giá công tâm đầy đủ 12 tiêu chí; trích xuất đúng điều khoản dịch vụ; chỉ ra khoảng trống cạnh tranh đắt giá. |
| **4. Tính khả thi kỹ thuật & Thực tế Việt Nam** | 15% | 12 / 15 | Phù hợp năng lực code hiện tại; tuân thủ luật pháp giao thông và thương mại điện tử; xử lý bài toán phạt nguội và cọc xe. |
| **5. Tính thực thi & Định lượng tác động** | 15% | 12 / 15 | Chấm điểm RICE có giải trình; định hình MVP mỏng gọn; có chỉ số đối trọng; công khai minh bạch các giới hạn. |
| **TỔNG ĐIỂM CHẤT LƯỢNG** | **100%** | **80 / 100** | **Xếp loại: A (90-100), B+ (80-89). Dưới 80 điểm bắt buộc phải hoàn thiện lại.** |

---

## 3. Mẫu Biên Bản Thẩm Định Chất Lượng Báo Cáo (Quality Audit Verdict)

Mọi báo cáo nghiên cứu hoàn chỉnh đều phải gắn biên bản thẩm định có chữ ký xác nhận dưới đây ở phần cuối:

```text
================================================================================
                    BIÊN BẢN THẨM ĐỊNH CHẤT LƯỢNG NGHIÊN CỨU
================================================================================
Tên tài liệu thẩm định: [Tên Báo Cáo Nghiên Cứu / Hồ Sơ Đánh Giá Cơ Hội]
Người thẩm định:        AI Agent (Đóng vai trò Cổng kiểm soát chất lượng Product Owner)
Ngày thẩm định:         [YYYY-MM-DD]
Điểm số đạt được:       [XX / 100] (Xếp loại: [A - Xuất Sắc / B+ - Đạt Yêu Cầu / Cần Sửa Đổi])

Kết quả rà soát danh mục:
[✓] Mục tiêu nghiên cứu rõ ràng, phạm vi được giới hạn chuẩn xác
[✓] Toàn bộ nhận định đã được gắn nhãn [FACT], [ASSUMPTION], [HYPOTHESIS], [RECOMMENDATION]
[✓] Tuyệt đối không bịa đặt số liệu thống kê hoặc tính năng của đối thủ
[✓] Cân bằng lợi ích hai chiều giữa Khách thuê xe và Chủ xe đối tác
[✓] Bám sát hành lang pháp lý và thực tế vận hành giao thông tại Việt Nam
[✓] Điểm số RICE được tính toán toán học minh bạch với đầy đủ biến số
[✓] Công khai đầy đủ các giới hạn nghiên cứu và giả định chưa kiểm chứng

KẾT LUẬN CUỐI CÙNG: [ĐỦ ĐIỀU KIỆN ĐƯA VÀO SPRINT BACKLOG / PHÊ DUYỆT CÓ ĐIỀU KIỆN / TỪ CHỐI]
Các điều kiện kèm theo (nếu có):
1. [Điều kiện 1: Ví dụ: Cần kiểm chứng giả thuyết H2 với 5 chủ xe trước khi bắt đầu lập trình]
2. [Điều kiện 2: Ví dụ: Chờ đội ngũ Backend xác nhận chuyển đổi xong API sang HTTPS]
================================================================================
```
