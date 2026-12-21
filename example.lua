
local Lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/jaylensotufffff/aether-ui-release-v1.00/main/library.lua"))()

--// WINDOW

local Window = Lib:CreateWindow({
    -- basics
    Title = "Aether",
    Subtitle = "Full UI Example",
    Icon = "zap",
    Version = "1.0.0",

    -- look and size
    Accent = Color3.fromRGB(170, 100, 255),
    Sidebar = "icons",                      -- "icons" or "full"
    MinSize = Vector2.new(400, 280),
    -- Size = UDim2.fromOffset(700, 480),   -- fixed size, turns off auto sizing
    SearchPlaceholder = " ",

    -- behavior
    ToggleKey = Enum.KeyCode.RightShift,    -- opens and closes the menu
    ESPPreview = true,                      -- false disables the ESP preview

    -- saving and identity
    Folder = "Aether",                      -- where configs are saved
    EnvKey = "__AetherUI",                  -- unloads the old copy on re-run
    -- HubId = "myhub",                     -- optional, letters and numbers, max 12

    
    LoadingScreen = false,                   -- false turns the loading card off
    LoadingDuration = 3,                    -- seconds
    ChangedDots = true,                     -- dot + reset on changed settings
    RememberPanels = true,                  -- reopen the panels you left open
})

--// MAIN TAB

local Main = Window:AddTab("Main", "sparkles")

local Welcome = Main:AddLeftGroupbox("Welcome", { Icon = "sparkles" })

Welcome:AddParagraph(
    "Welcome to Aether",
    "Click the arrow next to a toggle to open its settings. Tap a dot to reset that setting."
)
Welcome:AddLabel("Version: 1.0.0")
Welcome:AddLabel("Status: Loaded")
Welcome:AddButton({
    Text = "Test Notification",
    Icon = "bell",
    Func = function()
        Lib:Notify({ Title = "Aether", Text = "Everything is working!", Type = "success", Duration = 4 })
    end
})
Welcome:AddButton({ Text = "Expand All Options", Func = function() Lib:ExpandAllOptions(true) end })
Welcome:AddButton({ Text = "Collapse All Options", Func = function() Lib:ExpandAllOptions(false) end })

local PlayerBox = Main:AddRightGroupbox("Player Information", { Icon = "user" })

local PlayerExample = PlayerBox:AddToggle("PlayerExample", { Text = "Example Toggle", Default = false })
PlayerExample:AddOptions(function(Opt)
    Opt:AddSlider("PlayerValue", { Text = "Example Value", Min = 0, Max = 100, Default = 50, Suffix = "%" })
    Opt:AddDropdown("PlayerMode", { Text = "Mode", Values = { "Default", "Performance", "Quality" }, Default = 1 })
end)

--// COMBAT TAB

local Combat = Window:AddTab("Combat", "swords")

local Aimbot = Combat:AddSubTab("Aimbot")
local AimSettings = Aimbot:AddLeftGroupbox("Aimbot Settings", { Icon = "crosshair" })

local AimEnabled = AimSettings:AddToggle("AimbotEnabled", { Text = "Enabled", Default = false })
AimEnabled:AddKeyPicker("AimbotKey", { Default = "MB2", Mode = "Hold" })

local AimOpt = AimEnabled:AddOptions({ Open = true })
AimOpt:AddToggle("AimbotTeamCheck", { Text = "Team Check", Default = true })
AimOpt:AddSlider("AimbotFOV", { Text = "Field Of View", Min = 10, Max = 500, Default = 120, Suffix = "px" })
AimOpt:AddSlider("AimbotSmoothness", { Text = "Smoothness", Min = 1, Max = 20, Default = 5 })
AimOpt:AddDropdown("AimbotPart", { Text = "Target Part", Values = { "Head", "Torso", "HumanoidRootPart" }, Default = 1 })

-- a toggle with options inside another options panel
AimOpt:AddToggle("AimbotPrediction", { Text = "Prediction", Default = false }):AddOptions(function(Opt)
    Opt:AddSlider("AimbotPredictionAmount", { Text = "Amount", Min = 0, Max = 1, Default = 0.15, Rounding = 2 })
end)

local AimExtra = Aimbot:AddRightGroupbox("Extra Settings", { Icon = "settings" })

AimExtra:AddToggle("AimbotDrawFOV", { Text = "Draw FOV", Default = true }):AddOptions(function(Opt)
    Opt:AddColorPicker("AimbotFOVColor", { Text = "Circle Color", Default = Color3.fromRGB(170, 100, 255) })
    Opt:AddSlider("AimbotFOVThickness", { Text = "Thickness", Min = 1, Max = 4, Default = 1 })
end)

