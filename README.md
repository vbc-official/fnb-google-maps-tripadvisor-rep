# Quản trị đánh giá Google Maps, TripAdvisor và phản hồi review tiêu cực

> **Nhóm chuyên môn:** F&B, Nhà hàng, Khách sạn & Du lịch | **Kho độc lập:** `vbc-official/fnb-google-maps-tripadvisor-rep` | **Giấy phép:** MIT

Thiết lập hệ thống quản trị danh tiếng trực tuyến (ORM - Online Reputation Management) cho nhà hàng và khách sạn trên Google Maps, TripAdvisor và OTA: tăng lượng đánh giá 5 sao tự nhiên, phản hồi chuyên nghiệp mọi review 1-3 sao và xử lý các đánh giá ảo/chơi xấu.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quản trị đánh giá Google Maps, TripAdvisor và phản hồi review tiêu cực** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Quán ăn, nhà hàng, khách sạn bị tụt điểm đánh giá trung bình dưới 4.2 sao trên Google Maps hoặc OTA làm giảm tỷ lệ khách mới ghé thăm.
- Vừa nhận được một hoặc nhiều đánh giá 1 sao gay gắt về thái độ nhân viên, chất lượng món ăn hoặc vệ sinh và cần phản hồi khéo léo.
- Cần xây dựng quy trình thu thập đánh giá thật từ khách hàng hài lòng hằng ngày một cách tự nhiên, không vi phạm chính sách nền tảng.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `fnb-google-maps-tripadvisor-rep` để thực hiện: Quản trị đánh giá Google Maps, TripAdvisor và phản hồi review tiêu cực."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quản trị đánh giá Google Maps, TripAdvisor và phản hồi review tiêu cực."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quản trị đánh giá Google Maps, TripAdvisor và phản hồi review tiêu cực."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Chính sách nội dung do người dùng đóng góp của Google Maps (Google Business Profile Policies) và TripAdvisor (chống spam, chống mua bán review giả).
- Khung phản hồi đánh giá tiêu cực chuẩn ngành Hospitality: L.A.S.T (Listen - Apologize - Solve - Thank) và H.E.A.R.T.
- Quyền báo cáo (Flag) nội dung vi phạm chính sách (xung đột lợi ích, ngôn từ thù ghét, spam ngoài chủ đề) trên Google và các sàn OTA.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin hồ sơ Google/TripAdvisor** | Điểm số hiện tại, tổng số lượt đánh giá và các nền tảng trọng yếu (Google Maps, TripAdvisor, Booking, Agoda, Foody). |
| **Nội dung các review tiêu cực cần xử lý** | Nguyên văn các bình luận 1-3 sao gần nhất kèm bối cảnh thực tế đã xảy ra tại quán/khách sạn. |
| **Chính sách bù đắp dịch vụ (Recovery)** | Mức ngân sách hoặc quyền hạn của quản lý để mời lại khách trải nghiệm, hoàn tiền hoặc tặng voucher xin lỗi. |
| **Điểm chạm thu thập đánh giá** | Các vị trí có thể đặt mã QR xin đánh giá (hóa đơn, bàn ăn, quầy lễ tân, tin nhắn Zalo sau check-out). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin hồ sơ Google/TripAdvisor": "<Điểm số hiện tại, tổng số lượt đánh giá và các n>",
  "Nội dung các review tiêu cực cần xử lý": "<Nguyên văn các bình luận 1-3 sao gần nhất kèm bố>",
  "Chính sách bù đắp dịch vụ (Recovery)": "<Mức ngân sách hoặc quyền hạn của quản lý để mời >",
  "Điểm chạm thu thập đánh giá": "<Các vị trí có thể đặt mã QR xin đánh giá (hóa đơ>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm toán hồ sơ và phân loại nhóm nguyên nhân đánh giá tiêu cực
  - Tổng hợp toàn bộ review 1-3 sao trong 90 ngày gần nhất, phân loại theo 4 nhóm: Chất lượng món/phòng, Tốc độ phục vụ, Thái độ nhân sự, Giá cả/Minh bạch.
  - Xác định xem có đánh giá nào vi phạm chính sách nền tảng (review nhầm quán, spam từ tài khoản đối thủ, lời lẽ xúc phạm cá nhân) để tiến hành gắn cờ báo cáo (Flag) gỡ bỏ.

