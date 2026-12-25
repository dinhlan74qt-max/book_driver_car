# AGENTS.md — Hệ Sinh Thái AI Agents Ứng Dụng Trong Dự Án CarNow (`book_drive_car`)

Tài liệu này mô tả chi tiết toàn bộ các **AI Agents** và **Agent Skills** đã được tích hợp và ứng dụng thực tế xuyên suốt vòng đời phát triển dự án **CarNow** (*Ứng dụng di động thuê xe ô tô tự lái & quản lý đội xe thông minh*).

Hệ thống Agent trong dự án được chia làm **2 nhóm chính**:
1. **In-App Runtime Agent:** Trợ lý AI hoạt động trực tiếp bên trong ứng dụng Flutter phục vụ người dùng cuối.
2. **SDLC Engineering Agents:** Hệ thống các Agent chuyên môn hóa hỗ trợ nghiên cứu sản phẩm (PO), thiết kế UI/UX, kiểm thử tự động (Auto QA) và sản xuất video demo sản phẩm.

---

## 1. Kiến Trúc Tổng Quan Quy Trình Ứng Dụng Agent

```mermaid
flowchart LR
    PO["1. PO Research Agent\n(po-research-skill)"] -->|"PRD, Personas,\nMoSCoW, SWOT"| UX["2. UI/UX Intelligence Agent\n(ui-ux-pro-max)"]
    UX -->|"Design System,\nDual-Theme, UX Rules"| DEV["3. Core App & In-App AI\n(CarNow AI Assistant)"]
    DEV -->|"Source Code\nlib/ & lib/test/"| QA["4. Autonomous QA Agent\n(auto-qa-tester)"]
    QA -->|"QA_TEST_REPORT.md &\nqa_reports/ (01 -> 08)"| DEMO["5. Demo Producer Pipeline\n(app-demo-agent + Media Skills)"]
```

### Bảng Tổng Hợp Các Agent Trong Repository

| STT | Tên Agent / Skill | Phân loại | Vị trí cấu hình / Mã nguồn | Đầu ra thực tế trong dự án (Deliverables) |
| :-: | :--- | :--- | :--- | :--- |
| **1** | **CarNow AI Assistant** | In-App Runtime Agent | `lib/features/ai_assistant/` | Tính năng chat tư vấn thuê xe ngôn ngữ tự nhiên & gợi ý thẻ xe tương tác trong app |
| **2** | **`po-research-skill`** | Product Discovery Agent | `.agents/skills/po-research-skill/` | Tài liệu `PRD.md`, bộ khung nghiên cứu thị trường, đối thủ, JTBD, SWOT |
| **3** | **`ui-ux-pro-max`** | UI/UX Design Agent | `.agents/skills/ui-ux-pro-max/`<br>`skills-lock.json` | Hệ thống Material 3 Light/Dark (`lib/core/theme/`), hiệu ứng Ripple chuyển theme, bộ `shared/widget/` |
| **4** | **`auto-qa-tester`** | Autonomous QA Agent | `.agents/skills/auto-qa-tester/` | `QA_TEST_REPORT.md`, 8 báo cáo kiểm định trong `qa_reports/`, 63 unit/widget tests |
| **5** | **`app-demo-agent`** | Demo Orchestrator Agent | `.agents/skills/app-demo-agent/` | Điều phối phân tích 56 khung hình màn hình & dựng kịch bản thuyết minh tại `demo_project/` |
| **6** | **`voice-generation`** | Media Sub-Agent (TTS) | `.agents/skills/voice-generation/` | Tạo các phân đoạn giọng đọc thuyết minh AI tiếng Việt (`demo_project/voice_v3/`) |
| **7** | **`device-framer`** | Media Sub-Agent (Mockup) | `.agents/skills/device-framer/` | Đóng khung thiết bị di động (Device Bezel/Mockup) cho hình ảnh và video giới thiệu |
| **8** | **`music-generation` & `media-utils`** | Media Sub-Agents (FFmpeg) | `.agents/skills/music-generation/`<br>`.agents/skills/media-utils/` | Ghép nối âm thanh, lồng phụ đề `.ass`/`.srt` và xuất video hoàn chỉnh (`demo_didong_chamthi.mp4`) |

---

## 2. Chi Tiết Từng Agent Đã Ứng Dụng

### 2.1. In-App Runtime Agent: Trợ Lý Ảo CarNow AI (`ai_assistant`)

