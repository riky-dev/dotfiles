# Enable zsh's built-in command completions.
autoload -Uz compinit
compinit

# Initialize Starship for zsh.
eval "$(starship init zsh)"

export PATH="/Users/riccardo/.proto/shims:/Users/riccardo/.proto/bin:/Users/riccardo/go/bin:$PATH"

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/riccardo/.docker/completions $fpath)
autoload -Uz compinit
(( ${+_comps[docker]} )) || compinit
# End of Docker CLI completions

# >>> Magnitude CLI PATH >>>
case "$PATH" in
  "$HOME/.magnitude/bin"|"$HOME/.magnitude/bin":*) ;;
  *) export PATH="$HOME/.magnitude/bin:$PATH" ;;
esac
# <<< Magnitude CLI PATH <<<

# Every tool that offers to edit a file (lazygit, gh, git, crontab…) opens nano
export EDITOR=nano
export VISUAL=nano

# fzf shell keys: ctrl-r searches history, ctrl-t inserts a file path (alt-c switched off)
FZF_ALT_C_COMMAND=""
source <(fzf --zsh)
