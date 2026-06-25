with source_data as (select id_student
                    , code_module
                    , code_presentation
                    , gender
                    , region
                    , highest_education
                    , age_band
                    , imd_band
                    , num_of_prev_attempts
                    , studied_credits
                    , disability
                    , final_result
              from {{source('open_university_dbt', 'studentInfo')}}
)

select * from source_data
