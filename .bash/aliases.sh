#!/bin/bash

alias diff="diff -u -N --color=auto"
alias grip="grip --user-content"
alias k="kubectl"
alias kw="watch kubectl"
alias ll="ls -l"

if command -v copilot > /dev/null; then
    alias copilot="copilot --yolo"
fi
