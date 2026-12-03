# Quy tắc chất lượng cho CDE · CaseCo

Các ngưỡng và hành động dưới đây là đề xuất để owner nghiệp vụ duyệt.

### DQ-R01 · Giá cước không âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · Giữ giá cước dùng cho đặc trưng tài xế trong miền hợp lệ. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R01 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering và nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Giữ giá cước dùng cho đặc trưng tài xế trong miền hợp lệ. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cách ly

### DQ-R02 · Giá dương thấp bất thường

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · Đề xuất rà soát đơn vị với nghiệp vụ khi giá dương dưới 5.000 VND. Giá 0 có FREE100 được loại khỏi phép đo. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R02 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering |
| Phục vụ quyết định | Đề xuất rà soát đơn vị với nghiệp vụ khi giá dương dưới 5.000 VND. Giá 0 có FREE100 được loại khỏi phép đo. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cảnh báo

### DQ-R03 · Trạng thái thuộc danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · Giữ đúng tập chuyến hoàn thành cho báo cáo và mô hình. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R03 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering, Giám đốc Kinh doanh và nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Giữ đúng tập chuyến hoàn thành cho báo cáo và mô hình. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** chặn

### DQ-R04 · Chuyến hoàn thành có thời điểm kết thúc

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.trang_thai` · Gắn chuyến hoàn thành vào đúng ngày báo cáo. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R04 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering |
| Phục vụ quyết định | Gắn chuyến hoàn thành vào đúng ngày báo cáo. |
| Giải thích kết quả 0 | Tuần 48 có đủ thời điểm kết thúc cho các chuyến ghi `hoan_thanh`. Khi bỏ thời điểm kết thúc của một chuyến hoàn thành trên bản SQLite trong bộ nhớ, truy vấn đếm đúng 1 vi phạm. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cách ly

### DQ-R05 · Chuyến hoàn thành có mã tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · Giữ đủ chuyến để tính thưởng theo tài xế. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R05 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering và nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Giữ đủ chuyến để tính thưởng theo tài xế. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cách ly

### DQ-R06 · Mã tài xế theo định dạng chuẩn

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · Khoanh vùng mã có hậu tố để steward đối chiếu hồ sơ tài xế. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R06 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering và nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Khoanh vùng mã có hậu tố để steward đối chiếu hồ sơ tài xế. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cách ly

### DQ-R07 · Kênh thuộc danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · Tránh tách doanh thu thành các kênh sai. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R07 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering |
| Phục vụ quyết định | Tránh tách doanh thu thành các kênh sai. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cách ly

### DQ-R08 · Thanh toán ghi bằng VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · Chặn tổng doanh thu sai đơn vị trước bước 3. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R08 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Steward dữ liệu doanh thu, Trưởng Data Engineering và Giám đốc Kinh doanh |
| Phục vụ quyết định | Chặn tổng doanh thu sai đơn vị trước bước 3. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** chặn

### DQ-R09 · Đối soát thanh toán và giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.so_tien` · Đề xuất dung sai 1.000 VND theo script hồ sơ. So một khoản thành công với một chuyến duy nhất đã hoàn thành, cùng đơn vị, có giá ít nhất 5.000 VND và không có mã khuyến mãi. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R09 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Steward dữ liệu doanh thu, Trưởng Data Engineering và Giám đốc Kinh doanh |
| Phục vụ quyết định | Đề xuất dung sai 1.000 VND theo script hồ sơ. So một khoản thành công với một chuyến duy nhất đã hoàn thành, cùng đơn vị, có giá ít nhất 5.000 VND và không có mã khuyến mãi. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** chặn

### DQ-R10 · Ghi nhận chuyến trong 2 giờ

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · Cảnh báo độ trễ trên 2 giờ để steward theo dõi độ phủ theo kỳ. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R10 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering |
| Phục vụ quyết định | Cảnh báo độ trễ trên 2 giờ để steward theo dõi độ phủ theo kỳ. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cảnh báo

### DQ-R11 · Một dòng cho mỗi mã chuyến

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · Ngăn đếm lặp chuyến và nhân bản doanh thu khi nối bảng. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R11 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering, Giám đốc Kinh doanh và nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Ngăn đếm lặp chuyến và nhân bản doanh thu khi nối bảng. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** chặn

### DQ-R12 · Kết thúc trước hoặc đúng lúc trích

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · Loại thời điểm tương lai khỏi báo cáo và đặc trưng chuyến cuối. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R12 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering và nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Loại thời điểm tương lai khỏi báo cáo và đặc trưng chuyến cuối. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cách ly

### DQ-R13 · Chuyến hoàn thành có giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · Đảm bảo giá trung bình có đủ giá trị chuyến hoàn thành. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R13 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering và nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Đảm bảo giá trung bình có đủ giá trị chuyến hoàn thành. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cách ly

### DQ-R14 · Kết thúc từ lúc đặt trở đi

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · Giữ đúng thứ tự sự kiện. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R14 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi và Trưởng Data Engineering và nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Giữ đúng thứ tự sự kiện. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cách ly

### DQ-R15 · Khoản thành công có số tiền hợp lệ

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.so_tien` · Cách ly giao dịch thành công thiếu số tiền hoặc có số tiền âm. |
| Ngưỡng | 0 dòng vi phạm mỗi lần trích |
| Đo bằng | `dq_rules.sql` DQ-R15 · sau khi trích, trước bước tiêu thụ |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu doanh thu, Trưởng Data Engineering và Giám đốc Kinh doanh |
| Phục vụ quyết định | Cách ly giao dịch thành công thiếu số tiền hoặc có số tiền âm. |
| Giải thích kết quả 0 | Các khoản thành công tuần 48 đều có số tiền từ 0 trở lên. Trên bản SQLite trong bộ nhớ, đặt số tiền của một khoản thành công thành số âm hoặc NULL đều cho đúng 1 vi phạm. |

**Nguồn:** Codex, dựa trên profile.py, pipeline và owners.md · **Hành động khi trượt:** cách ly
