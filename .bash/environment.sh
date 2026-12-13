#!/bin/bash

# aws
export AWS_PROFILE="default"

# claude
export CLAUDE_CODE_PLUGIN_DIRS="${HOME}/.agents"

# fzf
export FZF_DEFAULT_OPTS="--bind='ctrl-k:kill-line' --layout=reverse --popup=80%"
export FZF_ALT_C_COMMAND="find ${HOME}/github.com -mindepth 2 -maxdepth 2 -type d"

# go
export PATH="${PATH}:/usr/local/go/bin"
export PATH="${PATH}:${HOME}/go/bin"

# krew
export PATH="${PATH}:${KREW_ROOT:-$HOME/.krew}/bin"

# kubectl
export KUBECTL_EXTERNAL_DIFF="diff -u -N --color=auto"

# python
export PIPENV_VENV_IN_PROJECT="true"

# XDG Base Directory
export XDG_CONFIG_HOME="${HOME}/.config"
export PATH="${PATH}:${HOME}/.local/bin"
