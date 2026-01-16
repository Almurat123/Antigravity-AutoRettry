--- === AntigravityAutoRetry ===
--- Smart auto-retry for Antigravity (VS Code-like webview) using pixel color detection.
--- Calibrate once, runs silently, clicks only when retry button is present.

local obj = {}
obj.__index = obj

obj.name = "AntigravityAutoRetry"
obj.version = "1.0.0"
obj.author = "you"
obj.license = "MIT"

-- ===== Defaults =====
obj.defaults = {
  appName = "Antigravity",
  intervalSec = 10,
  enabled = true,

  -- relative click point inside focused window (calibrated)
  rx = 0.94,
  ry = 0.94,

  -- expected RGB (0..1) at button center (calibrated)
  expected = { r = 0.20, g = 0.55, b = 0.95 },
  tolerance = 0.18,

  -- UI
  showClickAlert = false, -- true: every click shows alert
}

-- runtime state
obj.cfg = {}
obj._timer = nil
obj._hotkeys = nil

-- ===== Persistence =====
local function configPath()
  return hs.configdir .. "/AntigravityAutoRetry.json"
end

local function deepCopy(t)
  local o = {}
  for k, v in pairs(t) do
    if type(v) == "table" then o[k] = deepCopy(v) else o[k] = v end
  end
  return o
end

function obj:_loadConfig()
  self.cfg = deepCopy(self.defaults)

  local p = configPath()
  local f = io.open(p, "r")
  if not f then return end
  local raw = f:read("*a")
  f:close()

  local decoded = hs.json.decode(raw)
  if type(decoded) ~= "table" then return end

  -- shallow merge; nested expected table handled explicitly
  for k, v in pairs(decoded) do
    if k == "expected" and type(v) == "table" then
      self.cfg.expected = { r = v.r or self.cfg.expected.r, g = v.g or self.cfg.expected.g, b = v.b or self.cfg.expected.b }
    else
      self.cfg[k] = v
    end
  end
end

function obj:_saveConfig()
  local p = configPath()
  local raw = hs.json.encode(self.cfg, true, true)
  local f = io.open(p, "w")
  if not f then
    hs.alert.show("AutoRetry: cannot write config")
    return
  end
  f:write(raw)
  f:close()
end

-- ===== Helpers =====
function obj:_getFocusedWin()
  local app = hs.application.get(self.cfg.appName)
  if not app then return nil end
  return app:focusedWindow()
end

function obj:_toAbsPoint(win, rx, ry)
  local f = win:frame()
  return { x = f.x + f.w * rx, y = f.y + f.h * ry }
end

function obj:_colorDistance(c1, c2)
  local dr = (c1.r - c2.r)
  local dg = (c1.g - c2.g)
  local db = (c1.b - c2.b)
  return math.sqrt(dr * dr + dg * dg + db * db)
end

function obj:_sampleColorAt(pt)
  -- sample from the screen where the point is
  local scr = hs.screen.mainScreen()
  local all = hs.screen.allScreens()
  for _, s in ipairs(all) do
    local f = s:frame()
    if pt.x >= f.x and pt.x <= f.x + f.w and pt.y >= f.y and pt.y <= f.y + f.h then
      scr = s
      break
    end
  end

  local img = scr:snapshot()
  if not img then return nil end
  local c = img:colorAt(pt)
  if not c then return nil end
  return hs.drawing.color.asRGB(c) -- {r,g,b,a}
end

-- ===== Core =====
function obj:_tick()
  if not self.cfg.enabled then return end

  local win = self:_getFocusedWin()
  if not win then return end

  local pt = self:_toAbsPoint(win, self.cfg.rx, self.cfg.ry)
  local c = self:_sampleColorAt(pt)
  if not c then return end

  local d = self:_colorDistance(c, self.cfg.expected)
  if d <= self.cfg.tolerance then
    hs.eventtap.leftClick(pt)
    if self.cfg.showClickAlert then
      hs.alert.show("Retry clicked")
    end
  end
end

-- ===== Public API =====
function obj:start()
  self:_loadConfig()

  if self._timer then self._timer:stop() end
  self._timer = hs.timer.doEvery(self.cfg.intervalSec, function() self:_tick() end)

  self:bindHotkeys() -- defaults
  return self
end

function obj:stop()
  if self._timer then self._timer:stop(); self._timer = nil end
  if self._hotkeys then self._hotkeys:delete(); self._hotkeys = nil end
  return self
end

function obj:setEnabled(v)
  self.cfg.enabled = not not v
  self:_saveConfig()
end

function obj:toggle()
  self:setEnabled(not self.cfg.enabled)
  hs.alert.show("AutoRetry: " .. (self.cfg.enabled and "ON" or "OFF"))
end

function obj:clickOnce()
  local win = self:_getFocusedWin()
  if not win then
    hs.alert.show("Focus " .. self.cfg.appName .. " first")
    return
  end
  local pt = self:_toAbsPoint(win, self.cfg.rx, self.cfg.ry)
  hs.eventtap.leftClick(pt)
  hs.alert.show("Clicked once")
end

function obj:calibrateAtMouse()
  local win = self:_getFocusedWin()
  if not win then
    hs.alert.show("Focus " .. self.cfg.appName .. " first")
    return
  end

  local f = win:frame()
  local p = hs.mouse.absolutePosition()

  self.cfg.rx = (p.x - f.x) / f.w
  self.cfg.ry = (p.y - f.y) / f.h

  local c = self:_sampleColorAt(p)
  if c then
    self.cfg.expected = { r = c.r, g = c.g, b = c.b }
    self:_saveConfig()
    hs.alert.show(string.format("Calibrated ✅ rx=%.4f ry=%.4f", self.cfg.rx, self.cfg.ry))
  else
    hs.alert.show("Calibrate failed: cannot sample color")
  end
end

-- Hotkeys:
-- Toggle:     Cmd+Ctrl+R
-- Calibrate:  Cmd+Ctrl+K (mouse on Retry center)
-- Test click: Cmd+Ctrl+P
function obj:bindHotkeys(mapping)
  if self._hotkeys then self._hotkeys:delete() end

  mapping = mapping or {
    toggle = { {"cmd","ctrl"}, "R" },
    calibrate = { {"cmd","ctrl"}, "K" },
    testClick = { {"cmd","ctrl"}, "P" },
  }

  self._hotkeys = hs.hotkey.modal.new()
  -- we don't enter modal; we just bind with a “hotkey collection” style:
  hs.hotkey.bind(mapping.toggle[1], mapping.toggle[2], function() self:toggle() end)
  hs.hotkey.bind(mapping.calibrate[1], mapping.calibrate[2], function() self:calibrateAtMouse() end)
  hs.hotkey.bind(mapping.testClick[1], mapping.testClick[2], function() self:clickOnce() end)

  return self
end

return obj
