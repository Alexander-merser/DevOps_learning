# Contributing

Спасибо за интерес к проекту!

## Как предложить изменение

1. Форкни репозиторий.
2. Создай ветку: `git checkout -b feature/amazing-idea`.
3. Внеси изменения, следуй стилю соседних файлов.
4. Прогони линтеры: `make lint`.
5. Сделай коммит в стиле Conventional Commits: `feat: add k8s probes example`.
6. Отправь ветку и открой Pull Request.

## Стиль

- Markdown: 80–100 символов в строке, заголовки через `#`.
- Скрипты: `#!/usr/bin/env bash` + `set -euo pipefail`.
- YAML: 2 пробела, без табов.
- Terraform: `terraform fmt`.
