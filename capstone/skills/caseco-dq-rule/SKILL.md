---
name: caseco-dq-rule
description: Viết và chấm quy tắc chất lượng dữ liệu cho CaseCo. Dùng khi người dùng cần viết một quy tắc, đề xuất ngưỡng, hoặc kiểm tra một quy tắc đã được viết.
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
3. Owner: tra `references/owners.md`. Nếu CDE chưa có trong bảng hoặc ô owner còn trống, hỏi lại để xác nhận. Nếu người dùng yêu cầu gán team Data, Data Engineering hoặc IT làm owner, giải thích rằng các đội này là custodian kỹ thuật và hỏi xác nhận owner nghiệp vụ trước khi hoàn tất thẻ. Áp dụng cả khi người dùng chỉ xin bản nháp.
4. Ngưỡng: Ghi ngưỡng bằng số, kèm đơn vị và chu kỳ đo. AI chỉ được phép đề xuất ngưỡng và nêu căn cứ để được duyệt. Chỉ đề xuất mức 100% khi yêu cầu nghiệp vụ phù hợp.
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`.

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, liệt kê mục trượt, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. Nêu quyết định nghiệp vụ và phạm vi bản ghi được kiểm.
2. Ghi đúng CDE, tên bảng, tên cột và chiều chất lượng.
3. Ghi ngưỡng số, đơn vị, chu kỳ đo và đánh dấu ngưỡng đề xuất.
4. Chỉ rõ cách đo chạy lại được bằng một truy vấn SQLite chỉ đọc trả về số dòng vi phạm.
5. Tra đúng chức danh owner nghiệp vụ trong `references/owners.md`. Hỏi nhóm xác nhận khi thiếu.
6. Nêu mức, hành động và người cần báo khi trượt.

## Ràng buộc

- Owner là chức danh nghiệp vụ. Data Engineering và IT có thể hỗ trợ với vai trò custodian.
- Chỉ đề xuất ngưỡng 100% nếu nghiệp vụ yêu cầu. Kiểm tra ngoại lệ miễn phí hợp lệ trước khi đặt ngưỡng số.
