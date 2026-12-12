#!/bin/bash

# aws
if command -v aws_completer > /dev/null; then
    complete -C aws_completer aws
fi
if [ -e "/snap/aws-cli/current/bin/aws_completer" ]; then
    complete -C /snap/aws-cli/current/bin/aws_completer aws
fi

# gh
if command -v gh > /dev/null; then
    # shellcheck disable=SC1090
    source <(gh completion -s bash)
fi

# copilot
TOPLEVEL="$(git -C "$(dirname "$(realpath "${BASH_SOURCE[0]}")")" rev-parse --show-toplevel)"
# shellcheck source=/dev/null
source "${TOPLEVEL}/.copilot/completion.bash"

# kubectl
if command -v kubectl > /dev/null; then
    complete -o default -F __start_kubectl k kw
fi
export PATH="${PATH}:${TOPLEVEL}/.kubectl-plugin-completion"

# pup
if command -v pup > /dev/null; then
    # shellcheck disable=SC1090
    source <(pup completions bash)
fi

# terraform
if command -v terraform > /dev/null; then
    complete -C terraform terraform
fi

# other
for app in argo codex istioctl kubectl kustomize kind
do
    if command -v "${app}" > /dev/null; then
        # shellcheck disable=SC1090
        source <(${app} completion bash)
    fi
done
