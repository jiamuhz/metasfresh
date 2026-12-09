-- 术语统一：「装卸单位」→「物流单元」
-- 1) 页签：
--    AD_Tab 540625 / 540630 / 540631 装卸单位分配 → 物流单元分配
--    AD_Tab 540605                 装卸单位流程 → 物流单元流程
-- 2) 元素：AD_Element / AD_Element_Trl(zh_CN) 名称、描述、帮助统一替换
--    （含快照类元素：M_HU_Snapshot、M_HU_Item_Snapshot、M_HU_Attribute_Snapshot 等）
-- 英文/德文译文保持不变

UPDATE AD_Tab
SET Name      = REPLACE(Name, '装卸单位', '物流单元'),
    Updated   = TO_TIMESTAMP('2026-12-09 11:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Tab_ID IN (540625, 540630, 540631, 540605)
;

UPDATE AD_Tab_Trl
SET Name         = REPLACE(Name, '装卸单位', '物流单元'),
    IsTranslated = 'Y',
    Updated      = TO_TIMESTAMP('2026-12-09 11:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy    = 100
WHERE AD_Tab_ID IN (540625, 540630, 540631, 540605)
  AND AD_Language = 'zh_CN'
;

UPDATE AD_Element
SET Name        = REPLACE(Name, '装卸单位', '物流单元'),
    Description = REPLACE(Description, '装卸单位', '物流单元'),
    Help        = REPLACE(Help, '装卸单位', '物流单元'),
    Updated     = TO_TIMESTAMP('2026-12-09 11:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE Name ILIKE '%装卸单位%'
   OR Description ILIKE '%装卸单位%'
   OR Help ILIKE '%装卸单位%'
;

UPDATE AD_Element_Trl
SET Name         = REPLACE(Name, '装卸单位', '物流单元'),
    Description  = REPLACE(Description, '装卸单位', '物流单元'),
    Help         = REPLACE(Help, '装卸单位', '物流单元'),
    IsTranslated = 'Y',
    Updated      = TO_TIMESTAMP('2026-12-09 11:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy    = 100
WHERE AD_Language = 'zh_CN'
  AND (Name ILIKE '%装卸单位%'
    OR Description ILIKE '%装卸单位%'
    OR Help ILIKE '%装卸单位%')
;
