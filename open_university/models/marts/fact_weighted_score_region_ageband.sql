with fact_weighted_score_region_ageband as (
    select count(distinct id_student) as student_count
          , gender
          , weight
          , region
          , age_band
          , final_result
          , score
    from {{ref('int_student_assessments')}}
          group by
          gender
          , weight
          , region
          , age_band
          , final_result
          , score
)

select * from fact_weighted_score_region_ageband
