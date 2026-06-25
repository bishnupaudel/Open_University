with source_data as (select id_student
                    , code_module
                    , code_presentation
                    , id_site
                    , date
                    , sum_click
              from {{source('open_university_dbt', 'studentVle')}}
)

select * from source_data
