local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local Mouse = Players.LocalPlayer:GetMouse()
local RunService = game:GetService("RunService")

-- Configurações
local CONFIG = {
    FRAME_SIZE = Vector2.new(300, 320), -- Aumentado para caber o aimbot
    TITLE_HEIGHT = 30,
    CORNER_RADIUS = 8,
    BUTTON_HEIGHT = 35,
    COLORS = {
        BACKGROUND = Color3.new(0.15, 0.15, 0.15),
        TITLE = Color3.new(0.25, 0.25, 0.25),
        BUTTON_DEFAULT = Color3.new(0.4, 0.4, 0.4),
        BUTTON_ACTIVE = Color3.new(0.2, 0.7, 0.2),
        BUTTON_DANGER = Color3.new(0.7, 0.3, 0.3),
        BUTTON_OFF = Color3.new(0.7, 0.2, 0.2),
        BUTTON_LEGIT = Color3.new(0.2, 0.7, 0.7),
        BUTTON_RAGE = Color3.new(0.9, 0.4, 0.1),
        TEXT = Color3.new(1, 1, 1)
    }
}

-- Criar ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CounterHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Players.LocalPlayer.PlayerGui

-- Frame principal
local Frame = Instance.new("Frame", ScreenGui)
Frame.Position = UDim2.new(0.1, 0, 0.1, 0)
Frame.Size = UDim2.new(0, CONFIG.FRAME_SIZE.X, 0, CONFIG.FRAME_SIZE.Y)
Frame.BackgroundColor3 = CONFIG.COLORS.BACKGROUND
Frame.BorderSizePixel = 0

local Corner = Instance.new("UICorner", Frame)
Corner.CornerRadius = UDim.new(0, CONFIG.CORNER_RADIUS)

-- Barra de título
local TitleBar = Instance.new("Frame", Frame)
TitleBar.Size = UDim2.new(1, 0, 0, CONFIG.TITLE_HEIGHT)
TitleBar.BackgroundColor3 = CONFIG.COLORS.TITLE
TitleBar.BorderSizePixel = 0

local TitleCorner = Instance.new("UICorner", TitleBar)
TitleCorner.CornerRadius = UDim.new(0, CONFIG.CORNER_RADIUS)

-- Fix para cantos inferiores da barra de título
local TitleFix = Instance.new("Frame", TitleBar)
TitleFix.Position = UDim2.new(0, 0, 0.5, 0)
TitleFix.Size = UDim2.new(1, 0, 0.5, 0)
TitleFix.BackgroundColor3 = CONFIG.COLORS.TITLE
TitleFix.BorderSizePixel = 0

-- Label do título
local TitleLabel = Instance.new("TextLabel", TitleBar)
TitleLabel.Position = UDim2.new(0, 10, 0, 0)
TitleLabel.Size = UDim2.new(1, -70, 1, 0)
TitleLabel.Text = "CounterHub by Drkz"
TitleLabel.BackgroundTransparency = 1
TitleLabel.TextColor3 = CONFIG.COLORS.TEXT
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.TextSize = 15

-- Função otimizada para criar botões
local function createButton(parent, text, position, size, color, callback)
    local button = Instance.new("TextButton")
    button.Text = text
    button.Position = position
    button.Size = size
    button.BackgroundColor3 = color or CONFIG.COLORS.BUTTON_DEFAULT
    button.TextColor3 = CONFIG.COLORS.TEXT
    button.BorderSizePixel = 0
    button.Font = Enum.Font.SourceSans
    button.TextSize = 14
    button.Parent = parent
    
    local corner = Instance.new("UICorner", button)
    corner.CornerRadius = UDim.new(0, 4)
    
    -- Cache das cores para otimização
    local originalColor = color or CONFIG.COLORS.BUTTON_DEFAULT
    local hoverColor = Color3.new(
        math.min(originalColor.R * 1.2, 1),
        math.min(originalColor.G * 1.2, 1),
        math.min(originalColor.B * 1.2, 1)
    )
    
    -- Armazenar referência da cor original
    button:SetAttribute("OriginalColor", originalColor)
    button:SetAttribute("HoverColor", hoverColor)
    
    if callback then
        button.MouseButton1Click:Connect(callback)
    end
    
    return button
end

-- Botões da barra de título
local CloseButton = createButton(TitleBar, "×", 
    UDim2.new(1, -25, 0, 3), UDim2.new(0, 20, 0, 24), 
    Color3.new(0.8, 0.2, 0.2))

