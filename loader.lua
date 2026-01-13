if getgenv().KaitoHubxAndromeda then
    local oldGui = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("KaitoPornHub")
    if oldGui then oldGui:Destroy() end
    getgenv().KaitoHubxAndromeda = nil
end
getgenv().KaitoHubxAndromeda = true

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- =========================================================
-- SPLASH
-- =========================================================
local splashGui = Instance.new("ScreenGui", PlayerGui)
splashGui.IgnoreGuiInset = true
splashGui.ResetOnSpawn = false

local bg = Instance.new("Frame", splashGui)
bg.Size = UDim2.new(1,0,1,0)
bg.BackgroundColor3 = Color3.fromRGB(10,10,18)

local titleSplash = Instance.new("TextLabel", bg)
titleSplash.Size = UDim2.new(0,600,0,120)
titleSplash.Position = UDim2.new(0.5,0,0.45,0)
titleSplash.AnchorPoint = Vector2.new(0.5,0.5)
titleSplash.BackgroundTransparency = 1
titleSplash.Text = "KITINGS 🌌"
titleSplash.Font = Enum.Font.GothamBold
titleSplash.TextSize = 90
titleSplash.TextColor3 = Color3.fromRGB(90,170,255)

local percentText = Instance.new("TextLabel", bg)
percentText.Size = UDim2.new(0,200,0,40)
percentText.Position = UDim2.new(0.5,0,0.55,0)
percentText.AnchorPoint = Vector2.new(0.5,0.5)
percentText.BackgroundTransparency = 1
percentText.Text = "0%"
percentText.Font = Enum.Font.Gotham
percentText.TextSize = 28
percentText.TextColor3 = Color3.fromRGB(200,200,255)

for i = 0,100 do
    percentText.Text = i.."%"
    task.wait(0.02)
end

splashGui:Destroy()

local gui = Instance.new("ScreenGui", PlayerGui)
gui.Name = "KaitoHubxAndromeda"
gui.ResetOnSpawn = false
gui.Enabled = false 
 
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 320, 0, 250)
main.Position = UDim2.new(0.5, -160, 0.3, 0)
main.BackgroundColor3 = Color3.fromRGB(245, 240, 255)
main.Active = true
main.Draggable = true 
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
 
-- TOMBOL X & MINIMIZE
local close = Instance.new("TextButton", main)
close.Size = UDim2.new(0, 26, 0, 26)
close.Position = UDim2.new(1, -32, 0, 7)
close.Text = "X"
close.Font = Enum.Font.GothamBold
close.BackgroundColor3 = Color3.fromRGB(255, 120, 120)
close.TextColor3 = Color3.new(1,1,1)
close.ZIndex = 10
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)
 
local mini = Instance.new("TextButton", main)
mini.Size = UDim2.new(0, 26, 0, 26)
mini.Position = UDim2.new(1, -62, 0, 7)
mini.Text = "-"
mini.Font = Enum.Font.GothamBold
mini.BackgroundColor3 = Color3.fromRGB(190, 180, 255)
mini.TextColor3 = Color3.new(1,1,1)
mini.ZIndex = 10
Instance.new("UICorner", mini).CornerRadius = UDim.new(0, 6)
 
-- BAR MINI
local bar = Instance.new("TextButton", gui)
bar.Size = UDim2.new(0, 140, 0, 30)
bar.Position = UDim2.new(0.5, -70, 0, 10)
bar.BackgroundColor3 = Color3.fromRGB(140, 130, 220)
bar.Text = "KITINGSSCRIPT"
bar.Font = Enum.Font.GothamBold
bar.TextColor3 = Color3.new(1,1,1)
bar.Visible = false
bar.Active = true
bar.Draggable = true 
Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 8)
 
close.MouseButton1Click:Connect(function() gui:Destroy() getgenv().KaitoHubxAndromeda = nil end)
mini.MouseButton1Click:Connect(function() main.Visible = false; bar.Visible = true end)
bar.MouseButton1Click:Connect(function() main.Visible = true; bar.Visible = false end)
 
task.spawn(function()
    task.wait(1.5)
    splashGui:Destroy()
    gui.Enabled = true 
end)
 
