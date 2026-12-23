bindkey '^ ' autosuggest-accept
bindkey '^[f' forward-word

# --- 1. Enable Vi Mode ---
bindkey -v
export KEYTIMEOUT=1 # Removes the lag when pressing Esc

# --- 2. Colemak Navigation in Normal (vicmd) Mode ---
# h = left, n = down (history), e = up (history), i = right
bindkey -M vicmd 'h' vi-backward-char
bindkey -M vicmd 'n' down-line-or-history
bindkey -M vicmd 'e' up-line-or-history
bindkey -M vicmd 'i' vi-forward-char

# Keep insert and end-of-word accessible since i/e moved
bindkey -M vicmd 'u' vi-insert          # u = insert (or change to 'k' if you prefer)
bindkey -M vicmd 'U' vi-insert-bol      # U = insert at start of line
bindkey -M vicmd 'l' vi-undo-change     # l = undo (since u is now insert)
bindkey -M vicmd 'f' vi-forward-word-end # f = end of word (since e is now up)

# Optional: allow h/n/e/i in visual mode too (if you highlight text with v)
bindkey -M visual 'h' vi-backward-char
bindkey -M visual 'n' down-line-or-history
bindkey -M visual 'e' up-line-or-history
bindkey -M visual 'i' vi-forward-char

# Keep Backspace and Ctrl+R working in Insert mode
bindkey -M viins '^?' backward-delete-char
bindkey -M viins '^h' backward-delete-char
bindkey -M viins '^r' history-incremental-search-backward

# --- 3. Clear Screen Widget (Ctrl+L) ---
# Works in both Insert and Normal mode
bindkey -M viins '^l' clear-screen
bindkey -M vicmd '^l' clear-screen

# --- 4. Reload Shell Widget (`exec zsh` on Ctrl+Shift+R or Alt+r) ---
# --- Safe Reload Shell Widget (`exec zsh` on Alt+r) ---
reload-zsh() {
  BUFFER="exec zsh"
  zle accept-line
}
zle -N reload-zsh
bindkey -M viins '^[r' reload-zsh  # Alt+r in Insert mode
bindkey -M vicmd '^[r' reload-zsh  # Alt+r in Normal mode

# --- 5. Visual Cursor Shape (Block in Normal, Beam in Insert) ---
zle-keymap-select() {
  if [[ ${KEYMAP} == vicmd ]] || [[ $1 == 'block' ]]; then
    echo -ne '\e[1 q'
  elif [[ ${KEYMAP} == main ]] || [[ ${KEYMAP} == viins ]] || [[ -z $KEYMAP ]] || [[ $1 == 'beam' ]]; then
    echo -ne '\e[5 q'
  fi
}
zle -N zle-keymap-select
echo -ne '\e[5 q' # Start with a beam cursor on new prompts
