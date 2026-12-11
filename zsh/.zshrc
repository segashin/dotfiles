# Drop Windows dirs (appended by WSL) from PATH: scanning them over /mnt makes
# every command lookup very slow. Needed Windows tools are symlinked into
# ~/.local/bin by scripts/winlinks.zsh instead.
path=(${path:#/mnt/*})

# Source all files in scripts folder
for f in ~/dotfiles/zsh/scripts/*.zsh; do
  [[ -r "$f" ]] && source "$f"
done

# Source all files in scripts folder
for f in ~/dotfiles/zsh/optional/*.zsh; do
  [[ -r "$f" ]] && source "$f"
done

# Source all files in local folder
for f in ~/dotfiles/zsh/local/*.zsh; do
  [[ -r "$f" ]] && source "$f"
done
