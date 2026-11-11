local module_folder = "/home/marc/linux-config/scripts/"
package.path = module_folder .. "?.lua;" .. package.path
local util = require("util")

hl.on("hyprland.start", function()
	-- xdg-desktop-portal-hyprland (screen capture)
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd("~/.config/ml4w/listeners.sh --startall")
	hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
	hl.exec_cmd("swaync")
	-- hl.exec_cmd("~/.config/hypr/scripts/gtk.sh")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("wl-paste --watch cliphist store")
	-- hl.exec_cmd("~/.config/ml4w/scripts/ml4w-autostart.sh")
	-- hl.exec_cmd("~/.config/hypr/scripts/cleanup.sh")
	-- hl.exec_cmd("~/.config/hypr/scripts/wallpaper-restore.sh")
	hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")
	hl.exec_cmd("/home/marc/Software/awww/target/release/awww-daemon")
	hl.exec_cmd("lua /home/marc/linux-config/scripts/reload-hyprland-theme.lua")
	hl.exec_cmd("noctalia")
	hl.notification.create({ text = "Hyprland started", timeout = 5000 })
end)

hl.on("config.reloaded", function()
	hl.notification.create({ text = "Config Reloaded", timeout = 2000 })
	hl.exec_cmd("lua /home/marc/linux-config/scripts/reload-hyprland-theme.lua")
end)

hl.on("screenshare.state", function(active, type, name)
	-- hl.notification.create({ text = name .. " " .. type .. " ", timeout = 2000 })
end)

-- hl.on("monitor.layout_changed", function()
-- 	hl.notification.create({ text = "Monitor Added", timeout = 1000 })
-- 	-- os.execute("sleep " .. tonumber(5))
-- 	-- local timer = util.createTimer(10, 1, function() end)
-- 	--
-- 	-- while timer.isRunning() do
-- 	-- end
-- 	hl.notification.create({ text = "Timer finished", timeout = 1000 })
-- 	hl.exec_cmd("lua /home/marc/linux-config/scripts/assign-workspaces.lua")
-- 	hl.exec_cmd("lua /home/marc/linux-config/scripts/initialize_workspaces.lua")
-- 	hl.exec_cmd("sh /home/marc/linux-config/scripts/select-workspace.sh 1")
-- end)
-- hl.on("monitor.removed", function()
-- 	hl.exec_cmd("lua /home/marc/linux-config/scripts/assign-workspaces.lua")
-- 	hl.exec_cmd("lua /home/marc/linux-config/scripts/initialize_workspaces.lua")
-- 	hl.exec_cmd("sh /home/marc/linux-config/scripts/select-workspace.sh 1")
-- end)
