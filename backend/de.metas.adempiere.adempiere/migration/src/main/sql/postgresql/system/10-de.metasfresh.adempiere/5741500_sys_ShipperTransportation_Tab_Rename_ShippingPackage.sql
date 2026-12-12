-- 2026-12-12
-- 窗口 540020「运输订单」/ 页签 540097（表 M_ShippingPackage）
-- 页签名称：运输包装 → 运输包裹

UPDATE AD_Tab
SET Name      = '运输包裹',
    Updated   = TO_TIMESTAMP('2026-12-12 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Tab_ID = 540097
;

UPDATE AD_Tab_Trl
SET Name         = '运输包裹',
    IsTranslated = 'Y',
    Updated      = TO_TIMESTAMP('2026-12-12 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy    = 100
WHERE AD_Tab_ID = 540097
  AND AD_Language = 'zh_CN'
;
