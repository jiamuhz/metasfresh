-- 菜单/窗口「工序标签」改名为「工序附件模板」
--
-- 原命名与实际用途不符：
-- 1. 该对象既不是打印标签(M_Label)，也不是工序本身，而是工序(AD_WF_Node)的附件模板；
-- 2. 英文误译为 "Manufacturing Workflow Standard Activity"，把 Template 说成了 Activity；
-- 3. 元素 PrintName 为「工作流步骤模板(ID)」，与 Name「工序标签」自相矛盾。
--
-- 实际用途（PPOrderBL.copyAttachmentsFromTemplate）：
-- 工艺路线工序引用该模板后，生成制造订单时把模板上的附件共享给 PP_Order 与 PP_Order_Node。
--
-- 涉及：AD_Menu 541409、AD_Window 540829、AD_Element 577413 / 577407、AD_Table AD_WF_Node_Template

-- 菜单
UPDATE AD_Menu
SET Name        = '工序附件模板',
    Description = '工序（工作流步骤）的附件模板；工艺路线工序引用后，生成制造订单时自动把模板上的附件共享到制造订单和工序',
    Updated     = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE AD_Menu_ID = 541409;

UPDATE AD_Menu_Trl SET Name = '工序附件模板',
                       Description = '工序（工作流步骤）的附件模板；工艺路线工序引用后，生成制造订单时自动把模板上的附件共享到制造订单和工序',
                       IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Menu_ID = 541409 AND AD_Language = 'zh_CN';

UPDATE AD_Menu_Trl SET Name = 'Activity Attachment Template',
                       Description = 'Attachment template for routing activities; when the manufacturing order is created, the template''s attachments are shared to the order and its activity',
                       IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Menu_ID = 541409 AND AD_Language = 'en_US';

UPDATE AD_Menu_Trl SET Name = 'Vorlage für Arbeitsgang-Anhänge',
                       Description = 'Anhangsvorlage für Arbeitsgänge; beim Erzeugen des Fertigungsauftrags werden die Anhänge der Vorlage an Auftrag und Arbeitsgang geteilt',
                       IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Menu_ID = 541409 AND AD_Language = 'de_DE';

-- 窗口
UPDATE AD_Window
SET Name        = '工序附件模板',
    Description = '工序（工作流步骤）的附件模板；工艺路线工序引用后，生成制造订单时自动把模板上的附件共享到制造订单和工序',
    Updated     = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE AD_Window_ID = 540829;

UPDATE AD_Window_Trl SET Name = '工序附件模板',
                         Description = '工序（工作流步骤）的附件模板；工艺路线工序引用后，生成制造订单时自动把模板上的附件共享到制造订单和工序',
                         IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Window_ID = 540829 AND AD_Language = 'zh_CN';

UPDATE AD_Window_Trl SET Name = 'Activity Attachment Template',
                         Description = 'Attachment template for routing activities; when the manufacturing order is created, the template''s attachments are shared to the order and its activity',
                         IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Window_ID = 540829 AND AD_Language = 'en_US';

UPDATE AD_Window_Trl SET Name = 'Vorlage für Arbeitsgang-Anhänge',
                         Description = 'Anhangsvorlage für Arbeitsgänge; beim Erzeugen des Fertigungsauftrags werden die Anhänge der Vorlage an Auftrag und Arbeitsgang geteilt',
                         IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Window_ID = 540829 AND AD_Language = 'de_DE';

-- 菜单/窗口共用的元素名
UPDATE AD_Element
SET Name        = '工序附件模板',
    PrintName   = '工序附件模板',
    Description = '工序（工作流步骤）的附件模板；工艺路线工序引用后，生成制造订单时自动把模板上的附件共享到制造订单和工序',
    Updated     = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE AD_Element_ID = 577413;

UPDATE AD_Element_Trl SET Name = '工序附件模板', PrintName = '工序附件模板',
                          Description = '工序（工作流步骤）的附件模板；工艺路线工序引用后，生成制造订单时自动把模板上的附件共享到制造订单和工序',
                          IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Element_ID = 577413 AND AD_Language = 'zh_CN';

