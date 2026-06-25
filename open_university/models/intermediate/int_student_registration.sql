with student_info as (select *
                      from {{ref('stg_student_info')}}
),
student_registration as (select *
                        from {{ref('stg_student_registration')}}
),
assessments as (select *
               from {{ref('stg_assessment')}}
),
student_assessments as (select *
                        from {{ref('stg_student_assessment')}}
),
calculate as (select sr.id_student
                    ,row_number() over (partition by sr.id_student order by sa.date_submitted asc) as rnk
                    , sr.date_registration
                    , sr.date_unregistration
                    , si.studied_credits
                    , si.region
                    , si.age_band
                    , si.highest_education
                    , sa.date_submitted
                    from student_registration sr
                      left join student_info si
                          on sr.id_student = si.id_student
                      left join student_assessments sa
                          on sr.id_student = sa.id_student
                      left  join  assessments a
                          on sa.id_assessment = a.id_assessment
              ),
final_calc as (select c.id_student as registered_students
                    ,c.date_registration
                    , c.date_unregistration
                    , c.studied_credits
                    , c.region
                    , c.age_band
                    , c.highest_education
                    ,  c.date_submitted
                    , c.id_student
            from calculate c
            where rnk = 1
)
select * from final_calc
