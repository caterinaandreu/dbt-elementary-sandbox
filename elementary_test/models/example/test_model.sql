{{ config(materialized="table") }}

with
    base as (
        select gs.partition_date::date as partition_date
        from generate_series('2025-08-14'::timestamp, '2025-08-29'::timestamp, interval '1 day') as gs(partition_date)
    ),
    num_rows as (
        {% for i in range(1, 40) %}
            select {{ i }} as value
            {% if not loop.last %}
                union all
            {% endif %}
        {% endfor %}
    )

select *
from base
full join num_rows on 1 = 1
where
    case
        when partition_date = '2025-08-14' and value <= 10
        then true
        when partition_date = '2025-08-15' and value <= 12
        then true
        when partition_date = '2025-08-16' and value <= 12
        then true
        when partition_date = '2025-08-17' and value <= 13
        then true
        when partition_date = '2025-08-18' and value <= 14
        then true
        when partition_date = '2025-08-19' and value <= 12
        then true
        when partition_date = '2025-08-20' and value <= 10
        then true
        when partition_date = '2025-08-21' and value <= 11
        then true
        when partition_date = '2025-08-22' and value <= 9
        then true
        when partition_date = '2025-08-23' and value <= 8
        then true
        when partition_date = '2025-08-24' and value <= 10
        then true
        when partition_date = '2025-08-25' and value <= 12
        then true
        when partition_date = '2025-08-26' and value <= 12
        then true
        when partition_date = '2025-08-27' and value <= 20
        then true
        when partition_date = '2025-08-28' and value <= 12
        then true
        when partition_date = '2025-08-29' and value <= 12
        then true
        else false
    end
    = true
