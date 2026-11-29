-- 逾期客户未发完订单：把遗留的无参版本 getOverdueInvoicesWithOpenOrders() 对齐到新版口径。
--
-- 背景：
--   该函数有两个重载：
--     - getOverdueInvoicesWithOpenOrders()                 ← 无参，旧口径
--     - getOverdueInvoicesWithOpenOrders(7 个参数)          ← 报表实际调用，新口径
--   旧无参版用 (i.dateinvoiced + pt.netdays) < now() 判断逾期，等价于"假设客户总是准时付款"；
--   新口径直接用 C_Invoice.DueDate（发票到期日字段，已由付款条件正确计算），更准确。
--   自 5676880 起进程 585212 的 SQLStatement 已改为调用参数版，无参版无调用者，
--   但仍留在库中且保持旧逻辑，容易被后续误用。本次一并升级，消除口径分歧。
--
-- 依据脚本：5678060_sys_gh14500_Adjust_getOverdueInvoicesWithOpenOrders.sql（参数版最终形态）。

DROP FUNCTION IF EXISTS getOverdueInvoicesWithOpenOrders()
;

CREATE OR REPLACE FUNCTION getOverdueInvoicesWithOpenOrders()
    RETURNS TABLE
            (
                "Department"             character varying,
                "Section code"           character varying,
                "Business partner"       character varying,
                "SO"                     character varying,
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
       TO_CHAR(o.dateordered::date, 'MM/DD/YYYY')          AS "SO date",
       dp.releaseno                                        AS "Release number",
       TO_CHAR(dp.plannedloadingdate::date, 'MM/DD/YYYY')  AS "Planned loading date",
       TO_CHAR(dp.planneddeliverydate::date, 'MM/DD/YYYY') AS "Planned discharge date"


FROM M_Department dep
         JOIN M_Department_SectionCode depSC ON dep.m_department_id = depSC.m_department_id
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
               AND i.duedate < NOW()::DATE);

$$
;

ALTER FUNCTION getOverdueInvoicesWithOpenOrders() OWNER TO metasfresh
;
