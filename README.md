# Bộ thẻ xử lý từ chối giá, đối thủ và trì hoãn (Battlecard)

> **Nhóm chuyên môn:** Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng | **Kho độc lập:** `vbc-official/sls-objection-handling-battlecard` | **Giấy phép:** MIT

Xây dựng bộ tài liệu xử lý từ chối thực chiến (Objection Handling & Competitor Battlecards) giúp đội ngũ Sales phản hồi tự tin trước các rào cản về giá cao, so sánh đối thủ, chưa có ngân sách hoặc trì hoãn quyết định.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Bộ thẻ xử lý từ chối giá, đối thủ và trì hoãn (Battlecard)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khách hàng liên tục chê giá đắt hơn đối thủ hoặc yêu cầu giảm giá sâu mới chịu ký hợp đồng.
- Nhân viên Sales mới lúng túng, mất bình tĩnh hoặc vội vàng xin sếp giảm giá khi bị khách hàng chất vấn về điểm yếu so với đối thủ.
- Nhiều cơ hội bán hàng rơi vào trạng thái 'để suy nghĩ thêm', 'chờ họp lại' hoặc 'chưa phải lúc này'.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `sls-objection-handling-battlecard` để thực hiện: Bộ thẻ xử lý từ chối giá, đối thủ và trì hoãn (Battlecard)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Bộ thẻ xử lý từ chối giá, đối thủ và trì hoãn (Battlecard)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Bộ thẻ xử lý từ chối giá, đối thủ và trì hoãn (Battlecard)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Cạnh tranh 23/2018/QH14 (nghiêm cấm hành vi cạnh tranh không lành mạnh như đưa thông tin gian dối, nói xấu trực tiếp đối thủ cạnh tranh).
- Kỹ thuật xử lý từ chối chuẩn: Lắng nghe & Đồng cảm (Acknowledge) - Cô lập & Làm rõ (Clarify/Isolate) - Tái định khung giá trị (Reframe) - Kiểm tra lại (Confirm).
- Cấu trúc Battlecard chuẩn (Quick Win, Key Differentiators, Trap Questions, Landmines, Objection Scripts).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Nhật ký lý do từ chối & Deal thua** | Top 10 câu từ chối thường gặp nhất từ bản ghi âm cuộc gọi, lịch sử chat và dữ liệu Closed-Lost trên CRM. |
| **Thông tin đối thủ cạnh tranh chính** | 3-5 đối thủ trực tiếp: bảng giá, tính năng nổi bật, điểm yếu thực tế, đánh giá từ khách hàng cũ. |
| **Điểm khác biệt độc tôn (USP)** | Những giá trị sản phẩm/dịch vụ của mình làm tốt hơn đối thủ kèm bằng chứng xác thực. |
| **Chính sách linh hoạt thương mại** | Các phương án thay thế giảm giá (chia kỳ thanh toán, gói khởi đầu nhỏ hơn, tặng kèm dịch vụ triển khai). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Nhật ký lý do từ chối & Deal thua": "<Top 10 câu từ chối thường gặp nhất từ bản ghi âm>",
  "Thông tin đối thủ cạnh tranh chính": "<3-5 đối thủ trực tiếp: bảng giá, tính năng nổi b>",
  "Điểm khác biệt độc tôn (USP)": "<Những giá trị sản phẩm/dịch vụ của mình làm tốt >",
  "Chính sách linh hoạt thương mại": "<Các phương án thay thế giảm giá (chia kỳ thanh t>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phân loại nhóm từ chối và đối thủ trọng tâm
  - Gom các lời từ chối thực tế vào 4 nhóm chính: Giá cả & Ngân sách, Thời điểm & Độ ưu tiên, Niềm tin & Rủi ro, Đối thủ cạnh tranh.
  - Xác định 3-5 đối thủ xuất hiện nhiều nhất trong các thương vụ để lập Battlecard riêng cho từng đối thủ.

