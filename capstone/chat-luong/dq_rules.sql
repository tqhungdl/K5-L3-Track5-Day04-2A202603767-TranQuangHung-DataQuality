-- Quy tắc chỉ đọc · CaseCo

-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di
WHERE gia_cuoc_vnd < 0;

-- DQ-R02 | Chính xác | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di
WHERE gia_cuoc_vnd > 0 AND gia_cuoc_vnd < 5000;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai IS NULL OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Đầy đủ | chuyen_di.trang_thai
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND NULLIF(TRIM(ket_thuc_luc), '') IS NULL;

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND NULLIF(TRIM(tai_xe_id), '') IS NULL;

-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
SELECT COUNT(*) FROM chuyen_di
WHERE NULLIF(TRIM(tai_xe_id), '') IS NOT NULL AND tai_xe_id NOT GLOB 'TX[0-9][0-9][0-9][0-9]';

-- DQ-R07 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*) FROM chuyen_di
WHERE kenh IS NULL OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R08 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*) FROM thanh_toan
WHERE don_vi IS NULL OR don_vi <> 'VND';

-- DQ-R09 | Nhất quán | thanh_toan.so_tien
WITH chuyen_duy_nhat AS (
    SELECT chuyen_id FROM chuyen_di GROUP BY chuyen_id HAVING COUNT(*) = 1
), mot_khoan_thanh_cong AS (
    SELECT chuyen_id FROM thanh_toan WHERE trang_thai = 'thanh_cong'
    GROUP BY chuyen_id HAVING COUNT(*) = 1
)
SELECT COUNT(*)
FROM thanh_toan AS t
JOIN mot_khoan_thanh_cong AS m ON m.chuyen_id = t.chuyen_id
JOIN chuyen_duy_nhat AS d ON d.chuyen_id = t.chuyen_id
JOIN chuyen_di AS c ON c.chuyen_id = d.chuyen_id
WHERE t.trang_thai = 'thanh_cong' AND t.don_vi = 'VND'
  AND c.trang_thai = 'hoan_thanh' AND c.gia_cuoc_vnd >= 5000
  AND NULLIF(TRIM(c.ma_khuyen_mai), '') IS NULL
  AND ABS(t.so_tien - c.gia_cuoc_vnd) > 1000;

-- DQ-R10 | Kịp thời | chuyen_di.ghi_nhan_luc
SELECT COUNT(*) FROM chuyen_di
WHERE CAST(strftime('%s', ghi_nhan_luc) AS INTEGER)
    - CAST(strftime('%s', COALESCE(ket_thuc_luc, dat_luc)) AS INTEGER) > 7200;

-- DQ-R11 | Duy nhất | chuyen_di.chuyen_id
SELECT COALESCE(SUM(so_dong - 1), 0)
FROM (
    SELECT COUNT(*) AS so_dong FROM chuyen_di
    WHERE NULLIF(TRIM(chuyen_id), '') IS NOT NULL
    GROUP BY chuyen_id HAVING COUNT(*) > 1
);

-- DQ-R12 | Kịp thời | chuyen_di.ket_thuc_luc
SELECT COUNT(*) FROM chuyen_di
WHERE datetime(ket_thuc_luc) > datetime(:ngay_trich);

-- DQ-R13 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd IS NULL;

-- DQ-R14 | Nhất quán | chuyen_di.ket_thuc_luc
SELECT COUNT(*) FROM chuyen_di
WHERE datetime(ket_thuc_luc) < datetime(dat_luc);

-- DQ-R15 | Hợp lệ | thanh_toan.so_tien
SELECT COUNT(*) FROM thanh_toan
WHERE trang_thai = 'thanh_cong' AND (so_tien IS NULL OR so_tien < 0);