local MinimizeButton = createButton(TitleBar, "−", 
    UDim2.new(1, -48, 0, 3), UDim2.new(0, 20, 0, 24), 
    Color3.new(0.2, 0.6, 0.8))

-- Botões principais
local ESPButton = createButton(Frame, "ESP", 
    UDim2.new(0.05, 0, 0.2, 0), UDim2.new(0.9, 0, 0, CONFIG.BUTTON_HEIGHT))

local RejoinButton = createButton(Frame, "Rejoin", 
    UDim2.new(0.05, 0, 0.88, 0), UDim2.new(0.9, 0, 0, 25), 
    CONFIG.COLORS.BUTTON_DANGER)

-- Botão Aimbot
local AimbotButton = createButton(Frame, "Aimbot: Off", 
    UDim2.new(0.05, 0, 0.35, 0), UDim2.new(0.9, 0, 0, CONFIG.BUTTON_HEIGHT))

-- Botão para definir tecla
local KeyBindButton = createButton(Frame, "Key: [...]", 
    UDim2.new(0.05, 0, 0.52, 0), UDim2.new(0.43, 0, 0, 25))

-- Slider FOV
local FOVLabel = Instance.new("TextLabel", Frame)
FOVLabel.Position = UDim2.new(0.52, 0, 0.52, 0)
FOVLabel.Size = UDim2.new(0.43, 0, 0, 25)
FOVLabel.Text = "FOV: 50"
FOVLabel.BackgroundColor3 = CONFIG.COLORS.BUTTON_DEFAULT
FOVLabel.TextColor3 = CONFIG.COLORS.TEXT
FOVLabel.BorderSizePixel = 0
FOVLabel.Font = Enum.Font.SourceSans
FOVLabel.TextSize = 12

local FOVCorner = Instance.new("UICorner", FOVLabel)
FOVCorner.CornerRadius = UDim.new(0, 4)

-- Slider para FOV
local SliderFrame = Instance.new("Frame", Frame)
SliderFrame.Position = UDim2.new(0.05, 0, 0.65, 0)
SliderFrame.Size = UDim2.new(0.9, 0, 0, 20)
SliderFrame.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
SliderFrame.BorderSizePixel = 0

local SliderCorner = Instance.new("UICorner", SliderFrame)
SliderCorner.CornerRadius = UDim.new(0, 10)

local SliderButton = Instance.new("TextButton", SliderFrame)
SliderButton.Position = UDim2.new(0.45, 0, 0, 0) -- 50% = meio
SliderButton.Size = UDim2.new(0, 20, 1, 0)
SliderButton.BackgroundColor3 = CONFIG.COLORS.TEXT
SliderButton.BorderSizePixel = 0
SliderButton.Text = ""

local SliderButtonCorner = Instance.new("UICorner", SliderButton)
SliderButtonCorner.CornerRadius = UDim.new(0, 10)

-- Configurar eventos hover para botões
RejoinButton.MouseEnter:Connect(function()
    RejoinButton.BackgroundColor3 = RejoinButton:GetAttribute("HoverColor")
end)
RejoinButton.MouseLeave:Connect(function()
    RejoinButton.BackgroundColor3 = RejoinButton:GetAttribute("OriginalColor")
end)

-- Eventos hover para Aimbot button
AimbotButton.MouseEnter:Connect(function()
    if State.aimbot.mode == 0 then
        AimbotButton.BackgroundColor3 = Color3.new(0.8, 0.3, 0.3)
    elseif State.aimbot.mode == 1 then
        AimbotButton.BackgroundColor3 = Color3.new(0.3, 0.8, 0.8)
    else
        AimbotButton.BackgroundColor3 = Color3.new(1, 0.5, 0.2)
    end
end)

AimbotButton.MouseLeave:Connect(function()
    if State.aimbot.mode == 0 then
        AimbotButton.BackgroundColor3 = CONFIG.COLORS.BUTTON_OFF
    elseif State.aimbot.mode == 1 then
        AimbotButton.BackgroundColor3 = CONFIG.COLORS.BUTTON_LEGIT
    else
        AimbotButton.BackgroundColor3 = CONFIG.COLORS.BUTTON_RAGE
    end
end)

-- Configurar eventos hover especiais para ESP button
ESPButton.MouseEnter:Connect(function()
    if State.espActive then
        ESPButton.BackgroundColor3 = Color3.new(0.3, 0.8, 0.3) -- Verde mais claro
    else
        ESPButton.BackgroundColor3 = ESPButton:GetAttribute("HoverColor")
    end
end)