--// TRIGGERBOT SUBTAB

local Triggerbot = Combat:AddSubTab("Triggerbot")
local TriggerSettings = Triggerbot:AddLeftGroupbox("Trigger Settings", { Icon = "target" })

TriggerSettings:AddToggle("TriggerbotEnabled", {
    Text = "Enabled",
    Default = false,
    Options = function(Opt)
        Opt:AddSlider("TriggerbotDelay", { Text = "Delay", Min = 0, Max = 1000, Default = 100, Suffix = "ms" })
    end,
})

--// VISUALS TAB

local Visuals = Window:AddTab("Visuals", "eye")

local ESP = Visuals:AddSubTab("ESP")
local ESPSettings = ESP:AddLeftGroupbox("Player ESP", { Icon = "scan" })

ESPSettings:AddToggle("ESPEnabled", { Text = "Enabled", Default = false })

ESPSettings:AddToggle("ESPBoxes", { Text = "Boxes", Default = true }):AddOptions(function(Opt)
    Opt:AddSegmented("ESPBoxStyle", { Text = "Style", Values = { "2D", "Corner", "3D" }, Default = 2 })
    Opt:AddColorPicker("ESPColor", { Text = "Color", Default = Color3.fromRGB(170, 100, 255) })
    Opt:AddSlider("ESPThickness", { Text = "Thickness", Min = 1, Max = 5, Default = 2 })
    Opt:AddCheckbox("ESPBoxFill", { Text = "Fill Box", Default = false })
end)

ESPSettings:AddToggle("ESPNames", { Text = "Names", Default = true }):AddOptions(function(Opt)
    Opt:AddDropdown("ESPNameText", { Text = "Text", Values = { "Display Name", "Username" }, Default = 1 })
    Opt:AddColorPicker("ESPNameColor", { Text = "Color", Default = Color3.new(1, 1, 1) })
    Opt:AddSlider("ESPNameSize", { Text = "Size", Min = 10, Max = 20, Default = 13, Suffix = "px" })
end)

ESPSettings:AddToggle("ESPHealth", { Text = "Health", Default = true }):AddOptions(function(Opt)
    Opt:AddSegmented("ESPHealthSide", { Text = "Side", Values = { "Left", "Right", "Bottom" }, Default = 1 })
    Opt:AddCheckbox("ESPHealthValue", { Text = "Show Value", Default = true })
end)

ESPSettings:AddToggle("ESPDistance", { Text = "Distance", Default = false }):AddOptions(function(Opt)
    Opt:AddSlider("ESPMaxDistance", { Text = "Max Distance", Min = 100, Max = 2000, Default = 800, Suffix = " st" })
end)

local Tracers = ESPSettings:AddToggle("ESPTracers", { Text = "Tracers", Default = false })
Tracers:AddKeyPicker("ESPTracersKey", { Default = "T", Mode = "Toggle", SyncToggleState = true })
Tracers:AddOptions(function(Opt)
    Opt:AddSegmented("ESPTracerOrigin", { Text = "Origin", Values = { "Bottom", "Center", "Top" }, Default = 1 })
    Opt:AddColorPicker("ESPTracerColor", { Text = "Color", Default = Color3.fromRGB(86, 182, 170) })
end)

--// OTHER VISUALS

local OtherVisuals = Visuals:AddSubTab("Other")
local OtherSettings = OtherVisuals:AddLeftGroupbox("Other Visuals", { Icon = "eye" })

OtherSettings:AddToggle("Fullbright", { Text = "Fullbright", Default = false }):AddOptions(function(Opt)
    Opt:AddSlider("FullbrightLevel", { Text = "Brightness", Min = 1, Max = 10, Default = 3 })
end)

OtherSettings:AddToggle("NoFog", { Text = "Remove Fog", Default = false })

OtherSettings:AddToggle("Crosshair", { Text = "Crosshair", Default = false }):AddOptions(function(Opt)
    Opt:AddSegmented("CrosshairStyle", { Text = "Style", Values = { "Cross", "Dot", "Circle" }, Default = 1 })
    Opt:AddColorPicker("CrosshairColor", { Text = "Color", Default = Color3.fromRGB(92, 184, 128) })
    Opt:AddSlider("CrosshairSize", { Text = "Size", Min = 4, Max = 30, Default = 10, Suffix = "px" })
    Opt:AddSlider("CrosshairGap", { Text = "Gap", Min = 0, Max = 12, Default = 3, Suffix = "px" })
end)

