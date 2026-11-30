-- 「工序附件模板」窗口：页签改名，隐藏无业务意义的主键字段
--
-- 上一脚本(5716370)改了菜单/窗口/元素/表名，但：
-- 1. 页签 542164 仍叫「工序标签」，三语中英文还带 "(ID)" 后缀，与窗口名不一致；
-- 2. 字段 593485 保留了 AD_Field.Name 显式值「工作流步骤模板(ID)」，会覆盖元素 PrintName，
--    且该字段是本表主键 AD_WF_Node_Template_ID，对业务用户无意义（窗口业务内容仅名称+描述）。
--
-- 处理：页签改名并修正翻译；主键字段隐藏，并清空其 AD_Field.Name 以便将来恢复显示时跟随元素。

-- 页签
UPDATE AD_Tab
SET Name        = '工序附件模板',
    Description = '工序（工作流步骤）的附件模板',
    Updated     = TO_TIMESTAMP('2026-11-30 11:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE AD_Tab_ID = 542164;

UPDATE AD_Tab_Trl SET Name = '工序附件模板',
                      Description = '工序（工作流步骤）的附件模板',
                      IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Tab_ID = 542164 AND AD_Language = 'zh_CN';

UPDATE AD_Tab_Trl SET Name = 'Activity Attachment Templates',
                      Description = 'Attachment templates for routing activities',
                      IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Tab_ID = 542164 AND AD_Language = 'en_US';

UPDATE AD_Tab_Trl SET Name = 'Vorlage für Arbeitsgang-Anhänge',
                      Description = 'Anhangsvorlagen für Arbeitsgänge',
                      IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Tab_ID = 542164 AND AD_Language = 'de_DE';

-- 主键字段：隐藏，名称对齐元素 577407（AD_Field.Name 为 NOT NULL，不能置空）
UPDATE AD_Field
SET IsDisplayed = 'N',
    Name        = '工序附件模板(ID)',
    Updated     = TO_TIMESTAMP('2026-11-30 11:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE AD_Field_ID = 593485;

UPDATE AD_Field_Trl SET Name = '工序附件模板(ID)',
                        IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Field_ID = 593485 AND AD_Language = 'zh_CN';

UPDATE AD_Field_Trl SET Name = 'Activity Attachment Template (ID)',
                        IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Field_ID = 593485 AND AD_Language = 'en_US';

UPDATE AD_Field_Trl SET Name = 'Vorlage Arbeitsgang-Anhänge (ID)',
                        IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Field_ID = 593485 AND AD_Language = 'de_DE';
