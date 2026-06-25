
with calculate as (select
                    count(distinct registered_students) as registered_students
                    , date_registration
                    , date_unregistration
                    , studied_credits
                    , region
                    , age_band
                    ,highest_education
                    ,date_submitted
                    from {{ref('int_student_registration')}}
                    group by date_registration
                    , date_unregistration
                    , studied_credits
                    , region
                    , age_band
                    , highest_education
                    , date_submitted
              )
select * from calculate
