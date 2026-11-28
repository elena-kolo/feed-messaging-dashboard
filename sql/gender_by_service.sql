-- Gender distribution by service: unique active users per service and gender over the whole period.
-- A user active in both services is counted once in each service.
-- Gender coding in the source data: 1 = Female, 0 = Male
-- Used in the "Gender Distribution by Service" chart.
SELECT service AS service,
       CASE
           WHEN gender = 1 THEN 'Female'
           WHEN gender = 0 THEN 'Male'
           ELSE 'Unknown'
       END AS "User Gender",
       COUNT(DISTINCT user_id) AS "Active users"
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
GROUP BY service,
         CASE
             WHEN gender = 1 THEN 'Female'
             WHEN gender = 0 THEN 'Male'
             ELSE 'Unknown'
         END
ORDER BY "Active users" DESC
LIMIT 100;
