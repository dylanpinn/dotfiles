.POSIX:

.PHONY: all \
	check \
	check-lua \
	check-prettier \
	dump-brew \
	format \
	format-bash \
	format-lua \
	format-prettier \
	format-sh \
	install \
	install-bash \
	install-bin \
	install-brew \
	install-git \
	install-ghostty \
	install-jj \
	install-mise \
	install-npm \
	install-nvim \
	install-sh \
	install-tmux \
	install-vale \
	install-vim \
	install-work \
	lint \
	lint-bash \
	lint-lua \
	lint-sh \
	lint-vim

XDG_CACHE_HOME ?= $(HOME)/.cache
XDG_CONFIG_HOME ?= $(HOME)/.config
XDG_DATA_HOME ?= $(HOME)/.local/share
XDG_STATE_HOME ?= $(HOME)/.local/state

NAME ?= 'Dylan Pinn'
SSH_SIGN_PROGRAM ?= /Applications/1Password.app/Contents/MacOS/op-ssh-sign

BINS = bin/eslint-changed \
	   bin/git-remove-merged-local \
       bin/git-stats-loc

BREWFILE = homebrew/$(PROFILE).Brewfile
BREW_STAMP = $(XDG_STATE_HOME)/brew/$(PROFILE).stamp

all: git/config \
	$(BINS)

check: check-lua \
	check-prettier

check-lua:
	sh check/lua.sh

check-prettier:
	npm run format:check

format: format-bash \
	format-lua \
	format-prettier \
	format-sh

format-bash:
	sh format/bash.sh

format-lua:
	sh format/lua.sh

format-prettier:
	npm run format

format-sh:
	sh format/sh.sh

git/config: git/config.m4
	m4 \
		--define=NAME="$(NAME)" \
		--define=EMAIL="$(EMAIL)" \
		--define=SIGNING_KEY="$(SIGNING_KEY)" \
		--define=SSH_SIGN_PROGRAM="$(SSH_SIGN_PROGRAM)" \
		git/config.m4 > $@

# Dump the currently installed Homebrew packages into the profile's Brewfile.
dump-brew:
	brew bundle dump --force --file=homebrew/$(PROFILE).Brewfile

install: install-bash \
	install-bin \
	install-brew \
	install-git \
	install-ghostty \
	install-jj \
	install-mise \
	install-npm \
	install-nvim \
	install-tmux \
	install-vim

install-bash: lint-bash install-sh
	cp -p -- bash/bash_profile $(HOME)/.bash_profile
	cp -p -- bash/bashrc $(HOME)/.bashrc
	mkdir -p -- $(HOME)/.bashrc.d
	cp -p -- bash/bashrc.d/* $(HOME)/.bashrc.d/
	mkdir -p -- $(XDG_STATE_HOME)/bash

install-bin:
	mkdir -p $(HOME)/.local/bin
	cp -p -- $(BINS) $(HOME)/.local/bin/

install-git: git/config
	mkdir -p -- $(XDG_CONFIG_HOME)/git
	cp -p -- git/config $(XDG_CONFIG_HOME)/git/config
	cp -p -- git/ignore $(XDG_CONFIG_HOME)/git/ignore

install-ghostty:
	mkdir -p -- $(XDG_CONFIG_HOME)/ghostty
	cp -p -- ghostty/config $(XDG_CONFIG_HOME)/ghostty/config
	if [ ! -d "$(XDG_CONFIG_HOME)/ghostty/themes" ]; then \
		git clone https://github.com/catppuccin/ghostty.git /tmp/ghostty; \
		mv -f /tmp/ghostty/themes $(XDG_CONFIG_HOME)/ghostty/; \
		rm -rf /tmp/ghostty; \
	fi

install-jj: install-git
	mkdir -p -- $(XDG_CONFIG_HOME)/jj
	cp -p -- jj/config.toml $(XDG_CONFIG_HOME)/jj/config.toml

install-mise: install-bash
	cp -p -- mise/bashrc.d/* $(HOME)/.bashrc.d/
	mkdir -p -- $(XDG_CONFIG_HOME)/mise
	cp -p -- mise/config.toml $(XDG_CONFIG_HOME)/mise/config.toml

install-npm:
	mkdir -p -- $(XDG_CONFIG_HOME)/npm
	cp -pR -- npm/npmrc $(XDG_CONFIG_HOME)/npm/npmrc
	cp -p -- npm/profile.d/* $(HOME)/.profile.d/

install-nvim: lint-lua
	mkdir -p -- $(XDG_CONFIG_HOME)/nvim
	cp -pR -- nvim/ $(XDG_CONFIG_HOME)/nvim/

install-sh: lint-sh
	cp -p -- sh/profile $(HOME)/.profile
	mkdir -p -- $(HOME)/.profile.d/
	cp -p -- sh/profile.d/* $(HOME)/.profile.d/

install-tmux:
	mkdir -p -- $(XDG_CONFIG_HOME)/tmux
	cp -p -- tmux/tmux.conf $(XDG_CONFIG_HOME)/tmux/tmux.conf

install-vale:
	mkdir -p -- $(XDG_CONFIG_HOME)/vale
	cp -p -- vale/vale.ini $(XDG_CONFIG_HOME)/vale/.vale.ini

VIMDIR = $(XDG_CONFIG_HOME)/vim

install-vim: lint-vim
	mkdir -p -- $(VIMDIR)
	mkdir -p -- $(XDG_STATE_HOME)/vim/{backup,swap,undo}
	cp -p -- vim/vimrc $(VIMDIR)/vimrc
	cp -pR -- vim/after \
		vim/autoload \
		vim/compiler \
		vim/ftdetect \
		vim/plugin \
		$(VIMDIR)

install-work: install-bash install-sh
	cp -p -- work/bashrc.d/* $(HOME)/.bashrc.d/
	cp -p -- work/profile.d/* $(HOME)/.profile.d/

# Only run brew bundle when the profile's Brewfile has changed (or the installed
# copy is missing). A per-profile stamp file records the last successful run.
$(HOME)/.Brewfile: $(BREWFILE)
	cp -R -- $(BREWFILE) $@

$(BREW_STAMP): $(HOME)/.Brewfile
	mkdir -p -- $(XDG_STATE_HOME)/brew
	brew bundle --global --verbose
	touch $@

install-brew: $(BREW_STAMP)
	cp -p -- homebrew/profile.d/* $(HOME)/.profile.d/

lint: check\
	lint-bash \
	lint-lua \
	lint-sh \
	lint-vim

lint-bash:
	sh lint/bash.sh

lint-lua: check-lua
	sh lint/lua.sh

lint-sh:
	sh lint/sh.sh

lint-vim:
	sh lint/vim.sh
