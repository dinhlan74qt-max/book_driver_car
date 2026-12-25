# Báo Cáo Nghiên Cứu Product Owner: [Tên Sáng Kiến / Tính Năng Sản Phẩm]

**Tên sản phẩm:** CarNow (`book_drive_car`)  
**Product Owner / Trưởng nhóm nghiên cứu:** [Họ và tên / Vai trò]  
**Ngày lập báo cáo:** [YYYY-MM-DD]  
**Phiên bản tài liệu:** [Ví dụ: 1.0]  
**Trạng thái phê duyệt:** [DỰ THẢO / ĐANG THẨM ĐỊNH / ĐÃ PHÊ DUYỆT]  

---

## 1. Tóm Tắt Dành Cho Lãnh Đạo (Executive Summary)

Trình bày súc tích trong 2–3 đoạn văn giải quyết các câu hỏi cốt lõi:
- Vấn đề thị trường hoặc cơ hội kinh doanh trọng tâm nào đã được khám phá?
- Những phát hiện thực chứng nổi bật nhất từ phía người dùng và đối thủ cạnh tranh là gì?
- Ba quyết định chiến lược hoặc tính năng ưu tiên hàng đầu được đề xuất đưa vào lộ trình phát triển là gì?

```
[Viết tóm tắt điều hành tại đây...]
```

---

## 2. Mục Tiêu Nghiên Cứu & Các Câu Hỏi Trọng Tâm

### 2.1 Mục Tiêu Chính
- [Mục tiêu 1: Ví dụ: Kiểm chứng mức độ sẵn sàng của khách thuê đối với việc giữ tiền cọc ký quỹ trong ví thay vì bắt giữ xe máy vật lý]
- [Mục tiêu 2: Ví dụ: Đối chuẩn chính sách chiết khấu hoa hồng và xử lý phạt nguội của các đối thủ tại Việt Nam]
- [Mục tiêu 3: Ví dụ: Đánh giá tính khả thi kỹ thuật của việc tạo và ký hợp đồng PDF trực tiếp trên thiết bị di động cấu hình thấp]

### 2.2 Các Câu Hỏi Nghiên Cứu Cốt Lõi
| Mã số | Câu hỏi nghiên cứu | Phương pháp / Nguồn dữ liệu | Giả thuyết ban đầu |
| :---: | :--- | :--- | :--- |
| **RQ1** | Đâu là điểm gây ức chế lớn nhất của khách hàng khi trả xe? | Phỏng vấn sâu 15 khách thuê sau chuyến đi | Tranh chấp vết xước xe và giữ tiền cọc quá lâu |
| **RQ2** | Các đối thủ trực tiếp đang xử lý tiền phạt nguội như thế nào? | Khảo sát điều khoản dịch vụ của đối thủ | Giữ lại tiền cọc 1 - 2 triệu trong 15 đến 30 ngày |
| **RQ3** | Tỷ lệ hoa hồng nào bảo đảm chủ xe có lãi và gắn bó lâu dài? | Mô hình hóa bài toán tài chính chủ xe | Chủ xe nhận 70% doanh thu thuần / Nền tảng thu 30% |

---

## 3. Phương Pháp Thực Hiện & Nguồn Dữ Liệu Bằng Chứng

- **Nghiên cứu định tính:** [Số lượng cuộc phỏng vấn sâu, thời lượng, tiêu chí chọn mẫu]
- **Khảo sát định lượng:** [Quy mô mẫu khảo sát $N$, kênh phân phối bảng hỏi, tỷ lệ hoàn thành]
- **Đối chuẩn đối thủ:** [Danh sách đối thủ đánh giá, phiên bản app kiểm tra, trải nghiệm đặt xe ẩn danh]
- **Dữ liệu thực chứng đã phân tích:**
  - Kiểm tra mã nguồn thực tế: `lib/features/...`
  - Văn bản quy phạm pháp luật: [Nêu rõ Nghị định / Luật viện dẫn]
  - Báo cáo số liệu ngành: [Dẫn nguồn cơ quan nhà nước hoặc tổ chức nghiên cứu uy tín]

---

## 4. Toàn Cảnh Thị Trường & Bối Cảnh Pháp Lý

### 4.1 Động Lực Thị Trường
- **Xu hướng vĩ mô:** [Mở rộng cao tốc, làn sóng xe điện, du lịch tự túc cuối tuần]
- **Tính mùa vụ:** [Cao điểm Tết Nguyên Đán, lễ 30/4, cuối tuần vs ngày thường]
- **Ước tính quy mô TAM / SAM / SOM:**
  - *TAM:* [Phương pháp tính và số liệu tham chiếu chính thức]
  - *SAM:* [Số lượng người có bằng lái ô tô nhưng chưa có xe tại các đô thị loại 1]
  - *SOM:* [Mục tiêu thị phần khả thi dựa trên quy mô đội xe CarNow huy động được]

