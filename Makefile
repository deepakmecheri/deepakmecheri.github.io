SOURCES := $(shell fd -e typ -E '_*.typ' -E static)
PAGES := $(SOURCES:%.typ=_site/%.html)
DEPS := $(SOURCES:%.typ=_deps/%.d)

.PHONY: all
all: $(PAGES)

_site/%.html: %.typ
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

.PHONY: clean
clean:
	rm -rf _site _deps

-include $(DEPS)