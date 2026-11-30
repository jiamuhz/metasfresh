-- 「工序附件模板」窗口字段仍显示的原因与修正
--
-- 1) 新 UI(webui) 的字段显隐由 AD_UI_Element.IsDisplayed 控制，AD_Field.IsDisplayed 只对老 UI 生效。
--    窗口 540829 页签 542164 的字段 593485 对应 UI 元素 564585，其 IsDisplayed 仍为 Y，
--    所以即使 5716380 已把 AD_Field.IsDisplayed 置 N，界面上该字段照样显示。
-- 2) 同一字段(元素 577407)在「生产工作流 → 工序」「生产订单 → 生产工序」「生产工序」
--    的 AD_Field 显式名称与 UI 元素名仍是「工作流步骤模板」，与元素 577407 已改的新名不一致。
--
-- 处理：隐藏本窗口的 UI 元素；统一各窗口的字段名与 UI 元素名。

-- 本窗口(540829)的主键字段：UI 层隐藏
UPDATE AD_UI_Element
SET IsDisplayed = 'N',
    Name        = 'Activity Attachment Template',
    Updated     = TO_TIMESTAMP('2026-11-30 12:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE AD_UI_Element_ID = 564585;

-- 生产工作流 → 工序：该字段要保留可选，只改名
UPDATE AD_UI_Element
SET Name      = 'Activity Attachment Template',
    Updated   = TO_TIMESTAMP('2026-11-30 12:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_UI_Element_ID = 564568;

-- 三个引用窗口的字段显式名称（AD_Field.Name 会覆盖元素 PrintName）
-- 593482 = 生产工作流/工序, 593771 = 生产订单/生产工序, 635130 = 生产工序
UPDATE AD_Field
SET Name      = '工序附件模板(ID)',
    Updated   = TO_TIMESTAMP('2026-11-30 12:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Field_ID IN (593482, 593771, 635130);

UPDATE AD_Field_Trl SET Name = '工序附件模板(ID)',
                        IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Field_ID IN (593482, 593771, 635130) AND AD_Language = 'zh_CN';

UPDATE AD_Field_Trl SET Name = 'Activity Attachment Template (ID)',
                        IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Field_ID IN (593482, 593771, 635130) AND AD_Language = 'en_US';

UPDATE AD_Field_Trl SET Name = 'Vorlage Arbeitsgang-Anhänge (ID)',
                        IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Field_ID IN (593482, 593771, 635130) AND AD_Language = 'de_DE';
