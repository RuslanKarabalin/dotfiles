export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

plugins=(
    git
    zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh

[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

eval "$(mise activate zsh)"

aup() {
    omz update

    yes | yay -Syu
    sudo rm -rf /var/cache/pacman/pkg/download-*
    yes | yay -Yc
    yes | yay -Scc
}
