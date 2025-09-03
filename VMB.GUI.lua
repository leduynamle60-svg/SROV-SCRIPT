--// Vietnam Military Barrack Script Test
-- Client-side GUI Menu

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Xóa GUI cũ nếu có
if LocalPlayer:FindFirstChild("PlayerGui"):FindFirstChild("VMB_GUI") then
    LocalPlayer.PlayerGui.VMB_GUI:Destroy()
end

-- Tạo ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "VMB_GUI"
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Frame chính (Start Menu)
local startFrame = Instance.new("Frame")
startFrame.Size = UDim2.new(0, 300, 0, 200)
startFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
startFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
startFrame.BorderSizePixel = 2
startFrame.Parent = screenGui

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0.3,0)
title.BackgroundTransparency = 1
title.Text = "VIETNAM MILITARY BARRACK"
title.Font = Enum.Font.SourceSansBold
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(0,255,0)
title.Parent = startFrame

-- Start Button
local startButton = Instance.new("TextButton")
startButton.Size = UDim2.new(0.6,0,0.2,0)
startButton.Position = UDim2.new(0.2,0,0.5,0)
startButton.Text = "START"
startButton.Font = Enum.Font.SourceSansBold
startButton.TextSize = 18
startButton.BackgroundColor3 = Color3.fromRGB(0,100,0)
startButton.TextColor3 = Color3.fromRGB(255,255,255)
startButton.Parent = startFrame

-- Loading bar
local loadingBar = Instance.new("Frame")
loadingBar.Size = UDim2.new(0,0,0.1,0)
loadingBar.Position = UDim2.new(0.1,0,0.8,0)
loadingBar.BackgroundColor3 = Color3.fromRGB(0,255,0)
loadingBar.Visible = false
loadingBar.Parent = startFrame

-- Frame chính sau khi load
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 250, 0, 400)
mainFrame.Position = UDim2.new(0.05,0,0.2,0)
mainFrame.BackgroundColor3 = Color3.fromRGB(30,30,30)
mainFrame.Visible = false
mainFrame.Parent = screenGui

-- Nút mô tả
local descBtn = Instance.new("TextButton")
descBtn.Size = UDim2.new(1,0,0,40)
descBtn.Position = UDim2.new(0,0,0,0)
descBtn.Text = "📜 Mô tả Script"
descBtn.TextColor3 = Color3.fromRGB(255,255,255)
descBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)
descBtn.Parent = mainFrame

-- Nút rank
local rankBtn = descBtn:Clone()
rankBtn.Text = "🎖️ Rank"
rankBtn.Position = UDim2.new(0,0,0,50)
rankBtn.Parent = mainFrame

-- Nút Infinite Yield
local iyBtn = descBtn:Clone()
iyBtn.Text = "⚡ Infinite Yield"
iyBtn.Position = UDim2.new(0,0,0,100)
iyBtn.Parent = mainFrame

-- Frame Rank list
local rankFrame = Instance.new("ScrollingFrame")
rankFrame.Size = UDim2.new(1,0,1,-150)
rankFrame.Position = UDim2.new(0,0,0,150)
rankFrame.CanvasSize = UDim2.new(0,0,5,0)
rankFrame.Visible = false
rankFrame.Parent = mainFrame

-- Danh sách Rank
local rankList = {
    "[TSP1] Trial Staff Phase 1",
    "[TSP2] Trial Staff Phase 2",
    "[TSP3] Trial Staff Phase 3",
    "[TSP4] Trial Staff Phase 4",
    "[JDS] Junior Directing Staff",
    "[DS] Directing Staff",
    "[SDS] Senior Directing Staff",
    "[HDS] Head Directing Staff",
    "[LS] Leading Staff",
    "[B.SGT] Brigade Sergeant",
    "[B.SGM] Brigade Sergeant Major",
    "[BSF] Brigade Staff",
    "[BXS] Brigade Executive Staff",
    "[BCS] Brigade Commanding Staff",
    "[BXO] Brigade Executive Officer",
    "[BCO] Brigade Commanding Officer",
    "[ADV] Advisor",
    "[XO] Executive Officer",
    "[CO] Commanding Officer",
    "[DCH] Deputy Chief",
    "[CH] Chief",
    "Overseer",
    "Holder"
}

-- Tạo nút rank
for i,rankName in ipairs(rankList) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,-10,0,30)
    btn.Position = UDim2.new(0,5,0,(i-1)*35)
    btn.Text = rankName
    btn.BackgroundColor3 = Color3.fromRGB(70,70,70)
    btn.TextColor3 = Color3.fromRGB(255,255,0)
    btn.Parent = rankFrame

    btn.MouseButton1Click:Connect(function()
        -- Reset nhân vật
        LocalPlayer:LoadCharacter()

        -- Tạo Billboard hiển thị rank trên đầu
        LocalPlayer.CharacterAdded:Wait()
        local head = LocalPlayer.Character:WaitForChild("Head")
        local billboard = Instance.new("BillboardGui", head)
        billboard.Size = UDim2.new(0,200,0,50)
        billboard.StudsOffset = Vector3.new(0,2,0)
        billboard.AlwaysOnTop = true

        local label = Instance.new("TextLabel", billboard)
        label.Size = UDim2.new(1,0,1,0)
        label.BackgroundTransparency = 1
        label.Text = rankName
        label.Font = Enum.Font.SourceSansBold
        label.TextSize = 18
        label.TextColor3 = Color3.fromRGB(255,255,0)
    end)
end

-- Chức năng các nút
startButton.MouseButton1Click:Connect(function()
    startButton.Visible = false
    loadingBar.Visible = true

    for i=1,100 do
        loadingBar.Size = UDim2.new(i/100,0,0.1,0)
        wait(0.02)
    end

    startFrame.Visible = false
    mainFrame.Visible = true
end)

descBtn.MouseButton1Click:Connect(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "Mô tả Script",
        Text = "Đây là script thử nghiệm cho Vietnam Military Barrack",
        Duration = 5
    })
end)

rankBtn.MouseButton1Click:Connect(function()
    rankFrame.Visible = not rankFrame.Visible
end)

iyBtn.MouseButton1Click:Connect(function()
    -- Ông tự dán Infinite Yield vào đây nếu muốn
    game.StarterGui:SetCore("SendNotification", {
        Title = "Infinite Yield",
        Text = "Chưa tích hợp, tự dán script vào nhé!",
        Duration = 5
    })
end)
