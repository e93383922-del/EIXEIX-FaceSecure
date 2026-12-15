CC ?= cc
PKG_CONFIG ?= pkg-config
CFLAGS ?= -O2 -Wall -Wextra -Wpedantic
CPPFLAGS += $(shell $(PKG_CONFIG) --cflags libcurl)
LDLIBS += $(shell $(PKG_CONFIG) --libs libcurl)

.PHONY: all clean

all: question-ai

question-ai: main.c
	$(CC) $(CPPFLAGS) $(CFLAGS) -std=c11 -o $@ $< $(LDLIBS)

clean:
	rm -f question-ai
