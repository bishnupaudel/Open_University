with source_data as (select id_student
                    , code_module
                    , code_presentation
                    , date_registration
                    , date_unregistration
              from {{source('open_university_dbt', 'studentRegistration')}}
)

select * from source_data