### Bước 2: Phản hồi 100% đánh giá tiêu cực trong vòng 24 giờ theo cấu trúc chuẩn
  - Áp dụng cấu trúc 4 bước cho mọi review xấu: 1. Cảm ơn khách đã phản hồi -> 2. Xin lỗi chân thành về trải nghiệm chưa trọn vẹn (không đổ lỗi cho khách hay nhân viên) -> 3. Nêu ngắn gọn hành động đã/đang khắc phục -> 4. Mời khách liên hệ trực tiếp (SĐT/Email quản lý) để được hỗ trợ riêng.
  - Tuyệt đối không dùng một mẫu trả lời rập khuôn (Copy-Paste) cho tất cả mọi người, và không tranh cãi tay đôi công khai để giữ thiện cảm với hàng nghìn khách mới sẽ đọc bình luận đó.

### Bước 3: Phản hồi đánh giá 4-5 sao để tối ưu SEO địa phương (Local SEO)
  - Trả lời các đánh giá tích cực trong vòng 48 giờ, nhắc lại khéo léo tên món ăn hoặc dịch vụ nổi bật mà khách đã khen để tăng từ khóa tìm kiếm tự nhiên trên Google Maps.
  - Chia sẻ các đánh giá 5 sao xuất sắc lên bảng tin nội bộ để khen thưởng nhân viên được nhắc tên.

### Bước 4: Xây dựng phễu thu thập đánh giá tích cực tự nhiên từ khách hài lòng
  - Đào tạo nhân viên phục vụ/lễ tân chỉ mời khách quét QR đánh giá sau khi đã kiểm tra chắc chắn khách hài lòng với bữa ăn/kỳ nghỉ (không hỏi xin đánh giá khi khách đang vội hoặc vừa gặp sự cố).
  - Đơn giản hóa thao tác: tạo link rút gọn hoặc mã QR dẫn thẳng vào khung viết đánh giá Google Maps, không yêu cầu khách điền khảo sát dài dòng trước đó.

### Bước 5: Đóng vòng lặp cải tiến vận hành (Close the Loop)
  - Đưa các lỗi lặp lại từ review vào cuộc họp giao ban tuần với Bếp trưởng/Giám sát buồng để sửa triệt để tận gốc.
  - Theo dõi chỉ số điểm trung bình và tỷ lệ % đánh giá mới mỗi tháng.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Thời gian phản hồi vàng (SLA): <= 24 giờ đối với đánh giá 1-2 sao; <= 48 giờ đối với đánh giá 3-5 sao.
- Quy tắc 'Độc giả thứ ba': Khi trả lời một review 1 sao vô lý, mục tiêu không phải để thắng người viết review đó, mà là để thuyết phục 1.000 khách hàng tiềm năng khác đang đọc bình luận thấy được sự chuyên nghiệp và cầu thị của quán.
- Tác động của điểm số: Nâng điểm trung bình trên OTA/Google từ 4.0 lên 4.5 thường giúp tăng tỷ lệ nhấp và đặt chỗ tự nhiên từ 15% đến 25%.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Cãi nhau tay đôi, miệt thị hoặc tiết lộ thông tin cá nhân/camera của khách hàng dưới phần bình luận, khiến cộng đồng mạng phẫn nộ và kéo vào đánh giá 1 sao hàng loạt (Review Bombing).
- [!] Mua dịch vụ buff đánh giá ảo hàng loạt trong thời gian ngắn khiến thuật toán Google phát hiện spam, khóa hoặc xóa sạch đánh giá của quán.
- [!] Chỉ chăm chăm trả lời review 1 sao mà bỏ mặc không cảm ơn các khách hàng đã dành thời gian viết review 5 sao chi tiết.

### Checklist đầu ra bắt buộc
- [ ] Bộ 10 mẫu kịch bản phản hồi review tiêu cực theo từng tình huống (món dở, đợi lâu, thái độ nhân viên, giá cao, review nhầm/ảo).
- [ ] Bộ mẫu phản hồi review 4-5 sao tối ưu từ khóa Local SEO cho Google Maps và TripAdvisor.
- [ ] Quy trình xử lý khi gặp bão đánh giá 1 sao (Review Bombing) và hướng dẫn báo cáo vi phạm lên Google.
- [ ] Thiết kế quy trình 3 bước xin đánh giá tự nhiên tại điểm chạm quầy lễ tân / thanh toán.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/fnb-google-maps-tripadvisor-rep.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\fnb-google-maps-tripadvisor-rep` (Windows) hoặc `~/.gemini/config/plugins/fnb-google-maps-tripadvisor-rep` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/fnb-google-maps-tripadvisor-rep/` vào `.agents/skills/fnb-google-maps-tripadvisor-rep` hoặc `.claude/skills/fnb-google-maps-tripadvisor-rep`.

### Cấu trúc tệp trong Repository
```text
fnb-google-maps-tripadvisor-rep/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/fnb-google-maps-tripadvisor-rep/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
