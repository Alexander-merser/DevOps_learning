# 12. Projects

Практические проекты для закрепления материала. Иди по возрастанию сложности.

| #  | Проект | Сложность | Время | Навыки |
|----|--------|-----------|-------|--------|
| 01 | [CI/CD pipeline](./project-01-cicd-pipeline.md) | 🟢🟡 | 4–6 ч | Git, Docker, GitHub Actions, k8s |
| 02 | [Static site + IaC](./project-02-static-site-iac.md) | 🟢🟡 | 4–6 ч | Terraform, AWS/LocalStack, CI |
| 03 | [Observability on K8s](./project-03-k8s-observability.md) | 🟡 | 6–8 ч | Kubernetes, Prometheus, Grafana, Helm |
| 04 | [GitOps with Argo CD](./project-04-gitops-argocd.md) | 🟡 | 4–6 ч | k8s, Argo CD, Git-флоу |
| 05 | [Blue/Green deploy](./project-05-blue-green-deploy.md) | 🟡 | 4–6 ч | Docker, nginx, Bash, CI |
| 06 | [Server provisioning (Ansible)](./project-06-ansible-provisioning.md) | 🟡 | 5–7 ч | Ansible, Linux, systemd |
| 07 | [Log aggregation (Loki)](./project-07-log-aggregation.md) | 🟡 | 4–5 ч | Loki, Promtail, Grafana, Docker |
| 08 | [Security scanning in CI](./project-08-security-in-ci.md) | 🟡 | 3–5 ч | gitleaks, Trivy, Semgrep, CI |
| 09 | [Backup & restore automation](./project-09-backup-restore.md) | 🟡🔴 | 5–7 ч | Bash, Postgres, MinIO/S3, cron |
| 10 | [Multi-env Terraform](./project-10-multi-env-terraform.md) | 🔴 | 8–10 ч | Terraform modules, workspaces, remote state |

## 🧭 Как подходить к проекту

1. Прочитай цель и критерии готовности.
2. Разбей на шаги и веди `README.md` проекта в своей ветке.
3. Коммить часто, маленькими шагами.
4. По завершении — прогони `terraform destroy` / `kind delete cluster` / удали ресурсы.
5. Напиши короткий retro: что пошло не так, что узнал.

## 🏆 После всех проектов

Ты будешь уметь:
- Поднимать инфраструктуру с нуля через код
- Строить пайплайны с тестами и безопасностью
- Разворачивать и наблюдать сервисы в k8s
- Делать деплои с возможностью отката
- Организовывать бэкапы и проверять их