-- TITLE
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, -80, 0, 30)
title.Position = UDim2.new(0, 15, 0, 5)
title.BackgroundTransparency = 1
title.Text = "🌌KITINGSSCRIPT🌌"
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextColor3 = Color3.fromRGB(90, 70, 140)
title.TextXAlignment = Enum.TextXAlignment.Left
 
local content = Instance.new("Frame", main)
content.Size = UDim2.new(1, -20, 1, -50)
content.Position = UDim2.new(0, 10, 0, 40)
content.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 8)
 
local menu = Instance.new("Frame", content)
menu.Size = UDim2.new(0, 85, 1, -10)
menu.Position = UDim2.new(0, 5, 0, 5)
menu.BackgroundTransparency = 1
Instance.new("UIListLayout", menu).Padding = UDim.new(0, 5)
 
local view = Instance.new("ScrollingFrame", content)
view.Size = UDim2.new(1, -100, 1, -10)
view.Position = UDim2.new(0, 95, 0, 5)
view.BackgroundTransparency = 1
view.ScrollBarThickness = 2
view.AutomaticCanvasSize = Enum.AutomaticSize.Y
 
local function createCategory(parent, name, scripts)
    local categoryFrame = Instance.new("Frame", parent)
    categoryFrame.Size = UDim2.new(1, -5, 0, 25)
    categoryFrame.BackgroundTransparency = 1
    local btn = Instance.new("TextButton", categoryFrame)
    btn.Size = UDim2.new(1, 0, 0, 25); btn.Text = "[+] " .. name; btn.Font = Enum.Font.GothamBold; btn.TextSize = 11; btn.TextColor3 = Color3.fromRGB(100, 80, 160); btn.BackgroundColor3 = Color3.fromRGB(240, 235, 255); btn.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    local listFrame = Instance.new("Frame", parent)
    listFrame.Size = UDim2.new(1, -5, 0, 0); listFrame.Visible = false; listFrame.BackgroundTransparency = 1
    local layout = Instance.new("UIListLayout", listFrame); layout.Padding = UDim.new(0, 4)
    for _, s in pairs(scripts) do
        local sFrame = Instance.new("Frame", listFrame); sFrame.Size = UDim2.new(1, 0, 0, 28); sFrame.BackgroundColor3 = Color3.fromRGB(250, 250, 250); Instance.new("UICorner", sFrame).CornerRadius = UDim.new(0, 4)
        local sTitle = Instance.new("TextLabel", sFrame); sTitle.Size = UDim2.new(0.75, 0, 1, 0); sTitle.Position = UDim2.new(0, 5, 0, 0); sTitle.Text = s.Title; sTitle.Font = Enum.Font.Gotham; sTitle.TextSize = 10; sTitle.BackgroundTransparency = 1; sTitle.TextXAlignment = Enum.TextXAlignment.Left
        local play = Instance.new("TextButton", sFrame); play.Size = UDim2.new(0, 24, 0, 24); play.Position = UDim2.new(1, -28, 0.5, -12); play.Text = "▶"; play.Font = Enum.Font.GothamBold; play.BackgroundColor3 = Color3.fromRGB(140, 130, 220); play.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", play).CornerRadius = UDim.new(0, 5)
        play.MouseButton1Click:Connect(function() loadstring(s.Script)() end)
    end
    btn.MouseButton1Click:Connect(function()
        listFrame.Visible = not listFrame.Visible
        btn.Text = (listFrame.Visible and "[-] " or "[+] ") .. name
        listFrame.Size = listFrame.Visible and UDim2.new(1, -5, 0, layout.AbsoluteContentSize.Y + 5) or UDim2.new(1, -5, 0, 0)
    end)
end
 
local function makeTab(name)
    local b = Instance.new("TextButton", menu); b.Size = UDim2.new(1, 0, 0, 30); b.Text = name; b.Font = Enum.Font.Gotham; b.TextSize = 11; b.BackgroundColor3 = Color3.fromRGB(240, 240, 255); Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end
 
