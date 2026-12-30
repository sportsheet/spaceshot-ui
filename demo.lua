local lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/sportsheet/spaceshot-ui/main/lib.lua"))()

local win = lib.window({
	title = "spaceshot.pro",
	folder = "myhub",
	key = Enum.KeyCode.LeftAlt,
})

local main = win.tab("Main")
local move = main.group("Movement")
local misc = main.group("Misc", "right")
local vis = win.tab("Visuals")
local esp = vis.sub("Players")
local look = esp.group("Colors")
local pv = esp.group("Preview", "right").preview()
local world = vis.sub("World").group("Lighting")

local sprint = move.toggle({ text = "Auto sprint", icon = "run", flag = "sprint", bind = Enum.KeyCode.G, call = function(v) print("sprint", v) end })
move.toggle({ text = "Slow walk", icon = "walk", flag = "slow", bind = Enum.KeyCode.C, mode = "hold", call = function(v) print("slow", v) end })
move.slider({ text = "Speed", flag = "speed", min = 16, max = 100, def = 16, call = function(v) print("speed", v) end })
move.slider({ text = "Smooth", flag = "smooth", min = 0, max = 1, step = 0.05, def = 0.5, unit = "s" })
move.bind({ text = "Dash", icon = "flash", flag = "dash", def = Enum.KeyCode.Q, call = function() print("dash") end })

local more = sprint.more()
more.slider({ text = "Boost", flag = "boost", min = 1, max = 5, step = 0.1, def = 1.5, unit = "x" })
more.drop({ text = "Direction", flag = "dir", list = { "Forward", "Any" }, def = "Forward" })
more.toggle({ text = "Only on ground", flag = "ground", def = true, bind = false })

misc.drop({ text = "Mode", flag = "mode", list = { "Near", "Far", "Random" }, def = "Near", call = function(v) print("mode", v) end })
misc.drop({ text = "Targets", flag = "targets", list = { "Players", "Bots", "Bosses" }, multi = true, def = { "Bots" } })
misc.input({ text = "Nickname", flag = "nick", hint = "type here" })
misc.line()
misc.button({ text = "Say hi", call = function() win.notify("Hi! It works.") end })
misc.label("Text wraps onto the next line when it does not fit.")

look.color({ text = "Highlight", flag = "glow", def = Color3.fromRGB(90, 200, 160), call = pv.box })
look.toggle({ text = "Show names", flag = "names", def = true, call = pv.name })
pv.box(win.flags.glow)
pv.name(win.flags.names)

world.toggle({ text = "Full bright", flag = "bright" })
world.slider({ text = "Time", flag = "time", min = 0, max = 24, step = 0.5, def = 14, unit = "h" })

win.settings(win.tab("Settings"))
win.onkill(function() print("unloaded") end)
win.auto()
