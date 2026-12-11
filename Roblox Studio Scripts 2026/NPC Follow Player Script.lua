--//Variables
local NPC = script.Parent --NPC Variable
local Humanoid = NPC:WaitForChild("Humanoid") --Humanoid Variable
local RootPart = NPC:WaitForChild("HumanoidRootPart") --Humanoid Root Part Variable

local Follow_Distance = 100 --How far the NPC will start to track someone
local Update_Interval = 0.2 --How often we update the player's position

local Players = game:GetService("Players") --Variable for players

--//Follow Player Loop
while true do
	local closestPlayer = nil --Variable for closest player
	local shortestDistance = Follow_Distance --Variable for shortest distance
	
	--//Find the closest player
	for _, player in pairs(Players:GetPlayers()) do --Loop through all the players in the game
		local character = player.Character --Variable for characters
		
		if character then
			local targetRoot = character:FindFirstChild("HumanoidRootPart") --Variable for target player's root
			local targetHumanoid = character:FindFirstChild("Humanoid") --Variable for target player's humanoid
			
			if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then --Confirm the player exists and is not dead
				local distance = (RootPart.Position - targetRoot.Position).Magnitude --Calculate the distance from the NPC for each player
				
				if distance < shortestDistance then
					shortestDistance = distance --If a shorter distance is found, update the shortest distance
					closestPlayer = targetRoot --Update the player
				end
			end
		end
	end
	
	--//Follow player
	if closestPlayer then
		Humanoid:MoveTo(closestPlayer.Position) --Move to the closest player
	end
	
	task.wait(Update_Interval) --Wait the update interval
end
