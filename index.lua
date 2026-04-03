-- [[ SERVIÇOS DO ROBLOX ]] --
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

-- [[ CONFIGURAÇÕES GERAIS ]] --
local URL = "https://th-system-database-default-rtdb.firebaseio.com/whitelist.json"
local Player = Players.LocalPlayer
local Nick = Player.Name
local Camera = workspace.CurrentCamera
local ACCENT = Color3.fromRGB(0, 255, 100)

-- Limpeza de UI antiga
if CoreGui:FindFirstChild("TH_Skech_Final") then CoreGui.TH_Skech_Final:Destroy() end
if CoreGui:FindFirstChild("TH_Login_V18") then CoreGui.TH_Login_V18:Destroy() end

-- [[ VARIÁVEIS DO CHEAT ]] --
_G.Aimbot = false
_G.ShowFOV = false
_G.FOVSize = 100
_G.Smooth = 0.5
_G.ESP_Box = false
_G.ESP_Name = false
_G.ESP_Line = false
_G.ESP_Dist = false

-- [[ FUNÇÃO DO MENU (SKECH MOBILE V17 COMPLETO) ]] --
local function AbrirMenuTH()
    local ScreenGui = Instance.new("ScreenGui", CoreGui)
    ScreenGui.Name = "TH_Skech_Final"
    ScreenGui.ResetOnSpawn = false

    -- Desenho do FOV
    local FOVCircle = Drawing.new("Circle")
    FOVCircle.Thickness = 1.5; FOVCircle.Color = ACCENT; FOVCircle.Filled = false; FOVCircle.Transparency = 1

    -- Função ESP
    local function CreateESP(Target)
        local Box = Drawing.new("Square"); Box.Thickness = 1; Box.Filled = false; Box.Color = ACCENT
        local Line = Drawing.new("Line"); Line.Thickness = 1; Line.Color = ACCENT
        local Name = Drawing.new("Text"); Name.Size = 14; Name.Center = true; Name.Outline = true; Name.Color = Color3.new(1,1,1)
        local Dist = Drawing.new("Text"); Dist.Size = 13; Dist.Center = true; Dist.Outline = true; Dist.Color = Color3.new(1,1,1)

        RunService.RenderStepped:Connect(function()
            if Target.Character and Target.Character:FindFirstChild("HumanoidRootPart") and Target.Character.Humanoid.Health > 0 then
                local Root = Target.Character.HumanoidRootPart
                local Pos, OnScreen = Camera:WorldToViewportPoint(Root.Position)
                if OnScreen then
                    local SX, SY = 2000/Pos.Z, 3000/Pos.Z
                    Box.Visible = _G.ESP_Box; Box.Size = Vector2.new(SX, SY); Box.Position = Vector2.new(Pos.X - SX/2, Pos.Y - SY/2)
                    Line.Visible = _G.ESP_Line; Line.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y); Line.To = Vector2.new(Pos.X, Pos.Y + SY/2)
                    Name.Visible = _G.ESP_Name; Name.Text = Target.Name; Name.Position = Vector2.new(Pos.X, Pos.Y - SY/2 - 15)
                    Dist.Visible = _G.ESP_Dist; Dist.Text = math.floor((Root.Position - Player.Character.HumanoidRootPart.Position).Magnitude).."m"; Dist.Position = Vector2.new(Pos.X, Pos.Y + SY/2 + 5)
                else Box.Visible = false; Line.Visible = false; Name.Visible = false; Dist.Visible = false end
            else Box.Visible = false; Line.Visible = false; Name.Visible = false; Dist.Visible = false end
        end)
    end
    for _, p in pairs(Players:GetPlayers()) do if p ~= Player then CreateESP(p) end end
    Players.PlayerAdded:Connect(function(p) if p ~= Player then CreateESP(p) end end)

    -- Interface do Menu
    local Main = Instance.new("Frame", ScreenGui); Main.Size = UDim2.new(0, 480, 0, 320); Main.Position = UDim2.new(0.5, -240, 0.5, -160); Main.BackgroundColor3 = Color3.fromRGB(15,15,15); Instance.new("UICorner", Main)
    local Sidebar = Instance.new("Frame", Main); Sidebar.Size = UDim2.new(0, 130, 1, 0); Sidebar.BackgroundColor3 = Color3.fromRGB(10,10,10); Instance.new("UICorner", Sidebar)
    local Container = Instance.new("Frame", Main); Container.Size = UDim2.new(1, -140, 1, -20); Container.Position = UDim2.new(0, 140, 0, 10); Container.BackgroundTransparency = 1
    local Logo = Instance.new("TextLabel", Sidebar); Logo.Size = UDim2.new(1, 0, 0, 50); Logo.Text = "TH SYSTEM"; Logo.Font = "GothamBold"; Logo.TextColor3 = ACCENT; Logo.TextSize = 16; Logo.BackgroundTransparency = 1

    local Pages, TabBtns, Count = {}, {}, 0

    local function AddTab(name)
        local P = Instance.new("ScrollingFrame", Container); P.Size = UDim2.new(1, 0, 1, 0); P.BackgroundTransparency = 1; P.Visible = false; P.ScrollBarThickness = 0; Instance.new("UIListLayout", P).Padding = UDim.new(0, 10)
        local B = Instance.new("TextButton", Sidebar); B.Size = UDim2.new(1, -10, 0, 35); B.Position = UDim2.new(0, 5, 0, 60 + (Count * 40)); B.BackgroundTransparency = 1; B.Text = "  "..name; B.Font = "GothamSemibold"; B.TextColor3 = Color3.fromRGB(130,130,130); B.TextSize = 14; B.TextXAlignment = "Left"
        B.MouseButton1Click:Connect(function()
            for _,v in pairs(Pages) do v.Visible = false end; for _,v in pairs(TabBtns) do TS:Create(v, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(130,130,130)}):Play() end
            P.Visible = true; TS:Create(B, TweenInfo.new(0.2), {TextColor3 = ACCENT}):Play()
        end)
        Pages[name] = P; TabBtns[name] = B; Count = Count + 1; return P
    end

    local function CreateGroup(parent, title)
        local G = Instance.new("Frame", parent); G.BackgroundColor3 = Color3.fromRGB(20,20,20); Instance.new("UICorner", G); Instance.new("UIStroke", G).Color = Color3.fromRGB(40,40,40)
        local T = Instance.new("TextLabel", G); T.Size = UDim2.new(1, -10, 0, 30); T.Position = UDim2.new(0, 10, 0, 0); T.Text = title; T.Font = "GothamBold"; T.TextColor3 = Color3.new(1,1,1); T.TextSize = 13; T.TextXAlignment = "Left"; T.BackgroundTransparency = 1
        local C = Instance.new("Frame", G); C.Position = UDim2.new(0, 10, 0, 35); C.BackgroundTransparency = 1; local L = Instance.new("UIListLayout", C); L.Padding = UDim.new(0, 5)
        L:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() C.Size = UDim2.new(1, -20, 0, L.AbsoluteContentSize.Y); G.Size = UDim2.new(1, -10, 0, L.AbsoluteContentSize.Y + 45) end)
        return C
    end

    local function AddToggle(parent, text, callback)
        local F = Instance.new("Frame", parent); F.Size = UDim2.new(1, 0, 0, 30); F.BackgroundTransparency = 1
        local L = Instance.new("TextLabel", F); L.Size = UDim2.new(1, -40, 1, 0); L.Text = text; L.TextColor3 = Color3.fromRGB(150,150,150); L.Font = "Gotham"; L.TextSize = 13; L.TextXAlignment = "Left"; L.BackgroundTransparency = 1
        local B = Instance.new("TextButton", F); B.Size = UDim2.new(0, 34, 0, 16); B.Position = UDim2.new(1, -35, 0.5, -8); B.BackgroundColor3 = Color3.fromRGB(45,45,45); B.Text = ""; Instance.new("UICorner", B).CornerRadius = UDim.new(1,0)
        local ball = Instance.new("Frame", B); ball.Size = UDim2.new(0, 12, 0, 12); ball.Position = UDim2.new(0, 2, 0.5, -6); ball.BackgroundColor3 = Color3.new(1,1,1); Instance.new("UICorner", ball).CornerRadius = UDim.new(1,0)
        local s = false; B.MouseButton1Click:Connect(function() s = not s; callback(s); TS:Create(B, TweenInfo.new(0.2), {BackgroundColor3 = s and ACCENT or Color3.fromRGB(45,45,45)}):Play(); TS:Create(ball, TweenInfo.new(0.2), {Position = s and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)}):Play() end)
    end

    local function AddSlider(parent, text, min, max, start, callback)
        local F = Instance.new("Frame", parent); F.Size = UDim2.new(1, 0, 0, 45); F.BackgroundTransparency = 1
        local L = Instance.new("TextLabel", F); L.Size = UDim2.new(1, 0, 0, 20); L.Text = text..": "..start; L.TextColor3 = Color3.fromRGB(130,130,130); L.Font = "Gotham"; L.TextSize = 12; L.TextXAlignment = "Left"; L.BackgroundTransparency = 1
        local Bar = Instance.new("Frame", F); Bar.Size = UDim2.new(1, 0, 0, 4); Bar.Position = UDim2.new(0, 0, 0, 30); Bar.BackgroundColor3 = Color3.fromRGB(40,40,40); Instance.new("UICorner", Bar)
        local Fill = Instance.new("Frame", Bar); Fill.Size = UDim2.new((start-min)/(max-min), 0, 1, 0); Fill.BackgroundColor3 = ACCENT; Instance.new("UICorner", Fill)
        Bar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            local move; move = UIS.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local pos = math.clamp((input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
                Fill.Size = UDim2.new(pos, 0, 1, 0); local val = math.floor(min + (max - min) * pos); L.Text = text..": "..val; callback(val)
            end end)
            UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then move:Disconnect() end end)
        end end)
    end

    -- Abas do Menu
    local T1 = AddTab("Aimbot"); local G1 = CreateGroup(T1, "Combate")
    AddToggle(G1, "Ativar Aimbot", function(v) _G.Aimbot = v end)
    AddToggle(G1, "Mostrar FOV", function(v) _G.ShowFOV = v end)
    AddSlider(G1, "FOV Size", 10, 500, 100, function(v) _G.FOVSize = v end)
    AddSlider(G1, "Smooth", 1, 10, 5, function(v) _G.Smooth = v/10 end)

    local T2 = AddTab("Visuals"); local G2 = CreateGroup(T2, "ESP Settings")
    AddToggle(G2, "ESP Box", function(v) _G.ESP_Box = v end)
    AddToggle(G2, "ESP Name", function(v) _G.ESP_Name = v end)
    AddToggle(G2, "ESP Line", function(v) _G.ESP_Line = v end)
    AddToggle(G2, "ESP Dist", function(v) _G.ESP_Dist = v end)

    local T3 = AddTab("Farm"); local GF1 = CreateGroup(T3, "Farm Pescaria"); AddToggle(GF1, "Auto Pescar", function(v) end)
    local GF2 = CreateGroup(T3, "Mecânico"); AddToggle(GF2, "Auto Reparar", function(v) end); AddToggle(GF2, "Auto Blindar", function(v) end)
    local GF3 = CreateGroup(T3, "Facção"); AddToggle(GF3, "Farm Dinheiro", function(v) end)

    -- Loop de Funções
    RunService.RenderStepped:Connect(function()
        FOVCircle.Visible = _G.ShowFOV; FOVCircle.Radius = _G.FOVSize; FOVCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
        if _G.Aimbot then
            local target, dist = nil, _G.FOVSize
            for _, v in pairs(Players:GetPlayers()) do
                if v ~= Player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                    local p, screen = Camera:WorldToViewportPoint(v.Character.HumanoidRootPart.Position)
                    if screen then
                        local m = (Vector2.new(p.X, p.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                        if m < dist then dist = m; target = v end
                    end
                end
            end
            if target then Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, target.Character.HumanoidRootPart.Position), _G.Smooth) end
        end
    end)

    -- Minimizar
    local Close = Instance.new("TextButton", Main); Close.Size = UDim2.new(0, 30, 0, 30); Close.Position = UDim2.new(1,-35, 0, 5); Close.Text = "−"; Close.TextColor3 = Color3.new(1,1,1); Close.BackgroundTransparency = 1; Close.TextSize = 25
    local Open = Instance.new("ImageButton", ScreenGui); Open.Size = UDim2.new(0, 45, 0, 45); Open.Position = UDim2.new(0.05, 0, 0.2, 0); Open.BackgroundColor3 = Color3.fromRGB(10,10,10); Open.Image = "rbxassetid://6031763426"; Open.ImageColor3 = ACCENT; Open.Visible = false; Instance.new("UICorner", Open).CornerRadius = UDim.new(1,0); Instance.new("UIStroke", Open).Color = ACCENT
    Close.MouseButton1Click:Connect(function() Main.Visible = false; Open.Visible = true end)
    Open.MouseButton1Click:Connect(function() Main.Visible = true; Open.Visible = false end)

    Pages["Aimbot"].Visible = true; TS:Create(TabBtns["Aimbot"], TweenInfo.new(0.2), {TextColor3 = ACCENT}):Play()
