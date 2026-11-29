GO ?= go
BUILDER ?= kube-vm-builder
OUTDIR ?= bin
PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
DESTDIR ?=
INSTALL ?= install
LDFLAGS ?=

.PHONY: all build test vet install clean

all: build

build:
	$(GO) build -ldflags "$(LDFLAGS)" -o "$(OUTDIR)/$(BUILDER)" ./cmd/kube-vm-builder

# Several tests need a root-owned ancestor directory with safe permissions
# and will fail when run unprivileged from a user-owned checkout.
test:
	$(GO) test ./...

vet:
	$(GO) vet ./...

install:
	$(INSTALL) -d "$(DESTDIR)$(BINDIR)"
	$(INSTALL) -m 0755 "$(OUTDIR)/$(BUILDER)" "$(DESTDIR)$(BINDIR)/$(BUILDER)"

clean:
	rm -f "$(OUTDIR)/$(BUILDER)"
