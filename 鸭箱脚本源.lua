local RunService = game:GetService("RunService")
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local YA = loadstring(game:HttpGet("https://raw.githubusercontent.com/tfcm279/-b3/refs/heads/main/%E4%BF%A1%E6%81%AF%E5%8D%A19178.lua"))()

local ya = {
    Name = "几把色",
    Background = Color3.fromHex("13061F"),
    PanelBackground = Color3.fromHex("1D0B30"),
    LabelBackground = Color3.fromHex("271042"),
    ElementBackground = Color3.fromHex("2E154D"),
    TabBackground = Color3.fromHex("1D0B30"),
    TabBackgroundHover = Color3.fromHex("38185C"),
    TabBackgroundActive = Color3.fromHex("3A1566"),
    Accent = Color3.fromHex("E63BFF"),
    Primary = Color3.fromHex("9D5CFF"),
    Button = Color3.fromHex("E63BFF"),
    Toggle = Color3.fromHex("D936FF"),
    Slider = Color3.fromHex("E03EFF"),
    Checkbox = Color3.fromHex("D936FF"),
    Text = Color3.fromHex("FAF0FF"),
    Placeholder = Color3.fromHex("6E4F8F"),
    Icon = Color3.fromHex("B999D9"),
    Outline = Color3.fromHex("5A2A8A"),
    Dialog = Color3.fromHex("1D0B30"),
    ShadowDark = Color3.fromHex("000000"),
    ShadowLight = Color3.fromHex("3A1B5C"),
    ShadowTransparency = 0.7,
    Elevation = 6,
    Inset = 3,
}

WindUI:AddTheme(ya)
WindUI:SetTheme("几把色")
WindUI.TransparencyValue = 0.85

local Window = WindUI:CreateWindow({
    Title = "YA脚本汉化中心",
    Author = "BX",
    Icon = "https://raw.githubusercontent.com/tfcm279/-b3/refs/heads/main/%E7%BB%84%202026-12-31T20.32.31.png",
    IconSize = 40, 
    Folder = "MySuperHub",
    Theme = "几把色",
    Size = UDim2.fromOffset(520, 400),
    MinSize = Vector2.new(560, 350),
    MaxSize = Vector2.new(850, 560),
    ToggleKey = Enum.KeyCode.LeftShift,
    Transparent = true,
    Resizable = true,
    SideBarWidth = 200,
    Background = "https://raw.githubusercontent.com/tfcm279/-b3/refs/heads/main/image_download_1796459938760.jpg",
    BackgroundImageTransparency = 0.55,
    HideSearchBar = false,
    ScrollBarEnabled = false,
})

Window:ToggleTransparency(true)

Window:EditOpenButton({
    Title = "YA脚本",
    Icon = "https://raw.githubusercontent.com/tfcm279/-b3/refs/heads/main/%E7%BB%84%202026-12-31T20.32.31.png",
    IconSize = 40, 
    CornerRadius = UDim.new(0, 16),
    StrokeThickness = 3.5,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromHex("FF85F5")),
        ColorSequenceKeypoint.new(0.5, Color3.fromHex("9D5CFF")),
        ColorSequenceKeypoint.new(1, Color3.fromHex("5CA8FF")),
    }),
    Enabled = true,
    Draggable = true,
})

local FlowTheme = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromHex("E63BFF")),
    ColorSequenceKeypoint.new(0.35, Color3.fromHex("FF85F5")),
    ColorSequenceKeypoint.new(0.7, Color3.fromHex("5CA8FF")),
    ColorSequenceKeypoint.new(1, Color3.fromHex("E63BFF")),
})

local function createBorder(frame)
    if not frame or frame:FindFirstChild("FlowBorder") then
        return
    end
    local stroke = Instance.new("UIStroke")
    stroke.Name = "FlowBorder"
    stroke.Thickness = 2
    stroke.Color = Color3.new(1, 1, 1)
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.LineJoinMode = Enum.LineJoinMode.Round
    stroke.Parent = frame

    local grad = Instance.new("UIGradient")
    grad.Name = "StreamEffect"
    grad.Color = FlowTheme
    grad.Parent = stroke

    RunService.Heartbeat:Connect(function()
        if not stroke.Parent then
            return
        end
        grad.Rotation = (tick() * 110) % 360
    end)
end

