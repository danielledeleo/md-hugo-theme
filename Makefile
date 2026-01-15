.PHONY: build clean test test-external help docker-build serve

THEME_DIR := $(shell pwd)
OUTPUT_DIR := $(THEME_DIR)/output
EXAMPLE_SITE := $(THEME_DIR)/exampleSite

DOCKER_IMAGE := md-hugo-theme
DOCKER_RUN := docker run --rm \
	-v $(THEME_DIR):/src/themes/md-hugo-theme \
	-v $(OUTPUT_DIR):/src/output \
	$(DOCKER_IMAGE)

# Default target
help:
	@echo "Markdown Export Hugo Theme"
	@echo ""
	@echo "Usage:"
	@echo "  make docker-build   Build the Docker image"
	@echo "  make build          Build exampleSite to output/"
	@echo "  make serve          Serve exampleSite locally"
	@echo "  make test           Build and display output for review"
	@echo "  make clean          Remove build artifacts"
	@echo ""
	@echo "External site testing:"
	@echo "  make test-external SITE=/path/to/hugo/site"
	@echo ""

# Build Docker image
docker-build:
	docker build -t $(DOCKER_IMAGE) .

# Build the example site
build: docker-build
	@mkdir -p $(OUTPUT_DIR)
	docker run --rm \
		-v $(THEME_DIR):/src/themes/md-hugo-theme \
		-v $(EXAMPLE_SITE):/src/site \
		-v $(OUTPUT_DIR):/src/output \
		$(DOCKER_IMAGE) \
		--source /src/site \
		--themesDir /src/themes \
		--theme md-hugo-theme \
		--destination /src/output \
		--cleanDestinationDir

# Build and show output
test: build
	@echo "=== Build complete. Output files: ==="
	@find $(OUTPUT_DIR) -name "*.md" | sort
	@echo ""
	@echo "=== Sample output (docs/shortcodes/index.md): ==="
	@cat $(OUTPUT_DIR)/docs/shortcodes/index.md 2>/dev/null || echo "File not found"

# Test against an external Hugo site
test-external: docker-build
ifndef SITE
	$(error SITE is required. Usage: make test-external SITE=/path/to/hugo/site)
endif
	@mkdir -p $(OUTPUT_DIR)/external
	docker run --rm \
		-v $(THEME_DIR):/src/themes/md-hugo-theme \
		-v $(SITE):/src/site \
		-v $(OUTPUT_DIR)/external:/src/output \
		$(DOCKER_IMAGE) \
		--source /src/site \
		--themesDir /src/themes \
		--theme md-hugo-theme \
		--destination /src/output \
		--cleanDestinationDir
	@echo "=== Build complete. Output in $(OUTPUT_DIR)/external ==="
	@find $(OUTPUT_DIR)/external -name "*.md" | head -20

# Serve the example site locally
serve: docker-build
	docker run --rm \
		-v $(THEME_DIR):/src/themes/md-hugo-theme \
		-v $(EXAMPLE_SITE):/src/site \
		-p 1313:1313 \
		$(DOCKER_IMAGE) \
		server \
		--source /src/site \
		--themesDir /src/themes \
		--theme md-hugo-theme \
		--bind 0.0.0.0

# Clean build artifacts
clean:
	rm -rf $(OUTPUT_DIR)
