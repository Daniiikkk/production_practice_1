# Структура базы данных (Ключевые таблицы)

Для анализа использовались следующие таблицы из дампа PostgreSQL:

### users (Пользователи)
- `id` — UUID пользователя
- `appmetrica_device_id` — ID устройства (для поиска мультиаккаунтов)
- `created_at`, `updated_at` — даты регистрации
- `trial_used_at` — дата активации триала

### devices (Устройства)
- `id` — UUID устройства
- `user_id` — ссылка на пользователя
- `device_identifier` — уникальный ID устройства
- `os` — операционная система (ios, android, windows, macos)

### nodes (Серверы/Ноды)
- `id` — UUID ноды
- `free_pool` — boolean (true, если сервер для бесплатных юзеров)
- `ip` — IP-адрес сервера
- `created_at` — дата добавления

### user_blocks (Блокировки)
- `id` — UUID блокировки
- `user_id` — ссылка на пользователя
- `block_reason` — причина бана
- `type` — тип бана (BAN_TEMP, BAN_FOREVER)

### referral_history (История рефералов)
- `id` — UUID записи
- `referrer_id` — кто пригласил
- `referal_id` — кого пригласили
- `accrual` — сумма начисленного бонуса

### task_history (Логи задач/серверов)
- `id` — UUID задачи
- `name` — действие (создание/обновление ноды)
- `error_msg` — текст ошибки (если была)