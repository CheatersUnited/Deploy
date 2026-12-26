.PHONY: update build

update:
	git submodule update --init --remote
	git add Hexolium Nucleus Lattice
	git diff --cached --quiet || git commit --message "chore: update the services"

build:
	SERVICE_PASSWORD_POSTGRES=unused SERVICE_PASSWORD_64_TOKEN=unused docker compose build
