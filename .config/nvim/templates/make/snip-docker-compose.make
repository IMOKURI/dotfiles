#######################################################################################################################
# {{_input_:project_name}}
#######################################################################################################################
PROJECT_NAME := {{_input_:project_name}}

.PHONY: build
build: ## Build {{_input_:project_name}}.
	docker compose build

.PHONY: pull
pull: ## Pull {{_input_:project_name}}.
	docker compose pull

.PHONY: up
up: ## Start {{_input_:project_name}}.
	docker compose -p $(PROJECT_NAME) up -d

.PHONY: down
down: ## Stop {{_input_:project_name}}.
	docker compose -p $(PROJECT_NAME) down

.PHONY: ps
ps: ## Status {{_input_:project_name}}.
	docker compose -p $(PROJECT_NAME) ps

.PHONY: log
log: ## Log {{_input_:project_name}}.
	docker compose -p $(PROJECT_NAME) logs -f
{{_cursor_}}
