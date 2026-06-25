with source_data as (SELECT code_module
                          ,code_presentation
                          , module_presentation_length
 FROM {{source('open_university_dbt', 'courses')}}
)

select *
from source_data
