.DEFAULT_GOAL := help
SHELL := /bin/bash

.PHONY: help dev down logs lint

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-8s\033[0m %s\n", $$1, $$2}'

dev: ## Start the local preview at http://localhost:8080
	docker compose up --build -d
	@echo "→ http://localhost:8080"

down: ## Stop the local preview
	docker compose down

logs: ## Tail nginx logs
	docker compose logs -f landing

lint: ## Lint index.html with htmlhint (requires npx)
	npx --yes htmlhint index.html
