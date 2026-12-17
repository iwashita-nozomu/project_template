export RUN_IMAGE ?= project-template:dependencies

.PHONY: build
build:
	docker build -f docker/Dockerfile -t "$$RUN_IMAGE" .
