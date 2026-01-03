-- =========================================
-- 🦅 HAWK HUB | SEA PIECE (MARCH)
-- AUTO FARM | AUTO BOSS | LEVEL 1700
-- EXECUTOR: ARCEUS X
-- =========================================

-- SERVICES
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
repeat task.wait() until Player.Character

local Character = Player.Character
local HRP = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- SETTINGS
getgenv().Settings = {
    AutoFarm = false,
    AutoBoss = false,
    Weapon = "Fruit", -- Fruit | Sword | Fist
    Distance = 3
}

-- AUTO RESPAWN
Humanoid.Died:Connect(function()
    task.wait(3)
    Player:LoadCharacter()
end)

Player.CharacterAdded:Connect(function(char)
    Character = char
    HRP = char:WaitForChild("HumanoidRootPart")
    Humanoid = char:WaitForChild("Humanoid")
end)

-- EQUIP WEAPON
local function EquipWeapon()
    if Settings.Weapon == "Fist" then
        Humanoid:UnequipTools()
        return
    end

    for _,tool in pairs(Player.Backpack:GetChildren()) do
        if tool:IsA("Tool") then
            if Settings.Weapon == "Sword" and tool.ToolTip == "Sword" then
                tool.Parent = Character
            elseif Settings.Weapon == "Fruit" and tool.ToolTip == "Devil Fruit" then
                tool.Parent = Character
            end
        end
    end
end

-- AUTO FARM NPC
local function AutoFarm()
    task.spawn(function()
        while Settings.AutoFarm do
            task.wait()
            for _,mob in pairs(Workspace.Enemies:GetChildren()) do
                if mob:FindFirstChild("HumanoidRootPart")
                and mob.Humanoid.Health > 0
                and Settings.AutoFarm then

                    EquipWeapon()

                    repeat
                        HRP.CFrame = mob.HumanoidRootPart.CFrame * CFrame.new(0,0,Settings.Distance)
                        ReplicatedStorage.Remotes.Attack:FireServer()
                        task.wait(0.12)
                    until mob.Humanoid.Health <= 0
                    or not Settings.AutoFarm
                end
            end
        end
    end)
end

-- AUTO BOSS
local function AutoBoss()
    task.spawn(function()
        while Settings.AutoBoss do
            task.wait()
            for _,boss in pairs(Workspace.Bosses:GetChildren()) do
                if boss:FindFirstChild("HumanoidRootPart")
                and boss.Humanoid.Health > 0 then

                    EquipWeapon()

                    repeat
                        HRP.CFrame = boss.HumanoidRootPart.CFrame * CFrame.new(0,0,4)
                        ReplicatedStorage.Remotes.Attack:FireServer()
                        task.wait(0.15)
                    until boss.Humanoid.Health <= 0
                    or not Settings.AutoBoss
                end
            end
        end
    end)
end

-- FRUIT SHOP
local function CheckFruitShop()
    print("===== 🍍 HAWK HUB | FRUTAS NA LOJA =====")
    for _,fruit in pairs(Workspace.FruitShop:GetChildren()) do
        if fruit:IsA("Model") then
            print("🍍", fruit.Name)
        end
    end
end

-- CONTROLES
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F1 then
        Settings.AutoFarm = not Settings.AutoFarm
        if Settings.AutoFarm then AutoFarm() end
        warn("🦅 Hawk Hub | AutoFarm:", Settings.AutoFarm)
    end

    if input.KeyCode == Enum.KeyCode.F2 then
        Settings.AutoBoss = not Settings.AutoBoss
        if Settings.AutoBoss then AutoBoss() end
        warn("🦅 Hawk Hub | AutoBoss:", Settings.AutoBoss)
    end

    if input.KeyCode == Enum.KeyCode.F3 then
        Settings.Weapon = "Fruit"
    end

    if input.KeyCode == Enum.KeyCode.F4 then
        Settings.Weapon = "Sword"
    end

    if input.KeyCode == Enum.KeyCode.F5 then
        Settings.Weapon = "Fist"
    end
end)

warn("🦅 HAWK HUB carregado com sucesso | Sea Piece (MARCH)")
