local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

if CoreGui:FindFirstChild("HotlineUI") then
    CoreGui.HotlineUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HotlineUI"
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 220, 0, 110)
MainFrame.Position = UDim2.new(0.5, -110, 0.1, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundTransparency = 1
Title.Text = "HOTLINE"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0.85, 0, 0, 45)
ToggleButton.Position = UDim2.new(0.075, 0, 0, 45)
ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 180, 80)
ToggleButton.Text = "Status: OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 14
ToggleButton.Font = Enum.Font.GothamSemibold
ToggleButton.Parent = MainFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 6)
ButtonCorner.Parent = ToggleButton

local flySpeed = 333
local isRunning = false

local function getCharacter()
    local char = player.Character
    if not char then
        char = player.CharacterAdded:Wait()
    end
    return char
end

local function flyTo(rootPart, targetPos, speed)
    if not rootPart or not isRunning then return end
    
    local startPos = rootPart.Position
    local distance = (targetPos - startPos).Magnitude
    local duration = distance / speed
    
    if duration <= 0 then return end
    
    local startTime = tick()
    local endTime = startTime + duration
    
    while tick() < endTime and isRunning do
        if not rootPart or not rootPart.Parent then break end
        local alpha = (tick() - startTime) / duration
        local currentPos = startPos:Lerp(targetPos, alpha)
        rootPart.CFrame = CFrame.new(currentPos)
        task.wait()
    end
    
    if rootPart and rootPart.Parent and isRunning then
        rootPart.CFrame = CFrame.new(targetPos)
    end
end

local function setGravity(humanoid, on)
    if not humanoid then return end
    
    if on then
        humanoid.PlatformStand = false
        humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Running, true)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
    else
        humanoid.PlatformStand = true
        humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Running, false)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
    end
end

local function setNoClip(char, enabled)
    if not char then return end
    
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = not enabled
        end
    end
end

task.spawn(function()
    while true do
        if isRunning then
            local char = getCharacter()
            local humanoid = char:WaitForChild("Humanoid")
            local rootPart = char:WaitForChild("HumanoidRootPart")
            
            setGravity(humanoid, false)
            setNoClip(char, true)
            flyTo(rootPart, Vector3.new(-69.02, 120.31, 644.43), flySpeed)
            task.wait(0.0)
            
            if isRunning then
                flyTo(rootPart, Vector3.new(-41.79, 130.15, 8675.35), flySpeed)
            end
            
            if isRunning then
                flyTo(rootPart, Vector3.new(-55.88, -361.12, 9488.14), flySpeed)
            end
            
            if isRunning then
                setNoClip(char, false)
                task.wait(5)
                humanoid.Health = 0
                task.wait(18)
            else
                setNoClip(char, false)
                setGravity(humanoid, true)
            end
        else
            task.wait(0.5)
        end
    end
end)

ToggleButton.MouseButton1Click:Connect(function()
    isRunning = not isRunning
    if isRunning then
        ToggleButton.Text = "Status: ON"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
    else
        ToggleButton.Text = "Status: OFF"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 180, 80)
        
        local char = player.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                setGravity(humanoid, true)
            end
            setNoClip(char, false)
        end
    end
end)