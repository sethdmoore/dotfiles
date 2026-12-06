high_quality = true

active_opacity = 1.0
inactive_opacity = 0.85

enable_touchpad = true
touchpad_device = "pixa3854:00-093a:0274-touchpad"

-- terminal = 'alacritty'
terminal = 'ghostty'
fileManager = 'thunar'

-- browser = 'firefox'
browser_env_var = '/var/lib/flatpak/exports/share/applications/app.zen_browser.zen.desktop'
browser_binding = 'flatpak run app.zen_browser.zen'
menu = 'hyprlauncher'
notify = 'swaync'
bar = 'waybar'

taskManager = 'resources'

-- 0: off, 1: on, 2: fullscreen, 3: video/game content fullscreen
vrr = 3

-- Known displays, matched by EDID description PREFIX (see init/monitors.lua),
-- NOT by output port -- port names shift between GPUs, docks and boots.
-- Read descriptions with:  hyprctl monitors all -j | jq -r '.[].description'
--
--   match.description  prefix of the description string (Hyprland `desc:` rule)
--   match.physical     optional { min_width, max_width, min_height, max_height }
--                      in mm (hyprctl monitors: physicalWidth/Height)
--   resolution         tuned mode
--   depth              "hdr" or "sdr"
--   scale              optional, default 1
--   single_monitor     optional. When this display is primary it is the ONLY
--                      output (every other configured output off). Without it,
--                      the display shares the layout with other
--                      non-single_monitor displays, laid out left-to-right in
--                      display_order.
displays = {
    livingroom_tv = {
        match          = {
            description = "Hisense Electric Co. Ltd. HISENSE",
            -- ~75" (1660x930 mm). The description is identical to the desktop
            -- TV's, so tell them apart by physical size.
            physical    = { min_width = 1500 },
        },
        resolution     = "3840x2160@144",
        depth          = "hdr",
        scale          = 1.3,
        single_monitor = true,
    },
    desktop = {
        match          = {
            description = "Hisense Electric Co. Ltd. HISENSE 0x616D0000",
            -- ~55" (about 1220x690 mm)
            physical    = { max_width = 1400 },
        },
        resolution     = "3840x2160@144",
        -- resolution     = "2560x1440@288",
        depth          = "hdr",
        -- depth          = "sdr",
        scale          = 1.0,
        single_monitor = true,
    },
    laptop = {
        match      = { description = "BOE NE160QDM-NZ6" },
        resolution = "2560x1600@165",
        -- resolution = "1920x1080@120",
        depth      = "sdr",
        -- scale      = 1.6,
    },
}

-- priority: the first one connected becomes primary
--   livingroom_tv -> Hisense TV, docked over the dGPU (external only)
--   desktop       -> seth.home     (sole display)
--   laptop        -> Framework built-in panel
display_order = { "livingroom_tv", "desktop", "laptop" }
