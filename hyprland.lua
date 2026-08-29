-- Skynet: smoked-glass compositor look.
-- Squircle corners, frost blur, inner glow, iridescent rim.

local active_border_color = { colors = { "rgba(f8fbffcc)", "rgba(7ecfffdd)" }, angle = 125 }
local inactive_border_color = "rgba(5c708c44)"

hl.config({
  general = {
    gaps_in = 8,
    gaps_out = 16,
    border_size = 2,
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
    groupbar = {
      rounding = 8,
      rounding_power = 3.4,
      gradient_rounding = 8,
      gradient_rounding_power = 3.4,
      text_color = "rgb(e8f1fb)",
      text_color_inactive = "rgba(e8f1fb90)",
      col = {
        active = "rgba(7ecfff40)",
        inactive = "rgba(0b122055)",
      },
    },
  },

  decoration = {
    rounding = 16,
    rounding_power = 3.4,
    fullscreen_opacity = 1.0,

    blur = {
      enabled = true,
      size = 8,
      passes = 3,
      ignore_opacity = true,
      new_optimizations = true,
      xray = false,
      noise = 0.018,
      contrast = 0.92,
      brightness = 0.82,
      vibrancy = 0.22,
      vibrancy_darkness = 0.08,
      popups = true,
      popups_ignorealpha = 0.2,
    },

    shadow = {
      enabled = true,
      range = 28,
      render_power = 3,
      offset = { 0, 8 },
      scale = 0.97,
      color = "rgba(7ecfff28)",
      color_inactive = "rgba(04080f55)",
    },

    glow = {
      enabled = true,
      range = 14,
      render_power = 3,
      color = "rgba(7ecfff3a)",
      color_inactive = "rgba(7ecfff12)",
    },
  },
})

hl.curve("liquid", { type = "bezier", points = { { 0.22, 1 }, { 0.36, 1 } } })
hl.animation({ leaf = "windows", enabled = true, speed = 4.2, bezier = "liquid" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.5, bezier = "liquid", style = "popin 88%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.7, bezier = "linear", style = "popin 88%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.1, bezier = "almostLinear" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4.2, bezier = "liquid", style = "fade" })

-- Readable glass: apps stay mostly solid, terminals show more of the wallpaper.
o.window({ tag = "default-opacity" }, { opacity = "0.93 override 0.88 override 1.0 override" })
o.window({ tag = "terminal" }, { opacity = "0.82 override 0.76 override 1.0 override" })

-- Frost the shell surfaces so bar, menus, OSD, and notifications read as glass.
hl.layer_rule({
  match = {
    namespace = "^(omarchy-bar|omarchy-menu|omarchy-notifications|omarchy-osd|omarchy-clipboard|omarchy-emojis|omarchy-polkit|omarchy-image-selector|omarchy-reminders)$",
  },
  blur = true,
  ignore_alpha = 0.2,
})

-- Red optics wake or sleep each time the wallpaper is fully visible.
local eyes_script = (os.getenv("HOME") or "") .. "/.local/state/omarchy/current/theme/skynet-eyes"
local eyes_last_clear = false
local eyes_primed = false
local eyes_gen = 0

do
  local ok, ws = pcall(function()
    return hl.get_active_workspace()
  end)
  if ok and ws then
    local empty = ws.is_empty
    if empty == nil then
      empty = (ws.windows or 0) == 0
    end
    eyes_last_clear = empty and true or false
    eyes_primed = true
  end
end

local function eyes_workspace_clear()
  local ok, ws = pcall(function()
    return hl.get_active_workspace()
  end)
  if not ok or not ws then
    return false
  end

  local empty = ws.is_empty
  if empty == nil then
    empty = (ws.windows or 0) == 0
  end
  if not empty then
    return false
  end

  local special_ok, special = pcall(function()
    return hl.get_active_special_workspace()
  end)
  if special_ok and special then
    local special_empty = special.is_empty
    if special_empty == nil then
      special_empty = (special.windows or 0) == 0
    end
    if not special_empty then
      return false
    end
  end

  return true
end

local function eyes_toggle()
  hl.exec_cmd(eyes_script .. " >/dev/null 2>&1")
end

local function eyes_evaluate(reason)
  local clear = eyes_workspace_clear()

  if not eyes_primed then
    eyes_primed = true
    eyes_last_clear = clear
    return
  end

  if reason == "workspace" then
    if clear then
      eyes_toggle()
    end
  elseif clear and not eyes_last_clear then
    eyes_toggle()
  end

  eyes_last_clear = clear
end

local function eyes_schedule(reason)
  eyes_gen = eyes_gen + 1
  local token = eyes_gen
  hl.timer(function()
    if token == eyes_gen then
      eyes_evaluate(reason)
    end
  end, { timeout = 90, type = "oneshot" })
end

hl.on("workspace.active", function()
  eyes_schedule("workspace")
end)
hl.on("window.close", function()
  eyes_schedule("window")
end)
hl.on("window.destroy", function()
  eyes_schedule("window")
end)
hl.on("window.open", function()
  eyes_schedule("window")
end)
hl.on("window.move_to_workspace", function()
  eyes_schedule("window")
end)
