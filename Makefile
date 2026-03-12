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
VERSION_FILE := VERSION

# Derive per-theme targets
CSS_TARGETS := $(patsubst %, $(DIST)/%.css, $(THEMES))

.PHONY: all clean install help bump-patch bump-minor bump-major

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

## Bump the patch version automatically (e.g., 1.0.3 → 1.0.4)
## This is also done by CI on every push to main that changes src/
bump-patch:
	@VERSION=$$(cat $(VERSION_FILE)); \
	MAJOR=$$(echo $$VERSION | cut -d. -f1); \
	MINOR=$$(echo $$VERSION | cut -d. -f2); \
	PATCH=$$(echo $$VERSION | cut -d. -f3); \
	NEW_VERSION="$$MAJOR.$$MINOR.$$((PATCH + 1))"; \
	echo "$$NEW_VERSION" > $(VERSION_FILE); \
	echo "Version bumped: $$VERSION → $$NEW_VERSION"

## Bump the minor version and reset patch (e.g., 1.0.3 → 1.1.0)
## Set this manually before pushing to trigger a minor release
bump-minor:
	@VERSION=$$(cat $(VERSION_FILE)); \
	MAJOR=$$(echo $$VERSION | cut -d. -f1); \
	MINOR=$$(echo $$VERSION | cut -d. -f2); \
	NEW_VERSION="$$MAJOR.$$((MINOR + 1)).0"; \
	echo "$$NEW_VERSION" > $(VERSION_FILE); \
	echo "Version bumped: $$VERSION → $$NEW_VERSION"

## Bump the major version and reset minor and patch (e.g., 1.2.3 → 2.0.0)
## Set this manually before pushing to trigger a major release
bump-major:
	@VERSION=$$(cat $(VERSION_FILE)); \
	MAJOR=$$(echo $$VERSION | cut -d. -f1); \
	NEW_VERSION="$$((MAJOR + 1)).0.0"; \
	echo "$$NEW_VERSION" > $(VERSION_FILE); \
	echo "Version bumped: $$VERSION → $$NEW_VERSION"

## Show this help text
help:
	@echo "Available targets:"
	@echo "  all              Build all themes (default)"
	@echo "  install          Install npm dependencies"
	@echo "  dist/university.css  Build the university theme"
	@echo "  dist/vocational.css  Build the vocational theme"
	@echo "  dist/n8n.css         Build the n8n course theme"
	@echo "  clean            Remove dist/ directory"
	@echo "  bump-patch       Bump patch version (e.g., 1.0.3 → 1.0.4)"
	@echo "  bump-minor       Bump minor version (e.g., 1.0.3 → 1.1.0)"
	@echo "  bump-major       Bump major version (e.g., 1.2.3 → 2.0.0)"
