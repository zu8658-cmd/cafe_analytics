SELECT
    -- 식별 및 분석 차원 열
    order_id,
    store_id,
    product_id,
    product_name,
    category,
    payment_method,
    customer_type,

    -- 주문일 DATE 형식 변환 (실습 기준 safe_cast 적용)
    safe_cast(order_date as date) as order_date,

    -- 매출 분석 핵심 지표 열
    quantity,
    unit_price,
    discount_amount,
    sales_amount

FROM `da17-minjukim-gcp.practice.sales`