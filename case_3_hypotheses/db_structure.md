# Структура базы данных (ключевые таблицы)

### users
- `id` — UUID пользователя
- `appmetrica_device_id` — ID устройства
- `created_at`, `updated_at` — даты регистрации
- `trial_used_at` — дата активации триала
- `is_paid` — признак платного пользователя

### devices
- `id` — UUID устройства
- `user_id` — ссылка на пользователя
- `device_identifier` — уникальный ID устройства
- `os` — ОС (ios, android, windows, macos)

### nodes
- `id` — UUID ноды
- `free_pool` — boolean (true — бесплатный пул)
- `ip` — IP-адрес
- `created_at` — дата добавления

### user_blocks
- `id` — UUID блокировки
- `user_id` — ссылка на пользователя
- `block_reason` — причина бана
- `type` — тип (BAN_TEMP, BAN_FOREVER)

### referral_history
- `id` — UUID записи
- `referrer_id` — кто пригласил
- `referal_id` — кого пригласили
- `accrual` — сумма бонуса
- `percentage` — процент бонуса

### task_history
- `id` — UUID задачи
- `name` — действие (создание/обновление ноды)
- `error_msg` — текст ошибки (если была)

### user_connections_logs
- `id` — UUID соединения
- `node_id` — ссылка на ноду
- `user_id` — ссылка на пользователя

### saved_payment_methods
- `id` — UUID метода
- `user_id` — ссылка на пользователя
- `card_info` — информация о карте

### sessions
- `id` — UUID сессии
- `user_id` — ссылка на пользователя
- `revoked` — признак отзыва
- `expired_at` — дата истечения

### orders / transactions
- `id` — UUID заказа/транзакции
- `user_id` — ссылка на пользователя
- `amount` — сумма
- `status` — статус (success и т.д.)
- `product_id` — тариф
