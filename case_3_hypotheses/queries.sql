-- ГИПОТЕЗА 1: Анализ блокировок (Проверка лимитов)
-- Показывает, как часто баны связаны с лимитами запросов
SELECT 
    block_reason, 
    type, 
    COUNT(*) as total_bans
FROM user_blocks
GROUP BY block_reason, type
ORDER BY total_bans DESC;


-- ГИПОТЕЗА 2: Война платформ (Конверсия по ОС)
-- Считает процент платящих пользователей от общего числа устройств на каждой ОС
SELECT 
    d.os,
    COUNT(DISTINCT d.user_id) AS total_users,
    COUNT(DISTINCT CASE WHEN t.status = 'success' THEN o.user_id END) AS paid_users,
    ROUND(COUNT(DISTINCT CASE WHEN t.status = 'success' THEN o.user_id END)::numeric / COUNT(DISTINCT d.user_id), 2) AS conversion_rate
FROM devices d
LEFT JOIN orders o ON d.user_id = o.user_id
LEFT JOIN transactions t ON o.id = t.order_id
GROUP BY d.os
ORDER BY conversion_rate DESC;


-- ГИПОТЕЗА 3: Фейковая рефералка (Поиск накруток)
-- Ищет подозрительно крупные бонусы и быстрые регистрации
SELECT 
    r.referrer_id, 
    r.referal_id, 
    u1.created_at AS referrer_reg_date, 
    u2.created_at AS referal_reg_date,
    EXTRACT(EPOCH FROM (u2.created_at - u1.created_at))/3600 AS hours_diff,
    r.accrual
FROM referral_history r
JOIN users u1 ON r.referrer_id = u1.id
JOIN users u2 ON r.referal_id = u2.id
WHERE EXTRACT(EPOCH FROM (u2.created_at - u1.created_at)) < 3600 -- Регистрация с разницей менее часа
   OR r.accrual > 100; -- Или аномально крупный бонус


-- ГИПОТЕЗА 4: Перегрузка инфраструктуры
-- Сравнивает нагрузку (кол-во подключений) на бесплатные и платные серверы
SELECT 
    n.free_pool,
    COUNT(l.id) AS total_connections,
    COUNT(DISTINCT l.user_id) AS unique_users
FROM nodes n
JOIN user_connections l ON n.id = l.node_id
GROUP BY n.free_pool;


-- ГИПОТЕЗА 4 (Доп): Шаринг аккаунтов (Много устройств на юзера)
-- Ищет пользователей, которые зашли с более чем 3 уникальных устройств
SELECT 
    user_id, 
    COUNT(DISTINCT device_identifier) AS devices_count
FROM devices
GROUP BY user_id
HAVING COUNT(DISTINCT device_identifier) > 3
ORDER BY devices_count DESC;