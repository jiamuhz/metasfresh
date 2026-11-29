-- 「更新过期HU状态」名不副实：
--   1. 它不改 AD 意义上的 HU 状态（HUStatus / Blocked / 库位），只把 HU 属性 HU_Expired 写成 'expired'；
--   2. 判断依据是保质期「预警日」(HU_ExpiredWarnDate = BestBefore - GuaranteeDaysMin)，货物可能尚未真正到期。
-- 故菜单 541043 与进程 540926 统一改名为「刷新HU过期属性」，并把真实语义写进 Description。
-- 与 5727020（刷新寄售存储期限）保持同一命名风格。

-- ========== 1. 菜单 AD_Menu_ID=541043 ==========
UPDATE AD_Menu
SET Name        = '刷新HU过期属性',
    Description = '保质期预警日已过的HU，其「过期」属性标记为 expired（不改库存状态）',
    Updated     = now(),
    UpdatedBy   = 100
WHERE AD_Menu_ID = 541043;

UPDATE AD_Menu_Trl
SET Name         = '刷新HU过期属性',
    Description  = '保质期预警日已过的HU，其「过期」属性标记为 expired（不改库存状态）',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Menu_ID = 541043
  AND AD_Language = 'zh_CN';

UPDATE AD_Menu_Trl
SET Name         = 'Refresh HU Expired Attribute',
    Description  = 'Marks the "Expired" attribute as expired for HUs whose best-before warning date has passed; HU status is not changed',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Menu_ID = 541043
  AND AD_Language = 'en_US';

UPDATE AD_Menu_Trl
SET Name         = 'HU-Ablaufattribut aktualisieren',
    Description  = 'Setzt für HUs, deren Haltbarkeits-Warndatum überschritten ist, das Attribut "Abgelaufen" auf expired; der HU-Status wird nicht geändert',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Menu_ID = 541043
  AND AD_Language = 'de_DE';

-- ========== 2. 菜单元素 AD_Element_ID=575715 ==========
UPDATE AD_Element
SET Name        = '刷新HU过期属性',
    PrintName   = '刷新HU过期属性',
    Description = '保质期预警日已过的HU，其「过期」属性标记为 expired（不改库存状态）',
    Updated     = now(),
    UpdatedBy   = 100
WHERE AD_Element_ID = 575715;

UPDATE AD_Element_Trl
SET Name         = '刷新HU过期属性',
    PrintName    = '刷新HU过期属性',
    Description  = '保质期预警日已过的HU，其「过期」属性标记为 expired（不改库存状态）',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Element_ID = 575715
  AND AD_Language = 'zh_CN';

UPDATE AD_Element_Trl
SET Name         = 'Refresh HU Expired Attribute',
    PrintName    = 'Refresh HU Expired Attribute',
    Description  = 'Marks the "Expired" attribute as expired for HUs whose best-before warning date has passed; HU status is not changed',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Element_ID = 575715
  AND AD_Language = 'en_US';

UPDATE AD_Element_Trl
SET Name         = 'HU-Ablaufattribut aktualisieren',
    PrintName    = 'HU-Ablaufattribut aktualisieren',
    Description  = 'Setzt für HUs, deren Haltbarkeits-Warndatum überschritten ist, das Attribut "Abgelaufen" auf expired; der HU-Status wird nicht geändert',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Element_ID = 575715
  AND AD_Language = 'de_DE';

-- ========== 3. 进程 AD_Process_ID=540926 ==========
UPDATE AD_Process
SET Name        = '刷新HU过期属性',
    Description = '保质期预警日已过的HU，其「过期」属性标记为 expired（不改库存状态）',
    Updated     = now(),
    UpdatedBy   = 100
WHERE AD_Process_ID = 540926;

UPDATE AD_Process_Trl
SET Name         = '刷新HU过期属性',
    Description  = '保质期预警日已过的HU，其「过期」属性标记为 expired（不改库存状态）',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Process_ID = 540926
  AND AD_Language = 'zh_CN';

UPDATE AD_Process_Trl
SET Name         = 'Refresh HU Expired Attribute',
    Description  = 'Marks the "Expired" attribute as expired for HUs whose best-before warning date has passed; HU status is not changed',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Process_ID = 540926
  AND AD_Language = 'en_US';

UPDATE AD_Process_Trl
SET Name         = 'HU-Ablaufattribut aktualisieren',
    Description  = 'Setzt für HUs, deren Haltbarkeits-Warndatum überschritten ist, das Attribut "Abgelaufen" auf expired; der HU-Status wird nicht geändert',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Process_ID = 540926
  AND AD_Language = 'de_DE';
