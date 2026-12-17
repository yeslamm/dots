STOW := stow -t $(HOME) --no-folding

.PHONY: simulate bootstrap system stow unstow
.NOTPARALLEL:

simulate:
	$(STOW) -nvR home

bootstrap: system stow

system:
	cd system && find etc -type f -exec sudo install -Dm644 -v {} /{} \;
	sudo usermod -aG keyd $(USER)
	sudo systemctl daemon-reload
	sudo systemctl enable --now keyd.service scx_loader.service

stow:
	$(STOW) -R home

unstow:
	$(STOW) -D home
