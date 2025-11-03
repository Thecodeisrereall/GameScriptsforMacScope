-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("Lighting")
local v3 = game:GetService("UserInputService")
local v4 = game:GetService("ReplicatedStorage")
local v5 = v1.LocalPlayer
local v_u_6 = v5:WaitForChild("PlayerGui")
local v_u_7 = v5:WaitForChild("PlayerScripts")
local v_u_8 = v_u_6:WaitForChild("MainInterface")
local v9 = require(script:WaitForChild("Quad")).Init("MainUI")
local v_u_10 = v9.Store
local v11 = v4:WaitForChild("Modules")
local v_u_12 = require(v11:WaitForChild("GoodSignal")).new()
tick()
local v_u_13 = nil
local v14 = {
	["ScreenUpdated"] = v_u_12,
	["MainInterface"] = v_u_8,
	["FontBold"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	["FontDefault"] = Font.new("rbxasset://fonts/families/Sarpanch.json"),
	["IsMobile"] = v3.TouchEnabled
}
local v15 = setmetatable(v14, {
	["__index"] = v9
})
function v15.CloseAllWindows()
	-- upvalues: (copy) v_u_10
	for _, v16 in ipairs(v_u_10.GetObjects("Window")) do
		v16.Visible = false
	end
end
local function v_u_17()
	-- upvalues: (copy) v_u_12, (copy) v_u_8
	v_u_12:Fire(v_u_8.AbsoluteSize)
end
v_u_8:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
	-- upvalues: (ref) v_u_13, (copy) v_u_17
	if v_u_13 then
		task.cancel(v_u_13)
	end
	v_u_13 = task.delay(1, v_u_17)
end)
v_u_2:GetAttributeChangedSignal("DisableUI"):Connect(function()
	-- upvalues: (copy) v_u_2, (copy) v_u_8, (copy) v_u_7, (copy) v_u_6
	if v_u_2:GetAttribute("DisableUI") then
		v_u_8.Parent = v_u_7
	else
		v_u_8.Parent = v_u_6
	end
end)
return v15
