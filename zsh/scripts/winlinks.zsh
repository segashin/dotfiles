# Keep symlinks to Windows executables in ~/.local/bin so the Windows
# directories can stay out of $PATH (they make command lookups very slow on WSL).
# Checks each link at startup, recreates missing/broken ones, and warns on failure.

[[ -d /mnt/c ]] || return 0   # not WSL

typeset -A _winlinks=(
  win32yank.exe "/mnt/c/Program Files/Neovim/bin/win32yank.exe"
  explorer.exe  "/mnt/c/WINDOWS/explorer.exe"
)

() {
  local bin_dir="$HOME/.local/bin" name src dest
  local -a target
  [[ -d $bin_dir ]] || mkdir -p "$bin_dir" 2>/dev/null
  zmodload -F zsh/stat b:zstat

  for name src in "${(@kv)_winlinks}"; do
    dest="$bin_dir/$name"

    # Healthy: a symlink whose target text is the expected path. Reads the link
    # itself only; stat-ing the target under /mnt/c would cost ~25ms per link.
    [[ -L $dest ]] && zstat -L -A target +link -- "$dest" 2>/dev/null \
      && [[ $target[1] == $src ]] && continue

    if [[ ! -e $src ]]; then
      print -u2 -P "%F{yellow}[winlinks]%f source missing: $src (cannot link $name)"
      continue
    fi

    if [[ -e $dest && ! -L $dest ]]; then
      print -u2 -P "%F{yellow}[winlinks]%f $dest exists and is not a symlink; leaving it alone"
      continue
    fi

    if ln -sfn "$src" "$dest" 2>/dev/null; then
      print -u2 -P "%F{green}[winlinks]%f recreated $dest -> $src"
    else
      print -u2 -P "%F{red}[winlinks]%f failed to create $dest -> $src"
    fi
  done
}

unset _winlinks
