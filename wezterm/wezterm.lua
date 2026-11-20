local wezterm = require 'wezterm'
local is_macos = wezterm.target_triple:find('darwin') ~= nil

local config = wezterm.config_builder()

config.automatically_reload_config = true
config.enable_tab_bar = false
config.window_close_confirmation = "NeverPrompt"
config.window_decorations = "RESIZE"
config.default_cursor_style = "SteadyBlock"
config.font = wezterm.font('JetBrains Mono', { weight = "Bold" })
config.harfbuzz_features = { "clig=0", "liga=0" }
config.font_size = 13.0
config.color_scheme = 'Catppuccin Macchiato' -- mocha, frappe, latte
config.background = {
    {
        source = {
            File = wezterm.home_dir .. "/.config/wezterm/wezterm-bg.jpg",
        },
        hsb = {
            hue = 1.0,
            saturation = 1.02,
            brightness = 0.25,
        },
    },
    {
        source = {
            Color = "#282c35",
        },
        width = "100%",
        height = "100%",
        opacity = 0.40
    },
}

-- Switchback (and other TUIs) can tell Ctrl+Tab, Shift+Enter, etc. apart
config.enable_kitty_keyboard = true
config.keys = {
    -- Ctrl+Tab / Ctrl+Shift+Tab: let Switchback switch its own tabs
    { key = 'Tab', mods = 'CTRL', action = wezterm.action.DisableDefaultAssignment },
    { key = 'Tab', mods = 'CTRL|SHIFT', action = wezterm.action.DisableDefaultAssignment },
}

if is_macos then
    -- Cmd+V: fast paste from system clipboard into tmux/terminal
    -- (Linux keeps WezTerm's default Ctrl+Shift+V)
    table.insert(config.keys, {
        key = 'v',
        mods = 'CMD',
        action = wezterm.action.PasteFrom 'Clipboard',
    })
end

return config
