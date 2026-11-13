
local vars = require("variables")

local locked = { locked = true }

local function bind(key, command, flags)
    hl.bind(key, hl.dsp.exec_cmd(command), flags)
end

-- Sleep
bind(vars.kbSleep, vars.sleepGestureCmd, locked)


-- Clipboard and Emoji
bind(vars.kbClipboard, "pkill -x fuzzel || clipboard-picker copy")
bind(vars.kbClipboardDel, "pkill -x fuzzel || clipboard-picker delete")
bind(vars.kbEmoji, "pkill -x fuzzel || emoji-picker")

bind(
    vars.kbClipboardPasteLatest,
    'sleep 0.5s && ydotool type -d 1 "$(cliphist list | head -1 | cliphist decode)"',
    locked
)


-- Custom Shortcuts
bind("SUPER + ALT + I", "/home/ciel/.config/hypr/launch_workspace1.fish")
bind("SUPER + ALT + O", "/home/ciel/.config/hypr/launch_workspace2.fish")
bind("ALT + SPACE", "skwd-wall-v2")
bind("SUPER + ALT + M", "/usr/lib/jvm/java-21-openjdk/bin/java -jar /home/ciel/.local/share/sklauncher/sklauncher.jar")
bind("SUPER + D", "hyprctl kill")

-- Waifuland toggle
bind(
    "CTRL + SUPER + ALT + P",
    "pkill -x waifuland || /home/ciel/waifuland/./build/bin/waifuland --models_dir /home/ciel/waifuland/models"
)

bind("SUPER + ALT + B", "/home/ciel/.local/bin/battle-toggle")
bind("SUPER + ALT + END", "shutdown -h now")

