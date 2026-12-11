# Placeholder
detect_env() {
  local os term id

  # --- OS ---
  if [[ $OSTYPE == darwin* ]]; then
    os=mac
  else
    [[ -r /etc/os-release ]] && id=$(. /etc/os-release; print -r -- $ID)
    os=${id:-unknown}                      # ubuntu, fedora, ...
    if [[ -n $WSL_DISTRO_NAME ]] || grep -qi microsoft /proc/version 2>/dev/null; then
      os=wsl-$os                           # wsl-ubuntu, wsl-fedora
    fi
  fi

  # --- Terminal ---
  if [[ $TERM_PROGRAM == ghostty || -n $GHOSTTY_RESOURCES_DIR ]]; then
    term=ghostty
  elif [[ $TERM_PROGRAM == WezTerm || -n $WEZTERM_PANE ]]; then
    term=wezterm
  elif [[ -n $WT_SESSION ]]; then
    term=windows-terminal
  else
    term=${TERM_PROGRAM:-unknown}
  fi

  print "Environment detected, OS=$os / Terminal=$term"
}

detect_env