local function createTextGradient(label)
    if not label or (not label:IsA("TextLabel") and not label:IsA("TextButton")) then
        return
    end

    label.RichText = false
    label.TextColor3 = Color3.new(1, 1, 1)

    local grad = label:FindFirstChildOfClass("UIGradient")
    if not grad then
        grad = Instance.new("UIGradient")
        grad.Parent = label
    end

    local cLeft = Color3.fromHex("9E1B68")
    local cMid = Color3.fromHex("B619B8")
    local cRight = Color3.fromHex("8C00FF")

    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, cLeft),
        ColorSequenceKeypoint.new(0.5, cMid),
        ColorSequenceKeypoint.new(1, cRight),
    })
    grad.Rotation = 0
    grad.Offset = Vector2.new(0, 0)

    RunService.Heartbeat:Connect(function()
        if not grad.Parent then
            return
        end
        local wave = math.sin(tick() * 1.8) * 0.08
        grad.Offset = Vector2.new(wave, 0)
    end)
end

task.spawn(function()
    task.wait(0.3)
    local main = Window.UIElements and Window.UIElements.Main
    if not main then
        return
    end

    createBorder(main)

    local openBtn = Window.OpenButton or WindUI.OpenButton
    if type(openBtn) == "table" then
        openBtn = openBtn.Main or openBtn.Button or openBtn.Frame or openBtn.Instance
    end
    if not openBtn and WindUI.ScreenGui then
        openBtn = WindUI.ScreenGui:FindFirstChild("OpenButton", true)
    end
    createBorder(openBtn)

    for _, d in ipairs(main:GetDescendants()) do
        if d:IsA("TextLabel") and d.Text == "YA脚本" then
            createTextGradient(d)
            break
        end
    end
end)

local a = Window:Tab({
    Title = "信息",
    Icon = "solar:info-circle-bold",
})
    a:Paragraph({
    Title = "YA主群",
    Desc = "1102147746",
    ImageSize = 20, 
    Buttons = {
        {
            Title = "复制",
            Icon = "copy", --图标
            Variant = "Tertiary",
            Callback = function()
                if setclipboard then
                    setclipboard("1102147746")
                    WindUI:Notify({
                        Title = "已复制QQ群号",
                        Content = "",
                        Duration = 5
                    })
                else
                    WindUI:Notify({
                        Title = "错误",
                        Content = "",
                        Duration = 5
                    })
                end
            end
             }
           }
        })

local NB = Window:Tab({
    Title = "FTAP脚本汉化",
    Icon = "languages",
    Locked = false,
})

local SZ = Window:Tab({
    Title = "其他FTAP脚本",
    Icon = "server-plus",
    Locked = false,
})
NB:Button({
    Title = "汉化FTAP脚本",
    Icon = "languages",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/dbCdFNXh/raw"))()
    end,
})

NB:Button({
    Title = "汉化FTAP（2）脚本",
    Icon = "languages",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/pB2a09BD/raw"))()
    end,
})

NB:Button({
    Title = "汉化FTAP（3）脚本",
    Icon = "languages",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://github.com/tfcm279/-b3/blob/main/%E9%B8%AD%E8%84%9A%E6%9C%AC.lua"))()
    end,
})

NB:Button({
    Title = "汉化FTAP（4）脚本",
    Icon = "languages",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/tfcm279/-b3/refs/heads/main/%E6%B1%89%E5%8C%965.lua"))()
    end,
})

NB:Button({
    Title = "汉化FTAP（5）脚本",
    Icon = "languages",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/tfcm279/-b3/refs/heads/main/%E6%B1%89%E5%8C%966.lua"))()
    end,
})
NB:Button({
    Title = "汉化FTAP（6）脚本",
    Icon = "languages",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/tfcm279/-b3/refs/heads/main/%E6%B1%89%E5%8C%967.lua"))()
    end,
})
NB:Button({
    Title = "汉化FTAP（7）脚本",
    Icon = "languages",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/tfcm279/-b3/refs/heads/main/%E6%B1%89%E5%8C%969.lua"))()
    end,
})
SZ:Button({
    Title = "第二强的（要卡密）",
    Icon = "languages",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://vault.pandauth.com/vss/863b48637365303f"))()
    end,
})

SZ:Button({
    Title = "1. Vortex",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Fling-Things-and-People-FTAP-Vortex-Hub-228539"))()
    end,
})

