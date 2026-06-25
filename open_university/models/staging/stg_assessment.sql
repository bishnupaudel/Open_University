with source_data as (select code_module
                    , code_presentation
                    , id_assessment
                    , assessment_type
                    , date
                    , weight
              from {{source('open_university_dbt', 'assessments')}}
)

select * from source_data
