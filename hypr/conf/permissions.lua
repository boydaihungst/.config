-- https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
hl.config({
  ecosystem = {
    enforce_permissions = true,
  },
})

hl.permission("^/usr/bin/noctalia$", "screencopy", "allow")
hl.permission("^hl-virtual-keyboard-noctalia$", "keyboard", "allow")
hl.permission({ binary = "/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", type = "screencopy", mode = "allow" })
hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")