UPDATE AD_Element_Trl SET Name = 'Activity Attachment Template', PrintName = 'Activity Attachment Template',
                          Description = 'Attachment template for routing activities; when the manufacturing order is created, the template''s attachments are shared to the order and its activity',
                          IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Element_ID = 577413 AND AD_Language = 'en_US';

UPDATE AD_Element_Trl SET Name = 'Vorlage für Arbeitsgang-Anhänge', PrintName = 'Vorlage für Arbeitsgang-Anhänge',
                          Description = 'Anhangsvorlage für Arbeitsgänge; beim Erzeugen des Fertigungsauftrags werden die Anhänge der Vorlage an Auftrag und Arbeitsgang geteilt',
                          IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Element_ID = 577413 AND AD_Language = 'de_DE';

-- 工序页签上引用该模板的字段元素（AD_WF_Node / PP_Order_Node 的 AD_WF_Node_Template_ID）
UPDATE AD_Element
SET Name        = '工序附件模板',
    PrintName   = '工序附件模板(ID)',
    Description = '工序（工作流步骤）的附件模板；生成制造订单时把模板上的附件共享到制造订单和工序',
    Updated     = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE AD_Element_ID = 577407;

UPDATE AD_Element_Trl SET Name = '工序附件模板', PrintName = '工序附件模板(ID)',
                          Description = '工序（工作流步骤）的附件模板；生成制造订单时把模板上的附件共享到制造订单和工序',
                          IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Element_ID = 577407 AND AD_Language = 'zh_CN';

UPDATE AD_Element_Trl SET Name = 'Activity Attachment Template', PrintName = 'Activity Attachment Template (ID)',
                          Description = 'Attachment template for routing activities; its attachments are shared to the order and the activity when the order is created',
                          IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Element_ID = 577407 AND AD_Language = 'en_US';

UPDATE AD_Element_Trl SET Name = 'Vorlage für Arbeitsgang-Anhänge', PrintName = 'Vorlage Arbeitsgang-Anhänge (ID)',
                          Description = 'Anhangsvorlage für Arbeitsgänge; beim Erzeugen des Fertigungsauftrags werden ihre Anhänge an Auftrag und Arbeitsgang geteilt',
                          IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Element_ID = 577407 AND AD_Language = 'de_DE';

-- 表显示名
UPDATE AD_Table
SET Name        = '工序附件模板',
    Description = '工序（工作流步骤）的附件模板；被工艺路线工序引用后，生成制造订单时把模板上的附件共享到制造订单和工序',
    Updated     = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy   = 100
WHERE TableName = 'AD_WF_Node_Template';

UPDATE AD_Table_Trl SET Name = '工序附件模板',
                        Description = '工序（工作流步骤）的附件模板；被工艺路线工序引用后，生成制造订单时把模板上的附件共享到制造订单和工序',
                        IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Table_ID = (SELECT AD_Table_ID FROM AD_Table WHERE TableName = 'AD_WF_Node_Template') AND AD_Language = 'zh_CN';

UPDATE AD_Table_Trl SET Name = 'Activity Attachment Template',
                        Description = 'Attachment template for routing activities; referenced by routing activities, its attachments are shared to the order and the activity when the order is created',
                        IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Table_ID = (SELECT AD_Table_ID FROM AD_Table WHERE TableName = 'AD_WF_Node_Template') AND AD_Language = 'en_US';

UPDATE AD_Table_Trl SET Name = 'Vorlage für Arbeitsgang-Anhänge',
                        Description = 'Anhangsvorlage für Arbeitsgänge; von Arbeitsgängen referenziert, ihre Anhänge werden beim Erzeugen des Fertigungsauftrags an Auftrag und Arbeitsgang geteilt',
                        IsTranslated = 'Y', Updated = TO_TIMESTAMP('2026-11-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), UpdatedBy = 100
WHERE AD_Table_ID = (SELECT AD_Table_ID FROM AD_Table WHERE TableName = 'AD_WF_Node_Template') AND AD_Language = 'de_DE';
