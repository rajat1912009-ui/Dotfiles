hl.config({
    input = {
        kb_layout = "us",
    },

    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
    },

    decoration = {
        rounding = 6,
    },

    misc = {
        disable_hyprland_logo = true,
        force_default_wallpaper = 0,
    },
})


-- Nested desktop display
hl.monitor({
    output = "WAYLAND-1",
    mode = "1920x1080@60",
    position = "0x0",
    scale = 1,
})

-- Clipboard: nested desktop -> host
hl.bind(
    "CTRL + ALT + G",
    hl.dsp.exec_cmd(
        "sh -c 'wl-paste | env WAYLAND_DISPLAY=/run/host-wayland w>
    )
)
hl.bind(
    "CTRL + ALT + T",
    hl.dsp.exec_cmd(
        "kitty"
    )
)
-- Clipboard: host -> nested desktop
hl.bind(
    "CTRL + ALT + H",
    hl.dsp.exec_cmd(
        "sh -c 'env WAYLAND_DISPLAY=/run/host-wayland wl-paste | w>
    )
)

-- Close focused window
hl.bind("CTRL + ALT + Q", hl.dsp.window.close())

-- Exit nested Hyprland
hl.bind("CTRL + ALT + M", hl.dsp.exit())

-- Launch Kitty when the nested compositor starts
hl.on("hyprland.start", function()
    hl.exec_cmd("kitty")
end)
