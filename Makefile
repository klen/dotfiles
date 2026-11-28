# Makefile for home config
all: update ansible stow

.PHONY: help
# target: help - Display callable targets
help:
	@egrep "^# target:" [Mm]akefile

.PHONY: update
# target: update - Setup the system with ansible
update:
	@git fetch origin
	@git rebase origin/main
	@git submodule update --init

.PHONY: ansible
# target: ansible - Setup the system with ansible
ansible:
	@command -v ansible-playbook || make ansible-install
	@ansible-playbook -i inventory install/playbook.yml -c local -k

.PHONY: server
# target: server - Setup macOS server profile
server:
	@command -v ansible-playbook || make ansible-install
	@ansible-playbook -i inventory install/server.mac.yml -c local -K

desktop:
	@command -v ansible-playbook || make ansible-install
	@ansible-playbook -i inventory install/desktop.yml -c local

.PHONY: ansible-install
ansible-install:
	@command -v apt-get && sudo apt-get install ansible -y --force-yes || true
	@command -v yum && sudo yum install ansible || true
	@command -v brew && brew install ansible || true

.PHONY: epel
epel:
	wget http://dl.fedoraproject.org/pub/epel/7/x86_64/e/epel-release-7-2.noarch.rpm
	sudo rpm -Uvh epel-release-7*.rpm

# Every top-level dir is a Stow package: install/, langs/ and terminals/ opt out via
# .stow-local-ignore, node_modules/ is scratch. langs/ and terminals/ are stow dirs of
# their own, with one package per language / terminal emulator.
STOW_PKGS = $(filter-out node_modules,$(patsubst %/,%,$(wildcard */)))
LANG_PKGS = $(patsubst langs/%/,%,$(wildcard langs/*/))
TERM_PKGS = $(patsubst terminals/%/,%,$(wildcard terminals/*/))
STOW_CMD = stow -v -t $(HOME)
.PHONY: stow
stow:
	@for f in .bashrc .bash_profile; do if [ -e "$(HOME)/$$f" ] && [ ! -L "$(HOME)/$$f" ]; then mv -f "$(HOME)/$$f" "$(HOME)/$$f.bak"; fi; done
	@$(STOW_CMD) $(STOW_PKGS)
	@$(STOW_CMD) -d langs $(LANG_PKGS)
	@$(STOW_CMD) -d terminals $(TERM_PKGS)

.PHONY: unstow
unstow:
	@$(STOW_CMD) -D $(STOW_PKGS)
	@$(STOW_CMD) -D -d langs $(LANG_PKGS)
	@$(STOW_CMD) -D -d terminals $(TERM_PKGS)

.PHONY: eslint
eslint:
	cd $(HOME) && npm install \
		eslint-plugin-prettier eslint-plugin-unicorn eslint-plugin-import \
		eslint-config-airbnb-base eslint-config-prettier eslint-config-airbnb-typescript
