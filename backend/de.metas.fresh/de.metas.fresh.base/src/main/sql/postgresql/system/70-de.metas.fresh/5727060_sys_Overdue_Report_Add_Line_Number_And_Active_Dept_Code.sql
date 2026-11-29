-- 逾期客户未发完订单（进程 585212）：两项修正
--
-- 1) 增加行号列 "Line"（C_OrderLine.Line）：
--    报表按订单行输出，同一 SO 有多个订单行时会连续出现多条同名记录，
--    但原输出列里没有任何字段能区分它们，导出 Excel 后看起来像重复数据。
--    同时补上 ORDER BY，使同一订单的行号按序排列（原来无排序，顺序不确定）。
--
-- 2) JOIN M_Department_SectionCode 补回 depSC.isactive = 'Y'：
--    5676860 / 5677420 均有该过滤，5678060 起丢失，导致已停用的部门代码关联
--    仍会带出订单。本次两个重载一并补回，保持口径一致。
--
-- 注：返回值列结构变化，PostgreSQL 不支持 CREATE OR REPLACE 改返回列，故先 DROP。
--     两个重载列结构保持一致；进程 SQLStatement 为 SELECT *，新增列自动带出。
--     Planned loading/discharge date 的筛选逻辑（M_Delivery_Planning 无数据的缺陷）本次不动。

DROP FUNCTION IF EXISTS getOverdueInvoicesWithOpenOrders()
;

DROP FUNCTION IF EXISTS getOverdueInvoicesWithOpenOrders(numeric,
                                                         numeric,
                                                         numeric,
                                                         date,
                                                         date,
                                                         date,
                                                         date)
;

-- ========== 参数版（进程 585212 实际调用） ==========
CREATE OR REPLACE FUNCTION getOverdueInvoicesWithOpenOrders(
    p_m_department_id         numeric,
    p_m_sectionCode_id        numeric,
    p_c_bpartner_id           numeric,
    p_plannedLoadingDateFrom  date,
    p_plannedLoadingDateTo    date,
    p_plannedDeliveryDateFrom date,
    p_plannedDeliveryDateTo   date
)
    RETURNS TABLE
            (
                "Department"             character varying,
                "Section code"           character varying,
                "Business partner"       character varying,
                "SO"                     character varying,
                "Line"                   character varying,
                "SO date"                character varying,
                "Release number"         character varying,
                "Planned loading date"   character varying,
                "Planned discharge date" character varying
            )
    STABLE
    LANGUAGE sql
AS
$$


SELECT dep.value || '_' || dep.name                        AS "Department",
       sc.value || '_' || sc.name                          AS "Section code",
       bp.value || '_' || bp.name                          AS "Business partner",
       o.documentno                                        AS "SO",
       ol.line::text                                       AS "Line",
       TO_CHAR(o.dateordered::date, 'MM/DD/YYYY')          AS "SO date",
       dp.releaseno                                        AS "Release number",
       TO_CHAR(dp.plannedloadingdate::date, 'MM/DD/YYYY')  AS "Planned loading date",
       TO_CHAR(dp.planneddeliverydate::date, 'MM/DD/YYYY') AS "Planned discharge date"


FROM M_Department dep
         JOIN M_Department_SectionCode depSC ON dep.m_department_id = depSC.m_department_id AND depSC.isactive = 'Y'
         JOIN M_SectionCode sc ON depSC.m_sectioncode_id = sc.m_sectioncode_id
         JOIN C_BPartner bp ON sc.m_sectioncode_id = bp.m_sectioncode_id
         JOIN C_Order o ON bp.c_bpartner_id = o.c_bpartner_id
         JOIN C_OrderLine ol ON o.c_order_id = ol.c_order_id
         LEFT JOIN M_Delivery_Planning dp ON ol.c_orderLine_id = dp.c_orderLine_id


