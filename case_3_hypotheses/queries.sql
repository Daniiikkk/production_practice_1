-- H1: Лимиты трафика и блокировки
SELECT block_reason, type, COUNT(*) AS total_bans
FROM user_blocks
GROUP BY block_reason, type
ORDER BY total_bans DESC;

-- H2: Абьюз триала через мультиаккаунты
SELECT device_identifier, COUNT(DISTINCT user_id) AS users_cnt
FROM devices
GROUP BY device_identifier
HAVING COUNT(DISTINCT user_id) > 1
ORDER BY users_cnt DESC;

-- H3: Перегрузка free-пула
SELECT n.free_pool,
       COUNT(l.id) AS total_connections,
       COUNT(DISTINCT l.user_id) AS unique_users
FROM nodes n
JOIN user_connections_logs l ON n.id = l.node_id
GROUP BY n.free_pool;

-- H4: Ошибки 401/429 у платящих и бесплатных
SELECT CASE WHEN u.is_paid THEN 'paying' ELSE 'free' END AS segment,
       COUNT(*) AS users_cnt,
       AVG(CASE WHEN log LIKE '%401%' THEN 1 ELSE 0 END) AS pct_401,
       AVG(CASE WHEN log LIKE '%429%' THEN 1 ELSE 0 END) AS pct_429
FROM user_logs u
GROUP BY segment;

-- H5: DoH по версиям приложения
SELECT app_version,
       COUNT(DISTINCT user_id) AS users_cnt,
       AVG(CASE WHEN doh_failed THEN 1 ELSE 0 END) AS doh_fail_pct
FROM user_logs
WHERE app_version LIKE '2026.%'
GROUP BY app_version
ORDER BY app_version;

-- H6: Триал-конверсия
SELECT CASE WHEN trial_used_at IS NOT NULL THEN 'with_trial' ELSE 'no_trial' END AS segment,
       COUNT(*) AS users_cnt,
       AVG(EXTRACT(EPOCH FROM (first_paid_at - created_at))/86400) AS avg_days_to_paid,
       PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY EXTRACT(EPOCH FROM (first_paid_at - created_at))/86400) AS median_days
FROM users
WHERE first_paid_at IS NOT NULL
GROUP BY segment;

-- H7: Реферальные бонусы
SELECT referrer_id, referal_id, accrual
FROM referral_history
WHERE accrual > 100
ORDER BY accrual DESC;

-- H8: Сбои SSH при управлении нодами
SELECT error_msg, COUNT(*) AS cnt
FROM task_history
WHERE error_msg IS NOT NULL
GROUP BY error_msg
ORDER BY cnt DESC;
