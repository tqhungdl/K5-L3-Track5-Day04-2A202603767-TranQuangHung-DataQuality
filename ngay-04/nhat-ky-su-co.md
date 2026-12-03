# Nhật ký sự cố chất lượng dữ liệu · CaseCo

### DQ-1 · Thanh toán trộn VND và nghìn VND

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | DQ-R08 · 15 dòng ghi nghin_VND vi phạm ngưỡng 0 dòng sai đơn vị |
| Phát hiện lúc, bởi | Codex khi chạy lại profile.py và DQ-R08 ngày 03/12/2026 trên bản trích tuần 48 lúc 06:00 ngày 30/11/2026 |
| Mức độ | 1 · Doanh thu có thể bị ghi thấp khi cộng theo VND |
| Owner | Trưởng khối Tài chính |
| SLA | Khoanh vùng trong 2 giờ kể từ khi mở sự cố |
| Ảnh hưởng | Báo cáo doanh thu theo kênh. Chuyến CX48011 đóng góp 160 thay vì 160.000 VND, chênh 159.840 VND. |
| Trạng thái | Đã tái hiện trong lab, chờ owner xác nhận và đội thanh toán điều tra bản xuất nguồn. |

**Dữ kiện:** D1. DQ-R08 đếm 15 giao dịch ghi `nghin_VND`. D2. Dòng TT:10 là khoản thành công TT480010 của chuyến CX48011, số tiền 160 và đơn vị `nghin_VND`. D3. Chuyến CX48011 hoàn thành, kênh `doi_tac`, giá cước 160.000 VND. D4. Bước 2 lọc theo trạng thái thành công và giữ nguyên số tiền, đơn vị. D5. Bước 3 nối theo mã chuyến và cộng trực tiếp `so_tien`.

**5 lần vì sao**

1. Vì sao doanh thu chuyến CX48011 thấp? Khoản thanh toán ghi theo nghìn được cộng trực tiếp như đồng (D2, D3, D5).
2. Vì sao bước tổng hợp nhận số 160? Bước 2 giữ nguyên giá trị của khoản thành công (D2, D4).
3. Vì sao khác biệt đơn vị đi qua bước tổng hợp? Bước 3 nối theo mã chuyến rồi cộng `so_tien`, bỏ qua `don_vi` khi tính tổng (D4, D5).
4. Vì sao bản trích chứa các khoản ghi nghìn VND? Chưa xác định khâu tạo giá trị vì bản trích chỉ xác nhận hiện tượng (D1, D2).
5. Vì sao kiểm soát ở nguồn từng cho phép xuất đơn vị này? Chưa xác định. Cần đặc tả giao diện và nhật ký xuất của nhóm thanh toán (D1, D4).

**Nguyên nhân gốc:** Đã xác định lỗi trong pipeline là thiếu kiểm đơn vị trước khi tổng hợp. Nguyên nhân khiến hệ thống nguồn xuất nghìn VND đang chờ xác minh. · **Nhánh xương cá:** hệ thống

**Sửa ở nguồn:** Đội thanh toán xác nhận tiền và đơn vị với giao dịch gốc, chuẩn hóa bản xuất sang VND và đối soát lại trước khi tái xuất. · **Quy tắc mới:** DQ-R08 chặn đầu ra doanh thu khi có đơn vị khác VND hoặc thiếu đơn vị. DQ-R09 đối soát các khoản đủ điều kiện để phát hiện sai lệch khi nhãn đơn vị vẫn là VND. · **Cần hỏi thêm:** Đội thanh toán cung cấp bản ghi gốc và phiên bản mapping xuất của TT480010, xác nhận cách sinh 14 giao dịch còn lại và gửi nhật ký kiểm tra đơn vị tại thời điểm xuất.
