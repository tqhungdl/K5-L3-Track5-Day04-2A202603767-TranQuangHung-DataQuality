# Phiếu săn lỗi · 10 dòng · Chu trình 1

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | Không ghi nhận lỗi | Giá cước 64.000 VND, kênh ung_dung, kết thúc sau lúc đặt và vào kho sau 1 phút. | Không áp dụng |
| 2 | CX1002 | Lỗi | Đầy đủ | gia_cuoc_vnd, thiếu giá trị | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | kenh = Doi tac, ngoài danh mục cho phép | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | ket_thuc_luc 08:05 sớm hơn dat_luc 08:20 ngày 22/11 | Data Science |
| 5 | CX1005 | Lỗi | Kịp thời | ghi_nhan_luc 25/11 10:15, chậm 73 giờ 14 phút so với kết thúc 22/11 09:01 | Data Science |
| 6 | CX1005 | Lỗi | Duy nhất | chuyen_id = CX1005, trùng dòng 5 | Data Science |
| 7 | CX1007 | Nghi vấn | Chính xác | gia_cuoc_vnd = 47, cần đối chiếu đơn vị với nguồn | Tài chính |
| 8 | CX1008 | Nghi vấn | Hợp lệ | tai_xe_id = TX0023-B, lệch mẫu TX và 4 chữ số, cần đối chiếu danh tính | Data Science |
| 9 | CX1009 | Lỗi | Nhất quán | ket_thuc_luc 22/12 09:05 nằm sau ghi_nhan_luc 22/11 09:06 | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | gia_cuoc_vnd = -45000 | Tài chính |

**Cặp chấm chéo là:** 2A202603767 - 2A202603752
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:**
Dòng 3 bạn chọn Hợp lệ, chốt Hợp lệ
Dòng 9 bạn chọn Hợp lệ, chốt Nhất quán
