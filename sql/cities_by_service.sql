-- City distribution by service: total, feed and messaging unique users per country and city over the whole period.
-- Total is not the sum of the two service columns: users active in both services are counted once in Total.
-- Used in the "City Distribution by Service" table chart.
SELECT country AS country,
       city AS city,
       uniqExact(user_id) AS "Total users",
       uniqExactIf(user_id, service = 'feed') AS "Feed users",
       uniqExactIf(user_id, service = 'messaging') AS "Messaging users"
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
WHERE date >= toDate('2026-08-29')
  AND date < toDate('2026-11-29')
GROUP BY country,
         city
ORDER BY "Total users" DESC
LIMIT 50000;