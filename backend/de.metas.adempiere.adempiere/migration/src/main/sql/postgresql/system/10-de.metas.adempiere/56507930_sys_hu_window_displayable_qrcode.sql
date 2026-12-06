-- 2026-12-06
-- HU 窗口(540189) 主页签(540508, M_HU) 增加「可显示的二维码」字段
-- 1) 复用已有 AD_Element 580598 (DisplayableQRCode / 可显示的二维码, 取自 M_HU_QRCode 表)
-- 2) 在 M_HU 上新增只读虚拟列, 取值来自 M_HU_QRCode.DisplayableQRCode, 不新增物理列
-- 3) 一个 HU 可能有多个码(聚合 HU 一托多箱), 用分号拼接, 避免子查询返回多行
-- 4) 字段挂在 default 分组(540915), 位于 HU状态(50) 之后

--- 1. AD_Column (M_HU 只读虚拟列) --------------------------------------------
INSERT INTO AD_Column (AD_Column_ID, AD_Client_ID, AD_Org_ID, IsActive, Created, CreatedBy, Updated, UpdatedBy,
                       Name, EntityType, Version, ColumnName, AD_Table_ID, AD_Element_ID, AD_Reference_ID,
                       FieldLength, IsMandatory, IsUpdateable, IsIdentifier, IsSelectionColumn, IsAllowLogging,
                       IsCalculated, ColumnSQL)
VALUES (1000170, 0, 0, 'Y', CURRENT_TIMESTAMP, 100, CURRENT_TIMESTAMP, 100,
        '可显示的二维码', 'U', 0, 'DisplayableQRCode', 540516, 580598, 10,
        100, 'N', 'N', 'N', 'N', 'Y',
        'Y',
        '(SELECT string_agg(q.DisplayableQRCode, ''; '') FROM M_HU_QRCode q WHERE q.M_HU_ID = M_HU.M_HU_ID AND q.IsActive=''Y'')');

--- 1b. AD_Column_Trl ----------------------------------------------------------
-- 必须补齐: AD_Field_vt 视图内连接 AD_Column_Trl, 缺少翻译记录时整个字段不会出现在 WebUI
INSERT INTO AD_Column_Trl (AD_Column_ID, AD_Language, AD_Client_ID, AD_Org_ID, IsActive, Created, CreatedBy, Updated, UpdatedBy,
                           Name, IsTranslated)
VALUES
(1000170, 'zh_CN', 0, 0, 'Y', CURRENT_TIMESTAMP, 100, CURRENT_TIMESTAMP, 100, '可显示的二维码', 'Y'),
(1000170, 'en_US', 0, 0, 'Y', CURRENT_TIMESTAMP, 100, CURRENT_TIMESTAMP, 100, 'Displayable QR Code', 'Y'),
(1000170, 'de_DE', 0, 0, 'Y', CURRENT_TIMESTAMP, 100, CURRENT_TIMESTAMP, 100, 'Displayable QR Code', 'Y');

--- 2. AD_Field ---------------------------------------------------------------
INSERT INTO AD_Field (AD_Field_ID, AD_Client_ID, AD_Org_ID, IsActive, Created, CreatedBy, Updated, UpdatedBy,
                      Name, EntityType, AD_Tab_ID, AD_Column_ID, IsDisplayed, IsReadOnly, SeqNo, SeqNoGrid, IsDisplayedGrid)
VALUES (1000070, 0, 0, 'Y', CURRENT_TIMESTAMP, 100, CURRENT_TIMESTAMP, 100,
        '可显示的二维码', 'U', 540508, 1000170, 'Y', 'Y', 60, 60, 'Y');

INSERT INTO AD_Field_Trl (AD_Field_ID, AD_Language, AD_Client_ID, AD_Org_ID, IsActive, Created, CreatedBy, Updated, UpdatedBy,
                          Name, IsTranslated)
VALUES
(1000070, 'zh_CN', 0, 0, 'Y', CURRENT_TIMESTAMP, 100, CURRENT_TIMESTAMP, 100, '可显示的二维码', 'Y'),
(1000070, 'en_US', 0, 0, 'Y', CURRENT_TIMESTAMP, 100, CURRENT_TIMESTAMP, 100, 'Displayable QR Code', 'Y'),
(1000070, 'de_DE', 0, 0, 'Y', CURRENT_TIMESTAMP, 100, CURRENT_TIMESTAMP, 100, 'Displayable QR Code', 'Y');

--- 3. AD_UI_Element (单行布局直接显示, 同时作为网格列) ------------------------
-- IsDisplayed='Y'     -> 参与单行布局, 单文档窗口直接可见
-- IsAdvancedField='N' -> 不等于"仅高级编辑可见"
-- IsDisplayedGrid='Y' -> 同时也作为网格列 (按 SeqNoGrid 排序)
INSERT INTO AD_UI_Element (AD_UI_Element_ID, AD_Client_ID, AD_Org_ID, IsActive, Created, CreatedBy, Updated, UpdatedBy,
                           Name, AD_Field_ID, AD_UI_ElementGroup_ID, AD_Tab_ID,
                           IsDisplayed, IsAdvancedField, IsDisplayedGrid, SeqNo, SeqNoGrid,
                           IsDisplayed_SideList, SeqNo_SideList, AD_UI_ElementType, WidgetSize)
VALUES (1000610, 0, 0, 'Y', CURRENT_TIMESTAMP, 100, CURRENT_TIMESTAMP, 100,
        'Displayable QR Code', 1000070, 540915, 540508,
        'Y', 'N', 'Y', 60, 60,
        'Y', 60, 'F', 'S');