ESPButton.MouseLeave:Connect(function()
    if State.espActive then
        ESPButton.BackgroundColor3 = CONFIG.COLORS.BUTTON_ACTIVE -- Verde normal
    else
        ESPButton.BackgroundColor3 = CONFIG.COLORS.BUTTON_DEFAULT -- Cor padrão
    end
end)

-- Criar bolinha flutuante (sempre visível e móvel)
local FloatingBall = Instance.new("Frame", ScreenGui)
FloatingBall.Position = UDim2.new(0.05, 0, 0.5, 0)
FloatingBall.Size = UDim2.new(0, 50, 0, 50)
FloatingBall.BackgroundColor3 = Color3.new(0.25, 0.25, 0.25)
FloatingBall.BorderSizePixel = 0
FloatingBall.Visible = false
FloatingBall.Active = true -- Importante para arrastar
FloatingBall.Draggable = true -- Torna a bolinha arrastável nativamente

local BallCorner = Instance.new("UICorner", FloatingBall)
BallCorner.CornerRadius = UDim.new(0.5, 0) -- Círculo perfeito

-- Botão invisível para clicar na bolinha
local BallButton = Instance.new("TextButton", FloatingBall)
BallButton.Size = UDim2.new(1, 0, 1, 0)
BallButton.BackgroundTransparency = 1
BallButton.Text = ""

-- Ícone na bolinha
local BallIcon = Instance.new("TextLabel", FloatingBall)
BallIcon.Position = UDim2.new(0, 0, 0, 0)
BallIcon.Size = UDim2.new(1, 0, 1, 0)
BallIcon.Text = "CH"
BallIcon.TextColor3 = Color3.new(1, 1, 1)
BallIcon.BackgroundTransparency = 1
BallIcon.Font = Enum.Font.SourceSansBold
BallIcon.TextSize = 14

-- Efeito hover na bolinha
FloatingBall.MouseEnter:Connect(function()
    TweenService:Create(FloatingBall, TweenInfo.new(0.2), {
        Size = UDim2.new(0, 55, 0, 55),
        BackgroundColor3 = Color3.new(0.35, 0.35, 0.35)
    }):Play()
end)

FloatingBall.MouseLeave:Connect(function()
    TweenService:Create(FloatingBall, TweenInfo.new(0.2), {
        Size = UDim2.new(0, 50, 0, 50),
        BackgroundColor3 = Color3.new(0.25, 0.25, 0.25)
    }):Play()
end)

-- Sistema de controle de estado otimizado
local State = {
    espActive = false,
    minimized = false,
    highlights = {},
    connections = {},
    aimbot = {
        mode = 0, -- 0 = off, 1 = legit, 2 = rage
        fov = 50,
        key = Enum.KeyCode.E,
        keyBinding = false,
        circle = nil,
        target = nil
    }
}

-- Sistema de arrastar otimizado
local dragging = false
local dragStart, startPos

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Frame.Position = UDim2.new(0, startPos.X.Offset + delta.X, 0, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Criar círculo FOV
local function createFOVCircle()
    if State.aimbot.circle then
        State.aimbot.circle:Destroy()
    end
    
    local circle = Drawing.new("Circle")
    circle.Color = Color3.new(1, 1, 1)
    circle.Thickness = 2
    circle.Radius = State.aimbot.fov
    circle.Filled = false
    circle.Transparency = 0.7
    circle.Visible = (State.aimbot.mode > 0)
    
    State.aimbot.circle = circle
    
    -- Atualizar posição do círculo
    State.connections.circleUpdate = RunService.Heartbeat:Connect(function()
        if State.aimbot.circle then
            State.aimbot.circle.Position = Vector2.new(Mouse.X, Mouse.Y + 36)
        end
    end)
end

-- Função para checar wallbang (raycast)
local function canSeeTarget(target)
    local camera = Camera
    local localPlayer = Players.LocalPlayer
    
    if not localPlayer.Character or not localPlayer.Character:FindFirstChild("Head") then
        return false
    end
    
    local rayOrigin = camera.CFrame.Position
    local rayDirection = (target.Position - rayOrigin).Unit * 1000
    
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
    raycastParams.FilterDescendantsInstances = {localPlayer.Character}
    
    local raycastResult = Workspace:Raycast(rayOrigin, rayDirection, raycastParams)
    
    if raycastResult then
        -- Verifica se acertou o player alvo
        local hit = raycastResult.Instance
        return hit.Parent == target.Parent or hit.Parent.Parent == target.Parent
    end
    
    return true
end

-- Função para encontrar melhor alvo
local function findBestTarget()
    local camera = Camera
    local localPlayer = Players.LocalPlayer
    local mousePos = Vector2.new(Mouse.X, Mouse.Y)
    
    local bestTarget = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character and player.Character:FindFirstChild("Head") then
            local head = player.Character.Head
            local screenPos, onScreen = camera:WorldToViewportPoint(head.Position)
            
            if onScreen then
                local screenDistance = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                
                if screenDistance <= State.aimbot.fov and screenDistance < shortestDistance then
                    -- Para legit, checar wallbang
                    if State.aimbot.mode == 1 then
                        if canSeeTarget(head) then
                            bestTarget = head
                            shortestDistance = screenDistance
                        end
                    else -- Rage mode
                        bestTarget = head
                        shortestDistance = screenDistance
                    end
                end
            end
        end
    end
    
    return bestTarget
end

-- Função de aimbot
local function performAimbot()
    local target = findBestTarget()
    if not target then return end
    
    local camera = Camera
    local targetPos = target.Position
    
    if State.aimbot.mode == 1 then -- Legit
        local currentCFrame = camera.CFrame
        local targetCFrame = CFrame.lookAt(currentCFrame.Position, targetPos)
        
        -- Movimento suave
        TweenService:Create(camera, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
            CFrame = targetCFrame
        }):Play()
    elseif State.aimbot.mode == 2 then -- Rage
        -- Movimento instantâneo
        camera.CFrame = CFrame.lookAt(camera.CFrame.Position, targetPos)
    end
