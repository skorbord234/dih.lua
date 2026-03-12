local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = game.Players.LocalPlayer

local active = false
local speed = 40 
local distance = 2.5

local originalC0 = nil
local targetJoint = nil

RunService.Stepped:Connect(function()
    local char = player.Character
    if not char then return end
    
    local shoulder = char:FindFirstChild("RightShoulder", true) or char:FindFirstChild("Right Shoulder", true)
    local root = char:FindFirstChild("HumanoidRootPart")
    
    if shoulder then
        targetJoint = shoulder
        if originalC0 == nil then
            originalC0 = shoulder.C0
        end

        if active then
            -- POSITIONING:
            -- -0.15 (X) -> Your perfect horizontal center
            -- -0.8  (Y) -> Lowered from -0.2 to pull it down the torso
            -- -0.4  (Z) -> Kept flush against the body (No Gap)
            shoulder.C0 = CFrame.new(-0.15, -0.8, -0.4) * CFrame.Angles(math.pi/2, 0, 0)

            -- VIBRATION:
            if root then
                local move = math.sin(tick() * speed) * distance
                root.CFrame = root.CFrame * CFrame.new(0, 0, move * 0.1)
            end
        else
            if originalC0 then
                shoulder.C0 = shoulder.C0:Lerp(originalC0, 0.2)
            end
        end
    end
end)

-- Toggle Logic (V Key)
UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.V then
        active = not active
        
        local animate = player.Character:FindFirstChild("Animate")
        if animate then
            animate.Disabled = active
        end
        
        if not active and targetJoint and originalC0 then
            targetJoint.C0 = originalC0
        end
    end
end)
