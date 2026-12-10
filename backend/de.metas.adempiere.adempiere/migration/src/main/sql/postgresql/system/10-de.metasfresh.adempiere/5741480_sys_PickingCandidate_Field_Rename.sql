-- 拣配候选字段命名优化
-- 1) 元素 AD_Element 544444「从库存单位拣货」→「货源物流单元」
--    PrintName 同步；英文/德文保持 Pick From HU
--    该元素被 7 个列引用，列名一并同步，避免字典内新旧名称混用：
--      M_Picking_Candidate.PickFrom_HU_ID             563253
--      M_Picking_Job_Step.PickFrom_HU_ID              577771
--      DD_OrderLine_HU_Candidate.PickFrom_HU_ID       577828
--      M_Picking_Job_HUAlternative.PickFrom_HU_ID     578110
--      M_Picking_Job_Step_HUAlternative.PickFrom_HU_ID 578371
--      M_Picking_Job_Step_PickedHU.PickFrom_HU_ID     578405
--      DD_Order_MoveSchedule.PickFrom_HU_ID           578543
-- 2) 仅拣配候选页签（AD_Tab 542105）的 M_HU_ID 字段改名「物流单元」→「拣出物流单元」
--    元素 542140 为全局通用「物流单元」，此处只做字段级覆盖，不改元素
-- 3) 未涉及：PackTo_HU_PI_ID（打包至）、QtyPicked（数量(库存单位)）

-- 1) 元素基础名
UPDATE AD_Element
SET Name      = '货源物流单元',
    PrintName = '货源物流单元',
    Updated   = TO_TIMESTAMP('2026-12-10 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Element_ID = 544444
;

UPDATE AD_Element_Trl
SET Name         = '货源物流单元',
    IsTranslated = 'Y',
    Updated      = TO_TIMESTAMP('2026-12-10 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy    = 100
WHERE AD_Element_ID = 544444
  AND AD_Language = 'zh_CN'
;

-- 1) 关联列名同步
UPDATE AD_Column
SET Name      = '货源物流单元',
    Updated   = TO_TIMESTAMP('2026-12-10 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Column_ID IN (563253, 577771, 577828, 578110, 578371, 578405, 578543)
;

-- 2) 拣配候选页签字段覆盖
UPDATE AD_Field
SET Name      = '拣出物流单元',
    Updated   = TO_TIMESTAMP('2026-12-10 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Field_ID = 591345
;

UPDATE AD_Field_Trl
SET Name         = '拣出物流单元',
    IsTranslated = 'Y',
    Updated      = TO_TIMESTAMP('2026-12-10 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy    = 100
WHERE AD_Field_ID = 591345
  AND AD_Language = 'zh_CN'
;

-- 1) 字段级名称同步（AD_Field.Name 与 AD_Column.Name 独立存储，需一并更新）
UPDATE AD_Field
SET Name      = '货源物流单元',
    Updated   = TO_TIMESTAMP('2026-12-10 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy = 100
WHERE AD_Column_ID IN (563253, 577771, 577828, 578110, 578371, 578405, 578543)
;

UPDATE AD_Field_Trl
SET Name         = '货源物流单元',
    IsTranslated = 'Y',
    Updated      = TO_TIMESTAMP('2026-12-10 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
    UpdatedBy    = 100
WHERE AD_Field_ID IN (SELECT AD_Field_ID
                      FROM AD_Field
                      WHERE AD_Column_ID IN (563253, 577771, 577828, 578110, 578371, 578405, 578543))
  AND AD_Language = 'zh_CN'
;
