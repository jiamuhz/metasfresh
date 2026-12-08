-- 窗口 319「包裹」的页签「装卸单位」改名为「物流单元」
-- 页签 AD_Tab 540563（表 M_Package_HU），英文/德文 Handling Units 保持不变

UPDATE AD_Tab
SET Name      = '物流单元',
    Updated   = TO_TIMESTAMP('2026-12-08 11:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Tab_ID = 540563
;

UPDATE AD_Tab_Trl
SET Name         = '物流单元',
    IsTranslated = 'Y',
    Updated      = TO_TIMESTAMP('2026-12-08 11:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy    = 100
WHERE AD_Tab_ID = 540563
  AND AD_Language = 'zh_CN'
;
