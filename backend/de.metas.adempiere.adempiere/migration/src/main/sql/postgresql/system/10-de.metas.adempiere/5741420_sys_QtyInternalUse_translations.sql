-- 修正 QtyInternalUse（M_InventoryLine.QtyInternalUse）的元素名称/译文
-- 原译：en_US "Quantity count" / zh_CN "计数数量"，与 QtyCount（盘点数量）混淆
-- 语义：内部使用出库数量（正数表示从库存取出，负数表示退回）

-- 1. AD_Element 基础值
UPDATE AD_Element
SET Name        = 'Internal Use Qty',
    Description = 'Internal Use Quantity removed from Inventory',
    Updated     = TO_TIMESTAMP('2026-12-08 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE AD_Element_ID = 2654
;

-- 2. 英文译文
UPDATE AD_Element_Trl
SET Name        = 'Internal Use Qty',
    Description = 'Internal Use Quantity removed from Inventory',
    IsTranslated = 'Y',
    Updated     = TO_TIMESTAMP('2026-12-08 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE AD_Element_ID = 2654
  AND AD_Language = 'en_US'
;

-- 3. 中文译文
UPDATE AD_Element_Trl
SET Name        = '内部使用数量',
    PrintName   = '内部使用',
    Description = '从库存中移除的内部使用数量',
    IsTranslated = 'Y',
    Updated     = TO_TIMESTAMP('2026-12-08 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE AD_Element_ID = 2654
  AND AD_Language = 'zh_CN'
;

-- 4. 德语译文（原值语义正确，仅补 IsTranslated 并统一更新时间）
UPDATE AD_Element_Trl
SET IsTranslated = 'Y',
    Updated      = TO_TIMESTAMP('2026-12-08 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy    = 100
WHERE AD_Element_ID = 2654
  AND AD_Language = 'de_DE'
;

-- 5. 列名与列译文
UPDATE AD_Column
SET Name      = '内部使用数量',
    Updated   = TO_TIMESTAMP('2026-12-08 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Column_ID IN (13023, 568305)
;

UPDATE AD_Column_Trl
SET Name      = '内部使用数量',
    Updated   = TO_TIMESTAMP('2026-12-08 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Column_ID IN (13023, 568305)
  AND AD_Language = 'zh_CN'
;

UPDATE AD_Column_Trl
SET Name      = 'Internal Use Qty',
    Updated   = TO_TIMESTAMP('2026-12-08 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Column_ID IN (13023, 568305)
  AND AD_Language = 'en_US'
;
