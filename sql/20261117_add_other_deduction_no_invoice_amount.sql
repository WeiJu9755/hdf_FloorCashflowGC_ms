-- 上包樓層金流：其他扣款拆成「開進發票」與「不開進發票」
-- 既有 first/second_other_deduction_amount 沿用為「其他扣款(開進發票)」，同時扣實開發票與實際收款，舊資料不需轉換。
-- 新增「其他扣款(不開進發票)」：只扣實際收款金額，不扣實開發票金額；依案件原稅別輸入，未稅案件 × 1.05。
-- 請先備份 buildings_sub_detail，再於資料庫執行一次，之後部署新版程式。
ALTER TABLE buildings_sub_detail
	MODIFY COLUMN first_other_deduction_amount DECIMAL(12,2) NULL DEFAULT NULL COMMENT '第一次其他扣款(開進發票)',
	MODIFY COLUMN second_other_deduction_amount DECIMAL(12,2) NULL DEFAULT NULL COMMENT '第二次其他扣款(開進發票)',
	ADD COLUMN first_other_deduction_no_invoice_amount DECIMAL(12,2) NULL DEFAULT NULL COMMENT '第一次其他扣款(不開進發票)' AFTER first_other_deduction_amount,
	ADD COLUMN second_other_deduction_no_invoice_amount DECIMAL(12,2) NULL DEFAULT NULL COMMENT '第二次其他扣款(不開進發票)' AFTER second_other_deduction_amount;
