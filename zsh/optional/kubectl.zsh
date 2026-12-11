alias k=kubectl
# Cache the completion script; regenerate only when the kubectl binary changes (~100ms saved)
if (( $+commands[kubectl] )); then
  _kubectl_comp="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/kubectl-completion.zsh"
  if [[ ! -s $_kubectl_comp || $commands[kubectl] -nt $_kubectl_comp ]]; then
    mkdir -p "${_kubectl_comp:h}" && kubectl completion zsh >| "$_kubectl_comp"
  fi
  source "$_kubectl_comp"
  unset _kubectl_comp
fi
