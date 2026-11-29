-- 「寄售库存存储期」相关的三个名称互不一致：
--   菜单 542048「更新存储结束日期前的月数」/ 进程 585211「更新存储结束月数」/ 属性 540115「存储期限」
-- 统一为「刷新寄售存储期限」，属性补上「寄售」业务前缀，避免与保质期类属性混淆。

-- ========== 1. 菜单 AD_Menu_ID=542048 ==========
UPDATE AD_Menu
SET Name        = '刷新寄售存储期限',
    Updated     = now(),
    UpdatedBy   = 100
WHERE AD_Menu_ID = 542048;

UPDATE AD_Menu_Trl
SET Name         = '刷新寄售存储期限',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Menu_ID = 542048
  AND AD_Language = 'zh_CN';

UPDATE AD_Menu_Trl
SET Name         = 'Refresh Consignment Storage Period',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Menu_ID = 542048
  AND AD_Language = 'en_US';

UPDATE AD_Menu_Trl
SET Name         = 'Kommissionslagerdauer aktualisieren',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Menu_ID = 542048
  AND AD_Language = 'de_DE';

-- ========== 2. 菜单元素 AD_Element_ID=582011 ==========
UPDATE AD_Element
SET Name       = '刷新寄售存储期限',
    PrintName  = '刷新寄售存储期限',
    Updated    = now(),
    UpdatedBy  = 100
WHERE AD_Element_ID = 582011;

UPDATE AD_Element_Trl
SET Name         = '刷新寄售存储期限',
    PrintName    = '刷新寄售存储期限',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Element_ID = 582011
  AND AD_Language = 'zh_CN';

UPDATE AD_Element_Trl
SET Name         = 'Refresh Consignment Storage Period',
    PrintName    = 'Refresh Consignment Storage Period',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Element_ID = 582011
  AND AD_Language = 'en_US';

UPDATE AD_Element_Trl
SET Name         = 'Kommissionslagerdauer aktualisieren',
    PrintName    = 'Kommissionslagerdauer aktualisieren',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Element_ID = 582011
  AND AD_Language = 'de_DE';

-- ========== 3. 进程 AD_Process_ID=585211 ==========
UPDATE AD_Process
SET Name        = '刷新寄售存储期限',
    Updated     = now(),
    UpdatedBy   = 100
WHERE AD_Process_ID = 585211;

UPDATE AD_Process_Trl
SET Name         = '刷新寄售存储期限',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Process_ID = 585211
  AND AD_Language = 'zh_CN';

UPDATE AD_Process_Trl
SET Name         = 'Refresh Consignment Storage Period',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Process_ID = 585211
  AND AD_Language = 'en_US';

UPDATE AD_Process_Trl
SET Name         = 'Kommissionslagerdauer aktualisieren',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Process_ID = 585211
  AND AD_Language = 'de_DE';

-- ========== 4. HU 属性（无翻译表，仅 Name） ==========
UPDATE M_Attribute
SET Name       = '寄售存储期限(月)',
    Updated    = now(),
    UpdatedBy  = 100
WHERE M_Attribute_ID = 540115;

UPDATE M_Attribute
SET Name       = '寄售存储结束日期',
    Updated    = now(),
    UpdatedBy  = 100
WHERE M_Attribute_ID = 540116;
