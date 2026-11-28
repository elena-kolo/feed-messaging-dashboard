-- Daily active users by service usage: feed only, messaging only, both services.
-- Feed only = total unique users - messaging users.
-- Messaging only = total unique users - feed users.
-- Both services = feed users + messaging users - total unique users.
-- Used in the "Daily Active Users by Service Usage" chart.
SELECT toStartOfDay(toDateTime(date)) AS __timestamp,
       (uniqExact(user_id) - uniqExactIf(user_id, service = 'messaging')) AS "Feed only",
       (uniqExact(user_id) - uniqExactIf(user_id, service = 'feed')) AS "Messaging only",
       (uniqExactIf(user_id, service = 'feed') + uniqExactIf(user_id, service = 'messaging') - uniqExact(user_id)) AS "Both services"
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
GROUP BY toStartOfDay(toDateTime(date))
ORDER BY "Feed only" DESC
LIMIT 1000;
