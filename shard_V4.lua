-- Script: shard.V4
-- Botão ativar/desativar + Placa branca subindo + velocidade configurável via chat + leva o personagem junto + segue os movimentos + caixa de velocidade arrastável

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui

-- Botão principal
local Button = Instance.new("TextButton")
Button.Size = UDim2.new(0, 160, 0, 50)
Button.Position = UDim2.new(0.4, 0, 0.4, 0)
Button.Text = "shard.V4 (OFF)"
Button.TextScaled = true
Button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Button.TextColor3 = Color3.fromRGB(0, 0, 0)
Button.Parent = ScreenGui
Button.Active = true
Button.Draggable = true -- arrastável

-- Caixa de texto para velocidade
local SpeedBox = Instance.new("TextBox")
SpeedBox.Size = UDim2.new(0, 160, 0, 30)
SpeedBox.Position = UDim2.new(0.4, 0, 0.4, 60)
SpeedBox.Text = "0.2" -- velocidade inicial
SpeedBox.TextScaled = true
SpeedBox.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
SpeedBox.TextColor3 = Color3.fromRGB(0, 0, 0)
SpeedBox.Parent = ScreenGui
SpeedBox.ClearTextOnFocus = false
SpeedBox.PlaceholderText = "Velocidade"
SpeedBox.Active = true
SpeedBox.Draggable = true -- agora arrastável

-- Variáveis
local ativo = false
local placa = nil
local velocidade = 0.2
local alturaInicial = -6

-- Atualiza velocidade ao digitar
SpeedBox.FocusLost:Connect(function()
    local valor = tonumber(SpeedBox.Text)
    if valor and valor > 0 then
        velocidade = valor
    else
        SpeedBox.Text = tostring(velocidade)
    end
end)

-- Função para criar a placa
local function criarPlaca()
    local player = game.Players.LocalPlayer
    local char = player.Character
    if not char then return end

    local hrp = char:WaitForChild("HumanoidRootPart")

    placa = Instance.new("Part")
    placa.Size = Vector3.new(6, 1, 6)
    placa.Anchored = false
    placa.CanCollide = true
    placa.Color = Color3.fromRGB(255, 255, 255)
    placa.CFrame = hrp.CFrame * CFrame.new(0, alturaInicial, 0)
    placa.Parent = workspace

    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.MaxForce = Vector3.new(0, 0, 0)
    bodyVelocity.Parent = placa

    -- Faz a placa subir e seguir o personagem
    spawn(function()
        while ativo and placa and placa.Parent do
            local posChar = hrp.Position
            -- Placa sempre abaixo do personagem
            placa.CFrame = CFrame.new(posChar.X, placa.Position.Y, posChar.Z)
            -- Subindo
            bodyVelocity.Velocity = Vector3.new(0, velocidade, 0)
            bodyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            task.wait(0.05)
        end
    end)
end

-- Função para ativar/desativar
Button.MouseButton1Click:Connect(function()
    ativo = not ativo
    if ativo then
        Button.Text = "shard.V4 (ON)"
        criarPlaca()
    else
        Button.Text = "shard.V4 (OFF)"
        if placa then
            placa:Destroy()
            placa = nil
        end
    end
end)
