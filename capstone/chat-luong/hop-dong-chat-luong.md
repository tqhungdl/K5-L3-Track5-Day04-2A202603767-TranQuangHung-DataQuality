# Hợp đồng chất lượng dữ liệu · CaseCo

**Bên cung cấp:** Đội ứng dụng chuyến đi và đội hệ thống thanh toán.

**Bên sử dụng:** Data Engineering, nhóm làm báo cáo doanh thu và nhóm Khoa học dữ liệu.

**Owner hợp đồng (chức danh):** Trưởng khối Vận hành với nguồn chuyến đi và Trưởng khối Tài chính với nguồn thanh toán.

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER | VND | Từ 0 trở lên, bắt buộc cho chuyến hoàn thành. Chấp nhận 0 với ưu đãi FREE100, rà soát giá dương dưới 5.000. | DQ-R01, DQ-R02, DQ-R13 | conformity, accuracy, completeness |
| chuyen_di.trang_thai | TEXT | Mã chữ thường có gạch dưới | hoan_thanh hoặc huy. Chuyến hoàn thành có thời điểm kết thúc. | DQ-R03, DQ-R04 | conformity, completeness |
| chuyen_di.tai_xe_id | TEXT | TX và đúng 4 chữ số | Bắt buộc cho chuyến hoàn thành, không có hậu tố. | DQ-R05, DQ-R06 | completeness, conformity |
| chuyen_di.kenh | TEXT | Mã chữ thường có gạch dưới | ung_dung, doi_tac hoặc doanh_nghiep | DQ-R07 | conformity |
| thanh_toan.so_tien | INTEGER | VND | Khoản thành công phải có giá trị từ 0 trở lên. Đối soát với giá cước trong phạm vi DQ-R09, dung sai đề xuất 1.000 VND. | DQ-R09, DQ-R15 | consistency, conformity |
| thanh_toan.don_vi | TEXT | Mã tiền tệ | VND | DQ-R08 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14

Đây là số ngày lịch đề xuất. Bên cung cấp gửi mẫu, ngày áp dụng và kết quả đối soát cho bên sử dụng duyệt.

**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Trưởng khối Vận hành quyết định với nguồn chuyến đi. Trưởng khối Tài chính quyết định với nguồn thanh toán. Trưởng Data Engineering thi hành tại bước bị ảnh hưởng.

**dbt contract có bắt được đổi đơn vị không:** Khi số tiền đổi từ 74.000 VND thành 74 nghìn VND, cả hai vẫn là INTEGER nên kiểm kiểu vẫn đạt. DQ-R08 kiểm mã tiền tệ. Nếu mã vẫn ghi VND, DQ-R09 dùng giá cước để phát hiện sai lệch với các giao dịch trong phạm vi đối soát.
