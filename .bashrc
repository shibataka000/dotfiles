#!/bin/bash

# source other files
TOPLEVEL="$(git -C "$(dirname "$(realpath "${BASH_SOURCE[0]}")")" rev-parse --show-toplevel)"
source ${TOPLEVEL}/.bash/environment.sh
source ${TOPLEVEL}/.bash/functions.sh
source ${TOPLEVEL}/.bash/aliases.sh
source ${TOPLEVEL}/.bash/completion.sh

# fzf
if [ $(command -v fzf) ]; then
    eval "$(fzf --bash)"
fi

# direnv
if [ $(command -v direnv) ]; then
    eval "$(direnv hook bash)"
fi

# starship
if [ $(command -v starship) ]; then
    eval "$(starship init bash)"
fi
