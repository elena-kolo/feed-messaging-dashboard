-- Age groups by service: unique active users per service and age group over the whole period.
-- A user active in both services is counted once in each service.
-- Used in the "Age Distribution by Service" chart.
SELECT service AS service,
       CASE
           WHEN age IS NULL
                OR age < 0 THEN 'Unknown'
           WHEN age < 18 THEN '0–17'
           WHEN age < 25 THEN '18–24'
           WHEN age < 35 THEN '25–34'
           WHEN age < 45 THEN '35–44'
           WHEN age < 55 THEN '45–54'
           ELSE '55+'
       END AS "age group",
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
GROUP BY service,
         CASE
             WHEN age IS NULL
                  OR age < 0 THEN 'Unknown'
             WHEN age < 18 THEN '0–17'
             WHEN age < 25 THEN '18–24'
             WHEN age < 35 THEN '25–34'
             WHEN age < 45 THEN '35–44'
             WHEN age < 55 THEN '45–54'
             ELSE '55+'
         END
ORDER BY "Active users" DESC
LIMIT 100;