* **Vai trò:** Đóng vai trò chuyên viên tư vấn thuê xe trực tuyến 24/7 ngay trên thanh điều hướng chính của ứng dụng CarNow (Tab **Trợ lý AI**).
* **Năng lực xử lý cốt lõi:**
  * Tiếp nhận truy vấn ngôn ngữ tự nhiên tiếng Việt của khách thuê (theo thành phố, số ghế, ngân sách, dòng xe, mục đích di chuyển) và giải đáp thủ tục eKYC, đặt cọc, hợp đồng điện tử.
  * Tuân thủ **Clean Architecture** gồm 3 tầng độc lập: `AiRemoteDataSource` (Data) → `SendAiChatMessage` (Domain) → `AiAssistantBloc` (Presentation).
  * **Cơ chế Dual-Layer Car Resolution (`_resolveCarsFromReplyOrQuery`):** Khi API trả về danh sách `recommendations` rỗng nhưng văn bản phản hồi của AI có nhắc tới mã phương tiện (ví dụ `ID: 26`) hoặc địa danh, `AiAssistantBloc` tự động dùng biểu thức chính quy (Regex) và đối soát kho xe từ `HomeRepository` để kết xuất các thẻ xe tương tác (`AiMessageType.carRecommendation`) dẫn thẳng tới màn hình đặt xe.
  * **Cơ chế chịu lỗi kết nối:** Tự động fallback giữa endpoint máy chủ chính (`ApiConstants.aiChat`) và môi trường local/Android Emulator (`10.0.2.2:8080` / `localhost:8080`), đồng thời hỗ trợ gửi lại truy vấn gần nhất (`AiRetryLastMessageEvent`).
* **Mã nguồn liên quan:**
  * `lib/features/ai_assistant/presentation/bloc/ai_assistant_bloc.dart`
  * `lib/features/ai_assistant/data/datasources/ai_remote_data_source.dart`
  * `lib/features/ai_assistant/presentation/view/ai_assistant_screen.dart`

---

### 2.2. Product Owner & Discovery Agent (`po-research-skill`)

* **Vai trò:** Senior Product Owner / Business Analyst chuyên trách lĩnh vực công nghệ di chuyển (Mobility) và sàn thuê xe tự lái ngang hàng (P2P & B2C).
* **Ứng dụng thực tế trong dự án:**
  * Chuẩn hóa quy trình khám phá sản phẩm qua 6 giai đoạn: Khám phá bối cảnh → Nghiên cứu thị trường & Pháp lý Việt Nam → Nghiên cứu người dùng (Persona & JTBD cho Renter và Car Owner) → Đối sánh đối thủ (Mioto, Xanh SM, nhà xe truyền thống) & SWOT/TOWS → Chấm điểm ưu tiên tính năng theo **MoSCoW / RICE** → Kiểm định chất lượng tài liệu.
  * Định hình rõ 9 phân hệ chức năng cốt lõi (`FR-01` đến `FR-09`) và các quy tắc nghiệp vụ trọng tâm: quy trình định danh **eKYC 6 bước**, ký hợp đồng PDF điện tử 2 chiều, chính sách chia sẻ doanh thu **70% Chủ xe / 30% Nền tảng**, chính sách hoàn/phạt khi hủy chuyến và thanh toán qua **Ví CarNow VietQR**.
* **Cấu hình & Đầu ra trong repo:**
  * Định nghĩa kỹ năng: `.agents/skills/po-research-skill/SKILL.md`
  * Tài liệu tham chiếu & biểu mẫu: `.agents/skills/po-research-skill/references/`, `.agents/skills/po-research-skill/templates/`, `.agents/skills/po-research-skill/checklists/research-quality-checklist.md`
  * Tài liệu đặc tả sản phẩm hoàn chỉnh: `PRD.md` và `docs/DE_XUAT_DE_TAI_VA_YEU_CAU_NGHIEP_VU.md`

---

### 2.3. UI/UX Design Intelligence Agent (`ui-ux-pro-max`)