end

-- [[ SISTEMA DE LOGIN V18 COM FIX ANTI-TRAVAMENTO ]] --
local sg = Instance.new("ScreenGui", CoreGui); sg.Name = "TH_Login_V18"; sg.IgnoreGuiInset = true
local main = Instance.new("Frame", sg); main.Size = UDim2.new(0, 300, 0, 150); main.Position = UDim2.new(0.5, -150, 0.5, -75); main.BackgroundColor3 = Color3.fromRGB(15, 15, 15); Instance.new("UICorner", main)
local stroke = Instance.new("UIStroke", main); stroke.Color = ACCENT; stroke.Thickness = 2
local title = Instance.new("TextLabel", main); title.Size = UDim2.new(1, 0, 0, 50); title.BackgroundTransparency = 1; title.Font = "GothamBold"; title.TextSize = 25; title.RichText = true; title.Text = '<font color="#FFFFFF">TH</font> <font color="#00FF64">SYSTEM</font>'
local status = Instance.new("TextLabel", main); status.Size = UDim2.new(1, 0, 0, 30); status.Position = UDim2.new(0, 0, 0.5, 0); status.BackgroundTransparency = 1; status.TextColor3 = Color3.new(1,1,1); status.Font = "Gotham"; status.TextSize = 14; status.Text = "VALIDANDO ACESSO..."
local barBack = Instance.new("Frame", main); barBack.Size = UDim2.new(0.8, 0, 0, 4); barBack.Position = UDim2.new(0.1, 0, 0.8, 0); barBack.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
local barFill = Instance.new("Frame", barBack); barFill.Size = UDim2.new(0, 0, 1, 0); barFill.BackgroundColor3 = ACCENT

local function Check()
    local success, result = pcall(function() return game:HttpGet(URL) end)
    if not success or not result or result == "null" then
        status.Text = "ERRO DE CONEXÃO!"; task.wait(3); sg:Destroy(); return
    end

    local data = HttpService:JSONDecode(result)
    local userFound = false
    
    for i = 1, 100 do
        barFill.Size = UDim2.new(i/100, 0, 1, 0)
        if i == 50 then
            for key, info in pairs(data) do
                if type(info) == "table" then
                    local targetNick = info.nick or key
                    if string.lower(tostring(targetNick)) == string.lower(Nick) then
                        if info.status == "ativo" then userFound = true end
                        break
                    end
                end
            end
        end
        task.wait(0.01)
    end

    if userFound then
        status.Text = "ACESSO LIBERADO!"; status.TextColor3 = ACCENT
        task.wait(1.5); sg:Destroy(); AbrirMenuTH()
    else
        status.Text = "NICK NÃO AUTORIZADO!"; status.TextColor3 = Color3.new(1,0,0)
        stroke.Color = Color3.new(1,0,0); task.wait(3); sg:Destroy()
    end
end

task.spawn(Check)
