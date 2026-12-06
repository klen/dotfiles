# Makefile for home config
all: update ansible stow

.PHONY: help
# target: help - Display callable targets
help:
	@egrep "^# target:" [Mm]akefile

.PHONY: update
# target: update - Update the repository and submodules
update:
	@git pull --rebase origin main
	@git submodule update --init --recursive

PLAYBOOK = base.yml

.PHONY: ansible
# target: ansible - Setup the system with ansible
ansible:
	@command -v ansible-playbook >/dev/null 2>&1 || $(MAKE) ansible-install
	@ansible-playbook -v -i inventory install/$(PLAYBOOK) -c local -K

.PHONY: ansible-install
# target: ansible-install - Install Ansible if not present
ansible-install:
	@if command -v apt-get >/dev/null 2>&1; then \
		sudo apt-get update && sudo apt-get install -y ansible-core; \
	elif command -v dnf >/dev/null 2>&1; then \
		sudo dnf install -y ansible; \
	elif command -v yum >/dev/null 2>&1; then \
		sudo yum install -y ansible; \
	elif command -v brew >/dev/null 2>&1; then \
		brew install ansible; \
	else \
		echo "Не найден поддерживаемый менеджер пакетов" >&2; \
		echo "Установите Ansible вручную и повторите команду" >&2; \
		exit 1; \
	fi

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

.PHONY: server
# target: server - Setup macOS server profile
mac-server:
	$(MAKE) ansible PLAYBOOK=mac-server.yml

.PHONY: desktop
# target: desktop - Setup macOS desktop profile
desktop:
	$(MAKE) ansible PLAYBOOK=desktop.yml
