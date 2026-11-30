.PHONY: build push run builder
IMAGE := ghcr.io/sepkeuchenius/sep-dev
PLATFORMS := linux/amd64,linux/arm64
BUILDER := sepdev

builder:
	docker buildx inspect $(BUILDER) >/dev/null 2>&1 || docker buildx create --name $(BUILDER) --driver docker-container
	docker buildx use $(BUILDER)

build: builder
	docker buildx build --builder $(BUILDER) --platform "$(PLATFORMS)" -t "$(IMAGE)" --output type=cacheonly .

push: builder
	docker buildx build --builder $(BUILDER) --platform "$(PLATFORMS)" -t "$(IMAGE)" --push .

run:
	docker buildx build -t "$(IMAGE)" --load .
	docker run --rm -p 3000:3000 "$(IMAGE)"
