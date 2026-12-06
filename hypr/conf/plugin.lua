local mod = "MOD4"

hl.config({
  plugin = {
    scrolloverview = {
      submap_name = "Overview",
      gesture_distance = 300, -- how far is the "max" for the gesture
      scale = 0.5, -- preferred overview scale
      workspace_gap = 0,
      layout = "auto", -- vertical, horizontal, or auto (per-monitor orientation)
      wallpaper = 0, -- 0: global only, 1: per-workspace only, 2: both
      wallpaper_layer = "auto", -- auto, background, or bottom
      blur = false, -- blur only the main overview wallpaper
      cross_monitor_drag = true,

      shadow = {
        enabled = false,
        range = 50,
      },
    },
  },
})

hl.define_submap("Overview", function()
  hl.bind("left", hl.plugin.scrolloverview.navigate("left"))
  hl.bind("right", hl.plugin.scrolloverview.navigate("right"))
  hl.bind("up", hl.plugin.scrolloverview.navigate("up"))
  hl.bind("down", hl.plugin.scrolloverview.navigate("down"))

  hl.bind("h", hl.plugin.scrolloverview.navigate("left"))
  hl.bind("l", hl.plugin.scrolloverview.navigate("right"))
  hl.bind("k", hl.plugin.scrolloverview.navigate("up"))
  hl.bind("j", hl.plugin.scrolloverview.navigate("down"))

  hl.bind("return", hl.plugin.scrolloverview.overview("off"))
  hl.bind("escape", hl.plugin.scrolloverview.overview("off"))
  hl.bind("mouse:272", function()
    -- Select the clicked window, or just the workspace if no window was clicked, then close the overview. This is the default behaviour if submap is not defined.
    hl.plugin.scrolloverview.overview("select")
    hl.plugin.scrolloverview.window("select")
    hl.plugin.scrolloverview.overview("off")
  end, { mouse = true })
  hl.bind("mouse:274", hl.plugin.scrolloverview.window("close"), { mouse = true })
end)

-- Toggle ScrollOverview with SUPER+g
hl.bind("SUPER + o", function()
  hl.plugin.scrolloverview.overview("toggle all")
end, { submap_universal = true })

-- The overview can be opened and closed with a trackpad swipe gesture.
hl.plugin.scrolloverview.gesture({ fingers = 3, direction = "vertical" })
hl.plugin.scrolloverview.gesture({ fingers = 4, direction = "vertical", mod = "SUPER", scale = 1.5 })
hl.plugin.scrolloverview.gesture({ fingers = 4, direction = "vertical", disable_inhibit = true })
hl.plugin.scrolloverview.gesture({ fingers = 3, direction = "vertical", action = "unset" })