* **Vai trò:** Hệ thống trí tuệ thiết kế giao diện và kiểm soát trải nghiệm người dùng đa nền tảng (quản lý phiên bản trong `skills-lock.json`).
* **Ứng dụng thực tế trong dự án:**
  * Tra cứu bộ cơ sở dữ liệu thiết kế cục bộ (`.agents/skills/ui-ux-pro-max/data/` gồm bảng màu theo ngành sản phẩm, cặp phông chữ Google Fonts, 119 quy tắc UX và quy chuẩn riêng cho stack Flutter).
  * Thiết lập hệ thống **Dynamic Dual-Theme Material 3** (`AppTheme.light()` & `AppTheme.dark()` kết hợp `ThemeExtension<CarNowThemeColors>`), sử dụng bộ token màu ngữ nghĩa tập trung trong `AppColors` và phân cấp chữ `AppTypography`.
  * Xây dựng hiệu ứng chuyển giao diện Sáng/Tối lan tỏa từ tọa độ điểm chạm (**Radial Ripple Transition**) tốc độ cao bằng `CustomPainter` bọc trong `RepaintBoundary` (`lib/core/theme/theme_transition_wrapper.dart`).
  * Áp dụng các quy chuẩn UX quan trọng: thanh điều hướng kính mờ nổi 5 tab (`_FloatingGlassNavBar`), phản hồi chạm vật lý (`TapScale`), hiệu ứng xuất hiện tuần tự (`StaggeredFadeIn`), khung tải xương (`AppShimmer`) và thông báo nổi toàn cục (`AppToast`).
* **Cấu hình & Đầu ra trong repo:**
  * Định nghĩa & công cụ tra cứu: `.agents/skills/ui-ux-pro-max/SKILL.md`, `.agents/skills/ui-ux-pro-max/scripts/search.py`
  * Mã nguồn giao diện hệ thống: `lib/core/theme/` và `lib/shared/widget/`

---

### 2.4. Autonomous QA & Code Audit Agent (`auto-qa-tester`)

* **Vai trò:** Kỹ sư Kiểm thử Tự động (QA Automation & Static Security Auditor) thiết kế riêng cho kiến trúc Flutter/Dart của dự án CarNow.
* **Ứng dụng thực tế trong dự án:**
  * Vận hành quy trình kiểm thử tự hành **tuần tự nghiêm ngặt** (tránh xung đột lockfile của Flutter SDK trên Windows) với cơ chế chống treo (`--step-timeout 120`).
  * Thực thi tự động `flutter analyze`, chạy bộ kiểm thử `flutter test` với JSON/expanded reporter, đồng thời quét AST/pattern trên toàn bộ source code để phát hiện sớm các lỗi mức độ **P0 / P1 / P2** (như khối `catch` nuốt ngoại lệ trước khi điều hướng, dùng `BuildContext` sau `await`, cảnh báo cấu trúc thư mục test, độ phủ test theo từng feature).
  * Đối chiếu logic code thực tế với yêu cầu nghiệp vụ trong `PRD.md` để xuất bộ hồ sơ kiểm định chất lượng phần mềm minh bạch dựa trên log thực tế.
* **Cấu hình & Đầu ra trong repo:**
  * Định nghĩa & script tự động: `.agents/skills/auto-qa-tester/SKILL.md`, `.agents/skills/auto-qa-tester/scripts/run_qa_audit.py`, `.agents/skills/auto-qa-tester/scripts/run_qa_audit.ps1`
  * Báo cáo kiểm thử tổng hợp: `QA_TEST_REPORT.md`
  * Bộ 8 báo cáo kiểm định chuyên sâu & log thực thi tại `qa_reports/`:
    * `01_project_architecture_audit.md` — Kiểm định kiến trúc Clean Architecture & DI
    * `02_static_analysis_report.md` — Phân tích mã tĩnh (`flutter_analyze.log`)
    * `03_test_cases.md` — Đặc tả kịch bản kiểm thử
    * `04_bug_report.md` — Danh mục lỗi & rủi ro phát hiện từ mã nguồn
    * `05_security_audit.md` — Rà soát bảo mật & lưu trữ phiên đăng nhập
    * `06_performance_audit.md` — Đánh giá hiệu năng render & mạng
    * `07_test_coverage_report.md` — Báo cáo độ phủ của 63 unit/widget tests (`flutter_test.log`, `flutter_test.json`)
    * `08_final_qa_assessment.md` — Đánh giá tổng kết chất lượng dự án

---

### 2.5. App Demo Producer & Multimedia Pipeline Agents (`app-demo-agent` & Sub-Agents)

