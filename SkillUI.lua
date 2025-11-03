-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("UserInputService")
local v3 = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("UI")
v3:WaitForChild("Components")
local v4 = require(v3:WaitForChild("Quad"))
local _ = v1.LocalPlayer
local v5 = {}
local v_u_6 = {}
local v_u_7 = v2.TouchEnabled
local _ = v4.Lang
local _ = v4.Round
local v8 = v4.Class
local v_u_9 = v4.Mount
local _ = v4.Store
local _ = v4.Event
local _ = v4.Tween
local _ = v4.Signal
local v10 = v8("UIListLayout")
local v11 = v8("UIAspectRatioConstraint")
local v12 = v8("Frame")
local v_u_13 = v8(script:WaitForChild("Item"))
v10.SortOrder = Enum.SortOrder.LayoutOrder
v12.BackgroundColor3 = Color3.new()
v12.BorderSizePixel = 0
local v_u_14 = v12({
	["AnchorPoint"] = Vector2.new(1, 1),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.99, 0.9),
	["Size"] = UDim2.fromScale(0.2, 0.03),
	v10({
		["Padding"] = UDim.new(0.3, 0),
		["VerticalAlignment"] = Enum.VerticalAlignment.Bottom
	}),
	v11({
		["AspectRatio"] = 13.476
	})
})
function v5.AddItem(_, p15, p16, p17, p18)
	-- upvalues: (copy) v_u_6, (copy) v_u_13, (copy) v_u_7, (copy) v_u_9, (copy) v_u_14
	v_u_6[p16] = v_u_13({
		["KeyCode"] = p15,
		["SkillName"] = p16,
		["End"] = p17,
		["Time"] = p18,
		["Disabled"] = workspace:GetServerTimeNow() <= p17
	})
	if not v_u_7 then
		v_u_9(v_u_14, v_u_6[p16])
	end
end
function v5.UpdateItem(_, p19, p20, p21)
	-- upvalues: (copy) v_u_6
	if v_u_6[p19] then
		v_u_6[p19].End = p20
		v_u_6[p19].Time = p21
	end
end
function v5.SetDisabled(_, p22)
	-- upvalues: (copy) v_u_6
	if v_u_6[p22] then
		v_u_6[p22].Disabled = true
	end
end
function v5.SetEnabled(_, p23)
	-- upvalues: (copy) v_u_6
	if v_u_6[p23] then
		v_u_6[p23].Disabled = false
	end
end
function v5.GetDisabled(_, p24)
	-- upvalues: (copy) v_u_6
	if v_u_6[p24] then
		return v_u_6[p24].Disabled
	end
end
function v5.ClearItems(_)
	-- upvalues: (copy) v_u_6
	for _, v25 in v_u_6 do
		v25:Destroy()
	end
	table.clear(v_u_6)
end
v_u_9(v4.MainInterface, v_u_14)
return v5
