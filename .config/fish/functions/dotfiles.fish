function dotfiles --wraps='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
    /usr/bin/git --git-dir="$HOME/.dotfiles" --work-tree="$HOME" --no-optional-locks $argv
end
