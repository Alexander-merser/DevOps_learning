# 05. Containers

## Что изучить

- Зачем контейнеры, отличия от VM
- Образы, слои, registry
- `Dockerfile`: multi-stage, кэш, best practices
- `docker run`, `exec`, `logs`, `inspect`
- Тома и сети
- `docker compose`
- Ресурсные лимиты

## Пример

- [Dockerfile](./docker/Dockerfile) — минимальный образ Python
- [docker-compose.yml](./docker/docker-compose.yml) — приложение + Redis
- [app/app.py](./docker/app/app.py) — простое Flask-приложение

## Запуск

```bash
cd docker
docker compose up --build
curl http://localhost:8080
```
