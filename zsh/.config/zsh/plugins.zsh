ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244,standout'
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

source /usr/share/zsh/plugins/zsh-you-should-use/you-should-use.plugin.zsh

ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern root line regexp)

typeset -A ZSH_HIGHLIGHT_PATTERNS

ZSH_HIGHLIGHT_PATTERNS+=('rm *-[a-zA-Z]*f*' 'fg=white,bold,bg=red')

ZSH_HIGHLIGHT_PATTERNS+=('sudo *' 'fg=yellow,bold')

ZSH_HIGHLIGHT_PATTERNS+=('g push *(-f|--force)*' 'fg=white,bold,bg=red')

typeset -A ZSH_HIGHLIGHT_STYLES

ZSH_HIGHLIGHT_STYLES[brac-error]='fg=red, bold,underline'

ZSH_HIGHLIGHT_STYLES[bracket-level-1]='fg=blue,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-2]='fg=green,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-3]='fg=magenta,bold'
ZSH_HIGHLIGHT_STYLES[bracket-level-4]='fg=yellow,bold'

ZSH_HIGHLIGHT_STYLES[cursor-matchingbracket]='standout'

ZSH_HIGHLIGHT_STYLES[path]='fg=cyan,underline'

ZSH_HIGHLIGHT_STYLES[alias]='fg=blue,bold'
ZSH_HIGHLIGHT_STYLES[command]='fg=green,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=green,bold'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#FFC0CB,italic'

ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#FF8700'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#FF8700'

source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
