-- Country distribution by service: total, messaging and feed unique active users per country over the whole period.
-- Total is not the sum of the two service columns: users active in both services are counted once in Total.
-- Used in the "Country Distribution by Service" chart.
SELECT country AS country,
       uniqExact(user_id) AS "Total active users",
       uniqExactIf(user_id, service = 'messaging') AS "Messaging users",
       uniqExactIf(user_id, service = 'feed') AS "Feed users"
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
GROUP BY country
ORDER BY "Total active users" DESC
LIMIT 100;
