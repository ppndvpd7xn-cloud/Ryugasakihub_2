-- StealThenTPBase by Light Hub (Delta compatible)

local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- 自分の基地のCFrame（ここを自分の基地の位置に変更）
local baseCFrame = CFrame.new(Vector3.new(0,5,0))

-- Anti-Kick
for _,v in pairs(getconnections(player.Idled)) do v:Disable() end
pcall(function()
    local mt = getrawmetatable(game)
    setreadonly(mt,false)
    local old = mt.__namecall
    mt.__namecall = newcclosure(function(self,...)
        local method = getnamecallmethod()
        if method:lower():find("kick") then return nil end
        return old(self,...)
    end)
end)

-- GodMode
local function activateGodMode()
    local char = player.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    humanoid.BreakJointsOnDeath = false

    RunService.Heartbeat:Connect(function()
        if humanoid and humanoid.Health < humanoid.MaxHealth then
            humanoid.Health = humanoid.MaxHealth
        end
    end)
end

if player.Character then activateGodMode() end
player.CharacterAdded:Connect(function() task.wait(0.5) activateGodMode() end)

-- Stealした瞬間に基地にTP
ProximityPromptService.PromptButtonHoldEnded:Connect(function(prompt, who)
    if who ~= player then return end
    if prompt.Name == "Steal" or prompt.ActionText == "Steal" then
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = baseCFrame
        end
    end
end)
