-- 2026-12-12
-- 启用「拣货托盘清理(原型)」菜单（AD_Menu_ID=540971 / AD_Window_ID=540371 拣配托盘清理）
-- 该窗口为 webui 虚拟视图 de.metas.ui.web.pickingslotsClearing.PickingSlotsClearingView，
-- 用于查看拣货位上的 HU 并执行打包、加入运输订单、发货。

-- 1) 菜单项：当前 IsActive='N'，启用后才会出现在「发货」菜单下
UPDATE AD_Menu
SET IsActive  = 'Y',
    Updated   = TO_TIMESTAMP('2026-12-12 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Menu_ID = 540971
;

-- 2) 导航树节点：确保节点在「发货」(1000019) 下处于启用状态
UPDATE AD_TreeNodeMM
SET IsActive  = 'Y',
    Updated   = TO_TIMESTAMP('2026-12-12 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE Node_ID = 540971
;

-- 3) 窗口访问权限：已有授权的角色保持启用（不新增角色，避免越权）
UPDATE AD_Window_Access
SET IsActive  = 'Y',
    Updated   = TO_TIMESTAMP('2026-12-12 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Window_ID = 540371
;
