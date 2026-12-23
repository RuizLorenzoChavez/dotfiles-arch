local wezterm = require 'wezterm'
local act = wezterm.action

local config = wezterm.config_builder()

-- Setting font/text choices
config.font = wezterm.font 'JetBrains Mono'
config.font_size = 12
config.line_height = 1

-- Setting color choices
config.color_scheme = 'Campbell (Gogh)'

-- Setting background and text opacity
config.window_background_opacity = 0.6
config.wayland_window_background_blur = true
config.text_background_opacity = 0.4

-- Disabling tab bar for the clean look
config.enable_tab_bar = false

-- Dimming inactive panes when multiplexing
config.inactive_pane_hsb = {
    saturation = 0.3,
    brightness = 0.1
}

-- Cursor style
config.default_cursor_style = 'BlinkingBlock'

-- Multiplexing: Leader Key (Ctrl+a)
config.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1000 }

-- Multiplexing: Persistent Local Sessions
config.unix_domains = {
    { name = 'unix' },
}
-- Uncomment if you want WezTerm to always auto-connect to the persistent server on launch:
-- config.default_gui_startup_args = { 'connect', 'unix' }

-- Multiplexing Keybindings (Colemak hnei)
config.keys = {
    -- Splits (preserves current working directory)
    { key = 'r', mods = 'LEADER',       action = act.SplitHorizontal({ domain = 'CurrentPaneDomain' }) }, -- Split Right
    { key = 'd', mods = 'LEADER',       action = act.SplitVertical({ domain = 'CurrentPaneDomain' }) },   -- Split Down

    -- Navigate Panes (Colemak hnei)
    { key = 'h', mods = 'LEADER',       action = act.ActivatePaneDirection('Left') },
    { key = 'n', mods = 'LEADER',       action = act.ActivatePaneDirection('Down') },
    { key = 'e', mods = 'LEADER',       action = act.ActivatePaneDirection('Up') },
    { key = 'i', mods = 'LEADER',       action = act.ActivatePaneDirection('Right') },

    -- Resize Panes (Esc or Enter to exit)
    { key = 's', mods = 'LEADER',       action = act.ActivateKeyTable({ name = 'resize_pane', one_shot = false }) },

    -- Zoom / Maximize current pane
    { key = 'z', mods = 'LEADER',       action = act.TogglePaneZoomState },

    -- Close current pane (with confirmation)
    { key = 'x', mods = 'LEADER',       action = act.CloseCurrentPane({ confirm = true }) },

    -- Tabs (still usable even with the tab bar hidden)
    { key = 'c', mods = 'LEADER',       action = act.SpawnTab('CurrentPaneDomain') },
    { key = 'p', mods = 'LEADER',       action = act.ActivateTabRelative(-1) },
    { key = 'f', mods = 'LEADER',       action = act.ActivateTabRelative(1) },

    -- Workspaces (like tmux sessions)
    { key = 'w', mods = 'LEADER',       action = act.ShowLauncherArgs({ flags = 'FUZZY|WORKSPACES' }) },

    -- Copy Mode (Vim-style scrollback selection)
    { key = '[', mods = 'LEADER',       action = act.ActivateCopyMode },

    -- Reload config manually
    { key = 'R', mods = 'LEADER|SHIFT', action = act.ReloadConfiguration },
}

-- Key Table for Pane Resizing
config.key_tables = {
    resize_pane = {
        { key = 'h',      action = act.AdjustPaneSize({ 'Left', 2 }) },
        { key = 'n',      action = act.AdjustPaneSize({ 'Down', 2 }) },
        { key = 'e',      action = act.AdjustPaneSize({ 'Up', 2 }) },
        { key = 'i',      action = act.AdjustPaneSize({ 'Right', 2 }) },
        { key = 'Escape', action = 'PopKeyTable' },
        { key = 'Enter',  action = 'PopKeyTable' },
    },
}

return config
