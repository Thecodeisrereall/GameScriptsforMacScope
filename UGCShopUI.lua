-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
game:GetService("RunService")
local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = {}
local v3 = v1:WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Utility"))
local v5 = v1:WaitForChild("Storage")
require(v5:WaitForChild("ItemDB"))
require(v5:WaitForChild("Achievements"))
local v6 = v3:WaitForChild("UI")
local v7 = v6:WaitForChild("Components")
local v8 = require(v6:WaitForChild("Quad"))
local v9 = v8.Class
local v_u_10 = v8.Mount
local v11 = v8.Event
local v12 = v8.Store
local v13 = require(v7:WaitForChild("Corner"))
local v14 = require(v7:WaitForChild("Shadow"))
local v15 = require(v7:WaitForChild("TextButton"))
local v16 = require(script:WaitForChild("Item"))
local v17 = v9("ScrollingFrame")
local v18 = v9("Frame")
local v19 = v9("TextLabel")
local v20 = v9("ImageLabel")
local v21 = v9("ImageButton")
local v22 = v9("UIAspectRatioConstraint")
local v23 = v9("UIGridLayout")
v9("UIPadding")
local v24 = v9("UIStroke")
v9("CanvasGroup")
v9("UITextSizeConstraint")
local v25 = v9("UIGradient")
v9("TextBox")
local v26 = v9(v15)
local v27 = v9(v13)
local v28 = v9(v14)
local v_u_29 = v9(v16)
v12.GetStore("Search").AchievementSearch = ""
v18.BorderSizePixel = 0
v18.BackgroundColor3 = Color3.new(1, 1, 1)
v20.BorderSizePixel = 0
v20.BackgroundColor3 = Color3.new(1, 1, 1)
v19.TextColor3 = Color3.new(1, 1, 1)
v19.BorderSizePixel = 0
v19.BackgroundColor3 = Color3.new(1, 1, 1)
v19.FontFace = v8.FontBold
v21.BorderSizePixel = 0
v21.BackgroundColor3 = Color3.new(1, 1, 1)
v24.Transparency = 0.5
v24.Color = Color3.new(1, 1, 1)
v24.Thickness = 1.5
v23.CellPadding = UDim2.fromScale(0.025, 0.045)
v23.CellSize = UDim2.fromScale(0.18, 0.257)
v23.FillDirection = Enum.FillDirection.Horizontal
v23.SortOrder = Enum.SortOrder.LayoutOrder
v25.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.2, 0.1),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
local v_u_30 = nil
local v_u_31 = nil
local v32 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.55),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false
}
local v33 = {
	["TextColor3"] = Color3.new(1, 1, 1),
	["Text"] = "UGC Shop",
	["Size"] = UDim2.fromScale(1, 0.08),
	["TextScaled"] = true,
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65
}
local v34 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.95, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v20({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1
	}),
	[v11("MouseButton1Down")] = function()
		-- upvalues: (copy) v_u_4, (ref) v_u_31
		v_u_4.PlaySFX("Click", "UISounds")
		v_u_31.Visible = false
	end
}
__set_list(v33, 1, {v21(v34), v27({})})
local v35 = v19(v33)
local v36 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.005, 0.09),
	["Size"] = UDim2.fromScale(0.29, 0.9)
}
local v38 = v26({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.5, 0.93),
	["Size"] = UDim2.fromScale(0.9, 0.09),
	["HoverScale"] = 1.01,
	["Text"] = "Purchase",
	["GlobalColor3"] = ColorSequence.new(Color3.fromHex("94ff7c"), Color3.fromHex("6cff11")),
	[v11.Created] = function(p37)
		-- upvalues: (copy) v_u_2
		v_u_2.PurchaseButton = p37
	end
})
local v39 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.7,
	["Position"] = UDim2.fromScale(0.5, 0.3),
	["Size"] = UDim2.fromScale(0.8, 0.8),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeXX,
	["BackgroundColor3"] = Color3.new()
}
local v41 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.85),
	["Size"] = UDim2.fromScale(1, 0.15),
	["Text"] = "50 R$",
	["TextScaled"] = true,
	v25({
		["Transparency"] = NumberSequence.new(0),
		["Rotation"] = 90,
		["Color"] = ColorSequence.new(Color3.fromHex("94ff7c"), Color3.fromHex("6cff11"))
	}),
	[v11.Created] = function(p40)
		-- upvalues: (copy) v_u_2
		v_u_2.PriceLabel = p40
	end
}
__set_list(v39, 1, {(v19(v41))})
v39[v11.Created] = function(p42)
	-- upvalues: (copy) v_u_2
	v_u_2.PreviewImage = p42
end
__set_list(v39, 2, {v28({}), v27({
	["Size"] = 0.04
}), v24({})})
__set_list(v36, 1, {v38, v20(v39), v28({}), v24({}), v27({
	["Size"] = 0.025
})})
__set_list(v32, 1, {v35, v18(v36), v18({
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.995, 0.09),
	["Size"] = UDim2.fromScale(0.69, 0.9),
	v17({
		v23({}),
		["PaddingAllOffset"] = 2,
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["ScrollBarThickness"] = 0,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.96, 0.94),
		["BackgroundTransparency"] = 1,
		[v11.Created] = function(p43)
			-- upvalues: (ref) v_u_30
			v_u_30 = p43
		end
	}),
	v28({}),
	v24({}),
	v27({
		["Size"] = 0.025
	})
}), v24({}), v22({
	["AspectRatio"] = 1.823
}), v28({})})
v_u_31 = v18(v32)
function v_u_2.AddItem(_, p44, p45)
	-- upvalues: (copy) v_u_29, (copy) v_u_10, (ref) v_u_30
	local v46 = v_u_29({
		["Id"] = p44,
		["Callback"] = p45
	})
	v_u_10(v_u_30, v46)
	return v46
end
v_u_2.Window = v_u_31
v_u_10(v8.MainInterface, v_u_31)
v12.AddObject("Window", v_u_31)
return v_u_2
