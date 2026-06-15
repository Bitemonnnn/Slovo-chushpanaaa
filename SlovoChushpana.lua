_G.BoxFarm = true

local player = game.Players.LocalPlayer
local delayTime = 0.6 
local interactionRadius = 5

local TakeBoxPos = Vector3.new(-23.70, 4.36, -456.97)
local DropBoxPos = Vector3.new(49.30, 3.40, -473.44)

local function interactAtPosition(position)
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") or obj:IsA("ClickDetector") then
            local objPos = obj:IsA("ProximityPrompt") and obj.Parent:IsA("BasePart") and obj.Parent.Position or (obj:IsA("ClickDetector") and obj.Parent:IsA("BasePart") and obj.Parent.Position)
            
            if objPos and (objPos - position).Magnitude <= interactionRadius then
                if obj:IsA("ProximityPrompt") then
                    fireproximityprompt(obj)
                elseif obj:IsA("ClickDetector") then
                    fireclickdetector(obj)
                end
            end
        end
    end
end

task.spawn(function()
    while _G.BoxFarm do
        local char = player.Character or player.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart", 5)
        
        if hrp then
            hrp.CFrame = CFrame.new(TakeBoxPos)
            task.wait(0.1)
            interactAtPosition(TakeBoxPos)
            task.wait(delayTime)
            
            hrp.CFrame = CFrame.new(DropBoxPos)
            task.wait(0.1)
            interactAtPosition(DropBoxPos)
            task.wait(delayTime)
        else
            task.wait(1)
        end
    end
end)
