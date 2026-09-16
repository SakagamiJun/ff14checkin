.PHONY: all build test tidy fmt clean package help

BINARY := bin/ff14checkin

VERSION ?= $(shell git describe --tags --always --dirty 2>/dev/null || echo "dev")
GIT_COMMIT ?= $(shell git rev-parse --short HEAD 2>/dev/null || echo "unknown")
BUILD_DATE ?= $(shell date -u +"%Y-%m-%dT%H:%M:%SZ")

LDFLAGS := -s -w \
	-X main.version=$(VERSION) \
	-X main.commit=$(GIT_COMMIT) \
	-X main.date=$(BUILD_DATE)

all: build

build:
	@mkdir -p bin
	go build -ldflags "$(LDFLAGS)" -o $(BINARY) .

test:
	go test -v -race ./...

tidy:
	go mod tidy
	go mod verify

fmt:
	go fmt ./...

clean:
	rm -rf bin dist

package:
	./scripts/package.sh

help:
	@echo "Available targets:"
	@echo "  make build    - Build binary into bin/ff14checkin"
	@echo "  make test     - Run test suites with race detector"
	@echo "  make tidy     - Tidy and verify go modules"
	@echo "  make fmt      - Format Go source code"
	@echo "  make clean    - Remove build and distribution artifacts"
	@echo "  make package  - Package distribution archives"
