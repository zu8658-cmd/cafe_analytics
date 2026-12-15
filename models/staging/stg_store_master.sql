SELECT
    -- 매장 식별 및 기본 매장명
    store_id,
    store_name,

    -- 지역·매장 유형 (분석용 분류)
    region,
    store_type,

    -- 개점일 DATE 형식 변환
    safe_cast(opened_date as date) as opened_date

FROM `da17-minjukim-gcp.practice.store_master`