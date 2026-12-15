
{{ config(materialized='table') }}

-- 1. ref()로 정리된 스테이징 모델(stg_sales, stg_store_master) 호출
WITH sales AS (
    SELECT * FROM {{ ref('stg_sales') }}
),
stores AS (
    SELECT * FROM {{ ref('stg_store_master') }}
)
SELECT
    -- 2. 매장 단위 그룹핑 기준 열 (1~4번 열)
    sales.store_id,
    stores.store_name,
    stores.region,
    stores.store_type,

    -- 3. 매장 단위 핵심 매출 지표 집계
    COUNT(DISTINCT sales.order_id) AS order_count, -- 고유 주문 건수
    SUM(sales.quantity) AS quantity_sold,         -- 총 판매 수량
    SUM(sales.sales_amount) AS total_sales_amount -- 총 매출액
FROM sales
-- 4. store_id 기준으로 매출 데이터와 매장 마스터 연결 (매출 기준 유지)
LEFT JOIN stores ON sales.store_id = stores.store_id
-- 5. SELECT 절 1~4번째 열(매장 정보) 기준으로 매장 단위 집계
GROUP BY 1, 2, 3, 4