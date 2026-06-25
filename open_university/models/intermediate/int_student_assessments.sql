with student_info as (select *
                      from {{ref('stg_student_info')}}
),
student_assessments as (select *
                        from {{ref('stg_student_assessment')}}
),
assessments as (select *
               from {{ref('stg_assessment')}}
),
calculate as (select si.id_student
                    , si.code_module
                    , si.code_presentation
                    , si.gender
                    , si.region
                    , si.highest_education
                    , si.age_band
                    , si.imd_band
                    , si.num_of_prev_attempts
                    , si.studied_credits
                    , si.disability
                    , si.final_result
                    , sa.score
                    , a.weight
                    , row_number() over (partition by si.id_student order by sa.date_submitted asc) as rnk
                    , (safe_cast(nullif(sa.score, '?') as float64) * a.weight/100) as weighted_score
                    from student_info si
                        left join student_assessments sa
                          on si.id_student = sa.id_student
                        left join  assessments a
                          on sa.id_assessment = a.id_assessment
              ),
final_calc as (select c.id_student
                    , c.code_module
                    , c.code_presentation
                    , c.gender
                    , c.region
                    , c.highest_education
                    , c.age_band
                    , c.imd_band
                    , c.num_of_prev_attempts
                    , c.studied_credits
                    , c.disability
                    , c.final_result
                    , c.score
                    , c.weight
                    , c.weighted_score
            from calculate c
            where rnk = 1
)

select * from final_calc
