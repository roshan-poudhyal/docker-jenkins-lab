IMAGE_NAME ?= docker-jenkins-lab
TAG ?= latest
REGISTRY ?=

.PHONY: help build run build-and-run tag push clean

help:
	@echo "Targets:"
	@echo "  make build         Build Docker image ($(IMAGE_NAME):$(TAG))"
	@echo "  make run           Run container (maps 3000:3000)"
	@echo "  make build-and-run Build then run (maps 3000:3000)"
	@echo "  make tag           Tag image for a registry (set REGISTRY)"
	@echo "  make push          Push image to registry (set REGISTRY and credentials)"
	@echo "  make clean         Remove local image"

build:
	docker build -t $(IMAGE_NAME):$(TAG) .

run:
	docker run -d -p 3000:3000 --name $(IMAGE_NAME)-run $(IMAGE_NAME):$(TAG)

build-and-run: build run

tag:
	if [ -z "$(REGISTRY)" ]; then \
		echo "REGISTRY not set. Example: make REGISTRY=myregistry.example.com tag"; exit 1; \
	else \
		docker tag $(IMAGE_NAME):$(TAG) $(REGISTRY)/$(IMAGE_NAME):$(TAG); \
		echo "Tagged $(REGISTRY)/$(IMAGE_NAME):$(TAG)"; \
	fi

push: tag
	docker push $(REGISTRY)/$(IMAGE_NAME):$(TAG)

clean:
	docker rm -f $(IMAGE_NAME)-run || true
	docker rmi $(IMAGE_NAME):$(TAG) || true