### 4.2 Hành Lang Pháp Lý & Rủi Ro Vận Hành Tại Việt Nam
- *Nghị định 10/2020/NĐ-CP & Quản lý vận tải:* [Ràng buộc đối với dịch vụ cho thuê xe tự lái]
- *Luật Giao dịch điện tử 2023:* [Yêu cầu về giá trị pháp lý của chữ ký điện tử trên màn hình cảm ứng]
- *Nghị định 13/2023/NĐ-CP về bảo vệ dữ liệu cá nhân (PDPD):* [Biện pháp mã hóa lưu trữ ảnh CCCD và GPLX]

---

## 5. Kết Quả Nghiên Cứu Người Dùng & Chân Dung Điển Hình

### 5.1 Các Nhóm Khách Hàng Đã Đánh Giá
1. **Nhóm A: Khách thuê xe du lịch dã ngoại cuối tuần**
2. **Nhóm B: Khách thuê xe đi công tác ngoại tỉnh**
3. **Nhóm C: Gia đình có con nhỏ và người lớn tuổi**
4. **Nhóm D: Chủ xe cá nhân cho thuê xe nhàn rỗi (P2P Host)**

### 5.2 Chân Dung Người Dùng Điển Hình
*(Xem chi tiết tại các tài liệu đính kèm theo mẫu `templates/user-persona.md`)*

### 5.3 Bản Đồ Việc Cần Làm (JTBD)
- **Khách thuê xe:** *"Khi lên kế hoạch đi chơi xa cuối tuần cùng gia đình, tôi muốn thuê một chiếc xe 7 chỗ sạch sẽ với thủ tục hợp đồng điện tử và thanh toán VietQR tức thì, để gia đình có thể xuất phát thuận tiện mà không phải mang xe máy cá nhân đi thế chấp."*
- **Chủ xe đối tác:** *"Khi xe gia đình không sử dụng vào ngày thường, tôi muốn cho những người lái xe uy tín thuê lại và nhận chắc chắn 70% doanh thu về ví, để bù đắp chi phí nuôi xe hàng tháng mà không sợ xe bị mang đi cầm cố hay dính phạt nguội vô cớ."*

---

## 6. Đối Chuẩn Đối Thủ & Phân Tích Khoảng Trống (Gap Analysis)

*(Được tổng hợp từ biểu mẫu `templates/competitor-matrix.md`)*

| Tên đối thủ | Mô hình kinh doanh | Trải nghiệm đặt xe | Chính sách đặt cọc | Thế mạnh nổi trội | Điểm yếu / Khoảng trống |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Mioto** | Sàn P2P | App mượt mà, lọc theo bán kính | 15 triệu tiền mặt hoặc xe máy | Mạng lưới xe phủ rộng | Tỷ lệ chủ xe hủy chuyến ngày lễ cao |
| **Xanh SM Rent**| Doanh nghiệp B2C | App chuẩn mực theo trạm | Giữ hạn mức thẻ tín dụng lớn | 100% xe điện mới | Chỉ có xe thương hiệu VinFast |
| **Nhà xe truyền thống**| Ngoại tuyến | Gọi điện thoại / nhắn Zalo | Giữ xe máy kèm cà vẹt gốc | Giá linh hoạt cho người quen | Hợp đồng giấy sơ sài, dễ tranh chấp |

### Ba Khoảng Trống Khác Biệt Cho CarNow Khai Thác:
1. [Khoảng trống 1: Tích hợp ví điện tử VietQR tự động chi trả chính xác 70% doanh thu cho chủ xe]
2. [Khoảng trống 2: Quy trình chụp ảnh 8 góc có gắn mốc thời gian chống vu khống trầy xước xe]
3. [Khoảng trống 3: Cơ chế ký quỹ phạt nguội tự động hoàn trả sau 15 ngày qua Cục CSGT]

---

## 7. Tổng Hợp Chiến Lược SWOT & TOWS

*(Được tổng hợp từ tài liệu `references/swot-analysis.md`)*

| Hạng mục | Các yếu tố then chốt đã xác minh | Bằng chứng mã nguồn / Dữ liệu thực tế |
| :--- | :--- | :--- |
| **Điểm mạnh (S)** | Kiến trúc Clean Architecture, ví VietQR, hợp đồng PDF | `lib/features/wallet/`, `lib/features/profile/` |
| **Điểm yếu (W)** | API đang chạy HTTP cổng 8080, màn hình profile quá lớn | Endpoint `http://thuexetulai.click:8080`, nợ kỹ thuật |
| **Cơ hội (O)** | Mạng lưới cao tốc mở rộng, nhu cầu lái thử xe điện tăng | Các đoạn cao tốc mới thông xe, hạ tầng trạm sạc phủ rộng |
| **Thách thức (T)**| Rủi ro tội phạm mang xe đi cầm cố, phạt nguội gửi chậm | Thực trạng cầm đồ bất hợp pháp tại các địa phương |