SZ:Button({
    Title = "2. Apex V2",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://paste.c-net.org/HorridPrivate"))()
    end,
})

SZ:Button({
    Title = "3. NeverLose",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/ATPWcoEb/raw"))()
    end,
})

SZ:Button({
    Title = "4. Blitz",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/BHQ1xXjK/raw"))()
    end,
})

SZ:Button({
    Title = "5. XOCU 2",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/dray29471-del/VIZERbest/refs/heads/main/VIZERbest.lua"))()
    end,
})

SZ:Button({
    Title = "6. Oblivion",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://gist.githubusercontent.com/safonovmaksima-commits/65ca3fad4743c91ebbf5fadf5bebe066/raw/ed95e5a9b06de9b134422c0531e3aa406cd9af7b/vhr222"))()
    end,
})

SZ:Button({
    Title = "7. Fake resonance",
    Desc = "视觉菜单（无实际功能）",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/FNbok8Ua/raw"))()
    end,
})

SZ:Button({
    Title = "8. Unstable",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://doitenroi.win/paste/rlKgQK/raw"))()
    end,
})

SZ:Button({
    Title = "9. Bloody v2",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/celestialteam/youhateme/refs/heads/main/BloodyPremiumCrack.lua"))()
    end,
})

SZ:Button({
    Title = "10. Pluton",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://doitenroi.win/paste/A1x9Ra/raw"))()
    end,
})

SZ:Button({
    Title = "11. Poop hub premium",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://paste.c-net.org/VacatePicking"))()
    end,
})

SZ:Button({
    Title = "12. Lunar",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/bscLo4n8/raw"))()
    end,
})

SZ:Button({
    Title = "13. Unknown hub",
    Desc = "kotakbas client",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/LXAlE7iF/raw"))()
    end,
})

SZ:Button({
    Title = "14. Ragalic",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/Chk68Dbv/raw"))()
    end,
})

SZ:Button({
    Title = "15. Rr9",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/aVIt6mOJ/raw"))()
    end,
})

SZ:Button({
    Title = "16. Allun",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/OrWdkmOz/raw"))()
    end,
})

SZ:Button({
    Title = "17. Mobile trigger bot",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/srfwxEOM/raw"))()
    end,
})

SZ:Button({
    Title = "18. Fanatic ftap",
    Desc = "需要密钥",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/oElOKErG/raw"))()
    end,
})

SZ:Button({
    Title = "19. Fatalytyz",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/q8DLElpm/raw"))()
    end,
})

SZ:Button({
    Title = "20. Fosfor visuals",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/lOP2dXal/raw"))()
    end,
})

SZ:Button({
    Title = "21. Tokra",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/ccBEGiz7/raw"))()
    end,
})

SZ:Button({
    Title = "22. екоnаns",
    Desc = "非常容易出 bug",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/FOnKbxWU/raw"))()
    end,
})

SZ:Button({
    Title = "23. theWorst free",
    Desc = "原始版本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/m1kp0/ftap/refs/heads/main/TheWorstFreeLoader.lua"))()
    end,
})

SZ:Button({
    Title = "24. NNhub",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/72XjOBdT/raw"))()
    end,
})

SZ:Button({
    Title = "25. Eris",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/PTcKa7zg/raw"))()
    end,
})

SZ:Button({
    Title = "26. Nile",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/w0TpJ7bn/raw"))()
    end,
})

SZ:Button({
    Title = "27. NeoLose",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/X3CmLQHP/raw"))()
    end,
})

SZ:Button({
    Title = "28. Silent target hub",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/v9CUbtQQ/raw"))()
    end,
})

SZ:Button({
    Title = "29. Savitar",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://paste.c-net.org/FleetDisgrace"))()
    end,
})

SZ:Button({
    Title = "30. Drun script",
    Desc = "提示一律回答 da",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://paste.c-net.org/BeggingShady"))()
    end,
})

SZ:Button({
    Title = "31. Mercury",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://paste.c-net.org/ResignDolly"))()
    end,
})

SZ:Button({
    Title = "32. The revenge",
    Desc = "FTAP 脚本",
    Icon = "code",
    IconAlign = "Left",
    Callback = function()
        loadstring(game:HttpGet("https://paste.c-net.org/CornerKeepers"))()
    end,
})
