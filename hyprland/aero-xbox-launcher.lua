-- Xbox Series S style tile launcher integration for Hyprland 0.57 (Lua config)
-- Copy this file to ~/.config/hypr/aero-xbox-launcher.lua and add to hyprland.lua:
--   require("aero-xbox-launcher")

local home = os.getenv("HOME") or ""
local menu = "/usr/bin/xbox-launcher"
if io.open(home .. "/.local/bin/xbox-launcher", "r") ~= nil then
  menu = home .. "/.local/bin/xbox-launcher"
end

-- Fullscreen launcher, crisp unblurred wallpaper behind it
hl.window_rule({
    name  = "xbox-tile-launcher-fullscreen",
    match = { class = "xbox-launcher" },

    fullscreen  = true,
    border_size = 0,
    rounding    = 0,
    opacity     = 1,
    no_blur     = true,
    no_shadow   = true,
})

-- Open / exit the launcher
hl.bind("SUPER + R",     hl.dsp.exec_cmd(menu))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd(menu))

local launcherClasses = { ["xbox-launcher"] = true, ["aero-launcher"] = true }
local function isLauncher(class)
  return launcherClasses[class] == true
end

-- Exit fullscreen launcher with CTRL + ESC
hl.bind("CTRL + ESCAPE", function ()
  for _, cls in ipairs({ "xbox-launcher", "aero-launcher" }) do
    local launcher = hl.get_window("class:" .. cls)
    if launcher ~= nil then
      hl.dispatch(hl.dsp.window.close({ window = launcher }))
    end
  end
end)

-- Tiles spawn apps with AERO_TILE_APP=1 in their environment
_G.aeroTileWindows = _G.aeroTileWindows or {}

local function hasTileMarker(pid)
  if pid == nil or pid <= 0 then return false end
  local f = io.open("/proc/" .. pid .. "/environ", "rb")
  if f == nil then return false end
  local env = f:read("*a")
  f:close()
  return env:find("AERO_TILE_APP=1", 1, true) ~= nil
end

hl.on("window.open", function (w)
  if w == nil or isLauncher(w.class) then return end
  local marked = hasTileMarker(w.pid)
  local recent = _G.aeroTileLaunchTime ~= nil
                 and (os.time() - _G.aeroTileLaunchTime) <= 3
  if not (marked or recent) then return end
  _G.aeroTileLaunchTime = nil
  hl.dispatch(hl.dsp.window.fullscreen({ action = "set", window = w }))
  local tracked = false
  for _, addr in ipairs(_G.aeroTileWindows) do
    if addr == w.address then tracked = true; break end
  end
  if not tracked then
    table.insert(_G.aeroTileWindows, w.address)
  end
end)

hl.on("window.destroy", function (w)
  if w == nil then return end
  for i = #_G.aeroTileWindows, 1, -1 do
    if _G.aeroTileWindows[i] == w.address then
      table.remove(_G.aeroTileWindows, i)
    end
  end
end)

-- CTRL + SHIFT + ESC: close the app opened from tiles and return to the menu
hl.bind("CTRL + SHIFT + ESCAPE", function ()
  local valid = {}
  for _, w in ipairs(hl.get_windows()) do
    valid[w.address] = true
  end
  for _, addr in ipairs(_G.aeroTileWindows) do
    if valid[addr] then
      local w = hl.get_window("address:" .. addr)
      if w ~= nil and not isLauncher(w.class) then
        hl.dispatch(hl.dsp.window.close({ window = w }))
      end
    end
  end
  _G.aeroTileWindows = {}
  if hl.get_window("class:xbox-launcher") == nil then
    hl.exec_cmd(menu)
  end
end)
