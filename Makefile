COMPOSE ?= docker compose
BASE_COMPOSE := -f compose.yaml
SSH_COMPOSE = $(if $(filter 1,$(SSH)),-f docker/compose.ssh.yml)

# ドル記号や引用符を展開せず、コマンドをコンテナ側のシェルに渡す。
override RUN_COMMAND := $(value RUN_COMMAND)
export RUN_COMMAND

.PHONY: build run
build:
	$(COMPOSE) $(BASE_COMPOSE) build project

run:
	@if [ -n "$$RUN_COMMAND" ]; then set -- /bin/bash -c "$$RUN_COMMAND"; fi; \
	exec $(COMPOSE) $(BASE_COMPOSE) $(SSH_COMPOSE) run --rm project "$$@"
