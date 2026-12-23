# Eza Aliases
alias ll="eza --hyperlink -l -h --icons --group-directories-first -b -F --git --sort=age"
alias lu="ll -a"
alias ly="eza --tree --icons --group-directories-first --sort=age"

compdef eza=ls

# Cat/Bat Aliases
if command -v bat >/dev/null 2>&1; then
  alias cat='bat'
elif command -v batcat >/dev/null 2>&1; then
  alias bat='batcat'
  alias cat='batcat'
fi

# fd Aliases
if command -v fdfind >/dev/null 2>&1; then
  alias fd='fdfind'
fi

# Core Aliases
alias cls='clear'
alias grep='rg --color=auto'
alias diff='diff --color=auto'
alias df='df -h'

# Editor Alias
alias vi='nvim'

# Git Aliases
alias g='git'
alias ga='git add'
alias gcm='git commit -m'
alias gp='git push origin'
alias gcr='git clone'

# sudo Aliases
alias install='sudo pacman -S --needed'
alias uninstall='sudo pacman -R'
alias update='sudo pacman -Syu'
alias fullbat='sudo tlp fullcharge'
alias installed='sudo pacman -Q'

# yay Aliases
alias yay-install='yay -S'

# Network Manager Aliases
alias wifi-scan='nmcli device wifi list'
alias wifi-list='nmcli -f NAME,TYPE,DEVICE connection show | grep wifi'
alias wifi-add='nmcli --ask device wifi connect'
alias wifi-connect='nmcli connection up'
alias wifi-disconnect='nmcli connection down'
alias plane-on='nmcli radio all on'
alias plane-off='nmcli radio all off'

# Bluetooth Manager Aliases
alias bton='bluetoothctl power on'
alias btoff='bluetoothctl power off'
alias btscan='bluetoothctl --timeout 10 scan on'
alias btpaired='bluetoothctl devices Paired'
alias btconn-list='bluetoothctl devices Connected'

btsetup() {
  if [[ -z "$1" ]]; then
    echo "Usage: btsetup <MAC_ADDRESS>"
    return 1
  fi

  {
    echo "agent NoInputNoOutput"
    echo "default-agent"
    echo "remove $1"
    echo "scan on"
    sleep 3
    echo "pair $1"
    sleep 4
    echo "trust $1"
    echo "connect $1"
    sleep 2
    echo "scan off"
    echo "quit"
  } | bluetoothctl
}

btpair-kb() {
  if [[ -z "$1" ]]; then
    echo "Usage: btpair-kb <MAC_ADDRESS>"
    return 1
  fi

  echo "Watch for the 6-digit PIN below, type it on the keyboard, and press Enter."
  echo "Once paired, type: trust $1 -> connect $1 -> quit"
  bluetoothctl --agent KeyboardDisplay
}

# Forget / unpair a saved Bluetooth device
btforget() {
  if [[ -z "$1" ]]; then
    echo "Usage: btforget <MAC_ADDRESS>"
    return 1
  fi

  bluetoothctl remove "$1"
}

btconn()  { bluetoothctl connect "$1"; }
btdisc()  { bluetoothctl disconnect "$1"; }

# w3m Aliases
web-search() {
  w3m "https://lite.duckduckgo.com/lite/?q=${*// /+}"
}

# Extract Aliases
extract() {
  if [[ ! -f "$1" ]]; then
    echo "'$1' is not a valid file" >&2
    return 1
  fi
  case "$1" in
    *.tar.bz2|*.tbz2) tar xjf "$1" ;;
    *.tar.gz|*.tgz)   tar xzf "$1" ;;
    *.tar.xz|*.txz)   tar xJf "$1" ;;
    *.tar.zst|*.tzst) tar --zstd -xf "$1" ;;
    *.tar)            tar xf "$1" ;;
    *.bz2)            bunzip2 "$1" ;;
    *.gz)             gunzip "$1" ;;
    *.zip)            unzip "$1" ;;
    *.7z)             7z x "$1" ;;
    *.rar)            unrar x "$1" ;;
    *.xz)             unxz "$1" ;;
    *.zst)            unzstd "$1" ;;
    *)                echo "'$1' cannot be extracted via extract()" >&2; return 1 ;;
  esac
}
alias x=extract
