with source_data as (select id_site
                    , code_module
                    , code_presentation
                    , activity_type
                    , week_from
                    , week_to
              from {{source('open_university_dbt', 'vle')}}
)

select * from source_data
