# the SHELL defaults to /bin/sh which may vary depending on OS
SHELL=/bin/bash
# quiet calling of make internally
MAKEFLAGS += --no-print-directory

DOCKER_CONSOLE_NAME ?= dezi-app-console
DOCKER_IMG ?= dezi-app
DOCKER_TAG ?= latest

.PHONY: help
help: ## View this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-24s\033[0m %s\n", $$1, $$2}'

.PHONY: start
start: ## Build docker image and run it
	docker compose up -d

.PHONY: stop
stop: ## Stop running docker container
	docker compose down

.PHONY: console
console:  ## Opens a one-off console -- see attach for connecting to running container
	docker run -p 5000:5000 -v $(PWD):/app \
    --rm --name $(DOCKER_CONSOLE_NAME) -it \
    $(DOCKER_IMG) bash

.PHONY: build
build: ## Build docker image
	docker build $(BUILD_OPTS) -t $(DOCKER_IMG):$(DOCKER_TAG) . 

.PHONY: upload
upload: ## Push latest build to docker.io
	docker tag $(DOCKER_IMG) $(DOCKER_USER)/$(DOCKER_IMG):$(DOCKER_TAG)
	docker push $(DOCKER_USER)/$(DOCKER_IMG):$(DOCKER_TAG)
