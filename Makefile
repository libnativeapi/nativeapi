.PHONY: status sync bump

# Working-tree status of this repository and every submodule
status:
	@echo "== workspace ($$(git branch --show-current))"; git status --short --ignore-submodules=all
	@git submodule foreach --quiet 'echo "== $$name ($$(git branch --show-current))"; git status --short'

# Fast-forward core to origin/main
sync:
	git submodule update --remote --merge core

# Stage an updated core pointer
bump:
	git add core
	@git status --short

# Sync CrossSwift and DazzUI to the published NativeAPI Git revision.
# Use ARGS=--check to inspect or ARGS=--push to commit and push both.
.PHONY: sync-downstream
sync-downstream:
	python3 tools/sync_downstream.py $(ARGS)
