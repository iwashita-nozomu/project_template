COMPOSE ?= docker compose
export RUN_FILE := $(value FILE)

.PHONY: build run
build:
	$(COMPOSE) build project

run:
	@if [ -z "$$RUN_FILE" ]; then exec $(COMPOSE) run --rm project; fi; \
	exec $(COMPOSE) run --rm project /bin/bash -ec '\
	  path=$$(realpath -e --relative-to=. -- "$$1"); \
	  case "$$path" in ..|../*) echo "FILE はクローン内のパスを指定してください。" >&2; exit 2;; esac; \
	  if [ -d "$$path" ]; then \
	    build="workspace/build/$$path"; \
	    cmake -S "./$$path" -B "$$build"; \
	    exec cmake --build "$$build" --target run; \
	  fi; \
	  case "$$path" in *.py) exec python3 "./$$path";; esac; \
	  echo "FILE にはディレクトリか .py ファイルを指定してください。" >&2; exit 2' -- "$$RUN_FILE"
