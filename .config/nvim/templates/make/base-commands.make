# SHELL := bash
# .SHELLFLAGS := -eu -o pipefail -c

.DEFAULT_GOAL := help
.PHONY: help
help: ## Show this help
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z0-9_-]+:.*?## / \
		{printf "\033[38;2;98;209;150m%-20s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

# .ONESHELL:
# .EXPORT_ALL_VARIABLES:
# NOW = $(shell date '+%Y%m%d-%H%M%S')

{{_cursor_}}