WHERE TRUE
  AND (dep.m_department_id = p_m_department_id OR p_m_department_id IS NULL)                                                                                                                                          -- Department
  AND (sc.m_sectioncode_id = p_m_sectioncode_id OR p_m_sectioncode_id IS NULL)                                                                                                                                        -- Section Code
  AND (bp.c_bpartner_id = p_c_bpartner_id OR p_c_bpartner_id IS NULL)                                                                                                                                                 -- Business partner
  AND ((p_plannedLoadingDateFrom::date = '1900-01-01' AND p_plannedLoadingDateTo::date = '9999-12-31') OR (dp.plannedloadingdate::date BETWEEN p_plannedLoadingDateFrom::date AND p_plannedLoadingDateTo::date))      -- Planned loading date (range)
  AND ((p_plannedDeliveryDateFrom::date = '1900-01-01' AND p_plannedDeliveryDateTo::date = '9999-12-31') OR (dp.planneddeliverydate::date BETWEEN p_plannedDeliveryDateFrom::date AND p_plannedDeliveryDateTo::date)) -- Planned discharge date (range)

  AND o.IsSOTrx = 'Y'
  AND o.docstatus IN ('CO', 'CL')

  AND ol.qtyenteredinpriceuom > (SELECT COALESCE(SUM(sp.actualloadqty), 0)
                                 FROM m_shippingpackage sp
                                          JOIN M_ShipperTransportation st ON sp.m_shippertransportation_id = st.m_shippertransportation_id
                                 WHERE sp.c_orderline_id = ol.c_orderline_id
                                   AND st.docstatus IN ('CO', 'CL'))

  AND EXISTS(SELECT 1
             FROM C_Invoice i
             WHERE bp.c_bpartner_id = i.c_bpartner_id
               AND i.docstatus IN ('CO', 'CL')
               AND i.ispaid = 'N'
               AND i.duedate < NOW()::DATE)

ORDER BY dep.value, sc.value, bp.value, o.documentno, ol.line

$$
;

ALTER FUNCTION getOverdueInvoicesWithOpenOrders(numeric, numeric, numeric, date, date, date, date) OWNER TO metasfresh
;

-- ========== 无参版（保留兼容，口径与参数版一致） ==========
CREATE OR REPLACE FUNCTION getOverdueInvoicesWithOpenOrders()
    RETURNS TABLE
            (
                "Department"             character varying,
                "Section code"           character varying,
                "Business partner"       character varying,
                "SO"                     character varying,
                "Line"                   character varying,
                "SO date"                character varying,
                "Release number"         character varying,
                "Planned loading date"   character varying,
                "Planned discharge date" character varying
            )
    STABLE
    LANGUAGE sql
AS
$$


SELECT dep.value || '_' || dep.name                        AS "Department",
       sc.value || '_' || sc.name                          AS "Section code",
       bp.value || '_' || bp.name                          AS "Business partner",
       o.documentno                                        AS "SO",
       ol.line::text                                       AS "Line",
       TO_CHAR(o.dateordered::date, 'MM/DD/YYYY')          AS "SO date",
       dp.releaseno                                        AS "Release number",
       TO_CHAR(dp.plannedloadingdate::date, 'MM/DD/YYYY')  AS "Planned loading date",
       TO_CHAR(dp.planneddeliverydate::date, 'MM/DD/YYYY') AS "Planned discharge date"


FROM M_Department dep
         JOIN M_Department_SectionCode depSC ON dep.m_department_id = depSC.m_department_id AND depSC.isactive = 'Y'
         JOIN M_SectionCode sc ON depSC.m_sectioncode_id = sc.m_sectioncode_id
         JOIN C_BPartner bp ON sc.m_sectioncode_id = bp.m_sectioncode_id
         JOIN C_Order o ON bp.c_bpartner_id = o.c_bpartner_id
         JOIN C_OrderLine ol ON o.c_order_id = ol.c_order_id
         LEFT JOIN M_Delivery_Planning dp ON ol.c_orderLine_id = dp.c_orderLine_id


WHERE TRUE
  AND o.IsSOTrx = 'Y'
  AND o.docstatus IN ('CO', 'CL')

  AND ol.qtyenteredinpriceuom > (SELECT COALESCE(SUM(sp.actualloadqty), 0)
                                 FROM m_shippingpackage sp
                                          JOIN M_ShipperTransportation st ON sp.m_shippertransportation_id = st.m_shippertransportation_id
                                 WHERE sp.c_orderline_id = ol.c_orderline_id
                                   AND st.docstatus IN ('CO', 'CL'))

  AND EXISTS(SELECT 1
             FROM C_Invoice i
             WHERE bp.c_bpartner_id = i.c_bpartner_id
               AND i.docstatus IN ('CO', 'CL')
               AND i.ispaid = 'N'
               AND i.duedate < NOW()::DATE)

ORDER BY dep.value, sc.value, bp.value, o.documentno, ol.line

$$
;

ALTER FUNCTION getOverdueInvoicesWithOpenOrders() OWNER TO metasfresh
;
