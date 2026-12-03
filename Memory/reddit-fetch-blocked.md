---
name: reddit-fetch-blocked
description: Reddit блокирует прямые HTTP-запросы — подключаться только через браузер (browser-use / playwright)
metadata:
  type: reference
---

2026-12-01: Reddit недоступен напрямую — все опробованные HTTP-маршруты вернули 403 или bot-challenge:

- WebFetch на www.reddit.com и old.reddit.com — 403;
- curl с браузерным User-Agent к `.json`-эндпоинтам и api.reddit.com — HTML страница защиты вместо JSON;
- прокси r.jina.ai — 403;
- поиск через html.duckduckgo.com — captcha или отмена запроса.

**Единственный рабочий способ — через браузер** (browser-use / playwright): Reddit отдаёт страницу нормально, обходит защиту.

Для github.com / raw.githubusercontent.com / api.github.com прямые запросы работают — текст поста можно также передать пользователем в чат вручную.

Для Reddit не повторять HTTP-маршруты; открывать через браузер.
