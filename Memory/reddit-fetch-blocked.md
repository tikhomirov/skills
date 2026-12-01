---
name: reddit-fetch-blocked
description: Reddit и часть поисковиков блокируют прямые запросы из этой среды — какие маршруты уже пробовались
metadata:
  type: reference
---

2026-12-01: Reddit недоступен напрямую — все опробованные маршруты вернули 403 или bot-challenge:

- WebFetch на www.reddit.com и old.reddit.com — 403;
- curl с браузерным User-Agent к `.json`-эндпоинтам и api.reddit.com — HTML страница защиты вместо JSON;
- прокси r.jina.ai — 403;
- поиск через html.duckduckgo.com — captcha или отмена запроса.

Рабочие альтернативы (проверено 2026-12-01): github.com / raw.githubusercontent.com / api.github.com отдаются нормально; текст поста можно передать пользователем в чат вручную.

Для внешнего контента в этой среде искать альтернативные источники или зеркала, а не повторять эти маршруты.
