.DEFAULT_GOAL := build
.SUFFIXES:
.NOTPARALLEL:

export RUN_IMAGE ?= project-template:dependencies
export RUN_ARGS = $(ARGS)
export RUN_FILE = $(FILE)

.PHONY: build run
build:
	docker build -f docker/Dockerfile -t "$$RUN_IMAGE" .

run:
	$(if $(strip $(FILE)),,$(error use make run FILE=<path-or-unique-filename>))
	@sh tools/run_file.sh
