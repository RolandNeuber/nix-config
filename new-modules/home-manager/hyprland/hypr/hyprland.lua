
-- Hyprland Lua configuration
-- Requires Hyprland 0.55+

local mod = "SUPER"
local terminal = "kitty"
local fileManager = "nemo"
local menu = "wofi --show drun"

-- =========================================
-- General
-- =========================================

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 1,
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 8,
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 10,
            render_power = 4,
            color = "0xA0FFA500",
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },

    input = {
        kb_layout = "de",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
        },
    },

    cursor = {
        no_hardware_cursors = true,
    }
})

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})

-- =========================================
-- Animation curves
-- =========================================

hl.curve("easeOutQuint", {
    type = "bezier",
    points = {
        { 0.23, 1 },
        { 0.32, 1 },
    },
})

hl.curve("easeInOutCubic", {
    type = "bezier",
    points = {
        { 0.65, 0.05 },
        { 0.36, 1 },
    },
})

hl.curve("linear", {
    type = "bezier",
    points = {
        { 0, 0 },
        { 1, 1 },
    },
})

hl.curve("almostLinear", {
    type = "bezier",
    points = {
        { 0.5, 0.5 },
        { 0.75, 1.0 },
    },
})

hl.curve("quick", {
    type = "bezier",
    points = {
        { 0.15, 0 },
        { 0.1, 1 },
    },
})

-- =========================================
-- Animations
-- =========================================

hl.config({
    animations = {
        enabled = true,
    },
})

local animations = {
    { "global", 10, "default" },
    { "border", 5.39, "easeOutQuint" },
    { "windows", 4.79, "easeOutQuint" },
    { "windowsIn", 4.1, "easeOutQuint", "popin 87%" },
    { "windowsOut", 1.49, "linear", "popin 87%" },
    { "fadeIn", 1.73, "almostLinear" },
    { "fadeOut", 1.46, "almostLinear" },
    { "fade", 3.03, "quick" },
    { "layers", 3.81, "easeOutQuint" },
    { "layersIn", 4, "easeOutQuint", "fade" },
    { "layersOut", 1.5, "linear", "fade" },
    { "fadeLayersIn", 1.79, "almostLinear" },
    { "fadeLayersOut", 1.39, "almostLinear" },
    { "workspaces", 1.94, "almostLinear", "fade" },
    { "workspacesIn", 1.21, "almostLinear", "fade" },
    { "workspacesOut", 1.94, "almostLinear", "fade" },
}

for _, a in ipairs(animations) do
    hl.animation({
        leaf = a[1],
        enabled = true,
        speed = a[2],
        bezier = a[3],
        style = a[4],
    })
end

-- =========================================
-- Monitor
-- =========================================

hl.monitor({
    output = "DP-3",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

-- =========================================
-- Environment variables
-- =========================================

hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "rose-pine-hyprcursor")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "rose-pine-hyprcursor")

-- =========================================
-- Startup applications
-- =========================================

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaync")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("hypridle")
    -- hl.exec_cmd("hyprctl setcursor rose-pine-hyprcursor 24")
    hl.exec_cmd("udiskie")

    -- GTK theme settings
    hl.exec_cmd([[dconf write /org/gnome/desktop/interface/gtk-theme "'Adwaita'"]])
    hl.exec_cmd([[dconf write /org/gnome/desktop/interface/icon-theme "'Flat-Remix-Red-Dark'"]])
    hl.exec_cmd([[dconf write /org/gnome/desktop/interface/document-font-name "'Noto Sans Medium 11'"]])
    hl.exec_cmd([[dconf write /org/gnome/desktop/interface/font-name "'Noto Sans Medium 11'"]])
    hl.exec_cmd([[dconf write /org/gnome/desktop/interface/monospace-font-name "'Noto Sans Mono Medium 11'"]])

    hl.dsp.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
end)

-- =========================================
-- Keybindings
-- =========================================

-- Applications
hl.bind(mod .. " + B", hl.dsp.exec_cmd("firefox"))
hl.bind(mod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mod .. " + R", hl.dsp.exec_cmd(menu))

-- Window management
hl.bind(mod .. " + C", hl.dsp.window.close())
hl.bind(mod .. " + M", hl.dsp.exec_cmd("loginctl terminate-user roland"))
hl.bind(mod .. " + F", hl.dsp.window.float())
hl.bind(mod .. " + P", hl.dsp.window.pseudo())
hl.bind(mod .. " + L", hl.dsp.exec_cmd("hyprlock"))

-- Clipboard
hl.bind(mod .. " + V", hl.dsp.exec_cmd(
    "cliphist list | wofi -d | cliphist decode | wl-copy && wtype -M ctrl -k v -m ctrl"
))

-- Fullscreen
hl.bind("F11", hl.dsp.window.fullscreen())

-- Focus movement
hl.bind(mod .. " + left", hl.dsp.focus({ direction = "l" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mod .. " + up", hl.dsp.focus({ direction = "u" }))
hl.bind(mod .. " + down", hl.dsp.focus({ direction = "d" }))

-- Special workspace
hl.bind(mod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mod .. " + SHIFT + S",
    hl.dsp.window.move({ workspace = "special:magic" })
)

-- Workspace scrolling
hl.bind(mod .. " + mouse_down",
    hl.dsp.focus({ workspace = "e+1" })
)
hl.bind(mod .. " + mouse_up",
    hl.dsp.focus({ workspace = "e-1" })
)

-- =========================================
-- Workspace 1-9 keybindings
-- =========================================

for i = 1, 9 do
    local key = tostring(i)

    hl.bind(mod .. " + " .. key,
        hl.dsp.focus({ workspace = i })
    )

    hl.bind(mod .. " + SHIFT + " .. key,
        hl.dsp.window.move({ workspace = i })
    )
end

-- =========================================
-- Mouse movement / resizing
-- =========================================

hl.bind(mod .. " + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true }
)

hl.bind(mod .. " + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true }
)

-- =========================================
-- Volume and brightness
-- =========================================

hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("pw-volume change +2.5%; pkill -RTMIN+8 waybar"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"),
    { description = "Volume up", repeating = true })

hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("pw-volume change -2.5%; pkill -RTMIN+8 waybar"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { description = "Volume down", repeating = true })

hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("pw-volume mute toggle; pkill -RTMIN+8 waybar"),
    { locked = true }
)

hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { description = "Mute audio" })


hl.bind("XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true }
)

hl.bind("XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl s 10%+"),
    { locked = true, repeating = true }
)

hl.bind("XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl s 10%-"),
    { locked = true, repeating = true }
)

-- =========================================
-- Media controls (requires playerctl)
-- =========================================

hl.bind("XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next"),
    { locked = true }
)

hl.bind("XF86AudioPause",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind("XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind("XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous"),
    { locked = true }
)
