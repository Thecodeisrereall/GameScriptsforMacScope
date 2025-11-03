-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script:WaitForChild("timer"))
local v3 = v1:WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Utility"))
local v5 = v3:WaitForChild("UI")
local v6 = require(v5:WaitForChild("Quad"))
local v7 = v6.Class
local v8 = v6.Store
local v9 = v6.Mount
local v10 = v6.Event
local v11 = v5:WaitForChild("Components")
local v12 = require(v11:WaitForChild("Shadow"))
local v13 = require(v11:WaitForChild("Corner"))
require(v11:WaitForChild("TextButton"))
local v14 = require(script:WaitForChild("Item"))
local v_u_15 = v8.GetStore("BountyUIStore")
v_u_15.uniqueAuraName = "Common"
v_u_15.legendaryAuraName = "Common"
v_u_15.mythicalAuraName = "Common"
v_u_15.uniqueAuraHunted = false
v_u_15.legendaryAuraHunted = false
v_u_15.mythicalAuraHunted = false
v_u_15.uniqueAuraRarity = 1
v_u_15.legendaryAuraRarity = 1
v_u_15.mythicalAuraRarity = 1
v_u_15.nextUpdateTime = os.clock() + 120
v_u_15.currency = 10000000
local v16 = v7("Frame")
v16.BorderSizePixel = 0
v16.BackgroundColor3 = Color3.new()
local v17 = v7("TextLabel")
v17.FontFace = v6.FontBold
v17.TextColor3 = Color3.new(1, 1, 1)
v17.BackgroundColor3 = Color3.new()
v17.BackgroundTransparency = 1
v17.BorderSizePixel = 0
v17.TextScaled = true
local v18 = v7("ImageButton")
v18.BackgroundTransparency = 1
v18.ImageTransparency = 1
v18.BorderSizePixel = 0
v18.BackgroundColor3 = Color3.new(1, 1, 1)
v18.AutoButtonColor = false
local v19 = v7("ImageLabel")
v19.BackgroundTransparency = 1
v19.BorderSizePixel = 0
v19.BackgroundColor3 = Color3.new()
local v20 = v7("UIStroke")
v20.Thickness = 1.5
v20.Color = Color3.new(1, 1, 1)
v20.Transparency = 0.5
v20.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
local v21 = v7("UIListLayout")
v21.SortOrder = Enum.SortOrder.LayoutOrder
local v22 = v7("UIGradient")
local v23 = v7("UIAspectRatioConstraint")
local v24 = v7(v13)
local v25 = v7(v12)
local v26 = v7(v14)
local v_u_27 = nil
local v28 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.5),
	["Visible"] = false
}
local v29 = v25({})
local v30 = v24({
	["Size"] = 0.015
})
local v31 = {
	["BackgroundTransparency"] = 0.5,
	["Size"] = UDim2.fromScale(1, 0.08),
	["Text"] = "Bounty Board"
}
local v32 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["Position"] = UDim2.fromScale(0.994, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v19({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.65, 0.65),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678"
	}),
	[v10("MouseButton1Down")] = function()
		-- upvalues: (ref) v_u_27, (copy) v_u_4
		v_u_27.Visible = false
		v_u_4.PlaySFXv2("Click")
	end
}
__set_list(v31, 1, {v18(v32), v16({
	["AnchorPoint"] = Vector2.new(1, 0.5),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.7,
	["Position"] = UDim2.fromScale(0.945, 0.5),
	["Size"] = UDim2.fromScale(0.15, 0.75),
	v20({
		["Transparency"] = 0,
		["Color"] = Color3.fromRGB(255, 183, 0),
		["Thickness"] = 1
	}),
	v16({
		["BackgroundTransparency"] = 1,
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Size"] = UDim2.fromScale(1, 1),
		v19({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.85, 0.85),
			["Image"] = "rbxassetid://90899137732456",
			["ImageColor3"] = Color3.fromRGB(255, 183, 0),
			["BackgroundTransparency"] = 1
		})
	}),
	v17({
		["BackgroundTransparency"] = 1,
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.fromScale(0.233, 0.5),
		["Size"] = UDim2.fromScale(0.767, 0.9),
		["TextColor3"] = Color3.fromRGB(255, 183, 0),
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextScaled"] = true,
		["Text"] = v_u_15("currency"):With(function(_, p33)
			-- upvalues: (copy) v_u_4
			return v_u_4.FormatNumber(p33)
		end)
	})
}), v24({}), v20({})})
local v34 = v17(v31)
local v35 = {
	["AnchorPoint"] = Vector2.new(0.5, 1),
	["BackgroundTransparency"] = 0.3,
	["Position"] = UDim2.fromScale(0.5, 0.95),
	["Size"] = UDim2.fromScale(1, 0.06)
}
local v36 = v22({
	["Transparency"] = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.2, 1),
		NumberSequenceKeypoint.new(0.3, 0),
		NumberSequenceKeypoint.new(0.7, 0),
		NumberSequenceKeypoint.new(0.8, 1),
		NumberSequenceKeypoint.new(1, 1)
	})
})
local v37 = {
	["Position"] = UDim2.fromScale(0, -0.09),
	["Size"] = UDim2.fromScale(1, 1.2),
	["BackgroundTransparency"] = 1
}
local v38 = v21({
	["Padding"] = UDim.new(0.007, 0),
	["FillDirection"] = Enum.FillDirection.Horizontal,
	["VerticalAlignment"] = Enum.VerticalAlignment.Center,
	["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
})
local v39 = v19({
	["Image"] = "http://www.roblox.com/asset/?id=6031225810",
	["Size"] = UDim2.fromScale(0.725, 0.725),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v22({
		["Rotation"] = 90,
		["Color"] = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 52, 52)),
			ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 44, 44)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 175, 175)),
			ColorSequenceKeypoint.new(0.501, Color3.fromRGB(255, 84, 84)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 30, 30))
		})
	})
})
local v42 = {
	["LayoutOrder"] = 1,
	["AutomaticSize"] = Enum.AutomaticSize.X,
	["Size"] = UDim2.fromScale(0, 1),
	["Text"] = "DHMS",
	["AutoLocalize"] = false,
	v22({
		["Rotation"] = 90,
		["Color"] = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 52, 52)),
			ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 44, 44)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 175, 175)),
			ColorSequenceKeypoint.new(0.501, Color3.fromRGB(255, 84, 84)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 30, 30))
		})
	}),
	[v10.Created] = function(p_u_40)
		-- upvalues: (copy) v_u_2, (copy) v_u_15
		v_u_2.updateText:Connect(function(p41)
			-- upvalues: (copy) p_u_40
			p_u_40.Text = p41
		end)
		v_u_2.setEndTime(v_u_15.nextUpdateTime)
		v_u_15("nextUpdateTime"):Observe(function()
			-- upvalues: (ref) v_u_2, (ref) v_u_15
			v_u_2.setEndTime(v_u_15.nextUpdateTime)
		end)
	end
}
__set_list(v37, 1, {v38, v39, v17(v42)})
__set_list(v35, 1, {v36, v16(v37)})
__set_list(v28, 1, {v29, v30, v34, v16(v35), v16({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(1, 0.8),
	["BackgroundTransparency"] = 1,
	v21({
		["Padding"] = UDim.new(0.05, 0),
		["VerticalAlignment"] = Enum.VerticalAlignment.Center,
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Center,
		["FillDirection"] = Enum.FillDirection.Horizontal,
		["SortOrder"] = Enum.SortOrder.LayoutOrder
	}),
	v26({
		["auraName"] = v_u_15("uniqueAuraName"),
		["auraRarity"] = v_u_15("uniqueAuraRarity"),
		["completed"] = v_u_15("uniqueAuraHunted"),
		["auraTier"] = "unique"
	}),
	v26({
		["auraName"] = v_u_15("legendaryAuraName"),
		["auraRarity"] = v_u_15("legendaryAuraRarity"),
		["completed"] = v_u_15("legendaryAuraHunted"),
		["auraTier"] = "legendary"
	}),
	v26({
		["auraName"] = v_u_15("mythicalAuraName"),
		["auraRarity"] = v_u_15("mythicalAuraRarity"),
		["completed"] = v_u_15("mythicalAuraHunted"),
		["auraTier"] = "mythical"
	})
}), (v23({
	["AspectRatio"] = 1.823
}))})
v28[v10.Created] = function(p43)
	-- upvalues: (copy) v_u_15
	v_u_15.mainWindow = p43
end
v_u_27 = v16(v28)
v8.AddObject("Window", v_u_27)
v9(v6.MainInterface, v_u_27)
return v_u_15
