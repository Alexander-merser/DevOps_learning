# 10. Monitoring & Observability

## Три столпа

1. **Metrics** — числа во времени (Prometheus, CloudWatch).
2. **Logs** — события (Loki, ELK, CloudWatch Logs).
3. **Traces** — сквозные запросы (Jaeger, Tempo, OpenTelemetry).

## Prometheus

- [prometheus.yml](./prometheus/prometheus.yml)

Запуск через docker-compose:

```yaml
services:
  prometheus:
    image: prom/prometheus:latest
    ports: ["9090:9090"]
    volumes:
      - ./prometheus.yml:/etc/prometheus/prometheus.yml:ro
```

## Что мониторить

- Golden Signals: latency, traffic, errors, saturation
- USE: Utilization, Saturation, Errors (для ресурсов)
- RED: Rate, Errors, Duration (для сервисов)
