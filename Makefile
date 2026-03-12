# =============================================================================
# Makefile – LiaScript CSS Provider
#
# Compiles SCSS sources into ready-to-use CSS files in dist/.
# Requires: npm install (installs Dart Sass locally via package.json)
# =============================================================================

SASS        := node_modules/.bin/sass
SASS_FLAGS  := --no-source-map
THEMES      := university vocational n8n
DIST        := dist

# Derive per-theme targets
CSS_TARGETS := $(patsubst %, $(DIST)/%.css, $(THEMES))

.PHONY: all clean install help

## Default: build all themes
all: install $(CSS_TARGETS)

## Install npm dependencies (Dart Sass)
install: node_modules/.bin/sass

node_modules/.bin/sass: package.json
	npm install

## Build a single theme: dist/<theme>.css
$(DIST)/%.css: src/themes/%.scss $(wildcard src/partials/_*.scss)
	@mkdir -p $(DIST)
	$(SASS) $(SASS_FLAGS) $<:$@

## Remove compiled CSS files
clean:
	rm -rf $(DIST)

## Show this help text
help:
	@echo "Available targets:"
	@echo "  all              Build all themes (default)"
	@echo "  install          Install npm dependencies"
	@echo "  dist/university.css  Build the university theme"
	@echo "  dist/vocational.css  Build the vocational theme"
	@echo "  dist/n8n.css     Build the n8n course theme"
	@echo "  clean            Remove dist/ directory"