local homeTab = makeTab("Home")
local mainTab = makeTab("Main")
local uniTab = makeTab("Universal")
local trollTab = makeTab("Troll")
local animTab = makeTab("Anim")
local setTab = makeTab("Setting")
 
-- TAB HOME
homeTab.MouseButton1Click:Connect(function()
    view:ClearAllChildren()
    local layout = Instance.new("UIListLayout", view); layout.Padding = UDim.new(0, 8); layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    local welcome = Instance.new("TextLabel", view); welcome.Size = UDim2.new(1, 0, 0, 30); welcome.Text = "ACCOUNT"; welcome.Font = Enum.Font.GothamBold; welcome.TextSize = 14; welcome.TextColor3 = Color3.fromRGB(100, 80, 160); welcome.BackgroundTransparency = 1
    local infoName = Instance.new("TextLabel", view); infoName.Size = UDim2.new(1, 0, 0, 20); infoName.Text = "Name: "..Player.Name; infoName.Font = Enum.Font.GothamMedium; infoName.TextSize = 12; infoName.TextColor3 = Color3.fromRGB(80, 80, 80); infoName.BackgroundTransparency = 1
    local onlineFrame = Instance.new("Frame", view); onlineFrame.Size = UDim2.new(0, 80, 0, 25); onlineFrame.BackgroundTransparency = 1
    local dot = Instance.new("Frame", onlineFrame); dot.Size = UDim2.new(0, 10, 0, 10); dot.Position = UDim2.new(0, 5, 0.5, -5); dot.BackgroundColor3 = Color3.fromRGB(0, 255, 100); Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    local onlineText = Instance.new("TextLabel", onlineFrame); onlineText.Size = UDim2.new(1, -20, 1, 0); onlineText.Position = UDim2.new(0, 20, 0, 0); onlineText.Text = "Online"; onlineText.Font = Enum.Font.GothamMedium; onlineText.TextSize = 12; onlineText.TextColor3 = Color3.fromRGB(0, 200, 80); onlineText.BackgroundTransparency = 1; onlineText.TextXAlignment = Enum.TextXAlignment.Left
    local line = Instance.new("Frame", view); line.Size = UDim2.new(0.8, 0, 0, 1); line.BackgroundColor3 = Color3.fromRGB(230, 230, 230); line.BorderSizePixel = 0
    local freeText = Instance.new("TextLabel", view); freeText.Size = UDim2.new(1, 0, 0, 30); freeText.Text = "SCRIPT BY KITINGS"; freeText.Font = Enum.Font.GothamBold; freeText.TextSize = 12; freeText.TextColor3 = Color3.fromRGB(150, 150, 150); freeText.BackgroundTransparency = 1
end)
 
-- TAB MAIN (UPDATED WITH NEW GAMES)
mainTab.MouseButton1Click:Connect(function()
    view:ClearAllChildren(); local layout = Instance.new("UIListLayout", view); layout.Padding = UDim.new(0, 6)
    createCategory(view, "Blox Fruits", {
        {Title = "Hoho Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_Screen"))()'},
        {Title = "Zaque Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Mei2232/ZaqueHub/main/ZaqueBf"))()'},
        {Title = "Alchemy Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/DeisS9/AlchemyHub/main/Main.lua"))()'},
        {Title = "Redz Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/REDZHUB/BLOXY/main/API"))()'}
    })
    createCategory(view, "Fish It!", {
        {Title = "Lynx Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/4LynxX/Lynx/refs/heads/main/LynxxMain.lua"))()'},
        {Title = "Fruity Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/FruityHub/FishIt/main/Source.lua"))()'},
        {Title = "Mango Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Aisuruu/MangoHub/main/Main.lua"))()'}
    })
    createCategory(view, "Evade", {
        {Title = "Tora Is Me", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/ToraIsMe/ToraIsMe/main/0Evade"))()'},
        {Title = "MZM Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/MZM-SCRIPTS/MZM-Hub/main/Evade.lua"))()'}
    })
    createCategory(view, "Steal a Brainrot", {
        {Title = "Brainrot Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/HojoHub/Main/main/StealABrainrot.lua"))()'},
        {Title = "Ez Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/EzzHub/Loader/main/Brainrot"))()'}
    })
    createCategory(view, "Fisch", {
        {Title = "Fisch-Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Aisuruu/FischHub/main/Main.lua"))()'},
        {Title = "Zenith Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/Zisuruu/ZenithHub/main/Fisch.lua"))()'}
    })
    createCategory(view, "Brookhaven", {
        {Title = "Ice Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/IceM4n/IceHub/main/Brookhaven"))()'},
        {Title = "R4D Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/R4D-Scripts/Brookhaven/main/Main.lua"))()'}
    })
    createCategory(view, "Bakso Malang Anomalies", {
        {Title = "Bakso Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/BaimScripts/Main/main/BaksoMalang.lua"))()'}
    })
    createCategory(view, "99 Night Forest", {
        {Title = "Forest Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/HojoHub/Main/main/99NightForest.lua"))()'}
    })
    createCategory(view, "The Forge", {
        {Title = "Forge Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/BaimScripts/Main/main/TheForge.lua"))()'}
    })
    createCategory(view, "Murder Mystery 2", {
        {Title = "Vortex Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/VortexHub/MM2/main/Main.lua"))()'},
        {Title = "Gamer Hub", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/GamerScripter/Main/main/MM2.lua"))()'}
    })
