-- Gender distribution: unique active users by gender over the whole period.
-- Gender coding in the source data: 1 = Female, 0 = Male
-- Used in the "Gender Distribution" chart.
SELECT CASE
           WHEN gender = 1 THEN 'Female'
           WHEN gender = 0 THEN 'Male'
           ELSE 'Unknown'
       END AS "User Gender",
       uniqExact(user_id) AS "Active users"
FROM
  (SELECT toDate (time) as date,
          user_id,
          service,
          argMax(age, time) AS age,
          argMax(gender, time) AS gender,
          argMax(country, time) AS country,
          argMax(city, time) AS city,
          argMax(os, time) AS os,
          argMax(source, time) AS source,
          argMax(exp_group, time) AS exp_group,
          countIf (action = 'view') as views,
          countIf (action = 'like') as likes,
          countIf (action = 'message') as messages
   FROM
     (SELECT 'feed' as service,
             user_id,
             action,
             time,
             gender,
             age,
             country,
             city,
             os,
             source,
             exp_group
      FROM simulator_20261020.feed_actions
      UNION ALL SELECT 'messaging' as service,
                       user_id,
                       'message' as action,
                       time,
                       gender,
                       age,
                       country,
                       city,
                       os,
                       source,
                       exp_group
      FROM simulator_20261020.message_actions) AS service_events
   GROUP BY user_id,
            toDate(time),
            service) AS virtual_table
WHERE date >= toDate('2026-08-28')
  AND date < toDate('2026-11-28')
GROUP BY CASE
             WHEN gender = 1 THEN 'Female'
             WHEN gender = 0 THEN 'Male'
             ELSE 'Unknown'
         END
ORDER BY "Active users" DESC
LIMIT 100;
