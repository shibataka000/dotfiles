#!/bin/bash

# Change repository.
cr() {
    cd "$(find "${HOME}/github.com" -mindepth 2 -maxdepth 2 -type d | fzf)" || return
}

# Compare manifests built by kustomize from two different references in a github repository.
kdiff() {
    [[ $# == 3 ]] || return 1
    local url="${1}"
    local ref1="${2}"
    local ref2="${3}"
    local kustomize_build="kustomize build --enable-alpha-plugins"

    echo "$ diff <(${kustomize_build} ${url}?ref=${ref1}) <(${kustomize_build} ${url}?ref=${ref2})"
    diff -u -N --color=auto <(${kustomize_build} "${url}?ref=${ref1}") <(${kustomize_build} "${url}?ref=${ref2}")
}

# Install Atlassian Command Line Interface.
install-acli() {
    curl -sL -o "${HOME}/.local/bin/acli" "https://acli.atlassian.com/linux/latest/acli_linux_amd64/acli"
    chmod +x "${HOME}/.local/bin/acli"
    acli -v
}

# Run marp.
marp() {
    docker run --rm --init -v "${PWD}:/home/marp/app" -e "LANG=${LANG}" -e "MARP_USER=$(id -u):$(id -g)" -p 8080:8080 -p 37717:37717 marpteam/marp-cli -s .
}

# Log out from teleport server without updating kubeconfig.
tsh-logout-without-updating-kubeconfig() {
    KUBECONFIG=$(mktemp) tsh logout
}

# Update Claude Code, Codex, GitHub Copilot CLI.
update-coding-agents() {
    for app in claude codex copilot
    do
        if [ "$(command -v ${app})" ]; then
            echo "$ ${app} update"
            ${app} update
        fi
    done
}
