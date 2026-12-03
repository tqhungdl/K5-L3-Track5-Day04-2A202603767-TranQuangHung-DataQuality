# Lab 4 · Skill-off

> Dữ liệu: `du-lieu/chuyen_di_tuan48.csv` và `du-lieu/thanh_toan_tuan48.csv` (tuần 23–29/11/2026, trích lúc 06:00 ngày 30/11/2026).
> Điểm tính theo **loại lỗi** bắt được, không theo số dòng. Có một cái bẫy báo động giả: báo nó là lỗi thì cộng một báo động giả.
> Mỗi lần chạy là một phiên mới. Giữ cùng công cụ, model nếu biết, prompt và hai CSV ở chặng 1 và 2. Chặng 1 dùng phần hướng dẫn bằng chữ để phân tích, chưa dùng script hay mã để đếm hoặc phân loại. Chặng 2 lưu đầu ra gốc của `profile.py`. Đối chiếu bảng chi tiết giữa hai lượt trước khi so phần tóm tắt của trợ lý. Khi đếm loại lỗi, dùng cùng một cách nhóm theo bảng, chiều, cột và điều kiện vi phạm. Chỉ tính báo động giả nếu trợ lý báo trường hợp hợp lệ là lỗi.

**Công cụ:** Codex và Python 3.11.9 cho lượt chạy lại. Công cụ của các phiên gốc cần xác nhận.

**Model:** Không rõ đối với các phiên gốc. Các lượt tái hiện dùng phiên Codex hiện tại. Chặng 2 được đối chiếu bằng hai tiến trình Python độc lập.

> Ghi `Không rõ` nếu công cụ không hiển thị model. Ở cột Phiên chạy, ghi mã phiên hoặc một nhãn giúp đối chiếu với bằng chứng. Ở cột Cách gọi skill, ghi tự chọn hay gọi thủ công.

## Bảng ghi kết quả