--// INTERFACE TAB

local Interface = Window:AddTab("Interface", "monitor")
local InterfaceSettings = Interface:AddLeftGroupbox("Interface Settings", { Icon = "sliders-horizontal" })

InterfaceSettings:AddParagraph(
    "Customization",
    "Change the appearance and behavior of your Aether interface in the Settings tab."
)
InterfaceSettings:AddButton({
    Text = "Show Notification",
    Func = function()
        Lib:Notify({ Title = "Interface", Text = "Notification test successful.", Type = "info" })
    end
})

--// SHARE CODES, UNDO, HOLD TO CONFIRM

local Sharing = Interface:AddRightGroupbox("Share and Undo", { Icon = "share-2" })
Lib:AddShareControls(Sharing)

Sharing:AddButton({
    Text = "Hold to Reset All",
    Hold = 1.5,
    Func = function()
        Lib:ResetAll()
        Lib:Notify({ Title = "Aether", Text = "Settings reset. Undo brings them back.", Type = "info" })
    end
})

Sharing:AddParagraph("Quick Buttons", "Right-click or long-press a toggle to pin it to your screen.")

--// COMPONENT SHOWCASE

local Showcase = Window:AddTab("Showcase", "camera")
local Components = Showcase:AddLeftGroupbox("Components", { Icon = "component" })

local ShowcaseToggle = Components:AddToggle("ShowcaseToggle", { Text = "Toggle Example", Default = true })

local ShowcaseOpt = ShowcaseToggle:AddOptions({ Open = true })
ShowcaseOpt:AddCheckbox("ShowcaseCheckbox", { Text = "Checkbox Example", Default = false })
ShowcaseOpt:AddSlider("ShowcaseSlider", { Text = "Slider Example", Min = 0, Max = 100, Default = 40 })
ShowcaseOpt:AddRange("ShowcaseRange", { Text = "Range Example", Min = 0, Max = 100, Default = { 20, 80 } })
ShowcaseOpt:AddInput("ShowcaseInput", { Text = "Input Example", Placeholder = "Enter something..." })
ShowcaseOpt:AddTextArea("ShowcaseTextArea", { Text = "Text Area", Height = 80 })

local Pickers = Showcase:AddRightGroupbox("Pickers", { Icon = "palette" })

Pickers:AddDropdown("ShowcaseDropdown", { Text = "Dropdown", Values = { "Option 1", "Option 2", "Option 3" }, Default = 1 })
Pickers:AddSegmented("ShowcaseSegmented", { Text = "Segmented Control", Values = { "Low", "Medium", "High" }, Default = 2 })
Pickers:AddLabel("Color Picker"):AddColorPicker("ShowcaseColor", { Default = Color3.fromRGB(170, 100, 255) })
Pickers:AddLabel("Keybind"):AddKeyPicker("ShowcaseKey", { Default = "F", Mode = "Toggle" })
Pickers:AddDivider()
Pickers:AddCallout("This is an example callout.", "success")

--// LOGS TAB

local Logs = Window:AddTab("Logs", "scroll-text")
local LogBox = Logs:AddLeftGroupbox("Activity Logs", { Icon = "terminal" })

local ActivityLog = LogBox:AddLog({ Height = 150 })

LogBox:AddButton({
    Text = "Add Log Entry",
    Func = function()
        ActivityLog:AddLog("Aether UI test successful.")
    end
})

--// ESP PREVIEW

Lib:HookESP(function(option, value)
    print("[Aether ESP]", option, value)
end)

Lib:CreateESPPreview()

local LocalPlayer = game:GetService("Players").LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

Lib:SetPreviewData({
    Name = LocalPlayer.Name,
    Health = Humanoid.Health,
    MaxHealth = Humanoid.MaxHealth,
    Distance = 25
})

--// SETTINGS, EXTRAS, CONFIG

Lib:BuildSettingsTab(Window)
Lib:CreateWatermark()
Lib:CreateKeybindList()
Lib:LoadAutoload()

-- quick button for ESP on touch devices
if Lib.Touch and not Lib:IsPinned("ESPEnabled") then
    Lib:Pin(Lib.Toggles.ESPEnabled)
end

Lib:Notify({ Title = "Aether", Text = "Full UI successfully loaded!", Type = "success", Duration = 5 })
