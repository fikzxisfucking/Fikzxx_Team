-- Script Troll Fikzxx Team - WITH PASSWORD
-- Untuk Delta Executor Mobile/PC
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- ====== PASSWORD SETTING ======
local PASSWORD = "fikzxx123" -- GANTI PASSWORD DI SINI!
local isAuthenticated = false

-- ====== FORM LOGIN ======
local loginGui = Instance.new("ScreenGui")
loginGui.Name = "LoginGUI"
loginGui.Parent = player.PlayerGui

local loginFrame = Instance.new("Frame")
loginFrame.Size = UDim2.new(0, 300, 0, 200)
loginFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
loginFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
loginFrame.BackgroundTransparency = 0.1
loginFrame.BorderSizePixel = 2
loginFrame.BorderColor3 = Color3.fromRGB(255, 0, 0)
loginFrame.Parent = loginGui

local loginTitle = Instance.new("TextLabel")
loginTitle.Size = UDim2.new(1, 0, 0, 40)
loginTitle.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
loginTitle.Text = "🔐 FIKZXX TEAM"
loginTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
loginTitle.Font = Enum.Font.GothamBold
loginTitle.TextSize = 20
loginTitle.Parent = loginFrame

local passwordBox = Instance.new("TextBox")
passwordBox.Size = UDim2.new(0.8, 0, 0, 40)
passwordBox.Position = UDim2.new(0.1, 0, 0.35, 0)
passwordBox.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
passwordBox.TextColor3 = Color3.fromRGB(255, 255, 255)
passwordBox.Font = Enum.Font.GothamMedium
passwordBox.TextSize = 16
passwordBox.PlaceholderText = "Masukkan Password"
passwordBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
passwordBox.ClearTextOnFocus = false
passwordBox.Parent = loginFrame

local loginButton = Instance.new("TextButton")
loginButton.Size = UDim2.new(0.6, 0, 0, 40)
loginButton.Position = UDim2.new(0.2, 0, 0.65, 0)
loginButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
loginButton.Text = "✅ LOGIN"
loginButton.TextColor3 = Color3.fromRGB(255, 255, 255)
loginButton.Font = Enum.Font.GothamBold
loginButton.TextSize = 18
loginButton.Parent = loginFrame

local errorLabel = Instance.new("TextLabel")
errorLabel.Size = UDim2.new(1, 0, 0, 30)
errorLabel.Position = UDim2.new(0, 0, 0.85, 0)
errorLabel.BackgroundTransparency = 1
errorLabel.Text = ""
errorLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
errorLabel.Font = Enum.Font.GothamMedium
errorLabel.TextSize = 14
errorLabel.Parent = loginFrame

-- ====== FUNGSI LOGIN ======
loginButton.MouseButton1Click:Connect(function()
    if passwordBox.Text == PASSWORD then
        isAuthenticated = true
        loginGui:Destroy()
        createMainGUI()
        game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("🔥 FIKZXX TEAM ACTIVATED! 🔥", "All")
        print("✅ Login berhasil! Selamat datang di Fikzxx Team!")
    else
        errorLabel.Text = "❌ Password salah! Coba lagi."
        passwordBox.Text = ""
        -- Efek getar
        loginFrame.Position = UDim2.new(0.5, -150, 0.5, -95)
        wait(0.05)
        loginFrame.Position = UDim2.new(0.5, -150, 0.5, -105)
        wait(0.05)
        loginFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
    end
end)

-- Enter key buat login
passwordBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        loginButton.MouseButton1Click:Fire()
    end
end)

