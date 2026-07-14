.PHONY: setup render watch

setup: ## install pinned deps and enable git hooks
	uv sync
	git config core.hooksPath .githooks

render: ## render the resume to output/
	uv run rendercv render resume.yaml

watch: ## re-render on save
	uv run rendercv render resume.yaml --watch
