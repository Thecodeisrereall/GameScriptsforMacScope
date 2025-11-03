-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v3 = game:GetService("ReplicatedStorage")
local v4 = v3:WaitForChild("Modules")
local v_u_5 = v3:WaitForChild("Assets"):WaitForChild("AuraScripts")
game:GetService("StarterPlayer"):WaitForChild("StarterCharacterScripts"):WaitForChild("Animate")
local v6 = v3:WaitForChild("Storage")
local v7 = v3:WaitForChild("Packets")
require(v6:WaitForChild("RarityDB"))
local v8 = require(v7:WaitForChild("Aura"))
local v9 = require(v4:WaitForChild("GoodSignal"))
local v_u_10 = {
	["Auras"] = {}
}
local v_u_11 = v_u_10.Auras
v_u_10.LocalPlayerAuraChanged = v9.new()
v_u_10.LocalPlayerAura = nil
function v_u_10.GetAuraFromCharacter(p12)
	-- upvalues: (copy) v_u_11
	local v13 = v_u_11[p12]
	if v13 then
		v13 = v_u_11[p12].Name
	end
	return v13
end
v_u_10.Events = {}
function Equip(p_u_14)
	-- upvalues: (copy) v_u_5, (copy) v_u_10, (copy) v_u_2, (copy) v_u_11
	local v15 = p_u_14.Character
	local v16 = p_u_14.Name
	if v15 and v16 then
		local v17 = v_u_5:FindFirstChild(v16) or script.Defualt
		v_u_10.LocalPlayerAuraChanged:Fire(v16)
		Unequip({
			["Character"] = v15,
			["Name"] = v_u_10.GetAuraFromCharacter(v15) or ""
		})
		v_u_10.Events[v15] = {}
		local v18 = table.clone(require(v17))
		v18.Name = v16
		v18.setup(v15)
		if v18.start then
			v18.start(v15)
		end
		v18.RenderEvent = v_u_2.RenderStepped:Connect(v18.loop)
		v15:FindFirstChildOfClass("Humanoid")
		v_u_11[v15] = v18
		v15.Destroying:Connect(function()
			-- upvalues: (copy) p_u_14
			Unequip(p_u_14)
		end)
	end
end
function Unequip(p19)
	-- upvalues: (copy) v_u_10, (copy) v_u_5, (copy) v_u_11
	local v20 = p19.Name
	local v21 = p19.Character
	if v20 and v21 then
		v_u_10.LocalPlayerAuraChanged:Fire(v20)
		if v20 == "" then
			return
		else
			local v22 = v_u_5:FindFirstChild(v20)
			if v22 and v22:IsA("ModuleScript") then
				local v23 = v_u_11[v21]
				if v23 then
					if v_u_10.Events[v21] then
						for v24, v25 in v_u_10.Events[v21] do
							v25:Disconnect()
							print(v21)
							v_u_10.Events[v21][v24] = nil
						end
					end
					if v23.RenderEvent then
						v23.RenderEvent:Disconnect()
						v23.RenderEvent = nil
					end
					if v23.cleanup then
						v23.cleanup()
					end
					v_u_11[v21] = nil
				end
			else
				return
			end
		end
	else
		warn("Unequip: AuraName or Character is nil")
		return
	end
end
v8.Equipped.listen(Equip)
v8.Unequipped.listen(Unequip)
v8.AuraChanged.listen(function(p26)
	-- upvalues: (copy) v_u_1, (copy) v_u_10
	if p26.Character == v_u_1.LocalPlayer.Character then
		v_u_10.LocalPlayerAuraChanged:Fire(p26.Name)
		v_u_10.LocalPlayerAura = p26.Name
	end
end)
for _, v27 in v_u_1:GetPlayers() do
	if v27.Character then
		Equip({
			["Character"] = v27.Character,
			["Name"] = v27:GetAttribute("AuraName")
		})
	end
end
return v_u_10
