-- Logitech K120 - Function Row

-- F1
-- Unassigned

-- F2 - Brightness down
hl.bind("F2", hl.dsp.exec_cmd("brightnessctl set 5%-"))

-- F3 - Brightness up
hl.bind("F3", hl.dsp.exec_cmd("brightnessctl set 5%+"))

-- F4
-- Unassigned

-- F5
-- Unassigned

-- F6 - Mute
hl.bind("F6", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))

-- F7 - Volume down
hl.bind("F7", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))

-- F8 - Volume up
hl.bind("F8", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))

-- F9 - F12
-- Unassigned
