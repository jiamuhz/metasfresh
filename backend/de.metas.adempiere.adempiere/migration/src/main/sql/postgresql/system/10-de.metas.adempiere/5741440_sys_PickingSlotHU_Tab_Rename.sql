-- 窗口 540206「拣货托盘」子页签「装卸单位」改名为「物流单元」
-- 页签 AD_Tab 540562（表 M_PickingSlot_HU），英文/德文 Handling Units 保持不变

UPDATE AD_Tab
SET Name      = '物流单元',
    Updated   = TO_TIMESTAMP('2026-12-09 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Tab_ID = 540562
;

UPDATE AD_Tab_Trl
SET Name         = '物流单元',
    IsTranslated = 'Y',
    Updated      = TO_TIMESTAMP('2026-12-09 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy    = 100
WHERE AD_Tab_ID = 540562
  AND AD_Language = 'zh_CN'
;
