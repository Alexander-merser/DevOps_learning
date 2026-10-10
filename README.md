# 🚀 DevOps Learning Repository

Учебный репозиторий для системного освоения DevOps: от Linux и сетей до Kubernetes, IaC, CI/CD и Observability.

## 🎯 Цель

Собрать в одном месте практические материалы, примеры и упражнения, которые помогут:
- Понять фундамент (Linux, сети, Git, скрипты)
- Освоить контейнеризацию и оркестрацию
- Научиться строить CI/CD-пайплайны
- Управлять инфраструктурой как кодом (IaC)
- Работать с облаками и мониторингом
- Внедрять базовые практики безопасности

## 📚 Содержание

| # | Раздел | Описание |
|---|--------|----------|
| 01 | [Linux Basics](./01-linux-basics/) | Файлы, права, процессы, systemd |
| 02 | [Networking](./02-networking/) | OSI, TCP/IP, DNS, HTTP, troubleshooting |
| 03 | [Git](./03-git/) | Ветки, rebase, PR-флоу |
| 04 | [Scripting](./04-scripting/) | Bash и Python для автоматизации |
| 05 | [Containers](./05-containers/) | Docker, docker-compose |
| 06 | [Kubernetes](./06-kubernetes/) | Манифесты, деплой, сервисы |
| 07 | [CI/CD](./07-ci-cd/) | GitHub Actions, GitLab CI, Jenkins |
| 08 | [IaC](./08-iac/) | Terraform, Ansible |
| 09 | [Cloud](./09-cloud/) | AWS (и заготовки под Azure/GCP) |
| 10 | [Monitoring](./10-monitoring/) | Prometheus, Grafana, логи |
| 11 | [Security](./11-security/) | Секреты, TLS, RBAC |
| 12 | [Projects](./12-projects/) | Практические проекты |
| –  | [Resources](./resources/) | Книги и курсы |

## 🛠 Как использовать

1. Клонируй репозиторий:
   ```bash
   git clone https://github.com/<your-username>/devops-learning.git
   cd devops-learning
   ```

2. Установи pre-commit (рекомендуется):
   ```bash
   pip install pre-commit
   make pre-commit
   ```

3. Изучай разделы последовательно. В каждом есть `README.md` с теорией и примерами.

4. Запускай примеры локально (Docker, Terraform, Ansible требуют установки).

## ✅ Требования

- Linux / macOS / WSL2
- Docker ≥ 24
- Git ≥ 2.30
- Python ≥ 3.10
- Terraform ≥ 1.5 (для раздела IaC)
- kubectl + kind/minikube (для Kubernetes)

## 🤝 Как контрибьютить

См. [CONTRIBUTING.md](./CONTRIBUTING.md).

## 📄 Лицензия

MIT — см. [LICENSE](./LICENSE).
