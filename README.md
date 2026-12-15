# EDU•LEAD — единая платформа курсов

- / — публичная главная с тремя направлениями.
- /oso/, /do/, /tipo/ — публичные страницы курсов.
- /admin/ — вход владельца.

## Настройка
1. Создайте проект Supabase.
2. Выполните supabase/schema.sql в SQL Editor.
3. В Authentication → Users создайте пользователя владельца с email и паролем.
4. Добавьте его User UID в public.platform_admins (SQL в конце schema.sql).
5. Скопируйте config.js.example в config.js и внесите Project URL и anon/public key.
6. В GitHub Settings → Pages выберите Deploy from a branch → main → /(root).

GitHub Pages — статический хостинг. Админ-папка не защищена сама по себе; доступ к функциям управления проверяется через Supabase Auth и RLS. Никогда не публикуйте service_role key. Это начальный каркас: редактор уроков, загрузка материалов, тесты и статистика ещё не реализованы.