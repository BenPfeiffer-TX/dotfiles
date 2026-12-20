#
# ~/.bashrc
#
sleep 0.01
date '+%I:%M %p'
df -lH | grep -E 'Filesystem|/home' --color=never
#echo 'dont forget to paccache -r sometimes'
mv ~/Pictures/*.png ~/Pictures/Screenshots/ &> /dev/null
mv ~/Pictures/*.jp* ~/Pictures/Screenshots/ &> /dev/null

#include ~/go/bin in $PATH
if command -v go >/dev/null 2>&1; then
  gopath_bin="$(go env GOPATH)/bin"
  case ":$PATH:" in
    *":$gopath_bin:"*) ;;
    *) export PATH="$PATH:$gopath_bin" ;;
  esac
fi

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias cura='./Documents/3D\ printing/UltiMaker-Cura-5.7.1-linux-X64.AppImage -platformtheme gtk3'
alias novel='./Documents/Writing/novelWriter-2.5.2.AppImage'

export TERM=xterm-256color
# If not running interactively, don't do anything
[[ $- != *i* ]] && return


#default prompt
#PS1='[\u@\h \W]\$ '
PS1="\e[0;35m\w\e[0m\e[1;32m⧠\e[0m "

if [ -t 0 ]; then
cbonsai -L 40 -M 5 -t 0.1 --screensaver
fi
. "$HOME/.cargo/env"


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
alias dotfiles='git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
