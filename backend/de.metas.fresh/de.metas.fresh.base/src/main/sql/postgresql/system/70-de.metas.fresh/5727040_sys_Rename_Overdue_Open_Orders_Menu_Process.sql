-- 「逾期未清订单列表」（菜单 542049）/「逾期未结订单列表」（进程 585212）：
--   1. 两者用词不一致（未清 / 未结）；
--   2. 名字像"逾期未清账款"，实际是「有逾期未付发票的客户」+「尚未发完货的销售订单」的交叉清单。
-- 统一改名为「逾期客户未发完订单」，并把真实口径写进 Description。
-- 底稿：getOverdueInvoicesWithOpenOrders（后端函数，本次不动）。

-- ========== 1. 菜单 AD_Menu_ID=542049 ==========
UPDATE AD_Menu
SET Name        = '逾期客户未发完订单',
    Description = '列出存在逾期未付发票的客户，其尚未发完货的销售订单（可按部门、部门代码、ETD、ETA 筛选）',
    Updated     = now(),
    UpdatedBy   = 100
WHERE AD_Menu_ID = 542049;

UPDATE AD_Menu_Trl
SET Name         = '逾期客户未发完订单',
    Description  = '列出存在逾期未付发票的客户，其尚未发完货的销售订单（可按部门、部门代码、ETD、ETA 筛选）',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Menu_ID = 542049
  AND AD_Language = 'zh_CN';

UPDATE AD_Menu_Trl
SET Name         = 'Open Orders of Overdue Customers',
    Description  = 'Lists sales orders not yet fully shipped for customers having overdue unpaid invoices (filterable by department, section code, ETD, ETA)',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Menu_ID = 542049
  AND AD_Language = 'en_US';

UPDATE AD_Menu_Trl
SET Name         = 'Offene Aufträge überfälliger Kunden',
    Description  = 'Listet noch nicht vollständig gelieferte Aufträge von Kunden mit überfälligen unbezahlten Rechnungen (filterbar nach Abteilung, Abteilungscode, ETD, ETA)',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Menu_ID = 542049
  AND AD_Language = 'de_DE';

-- ========== 2. 菜单元素 AD_Element_ID=582016 ==========
UPDATE AD_Element
SET Name        = '逾期客户未发完订单',
    PrintName   = '逾期客户未发完订单',
    Description = '列出存在逾期未付发票的客户，其尚未发完货的销售订单（可按部门、部门代码、ETD、ETA 筛选）',
    Updated     = now(),
    UpdatedBy   = 100
WHERE AD_Element_ID = 582016;

UPDATE AD_Element_Trl
SET Name         = '逾期客户未发完订单',
    PrintName    = '逾期客户未发完订单',
    Description  = '列出存在逾期未付发票的客户，其尚未发完货的销售订单（可按部门、部门代码、ETD、ETA 筛选）',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Element_ID = 582016
  AND AD_Language = 'zh_CN';

UPDATE AD_Element_Trl
SET Name         = 'Open Orders of Overdue Customers',
    PrintName    = 'Open Orders of Overdue Customers',
    Description  = 'Lists sales orders not yet fully shipped for customers having overdue unpaid invoices (filterable by department, section code, ETD, ETA)',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Element_ID = 582016
  AND AD_Language = 'en_US';

UPDATE AD_Element_Trl
SET Name         = 'Offene Aufträge überfälliger Kunden',
    PrintName    = 'Offene Aufträge überfälliger Kunden',
    Description  = 'Listet noch nicht vollständig gelieferte Aufträge von Kunden mit überfälligen unbezahlten Rechnungen (filterbar nach Abteilung, Abteilungscode, ETD, ETA)',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Element_ID = 582016
  AND AD_Language = 'de_DE';

-- ========== 3. 进程 AD_Process_ID=585212 ==========
UPDATE AD_Process
SET Name        = '逾期客户未发完订单',
    Description = '列出存在逾期未付发票的客户，其尚未发完货的销售订单（可按部门、部门代码、ETD、ETA 筛选）',
    Updated     = now(),
    UpdatedBy   = 100
WHERE AD_Process_ID = 585212;

UPDATE AD_Process_Trl
SET Name         = '逾期客户未发完订单',
    Description  = '列出存在逾期未付发票的客户，其尚未发完货的销售订单（可按部门、部门代码、ETD、ETA 筛选）',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Process_ID = 585212
  AND AD_Language = 'zh_CN';

UPDATE AD_Process_Trl
SET Name         = 'Open Orders of Overdue Customers',
    Description  = 'Lists sales orders not yet fully shipped for customers having overdue unpaid invoices (filterable by department, section code, ETD, ETA)',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Process_ID = 585212
  AND AD_Language = 'en_US';

UPDATE AD_Process_Trl
SET Name         = 'Offene Aufträge überfälliger Kunden',
    Description  = 'Listet noch nicht vollständig gelieferte Aufträge von Kunden mit überfälligen unbezahlten Rechnungen (filterbar nach Abteilung, Abteilungscode, ETD, ETA)',
    IsTranslated = 'Y',
    Updated      = now(),
    UpdatedBy    = 100
WHERE AD_Process_ID = 585212
  AND AD_Language = 'de_DE';
