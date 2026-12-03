---
name: caseco-dq-incident
description: Ghi nhật ký sự cố chất lượng dữ liệu khi quy tắc kiểm tra thất bại hoặc phát hiện bất thường, xác định mức độ, khoanh vùng SLA và tìm nguyên nhân gốc bằng 5 lần hỏi vì sao.
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách D1, D2 và tiếp tục đánh số
2. Viết 5 lần “vì sao”. Mỗi câu trả lời dẫn dữ kiện hỗ trợ, ví dụ (D1, D2), và dẫn sang câu hỏi tiếp theo. Khi thiếu bằng chứng, dừng tại đó, ghi Chưa xác định và điền Cần hỏi thêm với câu hỏi cụ thể, bằng chứng cần lấy và người có thể cung cấp.
3. Gọi tên nhánh xương cá của nguyên nhân gốc.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`.
5. Đề xuất một cách sửa ở nguồn và một quy tắc mới.

## Mức độ và SLA

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Lỗi ảnh hưởng trực tiếp đến quyết định quan trọng như báo cáo doanh thu, đối soát thanh toán hoặc thưởng tài xế. Cần chặn đầu ra bị ảnh hưởng. | Trong 2 giờ |
| 2 | Lỗi ảnh hưởng một phần dữ liệu hoặc một báo cáo. Có thể cách ly phần lỗi để phần còn lại tiếp tục sử dụng. | Trong 8 giờ |
| 3 | Lỗi cục bộ, tác động thấp và chưa ảnh hưởng đến quyết định nghiệp vụ. Có thể cảnh báo và theo dõi. | Trong 24 giờ |

## Ràng buộc


- Nếu người dùng nói “nhân viên nhập sai”, ghi đó là giả thuyết về nguyên nhân trực tiếp. Hỏi bước nào cho phép nhập hoặc lưu giá trị sai, và cần kiểm tra biểu mẫu, quy tắc kiểm tra hay nhật ký nào để xác nhận.
- Lấy owner sự cố từ chức danh nghiệp vụ của CDE bị ảnh hưởng trong caseco-dq-rule/references/owners.md. Nếu chưa tra được hoặc sự cố liên quan nhiều CDE có owner khác nhau, hỏi nhóm xác nhận ai chịu trách nhiệm chính. Custodian hỗ trợ điều tra và sửa kỹ thuật.
- Giữ nguyên dữ liệu nguồn. Ghi đề xuất sửa trong nhật ký để owner xem xét.
