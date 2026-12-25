# Path to the infra repo (has bin/deploy-static); override with make INFRA=...
INFRA ?= $(HOME)/repos/production

.PHONY: dev
dev:
	python3 -m http.server -d public/ -b 0.0.0.0 3000

.PHONY: deploy
deploy:
	$(INFRA)/bin/deploy-static ephjos.com public

.PHONY: update
update:
	python3 update.py
