# 04. Scripting

Автоматизация — ключевой навык DevOps. Здесь примеры на Bash и Python.

## Bash

- [hello.sh](./bash/hello.sh) — базовый шаблон
- [backup.sh](./bash/backup.sh) — бэкап каталога с ротацией

## Python

- [healthcheck.py](./python/healthcheck.py) — проверка HTTP-эндпоинтов
- [requirements.txt](./python/requirements.txt)

## Запуск

```bash
chmod +x bash/hello.sh
./bash/hello.sh World

python3 -m venv .venv && source .venv/bin/activate
pip install -r python/requirements.txt
python python/healthcheck.py https://example.com
```