-- ====== MAIN GUI (HANYA KALO LOGIN BERHASIL) ======
function createMainGUI()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "FikzxxTeamGUI"
    screenGui.Parent = player.PlayerGui

    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 420, 0, 550)
    mainFrame.Position = UDim2.new(0.5, -210, 0.5, -275)
    mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    mainFrame.BackgroundTransparency = 0.1
    mainFrame.BorderSizePixel = 2
    mainFrame.BorderColor3 = Color3.fromRGB(255, 0, 0)
    mainFrame.Parent = screenGui

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 50)
    title.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    title.Text = "⚡ FIKZXX TEAM ⚡"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 24
    title.Parent = mainFrame

    -- Info user
    local userInfo = Instance.new("TextLabel")
    userInfo.Size = UDim2.new(1, 0, 0, 20)
    userInfo.Position = UDim2.new(0, 0, 0, 50)
    userInfo.BackgroundTransparency = 1
    userInfo.Text = "👤 "..player.Name.." | 🔐 Password: "..PASSWORD
    userInfo.TextColor3 = Color3.fromRGB(100, 255, 100)
    userInfo.Font = Enum.Font.GothamMedium
    userInfo.TextSize = 12
    userInfo.Parent = mainFrame

    local scrollingFrame = Instance.new("ScrollingFrame")
    scrollingFrame.Size = UDim2.new(1, 0, 0, 460)
    scrollingFrame.Position = UDim2.new(0, 0, 0, 70)
    scrollingFrame.BackgroundTransparency = 1
    scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 600)
    scrollingFrame.ScrollBarThickness = 5
    scrollingFrame.Parent = mainFrame

    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Padding = UDim.new(0, 5)
    UIListLayout.Parent = scrollingFrame

    -- Daftar fitur
    local features = {
        {"🔄 Freeze Player", "freeze"},
        {"🚀 Super Fly", "fly"},
        {"💀 Kill All", "kill"},
        {"👻 Invisible", "invisible"},
        {"⚡ Speed Hack", "speed"},
        {"🔄 Spin Player", "spin"},
        {"💥 Explode", "explode"},
        {"🛡️ God Mode", "god"},
        {"📦 Item Spam", "spam"},
        {"🎵 Ear Rape", "earrape"},
        {"🌀 Fling Player", "fling"},
        {"🎯 Aim Bot", "aimbot"},
        {"🪄 Teleport All", "teleport"},
        {"🔒 Cage Player", "cage"},
        {"💫 Noclip", "noclip"},
        {"🔥 Fire Trail", "fire"},
        {"⚡ Loop Kill", "loopkill"},
        {"🎭 Morph", "morph"},
        {"💣 Bomb Spam", "bomb"},
        {"🌪️ Tornado", "tornado"},
        {"💀 Explode All", "explodeall"},
        {"🔨 Smash Player", "smash"},
        {"🌊 Wave Spam", "wave"}
    }

    local function createButton(text, action)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(0.9, 0, 0, 35)
        button.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
        button.Text = text
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
        button.Font = Enum.Font.GothamMedium
        button.TextSize = 14
        button.Parent = scrollingFrame
        
        button.MouseButton1Click:Connect(function()
            if action == "freeze" then freezePlayer() end
            if action == "fly" then toggleFly() end
            if action == "kill" then killAll() end
            if action == "invisible" then toggleInvisible() end
            if action == "speed" then speedHack() end
            if action == "spin" then spinPlayer() end
            if action == "explode" then explodeAll() end
            if action == "god" then toggleGod() end
            if action == "spam" then itemSpam() end
            if action == "earrape" then earRape() end
            if action == "fling" then flingPlayer() end
            if action == "aimbot" then aimBot() end
            if action == "teleport" then teleportAll() end
            if action == "cage" then cagePlayer() end
            if action == "noclip" then toggleNoclip() end
            if action == "fire" then fireTrail() end
            if action == "loopkill" then loopKill() end
            if action == "morph" then morphPlayer() end
            if action == "bomb" then bombSpam() end
            if action == "tornado" then tornado() end
            if action == "explodeall" then explodeAll() end
            if action == "smash" then smashPlayer() end
            if action == "wave" then waveSpam() end
        end)
        return button
    end

    -- ====== VARIABLES ======
    local flyActive = false
    local invisibleActive = false
    local godActive = false
    local noclipActive = false
    local loopKillActive = false
    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.MaxForce = Vector3.new(1,1,1) * 10000

    -- ====== FUNCTIONS ======
    function toggleFly()
        flyActive = not flyActive
        if flyActive then
            bodyVelocity.Parent = rootPart
            humanoid.PlatformStand = true
            spawn(function()
                while flyActive do
                    if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then
                        bodyVelocity.Velocity = workspace.CurrentCamera.CFrame.LookVector * 50
                    elseif game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then
                        bodyVelocity.Velocity = -workspace.CurrentCamera.CFrame.LookVector * 50
                    elseif game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Space) then
                        bodyVelocity.Velocity = Vector3.new(0, 50, 0)
                    elseif game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.LeftShift) then
                        bodyVelocity.Velocity = Vector3.new(0, -50, 0)
                    end
                    wait(0.05)
                end
            end)
            game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("🚀 Fikzxx Team terbang!", "All")
        else
            bodyVelocity.Parent = nil
            humanoid.PlatformStand = false
            bodyVelocity.Velocity = Vector3.new(0,0,0)
        end
    end

    function flingPlayer()
        local target = getTargetPlayer()
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local flingPart = target.Character.HumanoidRootPart
            local flingForce = Instance.new("BodyVelocity")
            flingForce.Velocity = Vector3.new(math.random(-500, 500), 500, math.random(-500, 500))
            flingForce.MaxForce = Vector3.new(10000, 10000, 10000)
            flingForce.Parent = flingPart
            game:GetService("Debris"):AddItem(flingForce, 1)
            game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("🌀 "..target.Name.." terkena fling!", "All")
        end
    end

    function freezePlayer()
        for _, plr in pairs(game.Players:GetPlayers()) do
            if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local freezePart = Instance.new("Part")
                freezePart.Size = Vector3.new(5, 1, 5)
                freezePart.Position = plr.Character.HumanoidRootPart.Position
                freezePart.Anchored = true
                freezePart.Transparency = 0.5
                freezePart.BrickColor = BrickColor.new("Bright blue")
                freezePart.Parent = workspace
                game:GetService("Debris"):AddItem(freezePart, 5)
                game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("❄️ "..plr.Name.." dibekukan!", "All")
            end
        end
    end

    function killAll()
        for _, plr in pairs(game.Players:GetPlayers()) do
            if plr ~= player and plr.Character and plr.Character:FindFirstChild("Humanoid") then
                plr.Character.Humanoid.Health = 0
            end
        end
        game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("💀 Semua pemain mati!", "All")
    end

    function toggleInvisible()
        invisibleActive = not invisibleActive
        if invisibleActive then
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Transparency = 1
                end
            end
        else
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Transparency = 0
                end
            end
        end
    end

    function speedHack()
        humanoid.WalkSpeed = 100
        humanoid.JumpPower = 80
        game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("⚡ Speed hack aktif!", "All")
        wait(10)
        humanoid.WalkSpeed = 16
        humanoid.JumpPower = 50
    end

    function spinPlayer()
        for _, plr in pairs(game.Players:GetPlayers()) do
            if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local spin = Instance.new("BodyAngularVelocity")
                spin.Parent = plr.Character.HumanoidRootPart
                spin.AngularVelocity = Vector3.new(0, 100, 0)
                spin.MaxTorque = Vector3.new(0, 4000, 0)
                game:GetService("Debris"):AddItem(spin, 5)
                game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("🔄 "..plr.Name.." diputar!", "All")
            end
        end
    end

    function explodeAll()
        for _, plr in pairs(game.Players:GetPlayers()) do
            if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local explosion = Instance.new("Explosion")
                explosion.Position = plr.Character.HumanoidRootPart.Position
                explosion.BlastRadius = 10
                explosion.BlastPressure = 100000
                explosion.Parent = workspace
            end
        end
        game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("💥 Semua meledak!", "All")
    end

    function toggleGod()
        godActive = not godActive
        if godActive then
            humanoid.MaxHealth = math.huge
            humanoid.Health = math.huge
        else
            humanoid.MaxHealth = 100
            humanoid.Health = 100
        end
    end

    function itemSpam()
        for i = 1, 50 do
            local part = Instance.new("Part")
            part.Size = Vector3.new(1,1,1)
            part.Position = character.HumanoidRootPart.Position + Vector3.new(math.random(-20,20), math.random(0,10), math.random(-20,20))
            part.BrickColor = BrickColor.random()
            part.Anchored = false
            part.Parent = workspace
            game:GetService("Debris"):AddItem(part, 10)
        end
        game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("📦 Item spam!", "All")
    end

    function earRape()
        for i = 1, 10 do
            local sound = Instance.new("Sound")
            sound.SoundId = "rbxassetid://9120259456"
            sound.Volume = 10
            sound.PlayOnRemove = true
            sound.Parent = character
            sound:Play()
            game:GetService("Debris"):AddItem(sound, 0.5)
            wait(0.1)
        end
    end

    function aimBot()
        local target = getTargetPlayer()
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            spawn(function()
                while true do
                    if target and target.Character then
                        local hrp = target.Character.HumanoidRootPart
                        if hrp then
                            rootPart.CFrame = CFrame.new(rootPart.Position, hrp.Position)
                        end
                    end
                    wait(0.1)
                end
            end)
        end
    end

    function teleportAll()
        for _, plr in pairs(game.Players:GetPlayers()) do
            if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                plr.Character.HumanoidRootPart.CFrame = character.HumanoidRootPart.CFrame + Vector3.new(math.random(-20,20), 0, math.random(-20,20))
            end
        end
        game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("🪄 Semua diteleport!", "All")
    end

    function cagePlayer()
        local target = getTargetPlayer()
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local pos = target.Character.HumanoidRootPart.Position
            for i = 1, 8 do
                local angle = (i/8) * math.pi * 2
                local cagePart = Instance.new("Part")
                cagePart.Size = Vector3.new(0.5, 8, 0.5)
                cagePart.Position = pos + Vector3.new(math.sin(angle) * 4, 0, math.cos(angle) * 4)
                cagePart.Anchored = true
                cagePart.BrickColor = BrickColor.new("Bright red")
                cagePart.Parent = workspace
                game:GetService("Debris"):AddItem(cagePart, 10)
            end
            local topPart = Instance.new("Part")
            topPart.Size = Vector3.new(8, 0.5, 8)
            topPart.Position = pos + Vector3.new(0, 4, 0)
            topPart.Anchored = true
            topPart.BrickColor = BrickColor.new("Bright red")
            topPart.Transparency = 0.5
            topPart.Parent = workspace
            game:GetService("Debris"):AddItem(topPart, 10)
            game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("🔒 "..target.Name.." dikurung!", "All")
        end
    end

    function toggleNoclip()
        noclipActive = not noclipActive
        if noclipActive then
            spawn(function()
                while noclipActive do
                    for _, part in pairs(character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                    wait(0.1)
                end
            end)
        else
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end

    function fireTrail()
        spawn(function()
            while true do
                local fire = Instance.new("Fire")
                fire.Parent = rootPart
                fire.Size = 10
                fire.Heat = 10
                wait(0.5)
                fire:Destroy()
            end
        end)
    end

    function loopKill()
        loopKillActive = not loopKillActive
        if loopKillActive then
            spawn(function()
                while loopKillActive do
                    for _, plr in pairs(game.Players:GetPlayers()) do
                        if plr ~= player and plr.Character and plr.Character:FindFirstChild("Humanoid") then
                            plr.Character.Humanoid.Health = 0
                        end
                    end
                    wait(1)
                end
            end)
        end
    end

    function morphPlayer()
        local target = getTargetPlayer()
        if target and target.Character then
            for _, part in pairs(character:GetChildren()) do
                if part:IsA("BasePart") then
                    part:Destroy()
                end
            end
            for _, part in pairs(target.Character:GetChildren()) do
                if part:IsA("BasePart") then
                    local newPart = part:Clone()
                    newPart.Parent = character
                end
            end
            game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest"):FireServer("🎭 Morph ke "..target.Name, "All")
        end
    end

    function bombSpam()
