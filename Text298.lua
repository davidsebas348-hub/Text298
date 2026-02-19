-- =========================
-- AUTO DELETE TOOLS FOREVER
-- =========================
repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Ejecutar loadstring SOLO una vez
if not _G.Script287Executed then
    _G.Script287Executed = true
    task.spawn(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text287/refs/heads/main/Text287.lua"))()
    end)
end

-- Función que elimina tools en un contenedor
local function monitorContainer(container)
    -- Borra las que ya existen
    for _, v in ipairs(container:GetChildren()) do
        if v:IsA("Tool") then
            v:Destroy()
        end
    end

    -- Borra las nuevas que aparezcan
    container.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            task.wait()
            child:Destroy()
        end
    end)
end

-- Monitorear Backpack siempre
local backpack = player:WaitForChild("Backpack")
monitorContainer(backpack)

-- Monitorear Character cada vez que respawnea
local function onCharacterAdded(character)
    monitorContainer(character)
end

if player.Character then
    onCharacterAdded(player.Character)
end

player.CharacterAdded:Connect(onCharacterAdded)