### Các Sáng Kiến Chiến Lược TOWS Ưu Tiên:
- **Sáng kiến SO:** [Ví dụ: Xây dựng chuyên mục trải nghiệm xe điện du lịch cao tốc cuối tuần]
- **Sáng kiến ST:** [Ví dụ: Thiết lập cơ chế giữ cọc phạt nguội 15 ngày tự động đối soát CSGT]
- **Sáng kiến WO:** [Ví dụ: Nâng cấp bảo mật HTTPS và mã hóa token trước khi triển khai chiến dịch marketing]
- **Sáng kiến WT:** [Ví dụ: Bắt buộc định danh CCCD gắn chip và quét khuôn mặt trước khi giao chìa khóa]

---

## 8. Danh Sách Cơ Hội Sản Phẩm Đã Được Chấm Điểm Ưu Tiên

*(Chấm điểm theo công thức RICE từ `references/product-discovery.md`)*

| Tên cơ hội sản phẩm | Phân khúc hưởng lợi | Độ phủ (R) | Tác động (I) | Tự tin (C) | Công sức (E) | Điểm RICE | Đợt phát hành |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **1. Chụp ảnh 8 góc bàn giao xe** | Khách & Chủ xe | 2.000 | 2.0 | 80% | 3 tuần | **1.066** | MVP (P0) |
| **2. Tự động chia 70/30 qua ví VietQR** | Chủ xe | 2.500 | 1.0 | 100% | 2 tuần | **1.250** | MVP (P0) |
| **3. Ký quỹ phạt nguội tự động đối soát** | Chủ xe | 1.200 | 2.0 | 80% | 4 tuần | **480** | Đợt sau (P1) |
| **4. Lịch xe bận rỗi thông minh** | Khách & Chủ xe | 3.000 | 1.0 | 80% | 2 tuần | **1.200** | MVP (P0) |

---

## 9. Đề Xuất Hành Động & Phạm Vi Phát Hành MVP

### 9.1 Phạm Vi MVP Đề Xuất Đưa Vào Sprint Backlog
- [ ] **Tính năng 1:** [User story tóm tắt và tiêu chí chấp nhận AC]
- [ ] **Tính năng 2:** [User story tóm tắt và tiêu chí chấp nhận AC]
- [ ] **Tính năng 3:** [User story tóm tắt và tiêu chí chấp nhận AC]

### 9.2 Các Hạng Mục Tạm Hoãn Sau MVP (Next / Later)
- [ ] **Tạm hoãn 1:** [Lý do tạm hoãn: Công sức kỹ thuật lớn, cần tích hợp thiết bị phần cứng OBD-II]
- [ ] **Tạm hoãn 2:** [Lý do tạm hoãn]

---

## 10. Quản Trị Rủi Ro & Các Giả Định Chưa Kiểm Chứng

| Mã số | Hạng mục rủi ro / Giả định | Phân loại | Mức độ ảnh hưởng nếu sai | Kế hoạch kiểm chứng / Giảm thiểu |
| :---: | :--- | :---: | :--- | :--- |
| **R1** | API máy chủ hiện đang chạy HTTP | `[FACT]` | Cao (Nguy cơ rò rỉ dữ liệu) | Bắt buộc chuyển sang HTTPS trước khi ra mắt |
| **R2** | Khách thích dùng VietQR hơn thẻ tín dụng | `[HYPOTHESIS]` | Vừa (Rơi rớt đơn thanh toán) | Theo dõi tỷ lệ nạp tiền thành công ($>90\%$) |
| **R3** | Chủ xe sẵn sàng mở lịch xe $>70\%$ cuối tuần| `[ASSUMPTION]` | Cao (Thiếu nguồn cung xe) | Xây dựng chính sách thưởng doanh thu cuối tuần |

---

## 11. Danh Mục Tài Liệu Tham Khảo & Bằng Chứng

1. *Văn bản quy phạm pháp luật:* Nghị định 10/2020/NĐ-CP, Luật số 20/2023/QH15 về Giao dịch điện tử.
2. *Mã nguồn kỹ thuật dự án:* Thư mục `d:\DACN2\book_drive_car\lib\`
3. *Biên bản đối chuẩn đối thủ:* [Ghi rõ ngày thẩm định và phiên bản ứng dụng đối thủ]
4. *Số liệu thống kê ngành:* Tổng cục Thống kê (gso.gov.vn), Cục Cảnh sát Giao thông (csgt.vn).