end)
 
-- TAB UNIVERSAL
uniTab.MouseButton1Click:Connect(function()
    view:ClearAllChildren(); local layout = Instance.new("UIListLayout", view); layout.Padding = UDim.new(0, 8)
    local unis = {
        {Title = "MarV (key sistem)", Script = 'loadstring(game:HttpGet("https://marvscript.my.id/scripts/MarV"))()'},
        {Title = "Brutal Fly", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/KazeOnit/Scripts/main/BrutalFly.lua"))()'},
        {Title = "Anti-AFK", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/KazeOnit/Scripts/main/AntiAFK.lua"))()'},
        {Title = "Infinite Yield", Script = "loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()"},
        {Title = "Dex Explorer", Script = "loadstring(game:HttpGet('https://raw.githubusercontent.com/infyiff/backup/main/dex.lua'))()"}
    }
    for _, s in pairs(unis) do
        local f = Instance.new("Frame", view); f.Size = UDim2.new(1, -5, 0, 32); f.BackgroundColor3 = Color3.fromRGB(252, 252, 252); Instance.new("UICorner", f).CornerRadius = UDim.new(0, 5)
        local t = Instance.new("TextLabel", f); t.Size = UDim2.new(0.8, 0, 1, 0); t.Position = UDim2.new(0, 8, 0, 0); t.Text = s.Title; t.Font = Enum.Font.Gotham; t.TextSize = 11; t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left
        local p = Instance.new("TextButton", f); p.Size = UDim2.new(0, 24, 0, 24); p.Position = UDim2.new(1, -28, 0.5, -12); p.Text = "▶"; p.BackgroundColor3 = Color3.fromRGB(140, 130, 220); p.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", p).CornerRadius = UDim.new(0, 5); p.MouseButton1Click:Connect(function() loadstring(s.Script)() end)
    end
end)
 
-- TAB TROLL
trollTab.MouseButton1Click:Connect(function()
    view:ClearAllChildren(); local layout = Instance.new("UIListLayout", view); layout.Padding = UDim.new(0, 8)
    local trolls = {
        {Title = "Ghost Hub (Fling All)", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/DigitalityScripts/Roblox-Scripts/main/Ghost%20Hub"))()'},
        {Title = "Nameless Admin (CMD Dewa)", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source"))()'},
        {Title = "Universal Fling GUI", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/0866/lua/main/UniversalFling.lua"))()'}
    }
    for _, s in pairs(trolls) do
        local f = Instance.new("Frame", view); f.Size = UDim2.new(1, -5, 0, 32); f.BackgroundColor3 = Color3.fromRGB(255, 240, 240); Instance.new("UICorner", f).CornerRadius = UDim.new(0, 5)
        local t = Instance.new("TextLabel", f); t.Size = UDim2.new(0.8, 0, 1, 0); t.Position = UDim2.new(0, 8, 0, 0); t.Text = s.Title; t.Font = Enum.Font.GothamBold; t.TextSize = 10; t.TextColor3 = Color3.fromRGB(200, 50, 50); t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left
        local p = Instance.new("TextButton", f); p.Size = UDim2.new(0, 24, 0, 24); p.Position = UDim2.new(1, -28, 0.5, -12); p.Text = "🔥"; p.BackgroundColor3 = Color3.fromRGB(255, 100, 100); p.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", p).CornerRadius = UDim.new(0, 5); p.MouseButton1Click:Connect(function() loadstring(s.Script)() end)
    end
end)
 
-- TAB ANIM
animTab.MouseButton1Click:Connect(function()
    view:ClearAllChildren(); local layout = Instance.new("UIListLayout", view); layout.Padding = UDim.new(0, 8)
    local anims = {
        {Title = "Emote Gui", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua"))()'},
        {Title = "Animated", Script = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/echelonvanta/Scripts/refs/heads/main/Animstions%20Hub/animation.lua"))()'},
        {Title = "Ultimate Emotes", Script = "loadstring(game:HttpGet('https://raw.githubusercontent.com/SudoR2k/Roblox/main/UltimateEmoteGUI.lua'))()"}
    }
    for _, s in pairs(anims) do
        local f = Instance.new("Frame", view); f.Size = UDim2.new(1, -5, 0, 32); f.BackgroundColor3 = Color3.fromRGB(252, 252, 252); Instance.new("UICorner", f).CornerRadius = UDim.new(0, 5)
        local t = Instance.new("TextLabel", f); t.Size = UDim2.new(0.8, 0, 1, 0); t.Position = UDim2.new(0, 8, 0, 0); t.Text = s.Title; t.Font = Enum.Font.Gotham; t.TextSize = 11; t.BackgroundTransparency = 1; t.TextXAlignment = Enum.TextXAlignment.Left
        local p = Instance.new("TextButton", f); p.Size = UDim2.new(0, 24, 0, 24); p.Position = UDim2.new(1, -28, 0.5, -12); p.Text = "▶"; p.BackgroundColor3 = Color3.fromRGB(140, 130, 220); p.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", p).CornerRadius = UDim.new(0, 5); p.MouseButton1Click:Connect(function() loadstring(s.Script)() end)
    end
end)
 
-- TAB SETTING
setTab.MouseButton1Click:Connect(function()
    view:ClearAllChildren(); local layout = Instance.new("UIListLayout", view); layout.Padding = UDim.new(0, 8)
    local function setBtn(name, color, callback)
        local b = Instance.new("TextButton", view); b.Size = UDim2.new(1, -10, 0, 30); b.Text = name; b.BackgroundColor3 = color; b.TextColor3 = Color3.new(1,1,1); b.Font = Enum.Font.GothamBold; b.TextSize = 10; Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6); b.MouseButton1Click:Connect(callback)
    end
    setBtn("Theme: Light Mode", Color3.fromRGB(140, 130, 220), function() main.BackgroundColor3 = Color3.fromRGB(245, 240, 255); content.BackgroundColor3 = Color3.fromRGB(255, 255, 255) end)
    setBtn("Theme: Dark Mode", Color3.fromRGB(40, 40, 40), function() main.BackgroundColor3 = Color3.fromRGB(30, 30, 30); content.BackgroundColor3 = Color3.fromRGB(45, 45, 45) end)
    setBtn("Theme: Andromeda Blue", Color3.fromRGB(30, 60, 100), function() main.BackgroundColor3 = Color3.fromRGB(20, 40, 70); content.BackgroundColor3 = Color3.fromRGB(30, 50, 90) end)
    setBtn("Theme: Gray Steel", Color3.fromRGB(80, 80, 80), function() main.BackgroundColor3 = Color3.fromRGB(60, 60, 60); content.BackgroundColor3 = Color3.fromRGB(75, 75, 75) end)
    setBtn("Destroy GUI", Color3.fromRGB(200, 80, 80), function() gui:Destroy() getgenv().KaitoHubxAndromeda = nil end)
end)
 
homeTab:MouseButton1Click()
