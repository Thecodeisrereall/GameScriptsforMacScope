-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
game:GetService("TweenService")
local v1 = {}
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("UI")
local v3 = require(v2:WaitForChild("Quad"))
local v_u_4 = v3.Mount
local v5 = v3.Class
local v6 = v3.Event
local v7 = v3.Store
local v_u_8 = v5((require(script:WaitForChild("Item"))))
local v9 = v5("Frame")
local v10 = v5("UIListLayout")
local v11 = v5("UIGradient")
v9.BackgroundColor3 = Color3.new()
v9.BorderSizePixel = 0
v10.SortOrder = Enum.SortOrder.LayoutOrder
local v12 = v7.GetStore("PotionChestUIStore")
v12.items = 0
local v_u_13 = nil
local v14 = v9("RandomBackground")
local v16 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = v12("items"):With(function(_, p15)
		return p15 > 0 and 0.8 or 1
	end):Tween({
		["Easing"] = "Quad",
		["Time"] = 0.2
	}),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(1, 0.15),
	["ZIndex"] = 10
}
local v17 = v11({
	["Rotation"] = 90,
	["Transparency"] = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.2, 0),
		NumberSequenceKeypoint.new(0.8, 0),
		NumberSequenceKeypoint.new(1, 1)
	})
})
local v19 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(1, 0.75),
	v10({
		["Padding"] = UDim.new(0.01, 0),
		["FillDirection"] = Enum.FillDirection.Horizontal,
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Center,
		["VerticalAlignment"] = Enum.VerticalAlignment.Center
	}),
	[v6.Created] = function(p18)
		-- upvalues: (ref) v_u_13
		v_u_13 = p18
	end
}
__set_list(v16, 1, {v17, v9(v19)})
local v20 = v14(v16)
function v1.addItem(p21)
	-- upvalues: (copy) v_u_4, (ref) v_u_13, (copy) v_u_8
	v_u_4(v_u_13, v_u_8({
		["Tier"] = p21.tier,
		["ItemName"] = p21.itemName,
		["Model"] = p21.model
	}))
end
v_u_4(v3.MainInterface, v20)
return v1
