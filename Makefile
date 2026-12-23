SOURCES := $(shell fd -e typ -E '_*.typ' -E static)
PAGES := $(SOURCES:%.typ=_site/%.html)
DEPS := $(SOURCES:%.typ=_deps/%.d)
SITEMAP := _deps/sitemap.txt

.PHONY: all
all: $(PAGES)

.PHONY: FORCE
FORCE:

$(SITEMAP): FORCE
	mkdir -p "$(@D)"
	printf '%s\n' $(sort $(PAGES:_site%=%)) > "$@.tmp"
	if cmp -s "$@.tmp" "$@"; then \
		rm -f "$@.tmp"; \
	else \
		mv "$@.tmp" "$@"; \
	fi

_site/%.html: %.typ $(SITEMAP)
	mkdir -p "$(@D)" "$(dir _deps/$*.d)"
	typst compile \
		--root . \
		--features html \
		--diagnostic-format short \
		--deps "_deps/$*.d" \
		--deps-format make \
		--pretty \
		--input "source=$<" \
		_page.typ "$@"

.PHONY: dev
dev: all
	uv run --with livereload python dev.py

.PHONY: clean
clean:
	rm -rf _site _deps

-include $(DEPS)