end

-- Função para alternar aimbot
local function toggleAimbot()
    State.aimbot.mode = (State.aimbot.mode + 1) % 3
    
    if State.aimbot.mode == 0 then
        AimbotButton.Text = "Aimbot: Off"
        AimbotButton.BackgroundColor3 = CONFIG.COLORS.BUTTON_OFF
        if State.aimbot.circle then
            State.aimbot.circle.Visible = false
        end
    elseif State.aimbot.mode == 1 then
        AimbotButton.Text = "Aimbot: Legit"
        AimbotButton.BackgroundColor3 = CONFIG.COLORS.BUTTON_LEGIT
        createFOVCircle()
    elseif State.aimbot.mode == 2 then
        AimbotButton.Text = "Aimbot: Rage"
        AimbotButton.BackgroundColor3 = CONFIG.COLORS.BUTTON_RAGE
        createFOVCircle()
    end
end

-- Sistema de keybinding
local function startKeyBinding()
    State.aimbot.keyBinding = true
    KeyBindButton.Text = "Key: [...]"
    
    local connection
    connection = UserInputService.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Keyboard or 
           input.UserInputType == Enum.UserInputType.MouseButton1 or 
           input.UserInputType == Enum.UserInputType.MouseButton2 then
            
            State.aimbot.key = input.KeyCode or input.UserInputType
            KeyBindButton.Text = "Key: " .. tostring(State.aimbot.key):gsub("Enum.KeyCode.", ""):gsub("Enum.UserInputType.", "")
            State.aimbot.keyBinding = false
            connection:Disconnect()
        end
    end)
end

-- Sistema de slider FOV
local function updateSlider()
    local mousePos = Mouse.X
    local sliderPos = SliderFrame.AbsolutePosition.X
    local sliderSize = SliderFrame.AbsoluteSize.X
    local relativePos = math.clamp((mousePos - sliderPos) / sliderSize, 0, 1)
    
    State.aimbot.fov = math.floor(relativePos * 200 + 10) -- 10 a 210 FOV
    SliderButton.Position = UDim2.new(relativePos, -10, 0, 0)
    FOVLabel.Text = "FOV: " .. State.aimbot.fov
    
    if State.aimbot.circle then
        State.aimbot.circle.Radius = State.aimbot.fov
    end
end

-- Eventos do slider
local sliderDragging = false
SliderButton.MouseButton1Down:Connect(function()
    sliderDragging = true
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        sliderDragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if sliderDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        updateSlider()
    end
end)

-- Detectar tecla do aimbot
UserInputService.InputBegan:Connect(function(input)
    if not State.aimbot.keyBinding and 
       (input.KeyCode == State.aimbot.key or input.UserInputType == State.aimbot.key) and 
       State.aimbot.mode > 0 then
        performAimbot()
    end
end)
local function createHighlight(player)
    if not player.Character or player == Players.LocalPlayer then return end
    
    -- Remover highlight antigo se existir
    if State.highlights[player] then
        State.highlights[player]:Destroy()
        State.highlights[player] = nil
    end
    
    -- Aguardar um pouco para garantir que o personagem carregou
    wait(0.2)
    if not player.Character then return end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "CounterESP"
    highlight.Parent = player.Character
    highlight.FillColor = player.TeamColor.Color
    highlight.OutlineColor = Color3.new(1, 1, 1)
    highlight.FillTransparency = 0.7
    highlight.OutlineTransparency = 0
    
    State.highlights[player] = highlight
