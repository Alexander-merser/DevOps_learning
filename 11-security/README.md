# 11. Security

## Базовые практики

- Секреты — только в vault / secrets manager, не в Git.
- Минимальные привилегии (least privilege).
- Обновляй зависимости (Dependabot, Renovate).
- Сканируй образы (Trivy, Grype).
- SAST/DAST в CI.
- TLS везде.
- Ротация ключей.
- Аудит и логирование.

## Инструменты

| Задача | Инструмент |
|---|---|
| Секреты в Git | gitleaks, trufflehog |
| Уязвимости контейнеров | trivy, grype |
| Секреты в k8s | sealed-secrets, external-secrets |
| SAST | semgrep, sonarqube |
| IaC | checkov, tfsec |
| Runtime | falco |

## Практика

- Установи `gitleaks` и прогони по своему репозиторию.
- Добавь `trivy image` в CI для собранного образа.
