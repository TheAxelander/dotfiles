#!/bin/bash

pre_ezlo() {
  mkdir -p $HOME/.config/ezlo
}

pre_fastfetch() {
  mkdir -p $HOME/.config/fastfetch
}

pre_gpg() {
  mkdir -p $HOME/.gnupg
}

pre_kitty() {
  mkdir -p $HOME/.config/kitty
}

pre_micro() {
  mkdir -p $HOME/.config/micro
}

pre_noctalia() {
  mv "$HOME/.config/hypr" "$HOME/.config/hypr.old"
  mv "$HOME/.config/kitty" "$HOME/.config/kitty.old"
  mv "$HOME/.config/noctalia" "$HOME/.config/noctalia.old"
}

pre_ssh() {
  mkdir -p $HOME/.ssh
}

pre_zed() {
  mkdir -p $HOME/.config/zed
}

pre_zsh() {
  mkdir -p $HOME/.config/myzsh

  TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")

  if [ -f "$HOME/.zshrc" ]; then
      mv "$HOME/.zshrc" "$HOME/.zshrc.$TIMESTAMP.old"
  fi
  echo 'source "$HOME/.config/myzsh/.zshrc"' > ~/.zshrc
}

if [ "$#" -gt 0 ]; then
  selections="$@"
else
  cmd=(whiptail --separate-output --title "Stow config" --checklist "Select configs to apply:" 20 78 7)
  options=(
    1 "ezlo" off
    2 "fastfetch" off
    3 "Git" off
    4 "GPG" off
    5 "kitty" off
    6 "micro" off
    7 "noctalia" off
    8 "SSH" off
    9 "tmux" off
    10 "zed" off
    11 "zsh" off
  )

  selections=$("${cmd[@]}" "${options[@]}" 2>&1 >/dev/tty)
  clear
fi

for selection in $selections; do
    case $selection in
        1) pre_ezlo && stow ezlo ;;
        2) pre_fastfetch && stow fastfetch ;;
        3) stow git ;;
        4) pre_gpg && stow gpg ;;
        5) pre_kitty && stow kitty ;;
        6) pre_micro && stow micro ;;
        7) pre_noctalia && stow noctalia ;;
        8) pre_ssh && stow ssh ;;
        9) stow tmux ;;
        10) pre_zed && stow zed ;;
        11) pre_zsh && stow zsh ;;
        *) echo "Invalid selection: $selection" ;;
    esac
done
