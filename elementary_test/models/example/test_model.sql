{{ config(materialized="table") }}

with
    thresholds as (
        select *
        from
            (
                values
                    ('2025-08-14'::date, 10),
                    ('2025-08-15'::date, 12),
                    ('2025-08-16'::date, 12),
                    ('2025-08-17'::date, 13),
                    ('2025-08-18'::date, 10),
                    ('2025-08-19'::date, 12),
                    ('2025-08-20'::date, 10),
                    ('2025-08-21'::date, 11),
                    ('2025-08-22'::date, 9),
                    ('2025-08-23'::date, 8),
                    ('2025-08-24'::date, 10),
                    ('2025-08-25'::date, 12),
                    ('2025-08-26'::date, 12),
                    ('2025-08-27'::date, 12),
                    ('2025-08-28'::date, 12),
                    ('2025-08-29'::date, 12),
                    ('2025-08-30'::date, 20),
                    ('2025-08-31'::date, 12),
                    ('2025-09-01'::date, 10)
            ) as t(partition_date, max_value)
    )

select t.partition_date, g.value
from thresholds t
cross join lateral generate_series(1, t.max_value) as g(value)
