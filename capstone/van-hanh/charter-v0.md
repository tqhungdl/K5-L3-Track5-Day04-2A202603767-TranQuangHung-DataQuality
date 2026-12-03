# Charter quản trị dữ liệu CaseCo · v0 · Nhóm …

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

- Đề xuất Trưởng khối Vận hành sở hữu chương trình chất lượng dữ liệu.
- [Thẻ quy tắc](../chat-luong/quy-tac-cde.md) gồm 3 quy tắc giá cước, 2 trạng thái, 2 mã tài xế, 1 kênh, 2 số tiền, 1 đơn vị thanh toán và 4 quy tắc bổ trợ về mã chuyến và thời điểm.
- [SLA khoanh vùng](../chat-luong/sla.csv) là 2 giờ cho mức 1, 8 giờ cho mức 2 và 24 giờ cho mức 3.
- DQ-R03 và DQ-R11 chặn đầu ra dùng chuyến sai trạng thái hoặc bị nhân bản. DQ-R08 và DQ-R09 chặn xuất doanh thu khi sai đơn vị hoặc lệch đối soát. DQ-R02 và DQ-R10 cảnh báo để xác minh giá thấp và theo dõi độ trễ. Các quy tắc còn lại cách ly dòng lỗi.
- Theo [lineage cấp cột](../chat-luong/lineage-cot.md), đổi đơn vị thanh toán có thể làm mỗi khoản ghi theo nghìn VND chỉ còn một phần nghìn giá trị khi tổng hợp.
- [Hợp đồng](../chat-luong/hop-dong-chat-luong.md) đề xuất thời hạn báo trước 14 ngày lịch khi đổi kiểu hoặc đơn vị.
- Ước lượng 1–10–100 cho lỗi đơn vị. Nếu kiểm đơn vị khi xuất tốn 1 đơn vị công, sửa và tái xuất tốn 10, còn để lọt tới báo cáo có thể tốn 100 để đối soát và sửa quyết định dựa trên số cũ.
- Steward đối chiếu bản nháp của skill quy tắc và skill sự cố với hợp đồng, kết quả SQL và dữ kiện. Owner nghiệp vụ duyệt ngưỡng, hành động và kết luận sự cố. Trưởng Data Engineering xác nhận cách triển khai.
- Đề xuất rà quy tắc mỗi tháng, sau sự cố mức 1 và khi nguồn đổi kiểu hoặc đơn vị.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
