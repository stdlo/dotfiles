# The XDG base directories at their defaults, set so that tools on macOS use
# them rather than ~/Library.
set -gx XDG_CONFIG_HOME $HOME/.config
set -gx XDG_DATA_HOME $HOME/.local/share
set -gx XDG_STATE_HOME $HOME/.local/state
set -gx XDG_CACHE_HOME $HOME/.cache

set -gx EDITOR nvim
fish_add_path --global $HOME/.local/bin

if status is-interactive
    set -g fish_greeting

    # abbreviations
    abbr --add -- vi $EDITOR
    abbr --add -- vim $EDITOR
    abbr --add -- guniq "awk '!seen[\$1]++'" # get unique with awk
    abbr --add -- gdiff "git --no-pager diff --no-index" # git diff but outside of git repos
    abbr --add -- dot dotfiles

    ## k8s
    abbr --add -- k kubectl
    abbr --add -- kconf "kubectl config"
    abbr --add -- kc kubectx
    abbr --add -- kn kubens
    abbr --add -- kns kubens
    abbr --add -- kz kustomize
    abbr --add -- ku kustomize

    # aliases
    alias dotfiles "git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME"
    if type -q eza
        alias ls eza
    end

    atuin init fish --disable-ctrl-r --disable-up-arrow | source
    starship init fish | source

    ## nodejs
    if type -q fnm
        fnm env --use-on-cd --shell=fish | source
    end
end
