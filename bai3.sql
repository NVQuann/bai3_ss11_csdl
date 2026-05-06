-- DỮ LIỆU ĐẦU VÀO 
-- LOẠI BỆNH NHÂN CẦN ĐƯỢC GIẢM 
-- TỔNG CHI PHÍ
-- DỮ LIỆU ĐẦU RA
-- SỐ TIỀN KHI THU ĐƯỢC 
-- THÔNG BÁO
-- THAM SỐ: IN, OUT

-- GIẢI PHÁP 
-- NẾU DỮ LIỆU CHI PHI MÀ NHỎ HƠN KHÔNG
-- THÌ SẼ ĐẶT SỐ TIỀN KHI THU ĐƯỢC = 0
-- VÀ THÔNG BÁO LỖI LÀ CHI PHÍ KHÔNG HƠP LỆ

-- NẾU CHI PHI ĐÓNG HỢP LỆ THÌ 
-- XÉT THEO LOẠI 
-- BẢO HIỂM YTE THÌ CHỈ CẦN TRẢ 20%
-- VIP THÌ TRẢ 90% CHI PHÍ
-- THUONG THÌ PHẢI TRẢ 100%



DELIMITER //

CREATE PROCEDURE sp_TinhTienBenhNhan(IN `p_LoaiBenhNhan` VARCHAR(10),
									 IN `p_TongChiPhi` DECIMAL(12, 2),
                                     OUT `p_soTienPhaiThu` DECIMAL(12, 2),
                                     OUT `p_ThongBao` VARCHAR(255))
                                     
BEGIN
	IF `p_TongChiPhi` < 0 THEN
		SET `p_soTienPhaiThu` = 0;
		SET `p_ThongBao` = 'Lỗi: Chi phí không hợp lệ';
	ELSE
		IF `p_LoaiBenhNhan` = 'BHYT' THEN
			SET `p_soTienPhaiThu` = `p_TongChiPhi` * 0.2;
		ELSEIF `p_LoaiBenhNhan` = 'VIP' THEN 
			SET `p_soTienPhaiThu` = `p_TongChiPhi` * 0.9;
		ELSEIF `p_LoaiBenhNhan` = 'THUONG' THEN
			SET `p_soTienPhaiThu` = `p_TongChiPhi`;
		ELSE 
			SET `p_soTienPhaiThu` = 0;
			SET `p_ThongBao` = 'Lỗi: LOẠI BỆNH NHÂN KHÔNG HỌP LỆ';
		END IF;
			IF `p_ThongBao` IS NULL THEN
				SET `p_ThongBao` = 'ĐÃ TINH TOÁN XONG';
			END IF;
	END IF;
END //
DELIMITER ;

--  CÁI CỦA BẢO HIỂM Y TẾ 
CALL sp_TinhTienBenhNhan('BHYT', 1000000, @Tien, @Msg);
SELECT @Tien AS `Tiền Phải thu`, @Msg AS `Thông báo`;

--  CÁI CỦA BẢO HIỂM Y TẾ 
CALL sp_TinhTienBenhNhan('BHYT', 1000000, @Tien, @Msg);
SELECT @Tien AS `Tiền Phải thu`, @Msg AS `Thông báo`;

--  CÁI CỦA THƯỜNG
CALL sp_TinhTienBenhNhan('THUONG', 1000000, @Tien, @Msg);
SELECT @Tien AS `Tiền Phải thu`, @Msg AS `Thông báo`;

-- LỖI
 --  CÁI CỦA THƯỜNG
CALL sp_TinhTienBenhNhan('BHYT', -1000000, @Tien, @Msg);
SELECT @Tien AS `Tiền Phải thu`, @Msg AS `Thông báo`;