### Bước 2: Thiết kế kịch bản phản hồi theo quy trình 4 bước
  - Bước 1 (Đồng cảm): Công nhận góc nhìn của khách hàng không tranh cãi; Bước 2 (Cô lập): Đặt câu hỏi kiểm tra xem đây có phải rào cản duy nhất không.
  - Bước 3 (Tái định khung): Chuyển trọng tâm từ 'Chi phí bỏ ra' sang 'Tổng chi phí sở hữu (TCO) hoặc giá trị thu về'; Bước 4 (Xác nhận): Hỏi lại mức độ giải tỏa của khách hàng.

### Bước 3: Xây dựng Thẻ chiến đấu đối thủ (Competitor Battlecard)
  - Liệt kê so sánh khách quan điểm mạnh/điểm yếu của đối thủ (tuyệt đối không bịa đặt hoặc nói xấu vi phạm Luật Cạnh tranh).
  - Soạn các 'Câu hỏi gài bẫy tích cực' (Trap Questions) giúp khách hàng tự nhận ra tiêu chí quan trọng mà đối thủ còn thiếu.

### Bước 4: Xây dựng phương án xử lý từ chối trì hoãn và cắt giảm giá
  - Chuẩn bị bộ câu hỏi phân biệt 'Lý do thật' với 'Lý do thoái thác lịch sự' khi khách nói 'Để anh/chị suy nghĩ thêm'.
  - Đưa ra quy tắc 'Give-Get': Nếu khách yêu cầu giảm giá hoặc ưu đãi thêm, Sales chỉ nhượng bộ khi nhận lại cam kết tương ứng (ký sớm trong tháng, thanh toán 100%, làm case study).

### Bước 5: Đóng gói và diễn tập Role-play định kỳ
  - Lưu Battlecard ở định dạng dễ tra cứu nhanh trong 10 giây ngay trên CRM hoặc Notion khi đang gọi điện.
  - Tổ chức buổi diễn tập Role-play 30 phút hàng tuần để đội Sales phản xạ tự nhiên với các tình huống khó.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc Give-Get: Không bao giờ giảm giá đơn phương mà không có điều kiện đi kèm (Ví dụ: Giảm 5% nếu ký trước ngày 25 và thanh toán 100% một lần).
- Quy tắc Cô lập từ chối: Trước khi giải thích bất kỳ điều gì về giá, luôn hỏi 'Giả sử bài toán ngân sách được giải quyết phù hợp, giải pháp bên em đã đáp ứng 100% yêu cầu kỹ thuật của anh/chị chưa?'.
- Chuẩn mực cạnh tranh: Chỉ dùng thông tin công khai hoặc trải nghiệm được kiểm chứng khi nói về đối thủ; tập trung vào sự phù hợp của giải pháp với khách hàng.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Nghe khách chê đắt là lập tức xin giảm giá hoặc giải thích dài dòng một cách phòng thủ, khiến giá trị sản phẩm bị hạ thấp.
- [!] Nói xấu trực tiếp đối thủ khiến khách hàng mất thiện cảm và nghi ngờ tính chuyên nghiệp của đội ngũ bán hàng.
- [!] Xử lý nhầm 'lời từ chối giả' (khách nói bận hoặc đắt để từ chối khéo vì chưa thấy giá trị) bằng cách cố ép giảm giá.

### Checklist đầu ra bắt buộc
- [ ] Bộ kịch bản xử lý 10+ lời từ chối phổ biến theo mô hình 4 bước (Giá, Ngân sách, Trì hoãn, Thẩm quyền).
- [ ] 3-5 Competitor Battlecards ngắn gọn 1 trang cho các đối thủ trực tiếp.
- [ ] Danh sách các phương án nhượng bộ thay thế cho giảm giá (Give-Get Playbook).
- [ ] Phiếu chấm điểm diễn tập Role-play xử lý từ chối cho đội Sales.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/sls-objection-handling-battlecard.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\sls-objection-handling-battlecard` (Windows) hoặc `~/.gemini/config/plugins/sls-objection-handling-battlecard` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/sls-objection-handling-battlecard/` vào `.agents/skills/sls-objection-handling-battlecard` hoặc `.claude/skills/sls-objection-handling-battlecard`.

### Cấu trúc tệp trong Repository
```text
sls-objection-handling-battlecard/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/sls-objection-handling-battlecard/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
