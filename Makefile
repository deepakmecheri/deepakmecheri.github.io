SOURCES := $(shell fd -e typ)
# $(info SOURCES=$(SOURCES))
PAGES := $(SOURCES:.typ=.html)
# $(info PAGES=$(PAGES))

.PHONY: all
all: $(PAGES)

%.html: %.typ
	typst compile --root . --features html --diagnostic-format short --deps "$@.d" --deps-format make --pretty "$<" "$@"

-include $(PAGES:%=%.d)