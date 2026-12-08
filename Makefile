STOW := stow -t $(HOME) --no-folding

.PHONY: help bootstrap pkgs system profile stow unstow simulate
.NOTPARALLEL:

help: ## Show available targets
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_%-]+:.*?## / {printf "  %-10s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

bootstrap: pkgs system profile ## Run pkgs, system, and profile

pkgs: pkgs-pkgs ## Install base, desktop, and CLI packages

pkgs-%: ## Install pkglists/<name> (e.g. pkgs-gaming, pkgs-virt)
	awk '!/^ *#/ && NF' pkglists/$* | sort -u | yay -S --needed -

system: ## Install system/etc and enable services
	cd system && find etc -type f -exec sudo install -Dm644 -v {} /{} \;
	sudo usermod -aG keyd $(USER)
	sudo systemctl daemon-reload
	sudo systemctl enable --now keyd.service scx.service

profile: stow ## Link dotfiles and enable user services
	systemctl --user daemon-reload
	systemctl --user enable --now wob.socket 2>/dev/null || systemctl --user enable wob.socket

stow: ## Link home/ into $(HOME)
	$(STOW) -R home

unstow: ## Remove home/ symlinks
	$(STOW) -D home

simulate: ## Dry-run stow
	$(STOW) -nvR home
