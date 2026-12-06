-- 2026-12-06
-- HU二维码窗口(541422) 页签(545387) 的「物流单元」字段(M_HU_ID)放大查看报 "No windowId found"
-- 原因: M_HU_QRCode.M_HU_ID(AD_Column_ID=579140) 只配了 AD_Reference_ID=30(Search),
--       未配 AD_Reference_Value_ID, 查找器拿不到放大目标窗口, 只能回退到
--       RecordWindowFinder 猜测, 其结果为空 -> WebUI 抛 EntityNotFoundException("No windowId found")
-- 修复: 指向标准 HU 搜索参考 540499 (AD_Ref_Table: AD_Table_ID=540516 M_HU, AD_Window_ID=540189 物流单元)
-- 说明: 与 M_HU_Attribute.M_HU_ID / M_HU_Assignment.M_HU_ID 等 11 处同类列保持一致

UPDATE AD_Column
SET AD_Reference_Value_ID = 540499,
    Updated               = TO_TIMESTAMP('2026-12-06 21:15:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy             = 100
WHERE AD_Column_ID = 579140
;