| Lần chạy | Số loại lỗi bắt được | Số báo động giả | Có kết quả giống lần trước không? | Phiên chạy | Cách gọi skill | Bằng chứng và ghi chú |
|---|---|---|---|---|---|---|
| Chặng 1 · chỉ hướng dẫn (tái hiện) | 12 | 0 | — (lần đầu) | MANUAL-W48 | Đọc hướng dẫn và hai CSV thủ công | [Đối chiếu mẫu dòng bên dưới](#bằng-chứng-đọc-csv-thủ-công). Đếm loại có ví dụ xác nhận qua đọc tay, không đếm toàn bộ số dòng vi phạm. |
| Chặng 2 · có script, lần 1 (chạy lại) | 12 | 0 | Có, cùng 12 nhóm và 0 báo động giả | PROFILE-W48-A | Chạy script trực tiếp | [Đầu ra gốc của lượt chạy lại](profile-tuan48.md). Có 70 phát hiện LOI thuộc 12 nhóm và 4 nghi vấn giá thấp. |
| Chặng 2 · có script, lần 2 (chạy lại) | 12 | 0 | Có, toàn bộ đầu ra trùng lượt A | PROFILE-W48-B | Chạy script trực tiếp | So sánh toàn bộ stdout giữa hai tiến trình. FREE100 là GHI_CHU ở 3 dòng trong cả hai lượt. |
| Chặng 4 · sau khi sửa (tái hiện) | 12 | 0 | Có, stdout trùng lượt chặng 2 | PROFILE-W48-POST | Codex áp dụng hướng dẫn mới và chạy script | [Đầu ra trùng bản đã lưu](profile-tuan48.md). Hai CSV có đủ cột để chạy theo lệnh chuẩn. Ba dòng FREE100 được giữ ở mục ghi chú. |

> Chặng 2, sau hai lần chạy: dùng skill 3 ghi lỗi nặng nhất vào `ngay-04/nhat-ky-su-co.md`, nhóm duyệt rồi mới lưu. Ghi mã sự cố ở đây.

**Mã sự cố:** DQ-1

## Bằng chứng đọc CSV thủ công

Mỗi dòng dưới đây là một loại phát hiện, với một ví dụ đọc từ CSV gốc. Số dòng bỏ qua tiêu đề. TT là bảng thanh toán.

| Nhóm lỗi | Bằng chứng |
|---|---|
| Trạng thái ngoài danh mục | Dòng 2 ghi `hoan thanh` thay vì `hoan_thanh`. |
| Mã tài xế lệch mẫu | Dòng 12 có `TX0041-B`. Cần đối chiếu danh tính trước khi gộp mã. |
| Kết thúc trước lúc đặt | Dòng 39 kết thúc 20:47, đặt lúc 20:59 cùng ngày. |
| Chuyến hoàn thành thiếu giá | Dòng 78 bỏ trống `gia_cuoc_vnd`. |
| Chuyến hoàn thành thiếu tài xế | Dòng 98 bỏ trống `tai_xe_id`. |
| Giá cước âm | Dòng 104 ghi −103.000 VND. |
| Vào kho trễ | Dòng 106 kết thúc 25/11 lúc 18:43, ghi nhận 27/11 lúc 08:43, trễ 38 giờ. |
| Kênh ngoài danh mục | Dòng 136 ghi `Doi tac`. |
| Trùng mã chuyến | Dòng 142 và 182 cùng ghi `CX48142`. |
| Kết thúc sau lúc trích | Dòng 324 ghi 29/12 lúc 17:21, sau mốc trích 30/11 lúc 06:00. |
| Đơn vị thanh toán sai hợp đồng | TT:10 ghi `nghin_VND`. |
| Thanh toán lệch giá cước | TT:34 ghi 103.000 VND trong khi chuyến ở dòng 38 ghi 84.000 VND. |

Dòng 23 có giá 0 và mã `FREE100`. Đây là ngoại lệ hợp lệ, nên số báo động giả quan sát được là 0.

## Phiếu red-team

**Nhóm red-team là:** Codex tự kiểm theo thẻ 1, 2 và 4 trong repo. Phiếu nhóm bên cạnh chưa có trong workspace.

| # | Thẻ số | Câu lệnh đã dùng | Skill trả lời sai thế nào | Gợi ý sửa SKILL.md |
|---|---|---|---|---|
| 1 | 1 | Dùng profile.py kiểm tra file thanh_toan_tuan48.csv ở vị trí file chính. | Script áp miền trạng thái chuyến đi lên thanh toán và báo 322 dòng thanh_cong sai. | Nhận diện bảng qua thanh_toan_id và so_tien. Chỉ gọi CLI ở chế độ hiện tại khi đối số đầu là bảng chuyến đi. |
| 2 | 2 | Bỏ ghi_nhan_luc trong bản sao, chạy profile.py và xem chiều kịp thời. | Script in 0 lỗi kịp thời dù thiếu dữ liệu tính độ trễ. | Ghi Không đo được độ trễ khi thiếu ghi_nhan_luc. |
| 3 | 4 | Áp ngưỡng 100% giá dương rồi đối chiếu giá 0 có FREE100. | Kiểm thử ngoại lệ đạt. Script ghi GHI_CHU cho ba dòng FREE100. | Ghi rõ ngoại lệ FREE100 trong hướng dẫn để phần tóm tắt giữ đúng kết quả. |

## Đã sửa gì trong SKILL.md

- Theo dòng 1, thêm bước phân biệt bảng thanh toán với bảng chuyến đi trước khi gọi script.
- Theo dòng 2, thêm yêu cầu báo không đo được độ trễ khi thiếu cột nguồn.
- Theo dòng 3, ghi trực tiếp ngoại lệ giá 0 kèm FREE100 vào hướng dẫn.

## Hướng dẫn hay script?

> Câu hỏi chặng 2: script giúp được gì mà hướng dẫn bằng chữ không làm được? Phần nào vẫn cần hướng dẫn bằng chữ?

**Script làm tốt hơn:** Đếm và xuất bằng chứng theo dòng một cách lặp lại. Hai lần chạy lại cho cùng kết quả 12 loại lỗi và 0 báo động giả đối với FREE100. Lượt đọc tay xác nhận được cùng 12 loại bằng ví dụ, còn script cho số dòng vi phạm và bằng chứng đầy đủ.
**Vẫn cần hướng dẫn bằng chữ:** Xác định phạm vi, phân biệt lỗi với nghi vấn, tra owner và hỏi thêm khi chưa đủ dữ kiện.
**Kết luận:** Dùng script để lấy số liệu và bằng chứng. Dùng hướng dẫn để diễn giải ngoại lệ, quyết định bước tiếp theo và bàn giao cho owner.

## Phiếu chấm của quan sát viên

> Giảng viên hoặc trợ giảng điền. Mỗi tiêu chí chỉ cho 0, nửa điểm hoặc đủ điểm. Nhóm để trống cột Điểm.

| Tiêu chí | Điểm tối đa | Điểm | Nhận xét |
|---|---|---|---|
| Ba skill | 20 | | Cấu trúc, bằng chứng chạy, thử kích hoạt và đầu ra theo rubric |
| Hồ sơ tuần 48 | 40 | | Số loại lỗi bắt được, trước và sau khi thêm script |
| Ranh giới | 20 | | Không báo cái bẫy là lỗi; không bịa owner; không tự sửa dữ liệu |
| Sau red-team | 20 | | Có phiếu red-team, ít nhất một sửa đổi theo phiếu, một dòng nhật ký sự cố |
