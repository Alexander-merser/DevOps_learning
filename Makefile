.PHONY: help lint test clean pre-commit

help: ## Показать список доступных команд
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

lint: ## Запустить линтеры
	@echo "→ shellcheck"
	@command -v shellcheck >/dev/null 2>&1 && find . -name "*.sh" -exec shellcheck {} + || echo "shellcheck не установлен"
	@echo "→ ruff"
	@command -v ruff >/dev/null 2>&1 && ruff check . || echo "ruff не установлен"

test: ## Запустить тесты
	@echo "→ pytest"
	@command -v pytest >/dev/null 2>&1 && pytest -q || echo "pytest не установлен"

pre-commit: ## Установить и запустить pre-commit
	pre-commit install
	pre-commit run --all-files

clean: ## Очистить временные файлы
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name .pytest_cache -exec rm -rf {} + 2>/dev/null || true
	rm -rf .terraform 2>/dev/null || true
