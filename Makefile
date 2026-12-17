COMPOSE ?= docker compose

# ドル記号や引用符を展開せず、コマンドをコンテナ側のシェルに渡す。
override RUN_COMMAND := $(value RUN_COMMAND)
export RUN_COMMAND

.PHONY: build run
build:
	$(COMPOSE) build project

run:
	@if [ -n "$$RUN_COMMAND" ]; then set -- /bin/bash -c "$$RUN_COMMAND"; fi; \
	exec $(COMPOSE) run --rm project "$$@"