end

-- Função ESP otimizada e corrigida
local function toggleESP()
    State.espActive = not State.espActive
    
    -- Atualizar cor base (sem hover)
    if State.espActive then
        ESPButton.BackgroundColor3 = CONFIG.COLORS.BUTTON_ACTIVE
    else
        ESPButton.BackgroundColor3 = CONFIG.COLORS.BUTTON_DEFAULT
    end
    
    if State.espActive then
        -- Limpar conexões antigas primeiro
        for _, connection in pairs(State.connections) do
            if connection and connection.Disconnect then 
                connection:Disconnect() 
            end
        end
        State.connections = {}
        
        -- Criar highlights para jogadores existentes
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Players.LocalPlayer then
                createHighlight(player)
                
                -- Conectar CharacterAdded para cada player
                State.connections[player.Name] = player.CharacterAdded:Connect(function()
                    if State.espActive then
                        spawn(function()
                            createHighlight(player)
                        end)
                    end
                end)
            end
        end
        
        -- Conectar evento para novos jogadores que entrarem
        State.connections.playerAdded = Players.PlayerAdded:Connect(function(player)
            if player ~= Players.LocalPlayer then
                -- Aguardar um pouco e criar highlight se já tem personagem
                spawn(function()
                    wait(1)
                    if State.espActive and player.Character then
                        createHighlight(player)
                    end
                end)
                
                -- Conectar para futuras spawns deste player
                State.connections[player.Name] = player.CharacterAdded:Connect(function()
                    if State.espActive then
                        spawn(function()
                            createHighlight(player)
                        end)
                    end
                end)
            end
        end)
        
        -- Conectar evento para quando player sai (limpeza)
        State.connections.playerRemoving = Players.PlayerRemoving:Connect(function(player)
            if State.highlights[player] then
                State.highlights[player]:Destroy()
                State.highlights[player] = nil
            end
            if State.connections[player.Name] then
                State.connections[player.Name]:Disconnect()
                State.connections[player.Name] = nil
            end
        end)
    else
        -- Limpar highlights e conexões
        for _, highlight in pairs(State.highlights) do
            if highlight and highlight.Parent then
                highlight:Destroy()
            end
        end
        State.highlights = {}
        
        for _, connection in pairs(State.connections) do
            if connection and connection.Disconnect then 
                connection:Disconnect() 
            end
        end
        State.connections = {}
    end
end

-- Função para minimizar otimizada
local function toggleMinimize()
    State.minimized = not State.minimized
    
    if State.minimized then
        -- Esconder painel e mostrar bolinha
        TweenService:Create(Frame, TweenInfo.new(0.3), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play()
        
        wait(0.3)
        Frame.Visible = false
        FloatingBall.Visible = true
        
        -- Animar entrada da bolinha
        FloatingBall.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(FloatingBall, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
            Size = UDim2.new(0, 50, 0, 50)
        }):Play()
    else
        -- Esconder bolinha e mostrar painel
        TweenService:Create(FloatingBall, TweenInfo.new(0.2), {
            Size = UDim2.new(0, 0, 0, 0)
        }):Play()
        
        wait(0.2)
        FloatingBall.Visible = false
        Frame.Visible = true
        Frame.Size = UDim2.new(0, 0, 0, 0)
        Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
        
        -- Animar entrada do painel
        TweenService:Create(Frame, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
            Size = UDim2.new(0, CONFIG.FRAME_SIZE.X, 0, CONFIG.FRAME_SIZE.Y),
            Position = UDim2.new(0.1, 0, 0.1, 0)
        }):Play()
    end
end

-- Função para rejoin
local function rejoinServer()
    TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId)
end

-- Conectar eventos dos botões
CloseButton.MouseButton1Click:Connect(function()
    if State.espActive then toggleESP() end
    if State.aimbot.circle then State.aimbot.circle:Destroy() end
    ScreenGui:Destroy()
end)

MinimizeButton.MouseButton1Click:Connect(toggleMinimize)
BallButton.MouseButton1Click:Connect(toggleMinimize)
ESPButton.MouseButton1Click:Connect(toggleESP)
AimbotButton.MouseButton1Click:Connect(toggleAimbot)
KeyBindButton.MouseButton1Click:Connect(startKeyBinding)
RejoinButton.MouseButton1Click:Connect(rejoinServer)
