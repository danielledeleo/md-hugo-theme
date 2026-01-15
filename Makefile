.PHONY: build clean test test-external help

THEME_DIR := $(shell pwd)
OUTPUT_DIR := $(THEME_DIR)/output
EXAMPLE_SITE := $(THEME_DIR)/exampleSite

# Default target
help:
	@echo "Markdown Export Hugo Theme"
	@echo ""
	@echo "Usage:"
	@echo "  make build          Build exampleSite to output/"
	@echo "  make test           Build and display output for review"
	@echo "  make clean          Remove build artifacts"
	@echo ""
	@echo "External site testing:"
	@echo "  make test-external SITE=/path/to/hugo/site"
	@echo ""

# Build the example site
build:
	@mkdir -p $(OUTPUT_DIR)
	cd $(EXAMPLE_SITE) && hugo \
		--themesDir $(THEME_DIR)/.. \
		--theme md-hugo-theme \
		--destination $(OUTPUT_DIR) \
		--cleanDestinationDir

# Build and show output
test: build
	@echo "=== Build complete. Output files: ==="
	@find $(OUTPUT_DIR) -name "*.md" | sort
	@echo ""
	@echo "=== Sample output (docs/shortcodes/index.md): ==="
	@cat $(OUTPUT_DIR)/docs/shortcodes/index.md 2>/dev/null || echo "File not found"

# Test against an external Hugo site
test-external:
ifndef SITE
	$(error SITE is required. Usage: make test-external SITE=/path/to/hugo/site)
endif
	@mkdir -p $(OUTPUT_DIR)/external
	cd $(SITE) && hugo \
		--themesDir $(THEME_DIR)/.. \
		--theme md-hugo-theme \
		--destination $(OUTPUT_DIR)/external \
		--cleanDestinationDir
	@echo "=== Build complete. Output in $(OUTPUT_DIR)/external ==="
	@find $(OUTPUT_DIR)/external -name "*.md" | head -20

# Clean build artifacts
clean:
	rm -rf $(OUTPUT_DIR)
