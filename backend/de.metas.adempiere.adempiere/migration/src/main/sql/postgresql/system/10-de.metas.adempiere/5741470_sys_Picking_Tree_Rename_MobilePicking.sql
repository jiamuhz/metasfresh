-- 发货 > 「拣货」汇总节点改名为「移动端拣货」
-- 菜单 AD_Menu 541856（summary 节点，无窗口/流程）
-- 子节点：移动端拣货配置、拣选作业、拣选作业步骤、打印拣货位二维码
-- 英文/德文译文保持不变（Picking）

UPDATE AD_Menu
SET Name      = '移动端拣货',
    Updated   = TO_TIMESTAMP('2026-12-09 15:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Menu_ID = 541856
;

UPDATE AD_Menu_Trl
SET Name         = '移动端拣货',
    IsTranslated = 'Y',
    Updated      = TO_TIMESTAMP('2026-12-09 15:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy    = 100
WHERE AD_Menu_ID = 541856
  AND AD_Language = 'zh_CN'
;
