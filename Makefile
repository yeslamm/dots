STOW := stow -t $(HOME) --no-folding

.PHONY: simulate bootstrap pkgs system stow unstow
.NOTPARALLEL:

simulate:
	$(STOW) -nvR home

bootstrap: pkgs system stow
	systemctl --user enable --now wob.socket 2>/dev/null || systemctl --user enable wob.socket

pkgs: pkgs-pkgs

pkgs-%: pkglists/%
	awk '!/^ *#/ && NF' $< | sort -u | yay -S --needed -

system:
	cd system && find etc -type f -exec sudo install -Dm644 -v {} /{} \;
	sudo usermod -aG keyd $(USER)
	sudo systemctl daemon-reload
	sudo systemctl enable --now keyd.service scx_loader.service

stow:
	$(STOW) -R home

unstow:
	$(STOW) -D home
