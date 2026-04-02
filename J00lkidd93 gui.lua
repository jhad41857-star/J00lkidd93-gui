-- إنشاء الشاشة الرئيسية (ScreenGui)
local gui = Instance.new("ScreenGui")
gui.Name = "J00lkidd93_Final_Gui"
gui.Parent = game.CoreGui

-- الإطار الرئيسي (Frame)
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 300, 0, 320)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -160)
mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0) -- خلفية سوداء
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true -- قابل للسحب
mainFrame.ClipsDescendants = true
mainFrame.Parent = gui

-- إضافة الصورة كخلفية (ImageLabel) من الصورة المرفقة
local backgroundImage = Instance.new("ImageLabel")
backgroundImage.Size = UDim2.new(1, 0, 1, 0)
backgroundImage.BackgroundTransparency = 1
backgroundImage.Image = "rbxassetid://13110298068" -- معرف الصورة الخاصة بك
backgroundImage.ImageTransparency = 0.5 -- الشفافية المطلوبة
backgroundImage.ScaleType = Enum.ScaleType.Fit
backgroundImage.Parent = mainFrame

-- العنوان (Title)
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "J00lkidd93 gui"
title.TextColor3 = Color3.fromRGB(0, 255, 0) -- لون أخضر فاقع
title.TextSize = 25
title.Font = Enum.Font.SourceSansBold
title.ZIndex = 2
title.Parent = mainFrame

-- دالة لإنشاء الأزرار بتصميم موحد
local function createButton(name, pos, text)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(0, 240, 0, 55)
    btn.Position = pos
    btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    btn.BorderColor3 = Color3.fromRGB(255, 255, 255)
    btn.BorderSizePixel = 2
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(0, 120, 0) -- أخضر داكن حسب التصميم
    btn.TextSize = 22
    btn.Font = Enum.Font.SourceSans
    btn.ZIndex = 2
    btn.Parent = mainFrame
    return btn
end

-- تعريف الأزرار الثلاثة
local skyboxBtn = createButton("SkyboxBtn", UDim2.new(0.5, -120, 0, 65), "Skybox")
local musicBtn = createButton("MusicBtn", UDim2.new(0.5, -120, 0, 135), "Music")
local hackBtn = createButton("HackBtn", UDim2.new(0.5, -120, 0, 205), "Hack")

--- [ وظائف الأزرار ] ---

-- 1. برمجة زر Skybox (الرسوم المتحركة للسماء)
skyboxBtn.MouseButton1Click:Connect(function()
    if game.Lighting:FindFirstChild("AnimatedSky") then return end

    local imageIds = {
        131395838,131395847,131395855,131395860,131395868,131395884,131395891,
        131395897,131395901,131395946,131395957,131395966,131395972,131395979,
        131395986,131395989,131395993,131395997,131396003,131396007,131396012,
        131396016,131396019,131396024,131396029,131396037,131396042,131396044,
        131396046,131396054,131396063,131396068,131396072,131396078,131396091,
        131396098,131396102,131396108,131396110,131396113,131396116,131396121,
        131396125,131396133,131396137,131396142,131396146,131396156,131396162,
        131396164,131396169,131396173,131396176,131396181,131396185,131396188,
        131396192
    }

    local sky = Instance.new("Sky")
    sky.Name = "AnimatedSky"
    sky.Parent = game.Lighting

    task.spawn(function()
        while true do
            for _, id in ipairs(imageIds) do
                local url = "http://www.roblox.com/asset/?id=" .. id
                sky.SkyboxBk = url; sky.SkyboxDn = url; sky.SkyboxFt = url
                sky.SkyboxLf = url; sky.SkyboxRt = url; sky.SkyboxUp = url
                task.wait(0.04)
            end
        end
    end)
end)

-- 2. برمجة زر Music (Snoop Dogg)
musicBtn.MouseButton1Click:Connect(function()
    local snoop = Instance.new("Sound", workspace)
    snoop.Name = "snoop dugg?"
    snoop.SoundId = "rbxassetid://5300345098"
    snoop.Volume = 1500
    snoop.Looped = true
    snoop:Play()
end)

-- 3. برمجة زر Hack (سماء مرعبة وصوت مخيف)
hackBtn.MouseButton1Click:Connect(function()
    local images = {
        "rbxassetid://114128626690223", "rbxassetid://121121601582400",
        "rbxassetid://103772438482613", "rbxassetid://132406330493067",
        "rbxassetid://132406330493067", "rbxassetid://103772438482613",
        "rbxassetid://121121601582400", "rbxassetid://114128626690223"
    }

    local Spooky = Instance.new("Sound", workspace)
    Spooky.Name = "Spooky"
    Spooky.SoundId = "rbxassetid://95156028272944"
    Spooky.Volume = 10
    Spooky.PlaybackSpeed = 0.14
    Spooky.Looped = true
    Spooky:Play()

    local Sky = Instance.new("Sky", game.Lighting)
    local function setSky(imageId)
        Sky.SkyboxBk = imageId; Sky.SkyboxDn = imageId; Sky.SkyboxFt = imageId
        Sky.SkyboxLf = imageId; Sky.SkyboxRt = imageId; Sky.SkyboxUp = imageId
    end

    task.spawn(function()
        setSky(images[1])
        while task.wait(0.25) do
            for _, img in ipairs(images) do
                setSky(img)
                task.wait(0.25)
            end
        end
    end)
end)
