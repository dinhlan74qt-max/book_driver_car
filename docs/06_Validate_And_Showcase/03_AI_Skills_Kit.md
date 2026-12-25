# 03 · CarNow | Bộ kỹ năng AI

[AGENTS.md](../../AGENTS.md) mô tả quy trình phát triển. Bốn thư mục kỹ năng dưới đây có trong workspace. Các câu lệnh và prompt là hướng dẫn tái sử dụng, không phải nhật ký hội thoại đã diễn ra.

## 1. Nghiên cứu sản phẩm · [po-research-skill](../../.agents/skills/po-research-skill/SKILL.md)

**Đầu vào** — [PRD](../../PRD.md), nguồn thị trường và hồ sơ nghiên cứu đã ẩn danh.

> Phân tích OP-01, khách chọn xe rồi phải tìm lại vì xe bận. Tách thiếu nguồn cung khỏi lỗi hiển thị lịch. Ghi nguồn, điều chưa biết và câu hỏi giúp phân biệt hai nguyên nhân. Không tạo số liệu khảo sát.

**Đối chiếu** — [Bằng chứng vấn đề](../01_Discover_And_Validate/04_Problem_Validation.md). Người phụ trách kiểm tra mỗi nguồn có hỗ trợ kết luận hay chỉ mô tả cao điểm. Bốn tài liệu công khai không thay cho bốn người trả lời.

## 2. Thiết kế giao diện · [ui-ux-pro-max](../../.agents/skills/ui-ux-pro-max/SKILL.md)

**Đầu vào** — [Prototype](../02_Define_And_Design/07_UI_UX_Prototype.md), hai theme và quy tắc chọn ngày.

> So sánh bộ chọn lịch ở hai theme với yêu cầu US-05. Nêu cách nhận biết ngày bận ngoài màu sắc, cách hiển thị tổng tiền và hành vi khi đổi khoảng ngày. Đề xuất tiêu chí kiểm tra bằng widget test.

```powershell
python .agents/skills/ui-ux-pro-max/scripts/search.py "date picker disabled dates" --stack flutter
```

**Đối chiếu** — [Bộ chọn ngày](../../lib/features/home/presentation/view/car_detail/widgets/car_detail_date_picker_sheet.dart) và [test sáng/tối](../../test/presentation/widgets/car_detail_date_picker_sheet_test.dart). Kiểm tra bằng dữ liệu cụ thể, ví dụ hai ngày giá cơ bản 1 triệu đồng. Cần thử thêm trường hợp giờ liền kề.

## 3. Kiểm thử · [auto-qa-tester](../../.agents/skills/auto-qa-tester/SKILL.md)

> Chạy phân tích và kiểm thử Flutter tuần tự. Ghi lệnh, mã thoát, số ca đạt, lỗi và bỏ qua. Phân biệt cảnh báo theo mẫu với lỗi tái hiện được. So kết quả cắt ảnh với báo cáo trước.

Chạy tại thư mục gốc với Python, Flutter và phụ thuộc đã cài. Đổi tên đợt nếu thư mục đích đã tồn tại để bảo toàn log cũ.

```powershell
python .agents/skills/auto-qa-tester/scripts/run_qa_audit.py --step-timeout 120 --logs-dir qa_reports/showcase_run --output qa_reports/showcase_run/audit.md
```

**Đối chiếu** — [Đợt màu](../../qa_reports/12_feature_coverage_and_colors.md) và [đợt cắt ảnh](../../qa_reports/13_cropper_qa.md). Ví dụ cụ thể là 5 ca mới kiểm tra ảnh lỗi, xuất lỗi, đóng, xuất PNG và quay lại khi đang lưu. Đọc mã và kết quả thực thi trước khi kết luận. Không dùng số cờ của bộ quét để đóng BUG-01.

## 4. Chuẩn bị demo · [app-demo-agent](../../.agents/skills/app-demo-agent/SKILL.md)

> Từ các khung có mốc thời gian, mô tả thao tác quan sát được của khách và chủ. Gắn mỗi câu thuyết minh với bằng chứng trên màn hình. Không suy ra ví đã ghi có chỉ vì đã hiện QR.

Nếu có bản ghi được phép sử dụng, thay tên tệp ví dụ bằng video thực và chuẩn bị phụ thuộc theo hướng dẫn của skill.

```powershell
python .agents/skills/app-demo-agent/scripts/extract_frames.py demo_didong.mov -o demo_project/frames --max-frames 56 --timestamps
```

**Đối chiếu** — Kiểm tra khung với video gốc, che dữ liệu riêng trước khi trình chiếu. Workspace có script trích khung. Chưa xác nhận được tệp video cuối. Có thể trình bày bằng [slide và kịch bản](05_Final_Presentation.md) mà không phụ thuộc vào video.

## 5. AI bên trong ứng dụng

[Trợ lý CarNow](../../lib/features/ai_assistant/presentation/bloc/ai_assistant_bloc.dart) xử lý câu hỏi của khách. Nếu danh sách thẻ trả về rỗng, BLoC có thể đối chiếu mã xe trong câu trả lời với kho xe. [Test BLoC](../../test/presentation/bloc/ai_assistant_bloc_test.dart) kiểm tra ID lặp và thao tác thử lại. Khách vẫn phải kiểm tra lịch và giá trước khi ký.

**Quy tắc bàn giao** — Mỗi lần dùng AI ghi tác vụ, nguồn đầu vào, phần thay đổi, người kiểm tra và bằng chứng. Không đưa thông tin tài khoản, OTP, giấy tờ hoặc dữ liệu khách thật vào prompt. Người phụ trách sản phẩm quyết định quy tắc nghiệp vụ, kỹ sư xác nhận bằng mã và test.

---

[Sản phẩm](01_Final_Working_Product.md) · [Hồ sơ SDLC](02_Complete_SDLC_Artifact_Repository.md) · **3** · [Giá trị](04_Product_Value_Assessment.md) · [Thuyết trình](05_Final_Presentation.md) · [Tổng kết](06_Team_Retrospective.md)