* **Vai trò:** Tổ hợp Agent tự động hóa quy trình hậu kỳ, biến bản quay màn hình thô của ứng dụng CarNow thành video thuyết trình sản phẩm hoàn chỉnh phục vụ báo cáo đồ án.
* **Chuỗi phối hợp giữa các Agent:**
  1. **`app-demo-agent` (`.agents/skills/app-demo-agent/SKILL.md`):** Trích xuất 56 khung hình kèm mốc thời gian (`demo_project/frames/` & `timestamps.json`) từ video quay màn hình gốc (`demo_didong.mov`), nhận diện từng luồng nghiệp vụ trên màn hình (Onboarding → Đăng ký OTP → eKYC → Đổi Avatar/Theme → Quản lý xe đối tác → Nạp ví VietQR → Đặt xe & kiểm tra lịch trùng → Ký hợp đồng PDF → Duyệt đơn & Chính sách hủy → Trợ lý AI) để biên soạn kịch bản thuyết minh khớp thời lượng.
  2. **`voice-generation` (`.agents/skills/voice-generation/SKILL.md`):** Chuyển đổi kịch bản thuyết minh thành các phân đoạn âm thanh giọng đọc tự nhiên theo từng tính năng (`demo_project/voice/`, `voice_v2/`, `voice_v3/`).
  3. **`device-framer` (`.agents/skills/device-framer/SKILL.md`):** Hỗ trợ lồng ghép khung viền thiết bị di động (mockup bezel & đổ bóng) cho tư liệu trình chiếu.
  4. **`music-generation` & `media-utils` (`.agents/skills/music-generation/`, `.agents/skills/media-utils/`):** Chuẩn hóa âm lượng, ghép nối các đoạn thuyết minh (`voiceover_full_v3.aac`), kết hợp phụ đề định dạng `.srt` / `.ass` (`demo_didong_subtitles.srt`, `presentation_titles_v3.ass`) và xuất các phiên bản video demo cuối cùng bằng FFmpeg (`demo_didong_voiceover.mp4`, `demo_didong_subtitled.mp4`, `demo_didong_chamthi.mp4`).

---

## 3. Hướng Dẫn Sử Dụng Nhanh Các Agent Trong Workspace

### Chạy kiểm thử tự động & xuất báo cáo QA (`auto-qa-tester`)
```powershell
# Cách 1: Chạy qua PowerShell script
powershell -ExecutionPolicy Bypass -File .agents/skills/auto-qa-tester/scripts/run_qa_audit.ps1

# Cách 2: Chạy trực tiếp bằng Python với giới hạn timeout mỗi bước 120 giây
python .agents/skills/auto-qa-tester/scripts/run_qa_audit.py --step-timeout 120
```

### Tra cứu quy chuẩn thiết kế UI/UX cho Flutter (`ui-ux-pro-max`)
```powershell
# Tra cứu guideline theo domain (ux, style, color, typography, icons)
python .agents/skills/ui-ux-pro-max/scripts/search.py "car rental booking card" --domain ux

# Tra cứu theo stack kỹ thuật Flutter
python .agents/skills/ui-ux-pro-max/scripts/search.py "bottom sheet form" --stack flutter
```

---

## 4. Nguyên Tắc Quản Trị Khi Ứng Dụng AI Agent (Governance Rules)

Mọi Agent vận hành trong dự án CarNow đều tuân thủ nguyên tắc **Human-in-the-Loop & Evidence-Based**:
1. **Trung thực với mã nguồn và dữ liệu thực tế:** Không tự bịa đặt số liệu thị trường trong tài liệu PO (`po-research-skill`) cũng như không giả mạo kết quả pass/fail hoặc độ phủ kiểm thử trong báo cáo QA (`auto-qa-tester`).
2. **An toàn môi trường thực thi:** Các tác vụ phân tích tĩnh và chạy test Flutter được thực thi tuần tự có kiểm soát timeout để bảo vệ tài nguyên máy phát triển.
3. **Tách biệt rõ tài nguyên phát triển và mã nguồn ứng dụng:** Cấu hình skill của Agent đặt tại `.agents/skills/`, đặc tả sản phẩm đặt tại `PRD.md` ở thư mục gốc, báo cáo QA và tài liệu demo đặt lần lượt tại `qa_reports/` và `demo_project/`. Giữ cho mã nguồn sản phẩm trong `lib/` tuân thủ kiến trúc Clean Architecture của ứng dụng Flutter.
