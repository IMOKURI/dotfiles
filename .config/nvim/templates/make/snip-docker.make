#######################################################################################################################
# {{_input_:container_name}}
#######################################################################################################################
IMAGE_NAME := docker.io/imokuri123/{{_input_:container_name}}
IMAGE_TAG := v0.0.1

.PHONY: build
build: ## Build {{_input_:container_name}}.
	docker build -t $(IMAGE_NAME):$(IMAGE_TAG) -f Dockerfile .

.PHONY: push
push: ## Push {{_input_:container_name}}.
	docker push $(IMAGE_NAME):$(IMAGE_TAG)

.PHONY: run
run: ## Run shell in {{_input_:container_name}}.
	docker run -it --rm \
		--shm-size=16g \
		-v $(shell pwd):/work \
		-w /work \
		$(IMAGE_NAME):$(IMAGE_TAG) \
		sh

.PHONY: up
up: ## Start {{_input_:container_name}}.
	docker run -d --name {{_input_:container_name}} -p 10000:8000 \
		--shm-size=16g \
		--gpus '"device=0,1"' \
		-v $(XDG_CACHE_HOME):/root/.cache \
		$(IMAGE_NAME):$(IMAGE_TAG)

.PHONY: exec
exec: ## Exec {{_input_:container_name}}.
	docker exec -it {{_input_:container_name}} bash

.PHONY: down
down: ## Stop {{_input_:container_name}}.
	docker stop {{_input_:container_name}} || :
	docker rm {{_input_:container_name}} || :

.PHONY: ps
ps: ## Status {{_input_:container_name}}.
	docker ps -a -f name={{_input_:container_name}} || :

.PHONY: log
log: ## Log {{_input_:container_name}}.
	docker logs -f {{_input_:container_name}} || :
{{_cursor_}}
