---
name: caseco-dq-profile
description: Lập hồ sơ chất lượng dữ liệu CaseCo theo sáu chiều. Dùng khi người dùng hỏi “file này có vấn đề gì không?”, yêu cầu kiểm tra dữ liệu hoặc xác định lỗi trước khi làm sạch.
---

# Lập hồ sơ chất lượng dữ liệu CaseCo

Mục tiêu: chỉ ra từng lỗi, ở dòng nào, thuộc chiều nào, với bằng chứng, để owner dữ liệu quyết định. Bạn không sửa dữ liệu.

## Các bước

1. Xác định loại bảng từ tên cột. Nếu chỉ có bảng thanh toán, nhận diện bằng `thanh_toan_id` và `so_tien`, kiểm đơn vị VND và dùng danh mục trạng thái thanh toán. Chỉ chạy profile.py khi có bảng chuyến đi ở đối số đầu tiên.
2. Kiểm tra từng dòng theo sáu câu hỏi bên dưới.
Khi kiểm tra hai CSV tuần 48, chạy `python -X utf8 capstone/skills/caseco-dq-profile/scripts/profile.py du-lieu/chuyen_di_tuan48.csv --thanh-toan du-lieu/thanh_toan_tuan48.csv --ngay-trich "2026-11-30 06:00"`. Chạy từ gốc repo với Python 3.9 trở lên.
3. Trình bày theo mẫu đầu ra. Nếu thiếu `ghi_nhan_luc`, ghi rõ “Không đo được độ trễ ghi nhận” dù script in 0. Khi gặp giá cước 0 kèm `FREE100`, ghi chú ngoại lệ hợp lệ và giữ ngoài số lỗi, kể cả khi người dùng yêu cầu ngưỡng 100%.

## Sáu câu hỏi, một cho mỗi chiều


| Chiều | Câu hỏi | Kiểm tra ở CaseCo |
|---|---|---|
| Chính xác | Giá trị có phản ánh đúng giao dịch thực tế không? | Đối chiếu gia_cuoc_vnd bất thường với nguồn xác nhận giá và đơn vị. Nếu chưa có nguồn xác nhận, ghi nghi vấn. |
| Đầy đủ | Các trường bắt buộc đã có giá trị chưa? | Với chuyến hoan_thanh, kiểm tra tai_xe_id, ket_thuc_luc và gia_cuoc_vnd có bị trống không. |
| Nhất quán | Các giá trị liên quan có mâu thuẫn không? | So ket_thuc_luc với dat_luc. Nếu có bảng thanh toán, nối theo chuyen_id và đối chiếu so_tien với giá cước khi cùng đơn vị và phạm vi đối soát. |
| Kịp thời | Dữ liệu được ghi nhận sau sự kiện bao lâu? | Tính độ trễ từ ket_thuc_luc đến ghi_nhan_luc và so với ngưỡng của bài lab. Ghi độ trễ quan sát được nếu chưa có ngưỡng. |
| Duy nhất | Một bản ghi có xuất hiện nhiều lần không? | Tìm chuyen_id trùng và ghi cả hai số dòng. Đánh dấu mã tài xế có hậu tố -B để đối chiếu với hồ sơ tài xế. |
| Hợp lệ | Giá trị có đúng kiểu, định dạng và miền cho phép không? | Kiểm tra kenh, trang_thai và don_vi theo danh mục CaseCo. Kiểm tra giá cước âm và thời điểm kết thúc sau lúc trích nếu có mốc trích. |

## Phân biệt lỗi và nghi vấn

- Lỗi: Có bằng chứng vi phạm quy tắc rõ ràng. Ví dụ, ket_thuc_luc sớm hơn dat_luc trên cùng một dòng.
- Nghi vấn: Giá trị bất thường cần nghiệp vụ xác nhận. Ví dụ, giá cước dương rất thấp có thể bị ghi sai đơn vị.

## Mẫu đầu ra

Mở đầu bằng một câu tóm tắt phạm vi kiểm tra. Báo số lỗi, số nghi vấn và những mục không đo được theo từng chiều. Sau đó liệt kê bằng chứng theo mẫu:

| Dòng | Chiều | Cột | Bằng chứng |
|---|---|---|---|

## Không làm

- Không sửa hay xóa dữ liệu trong câu trả lời.
- Không được sửa lỗi hay nghi vấn. Giữ nguyên file gốc và chỉ cung cấp danh sách dòng cần rà. Owner nghiệp vụ quyết định cách sửa, custodian thực hiện khi được duyệt.
