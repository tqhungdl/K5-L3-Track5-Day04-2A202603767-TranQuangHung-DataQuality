# Lineage cấp cột · CaseCo

Các cột được đối chiếu với đầu ra của `python scripts/chay_pipeline.py`.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| stg_thanh_toan.don_vi | thanh_toan.don_vi | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

**Thay đổi:** Tuần 48 có 15 thanh toán ghi theo nghìn VND. Ví dụ khoản của chuyến CX48011 ghi 160 nghìn VND cho giá cước 160.000 VND.

**Cột hạ nguồn bị ảnh hưởng:** `thanh_toan.so_tien` đi qua `stg_thanh_toan.so_tien` rồi được cộng thẳng vào `doanh_thu_theo_kenh.doanh_thu_vnd`. Riêng CX48011 đóng góp 160 vào tổng kênh đối tác, thiếu 159.840 VND nếu đối chiếu theo đơn vị ghi trên giao dịch.

**Báo cho:** Trưởng khối Tài chính, Steward dữ liệu doanh thu, Trưởng Data Engineering và Giám đốc Kinh doanh.

**Chặn, cảnh báo hay cách ly:** Chặn xuất bản doanh thu khi DQ-R08 trượt.

**Vì sao:** Tổng trộn hai đơn vị có thể làm sai quyết định kinh doanh. Owner duyệt cách chuẩn hóa và yêu cầu chạy lại kiểm tra trước công bố.

## Chất lượng cho mô hình

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** Mã `TX0023-B` tạo nhóm riêng, làm `so_chuyen_dat` của `TX0023` bị thấp nếu steward xác nhận hai mã cùng người. Giá thấp bất thường và giá âm kéo `gia_tb_vnd` xuống ở những chuyến hoàn thành có giá lỗi. Thời điểm kết thúc trong tương lai có thể đẩy `chuyen_cuoi_luc` lên sai.

**Lệch giữa lúc huấn luyện và lúc chạy:** Nếu tập huấn luyện chuẩn hóa `hoan thanh` thành `hoan_thanh` còn bước 4 vẫn đọc bảng gốc, tập chuyến góp vào `gia_tb_vnd` sẽ khác. Dùng cùng định nghĩa và phép chuẩn hóa khi tạo đặc trưng ở cả hai thời điểm.

**Quy tắc nào của nhóm nên chạy trước bước 4:** DQ-R01, R02, R03, R04, R05, R06, R10, R11, R12, R13 và R14.
