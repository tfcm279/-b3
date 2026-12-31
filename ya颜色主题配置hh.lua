local ya = {
    Name = "几把色",
    Background = Color3.fromHex("13061F"),
    BackgroundSecondary = Color3.fromHex("1D0B30"),
    BackgroundTertiary = Color3.fromHex("271042"),
    BackgroundHover = Color3.fromHex("38185C"),
    BackgroundActive = Color3.fromHex("4B2278"),
    Accent = Color3.fromHex("E63BFF"),
    AccentHover = Color3.fromHex("FF85F5"),
    AccentActive = Color3.fromHex("9D5CFF"),
    AccentSecondary = Color3.fromHex("5CA8FF"),
    Text = Color3.fromHex("FAF0FF"),
    TextSecondary = Color3.fromHex("B999D9"),
    TextDim = Color3.fromHex("6E4F8F"),
    TextOnAccent = Color3.fromHex("FFFFFF"),
    Stroke = Color3.fromHex("5A2A8A"),
    StrokeFocus = Color3.fromHex("FF85F5"),
    Divider = Color3.fromHex("3A1B5C"),
    Outline = Color3.fromHex("5A2A8A"),
    Button = Color3.fromHex("2E154D"),
    ButtonHover = Color3.fromHex("45216E"),
    ButtonPressed = Color3.fromHex("9D5CFF"),
    ButtonText = Color3.fromHex("FAF0FF"),
    Tab = Color3.fromHex("1D0B30"),
    TabActive = Color3.fromHex("3A1566"),
    TabInactiveText = Color3.fromHex("B999D9"),
    TabActiveText = Color3.fromHex("FFFFFF"),
    TabIndicator = Color3.fromHex("FF4DFF"),
    Toggle = Color3.fromHex("3A1E57"),
    ToggleEnabled = Color3.fromHex("D936FF"),
    ToggleKnob = Color3.fromHex("FFE6FF"),
    ToggleBar = Color3.fromHex("FFFFFF"),
    Slider = Color3.fromHex("341852"),
    SliderFill = Color3.fromHex("E03EFF"),
    SliderKnob = Color3.fromHex("FF99F7"),
    SliderThumb = Color3.fromHex("FFE6FF"),
    Input = Color3.fromHex("200C33"),
    InputStroke = Color3.fromHex("592E8A"),
    InputFocus = Color3.fromHex("FF85F5"),
    Dropdown = Color3.fromHex("271042"),
    DropdownItemHover = Color3.fromHex("3D1B63"),
    Placeholder = Color3.fromHex("6E4F8F"),
    Success = Color3.fromHex("4DFFB8"),
    Warning = Color3.fromHex("FFB84D"),
    Error = Color3.fromHex("FF4D8D"),
    Info = Color3.fromHex("5CA8FF"),
    OpenButton = Color3.fromHex("2E154D"),
    OpenButtonHover = Color3.fromHex("E63BFF"),
    OpenButtonText = Color3.fromHex("FAF0FF"),
    Icon = Color3.fromHex("B999D9"),
    Dialog = Color3.fromHex("1D0B30"),
    Checkbox = Color3.fromHex("52525b"),
}

WindUI:AddTheme(ya)
WindUI:SetTheme("几把色")

local currentTheme = table.clone(ya)

local function applyTheme(patch)
    for k, v in pairs(patch) do
        currentTheme[k] = v
    end
    currentTheme.Name = "几把色"
    WindUI:AddTheme(currentTheme)
    WindUI:SetTheme("几把色")
end

if Window.SetBackgroundImage then
    Window:SetBackgroundImage("https://raw.githubusercontent.com/tfcm279/-b3/refs/heads/main/image_download_1796459938760.jpg")
end
if Window.SetBackgroundImageTransparency then
    Window:SetBackgroundImageTransparency(0.45)
end
