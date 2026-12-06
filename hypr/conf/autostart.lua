local function check_cli_app(app_name)
  local command, null_device
  command = "which " .. app_name
  null_device = "2>/dev/null"
  local handle = io.popen(command .. " " .. null_device)
  if not handle then
    return false
  end
  local result = handle:read("*a")
  handle:close()
  return result ~= nil and result ~= ""
end

-- Execute your favorite apps at launch
hl.on("hyprland.start", function()
  -- Need this for xdg portal to works
  if check_cli_app("dbus-update-activation-environment") then
    hl.exec_cmd("dbus-update-activation-environment --all")
  end
  -- Auto switch monitors profiles
  if check_cli_app("shikane") then
    hl.exec_cmd("shikane --config ~/.config/shikane/config_hyprland.toml")
  end
  if check_cli_app("hyprpm") then
    hl.exec_cmd("hyprpm reload -n")
  end

  -- change font to Hack Nerd Font for gtk apps
  -- if check_cli_app("gsettings") then
  --   hl.exec_cmd("gsettings set org.gnome.desktop.interface font-name 'Hack Nerd Font 16'")
  --   hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
  -- end
  -- Disale touchpad at startup if there is mouse connected
  hl.exec_cmd("~/.config/hypr/scripts/disable-touchpad-startup.sh")
end)

-- exec-once = waypaper-engine daemon
-- exec-once = ibus start --type wayland
