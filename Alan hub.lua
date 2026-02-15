-- CONFIGURACIÓN
local SPEED = 50        -- Velocidad normal es 16
local JUMP = 80         -- Salto normal es 50

-- SERVICIOS
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- FUNCIÓN PARA APLICAR STATS
local function applyStats(character)
    local humanoid = character:WaitForChild("Humanoid")
    humanoid.WalkSpeed = SPEED
    humanoid.JumpPower = JUMP
end

-- CUANDO EL PERSONAJE CARGA
if player.Character then
    applyStats(player.Character)
end

player.CharacterAdded:Connect(applyStats)

-- FPS BOOST
for _,v in pairs(workspace:GetDescendants()) do
    if v:IsA("BasePart") then
        v.Material = Enum.Material.SmoothPlastic
        v.Reflectance = 0
    elseif v:IsA("Decal") or v:IsA("Texture") then
        v:Destroy()
    end
end

-- BAJA EFECTOS
game:GetService("Lighting").GlobalShadows = false
game:GetService("Lighting").FogEnd = 9e9
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
