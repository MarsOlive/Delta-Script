local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function enableFEDestruction(character)
    if not character then return end
    
    for _, bodyPart in ipairs(character:GetChildren()) do
        if bodyPart:IsA("BasePart") then
            
            bodyPart.Touched:Connect(function(hit)
                if hit:IsDescendantOf(character) then return end
                if Players:GetPlayerFromCharacter(hit.Parent) then return end
                
                if hit.Name == "Baseplate" or hit.Name == "Terrain" or hit.Name == "Island" then return end
                
                hit:BreakJoints() 
                
                hit.Anchored = false
                
                hit.AssemblyLinearVelocity = Vector3.new(0, -50, 0)
                
                task.spawn(function()
                    for i = 1, 10 do
                        if hit and hit.Parent then
                            hit.CFrame = hit.CFrame * CFrame.new(0, -10, 0)
                            task.wait()
                        end
                    end
                end)
                
            end)
        end
    end
end

enableFEDestruction(LocalPlayer.Character)
LocalPlayer.CharacterAdded:Connect(enableFEDestruction)
