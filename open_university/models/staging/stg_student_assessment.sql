with source_data as (select id_assessment
                            ,id_student
                            ,date_submitted
                            ,is_banked
                            ,score
FROM {{source('open_university_dbt', 'studentAssessment')}}
)

select *
from source_data
