SOURCES := $(shell fd -e typ -E '_*.typ')
# $(info SOURCES=$(SOURCES))
PAGES := $(SOURCES:.typ=.html)
# $(info PAGES=$(PAGES))

.PHONY: all
all: $(PAGES)

%.html: %.typ
	typst compile \
		--root . \
		--features html \
		--diagnostic-format short \
		--deps "$@.d" \
		--deps-format make \
		--pretty \
		--input "source=$<" \
		_page.typ "$@"

.PHONY: clean
clean:
	fd -t f '\.html(\.d)?$$' -X rm -f

-include $(PAGES:%=%.d)