-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
game:GetService("TweenService")
local v3 = game:GetService("ReplicatedStorage")
local _ = v1.LocalPlayer
local v4 = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 191, 101))
local v5 = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 0.4, 1)),
	ColorSequenceKeypoint.new(0.2, Color3.fromHSV(0.2, 0.4, 1)),
	ColorSequenceKeypoint.new(0.4, Color3.fromHSV(0.4, 0.4, 1)),
	ColorSequenceKeypoint.new(0.6, Color3.fromHSV(0.6, 0.4, 1)),
	ColorSequenceKeypoint.new(0.8, Color3.fromHSV(0.8, 0.4, 1)),
	ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 0.4, 1))
})
local v_u_6 = math.lerp
local v7 = v3:WaitForChild("Modules")
local v_u_8 = require(v7:WaitForChild("Utility"))
local v9 = v3:WaitForChild("Storage")
local v_u_10 = require(v9:WaitForChild("PreviewModels"))
local v11 = v7:WaitForChild("UI")
local v_u_12 = require(v11:WaitForChild("Quad"))
local v_u_13 = require(v11:WaitForChild("MenuUI"):WaitForChild("GamepassesUI"))
local v14 = v11:WaitForChild("Components")
local v15 = require(v14:WaitForChild("SidebarButton"))
local v16 = require(v14:WaitForChild("Corner"))
local v17 = require(v14:WaitForChild("Shadow"))
local v18 = require(v14:WaitForChild("TextButton"))
local v19 = require(v14:WaitForChild("ItemLabel"))
local v20 = require(v14:WaitForChild("AuraLabel"))
local v21 = require(script:WaitForChild("Item"))
local v22 = require(script:WaitForChild("InfinityItem"))
local v23 = require(script:WaitForChild("Header"))
local v24 = require(script:WaitForChild("MissionItem"))
local v25 = require(script:WaitForChild("GroupMissionItem"))
local v26 = v_u_12.Class
local v_u_27 = v_u_12.Store
local v28 = v_u_12.Event
local v_u_29 = v_u_12.Mount
local v30 = v_u_12.Style
local v_u_31 = v_u_12.Tween
local v32 = v26("UIScale")
local v33 = v26("ViewportFrame")
local v34 = v26("ImageLabel")
local v35 = v26("TextLabel")
local v36 = v26("UIStroke")
local v37 = v26("ImageButton")
local v38 = v26("UIAspectRatioConstraint")
local v39 = v26("Frame")
local v40 = v26("UIGradient")
local v41 = v26("ScrollingFrame")
local v42 = v26("UIListLayout")
local v43 = v26("CanvasGroup")
local v44 = v26("UIPageLayout")
local v45 = v26("UIPadding")
local v46 = v26(v16)
local v47 = v26(v17)
local v48 = v26(v18)
local v_u_49 = v26(v21)
local v_u_50 = v26(v22)
local v51 = v26(v20)
local v52 = v26(v23)
local v_u_53 = v26(v24)
local v_u_54 = v26(v25)
local v55 = v26(v19)
v26(v15)
local v56 = v30({
	["Rotation"] = 90,
	["Color"] = v4
})
local v57 = v30({
	["Transparency"] = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.1, 0.1),
		NumberSequenceKeypoint.new(0.2, 0),
		NumberSequenceKeypoint.new(0.5, 0.1),
		NumberSequenceKeypoint.new(1, 1)
	})
})
local v_u_58 = v_u_27.GetStore("SeasonPassUI")
local v_u_59 = false
v34.BackgroundColor3 = Color3.new()
v34.BorderSizePixel = 0
v35.TextColor3 = Color3.new(1, 1, 1)
v35.FontFace = v_u_12.FontBold
v35.BorderSizePixel = 0
v35.BackgroundColor3 = Color3.new()
v36.Color = Color3.new(1, 1, 1)
v36.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v36.Thickness = 1.5
v36.Transparency = 0.5
v37.BackgroundColor3 = Color3.new()
v37.BorderSizePixel = 0
v33.BackgroundTransparency = 1
v33.BackgroundColor3 = Color3.new()
v33.BorderSizePixel = 0
v39.BackgroundColor3 = Color3.new()
v39.BorderSizePixel = 0
v43.BackgroundColor3 = Color3.new()
v43.BorderSizePixel = 0
v41.BorderSizePixel = 0
v42.SortOrder = Enum.SortOrder.LayoutOrder
v48.IsActive = v_u_58("disableActiveButtons"):With(function(_, p60)
	return not p60
end)
v_u_58.premiumImage = "http://www.roblox.com/asset/?id=6031104650"
v_u_58.hasPremium = false
v_u_58.seasonName = "Loading..."
v_u_58.currentLevel = 1
v_u_58.requiredXP = 100
v_u_58.currentXP = 0
v_u_58.unclaimedRewardExists = false
v_u_58.endTimestamp = "[ Preparing ]"
v_u_58.totalRewards = 1
v_u_58.rainbowColor = ColorSequence.new(Color3.new())
v_u_58.disableActiveButtons = false
v_u_58.previewTransparency = 1
v_u_58.previewScale = 1
v_u_58.itemPreviewDisplayName = "Geajook"
v_u_58.itemPreviewType = "item"
v_u_58.itemPreviewImage = "rbxassetid://129436052476239"
v_u_58.itemPreviewImageColor = Color3.new(1, 1, 1)
v_u_58.itemPreviewModel = ""
function v_u_58.createMission(p61, p62)
	-- upvalues: (copy) v_u_53, (copy) v_u_29, (copy) v_u_58
	local v63 = v_u_53({
		["premium"] = p61
	})
	if p62 then
		v_u_29(v_u_58.weeklyMissions, v63)
		return v63
	else
		v_u_29(v_u_58.dailyMissions, v63)
		return v63
	end
end
function v_u_58.createGroupMission()
	-- upvalues: (copy) v_u_54, (copy) v_u_29, (copy) v_u_58
	local v64 = v_u_54({})
	v_u_29(v_u_58.weeklyMissions, v64)
	return v64
end
local function v_u_65()
	-- upvalues: (copy) v_u_58, (copy) v_u_31, (copy) v_u_8
	v_u_58.previewScale = 1
	v_u_58.disableActiveButtons = true
	v_u_31.RunTween(v_u_58, {
		["Time"] = 0.3,
		["Easing"] = "Quart"
	}, {
		["previewTransparency"] = 0
	})
	v_u_8.PlaySFXv2("Click")
end
function v_u_58.displayInfo(p66)
	-- upvalues: (copy) v_u_58, (ref) v_u_59, (copy) v_u_10, (copy) v_u_65
	if not (v_u_58.itemPreview.Visible or v_u_59) then
		v_u_59 = true
		if p66.type == "item" then
			local v67 = v_u_58.itemDescriptions[("Item_%*"):format(p66.name)] or {}
			local v68 = v_u_10:GetValue(p66.name)
			v_u_58.itemPreviewType = "item"
			v_u_58.itemPreviewModel = v68
			v_u_58.itemPreviewName.Item = p66.name
			v_u_58.itemPreviewDescription.Text = v67.description or "Empty"
			v_u_58.itemPreviewImageColor = Color3.new(1, 1, 1)
			v_u_65()
			return
		end
		if p66.type == "aura" then
			local v69 = v_u_58.itemDescriptions[("Aura_%*"):format(p66.name)] or {}
			v_u_58.itemPreviewType = "aura"
			v_u_58.itemPreviewImage = p66.imageId or ""
			v_u_58.itemPreviewAura.Aura = p66.name
			v_u_58.itemPreviewAura.Text = v69.name or p66.name
			v_u_58.itemPreviewDescription.Text = v69.description or "Empty"
			v_u_58.itemPreviewImageColor = Color3.new(1, 1, 1)
			v_u_58.itemPreviewModel = nil
			v_u_65()
			return
		end
		if p66.type == "coin" then
			v_u_58.itemPreviewDescription.Text = "Coin."
			v_u_58.itemPreviewType = "coin"
			v_u_58.itemPreviewImage = "rbxassetid://122914360500823"
			v_u_58.itemPreviewImageColor = Color3.fromRGB(255, 251, 137)
			v_u_58.itemPreviewModel = nil
			v_u_65()
			return
		end
		if p66.type == "point" then
			v_u_58.itemPreviewDescription.Text = "Point."
			v_u_58.itemPreviewType = "point"
			v_u_58.itemPreviewImage = "rbxassetid://94315319940865"
			v_u_58.itemPreviewImageColor = Color3.fromRGB(144, 73, 207)
			v_u_58.itemPreviewModel = nil
			v_u_65()
		end
	end
end
local v70 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.new(0.3, 200, 0.3, 200),
	["Visible"] = false
}
local v71 = v38({
	["AspectRatio"] = 1.9
})
local v72 = {
	["AutoButtonColor"] = false
}
local v_u_73 = "previewTransparency"
local v_u_74 = 0.6
v72.BackgroundTransparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_73, (copy) v_u_74, (copy) v_u_6
	local v75 = v_u_58[v_u_73]
	if v_u_74 then
		v75 = v_u_6(v_u_74, 1, v75)
	end
	return v75
end)
v72.BackgroundColor3 = Color3.new()
v72.Size = UDim2.fromScale(1, 1)
v72.ZIndex = 3
v72.Visible = v_u_58("previewTransparency"):With(function(_, p76)
	return p76 < 1
end)
local v77 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5)
}
local v_u_78 = "previewTransparency"
local v_u_79 = 0.2
v77.BackgroundTransparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_78, (copy) v_u_79, (copy) v_u_6
	local v80 = v_u_58[v_u_78]
	if v_u_79 then
		v80 = v_u_6(v_u_79, 1, v80)
	end
	return v80
end)
v77.Position = UDim2.fromScale(0.5, 0.5)
v77.Size = UDim2.fromScale(0.5, 0.9)
local v81 = v32({
	["Scale"] = v_u_58("previewScale")
})
local v82 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.06),
	["Size"] = UDim2.fromScale(0.8, 0.1),
	["UseScaledText"] = true,
	["Item"] = "Gear Basing"
}
local v_u_83 = "previewTransparency"
local v_u_84 = nil
v82.Transparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_83, (copy) v_u_84, (copy) v_u_6
	local v85 = v_u_58[v_u_83]
	if v_u_84 then
		v85 = v_u_6(v_u_84, 1, v85)
	end
	return v85
end)
v82.Visible = v_u_58("itemPreviewType"):With(function(_, p86)
	return p86 == "item"
end)
v82[v28.Created] = function(p87)
	-- upvalues: (copy) v_u_58
	v_u_58.itemPreviewName = p87
end
local v88 = v55(v82)
local v89 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.06),
	["Size"] = UDim2.fromScale(0.8, 0.1),
	["Aura"] = "Common"
}
local v_u_90 = "previewTransparency"
local v_u_91 = nil
v89.Transparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_90, (copy) v_u_91, (copy) v_u_6
	local v92 = v_u_58[v_u_90]
	if v_u_91 then
		v92 = v_u_6(v_u_91, 1, v92)
	end
	return v92
end)
v89.Visible = v_u_58("itemPreviewType"):With(function(_, p93)
	return p93 == "aura"
end)
v89.UseCustomText = true
v89[v28.Created] = function(p94)
	-- upvalues: (copy) v_u_58
	v_u_58.itemPreviewAura = p94
end
local v95 = v51(v89)
local v96 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.06),
	["Size"] = UDim2.fromScale(0.8, 0.1),
	["TextScaled"] = true
}
local v_u_97 = "previewTransparency"
local v_u_98 = nil
v96.TextTransparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_97, (copy) v_u_98, (copy) v_u_6
	local v99 = v_u_58[v_u_97]
	if v_u_98 then
		v99 = v_u_6(v_u_98, 1, v99)
	end
	return v99
end)
v96.Visible = v_u_58("itemPreviewType"):With(function(_, p100)
	local v101
	if p100 == "item" then
		v101 = false
	else
		v101 = p100 ~= "aura"
	end
	return v101
end)
v96.Text = v_u_58("itemPreviewType"):With(function(_, p102)
	return p102 == "coin" and "Coin" or (p102 == "point" and "Point" or "")
end)
local v103 = v35(v96)
local v104 = {
	["AnchorPoint"] = Vector2.new(1, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(1, 0.05),
	["Size"] = UDim2.fromScale(0.1, 0.1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY
}
local v105 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.6, 0.6),
	["BackgroundTransparency"] = 1,
	["Image"] = "rbxassetid://6031094678"
}
local v_u_106 = "previewTransparency"
local v_u_107 = nil
v105.ImageTransparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_106, (copy) v_u_107, (copy) v_u_6
	local v108 = v_u_58[v_u_106]
	if v_u_107 then
		v108 = v_u_6(v_u_107, 1, v108)
	end
	return v108
end)
__set_list(v104, 1, {(v34(v105))})
v104[v28("MouseButton1Down")] = function()
	-- upvalues: (copy) v_u_8, (copy) v_u_31, (copy) v_u_58, (ref) v_u_59
	v_u_8.PlaySFXv2("Click")
	v_u_31.RunTween(v_u_58, {
		["Time"] = 0.15,
		["Easing"] = "Quad",
		["Direction"] = "In"
	}, {
		["previewTransparency"] = 1,
		["previewScale"] = 0.8
	}, function()
		-- upvalues: (ref) v_u_58, (ref) v_u_59
		if v_u_58.itemSpinConnection then
			v_u_58.itemSpinConnection:Disconnect()
			v_u_58.itemSpinConnection = nil
		end
		v_u_58.disableActiveButtons = false
		v_u_59 = false
	end)
end
local v109 = v37(v104)
local v110 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundColor3"] = Color3.new(1, 1, 1)
}
local v_u_111 = "previewTransparency"
local v_u_112 = nil
v110.BackgroundTransparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_111, (copy) v_u_112, (copy) v_u_6
	local v113 = v_u_58[v_u_111]
	if v_u_112 then
		v113 = v_u_6(v_u_112, 1, v113)
	end
	return v113
end)
v110.Position = UDim2.fromScale(0.5, 0.12)
v110.Size = UDim2.new(0.9, 0, 0, 1)
__set_list(v110, 1, {v40({
	["Transparency"] = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.1, 0.25),
		NumberSequenceKeypoint.new(0.5, 0),
		NumberSequenceKeypoint.new(0.9, 0.25),
		NumberSequenceKeypoint.new(1, 1)
	})
})})
local v114 = v39(v110)
local v115 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.362),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Size"] = UDim2.fromScale(0.4, 0.4)
}
local v_u_116 = "previewTransparency"
local v_u_117 = nil
v115.ImageTransparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_116, (copy) v_u_117, (copy) v_u_6
	local v118 = v_u_58[v_u_116]
	if v_u_117 then
		v118 = v_u_6(v_u_117, 1, v118)
	end
	return v118
end)
local v119 = {
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1,
	["ImageColor3"] = v_u_58("itemPreviewImageColor"),
	["Image"] = v_u_58("itemPreviewImage")
}
local v_u_120 = "previewTransparency"
local v_u_121 = nil
v119.ImageTransparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_120, (copy) v_u_121, (copy) v_u_6
	local v122 = v_u_58[v_u_120]
	if v_u_121 then
		v122 = v_u_6(v_u_121, 1, v122)
	end
	return v122
end)
v119.ScaleType = Enum.ScaleType.Fit
v119.Visible = v_u_58("itemPreviewModel"):With(function(_, p123)
	return typeof(p123) ~= "Instance"
end)
__set_list(v115, 1, {(v34(v119))})
v115[v28.Created] = function(p_u_124)
	-- upvalues: (copy) v_u_58, (copy) v_u_2
	local v_u_125 = Instance.new("Camera", p_u_124)
	p_u_124.CurrentCamera = v_u_125
	v_u_58("itemPreviewModel"):Observe(function(p126)
		-- upvalues: (copy) p_u_124, (ref) v_u_58, (copy) v_u_125, (ref) v_u_2
		for _, v127 in p_u_124:GetChildren() do
			if v127:IsA("Model") or v127:IsA("BasePart") then
				v127:Destroy()
			end
		end
		if v_u_58.itemSpinConnection then
			v_u_58.itemSpinConnection:Disconnect()
			v_u_58.itemSpinConnection = nil
		end
		if p126 ~= nil and typeof(p126) == "Instance" then
			local v_u_128 = p126:Clone()
			local v_u_129 = 0
			local v130
			if v_u_128:IsA("Model") then
				v130 = v_u_128:GetExtentsSize()
			else
				v130 = v_u_128.Size
			end
			v_u_125.CFrame = CFrame.lookAt((Vector3.new(0, 0.5, 1)).Unit * (v130.Magnitude / 1.25), Vector3.new(0, 0, 0))
			v_u_128.Parent = p_u_124
			v_u_58.itemSpinConnection = v_u_2.RenderStepped:Connect(function(p131)
				-- upvalues: (ref) v_u_129, (copy) v_u_128
				v_u_129 = (v_u_129 + p131 * 1.5707963267948966) % 6.283185307179586
				v_u_128:PivotTo(CFrame.Angles(0, v_u_129, 0))
			end)
		end
	end)
end
local v132 = v33(v115)
local v133 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundColor3"] = Color3.new(1, 1, 1)
}
local v_u_134 = "previewTransparency"
local v_u_135 = nil
v133.BackgroundTransparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_134, (copy) v_u_135, (copy) v_u_6
	local v136 = v_u_58[v_u_134]
	if v_u_135 then
		v136 = v_u_6(v_u_135, 1, v136)
	end
	return v136
end)
v133.Position = UDim2.fromScale(0.5, 0.6)
v133.Size = UDim2.new(0.9, 0, 0, 1)
__set_list(v133, 1, {v40({
	["Transparency"] = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.1, 0.25),
		NumberSequenceKeypoint.new(0.5, 0),
		NumberSequenceKeypoint.new(0.9, 0.25),
		NumberSequenceKeypoint.new(1, 1)
	})
})})
local v137 = v39(v133)
local v138 = {
	["AnchorPoint"] = Vector2.new(0.5, 1),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.965),
	["Size"] = UDim2.fromScale(0.9, 0.34),
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	["CanvasSize"] = UDim2.new(),
	["ScrollBarThickness"] = 2
}
local v_u_139 = "previewTransparency"
local v_u_140 = nil
v138.ScrollBarImageTransparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_139, (copy) v_u_140, (copy) v_u_6
	local v141 = v_u_58[v_u_139]
	if v_u_140 then
		v141 = v_u_6(v_u_140, 1, v141)
	end
	return v141
end)
local v142 = {
	["Size"] = UDim2.fromScale(1, 0),
	["AutomaticSize"] = Enum.AutomaticSize.Y,
	["RichText"] = true,
	["TextWrapped"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextYAlignment"] = Enum.TextYAlignment.Top,
	["BackgroundTransparency"] = 1
}
local v_u_143 = "previewTransparency"
local v_u_144 = nil
v142.TextTransparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_143, (copy) v_u_144, (copy) v_u_6
	local v145 = v_u_58[v_u_143]
	if v_u_144 then
		v145 = v_u_6(v_u_144, 1, v145)
	end
	return v145
end)
v142[v28.CreatedAsync] = function(p_u_146)
	-- upvalues: (copy) v_u_12, (copy) v_u_58
	repeat
		task.wait()
	until p_u_146.Parent
	local v147 = p_u_146.Parent.AbsoluteSize.Y * 0.29411764705882354 * 0.6
	p_u_146.TextSize = math.round(v147)
	v_u_12.ScreenUpdated:Connect(function()
		-- upvalues: (copy) p_u_146
		local v148 = p_u_146
		local v149 = p_u_146.Parent.AbsoluteSize.Y * 0.29411764705882354 * 0.6
		v148.TextSize = math.round(v149)
	end)
	v_u_58.itemPreviewDescription = p_u_146
end
__set_list(v138, 1, {v35(v142)})
local v150 = v41(v138)
local v151 = {}
local v_u_152 = "previewTransparency"
local v_u_153 = nil
v151.Transparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_152, (copy) v_u_153, (copy) v_u_6
	local v154 = v_u_58[v_u_152]
	if v_u_153 then
		v154 = v_u_6(v_u_153, 1, v154)
	end
	return v154
end)
local v155 = v47(v151)
local v156 = {}
local v_u_157 = "previewTransparency"
local v_u_158 = nil
v156.Transparency = v_u_58("previewTransparency"):With(function()
	-- upvalues: (copy) v_u_58, (copy) v_u_157, (copy) v_u_158, (copy) v_u_6
	local v159 = v_u_58[v_u_157]
	if v_u_158 then
		v159 = v_u_6(v_u_158, 1, v159)
	end
	return v159
end)
__set_list(v77, 1, {v81, v88, v95, v103, v109, v114, v132, v137, v150, v155, v36(v156)})
__set_list(v72, 1, {(v39(v77))})
v72[v28.Created] = function(p160)
	-- upvalues: (copy) v_u_58
	v_u_58.itemPreview = p160
end
local v161 = v37(v72)
local v162 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.5, 0.09),
	["Size"] = UDim2.fromScale(0.99, 0.9)
}
local v163 = {
	["ClipsDescendants"] = true,
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 1)
}
local v165 = v44({
	["SortOrder"] = Enum.SortOrder.LayoutOrder,
	["HorizontalAlignment"] = Enum.HorizontalAlignment.Left,
	["VerticalAlignment"] = Enum.VerticalAlignment.Center,
	["GamepadInputEnabled"] = false,
	["ScrollWheelInputEnabled"] = false,
	["TouchInputEnabled"] = false,
	["TweenTime"] = 0.5,
	["EasingStyle"] = Enum.EasingStyle.Quint,
	[v28.Created] = function(p164)
		-- upvalues: (copy) v_u_58
		v_u_58.pageLayout = p164
	end
})
local v166 = {
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1
}
local v169 = v39({
	["Position"] = UDim2.fromScale(0, 0.4),
	["Size"] = UDim2.fromScale(0.255, 0.6),
	["BackgroundTransparency"] = 1,
	v34({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 0.8,
		["Position"] = UDim2.fromScale(0.5, 0.152),
		["Size"] = UDim2.fromScale(0.428, 0.428),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Image"] = v_u_58("premiumImage"),
		["ZIndex"] = 2,
		v36({ v40({ v56 }) }),
		v46("premium")({
			["Size"] = 0.1,
			v40({ v56 })
		})
	}),
	v34({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.494, 0.366),
		["Size"] = UDim2.fromScale(0.65, 0.65),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Image"] = "rbxassetid://99308141626934",
		["ImageTransparency"] = 0.6,
		v40({ v56 })
	}),
	v48({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 0.5,
		["Position"] = UDim2.fromScale(0.5, 0.786),
		["Size"] = UDim2.fromScale(0.78, 0.124),
		["GlobalColor3"] = v4,
		["TextSize"] = UDim2.fromScale(0.95, 0.9),
		["HoverScale"] = 1.025,
		["Disabled"] = v_u_58("hasPremium"),
		["Text"] = v_u_58("hasPremium"):With(function(_, p167)
			return p167 and "Premium Active" or "Get Premium"
		end),
		["Callback"] = function()
			-- upvalues: (copy) v_u_12, (copy) v_u_13
			v_u_12.CloseAllWindows()
			v_u_13.Frame.Visible = true
		end,
		[v28.Created] = function(p168)
			-- upvalues: (copy) v_u_58
			v_u_58.premiumButton = p168
		end
	}),
	v39({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["Position"] = UDim2.fromScale(1, 0.5),
		["Size"] = UDim2.fromScale(0.006, 0.887)
	})
})
local v170 = v39({
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.01, 0.02),
	["Size"] = UDim2.fromScale(0.3, 0.125),
	v40({ v57 }),
	v35({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.95, 0.8),
		["TextScaled"] = true,
		["Text"] = v_u_58("seasonName"),
		["TextXAlignment"] = Enum.TextXAlignment.Left
	}),
	v39({
		["AnchorPoint"] = Vector2.new(),
		["Size"] = UDim2.new(1, 0, 0, 1),
		["Position"] = UDim2.new(),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		v40({ v57 })
	}),
	v39({
		["AnchorPoint"] = Vector2.new(0, 1),
		["Size"] = UDim2.new(1, 0, 0, 1),
		["Position"] = UDim2.fromScale(0, 1),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		v40({ v57 })
	})
})
local v175 = v39({
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.01, 0.3),
	["Size"] = UDim2.fromScale(0.5, 0.08),
	v39({
		["AnchorPoint"] = Vector2.new(0, 1),
		["BackgroundTransparency"] = 0.5,
		["Position"] = UDim2.fromScale(0, 1),
		["Size"] = UDim2.fromScale(0.9, 0.1),
		v39({
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Size"] = v_u_58("currentXP,requiredXP"):With(function()
				-- upvalues: (copy) v_u_58
				local v171 = UDim2.fromScale
				local v172 = v_u_58.currentXP / v_u_58.requiredXP
				return v171(math.clamp(v172, 0, 1), 1)
			end)
		})
	}),
	v35({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 0.95),
		["TextScaled"] = true,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["Text"] = v_u_58("currentXP,requiredXP"):With(function()
			-- upvalues: (copy) v_u_8, (copy) v_u_58
			local v173 = v_u_8.FormatNumber
			local v174 = v_u_58.requiredXP - v_u_58.currentXP
			return ("Next Reward : %* XP"):format((v173((math.floor(v174)))))
		end)
	})
})
local v176 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.99, 0.025),
	["Size"] = UDim2.fromScale(0.25, 0.38)
}
local v180 = v48({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.5,
	["Position"] = UDim2.fromScale(0.592, 0.809),
	["Size"] = UDim2.fromScale(0.8, 0.2),
	["Text"] = "Claim ALL",
	["Disabled"] = v_u_58("unclaimedRewardExists"):With(function(_, p177)
		return not p177
	end),
	["GlobalColor3"] = v_u_58("unclaimedRewardExists"):With(function(_, p178)
		if p178 then
			return ColorSequence.new(Color3.fromRGB(65, 255, 51), Color3.fromRGB(94, 255, 121))
		else
			return ColorSequence.new(Color3.fromRGB(22, 79, 16), Color3.fromRGB(22, 59, 27))
		end
	end),
	[v28.Created] = function(p179)
		-- upvalues: (copy) v_u_58
		v_u_58.claimAllButton = p179
	end
})
local v181 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.5,
	["Position"] = UDim2.fromScale(0.592, 0.546),
	["Size"] = UDim2.fromScale(0.8, 0.2),
	["Text"] = "Missions",
	["GlobalColor3"] = ColorSequence.new(Color3.fromHex("#ffffff"), Color3.fromHex("#bababa")),
	v34({
		["AnchorPoint"] = Vector2.new(1, 0.5),
		["Position"] = UDim2.fromScale(0.975, 0.5),
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Image"] = "http://www.roblox.com/asset/?id=6031094680",
		["BackgroundTransparency"] = 1
	}),
	["Callback"] = function()
		-- upvalues: (copy) v_u_58
		v_u_58.pageLayout:Next()
	end
}
__set_list(v176, 1, {v180, v48(v181)})
local v182 = v39(v176)
local v183 = {
	["Position"] = UDim2.fromScale(0, 0.4),
	["Size"] = UDim2.fromScale(1, 0.6),
	["BackgroundTransparency"] = 0.8
}
local v189 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.625, 0.5),
	["Size"] = UDim2.fromScale(0.73, 0.92),
	["ScrollBarThickness"] = 0,
	["AutomaticCanvasSize"] = Enum.AutomaticSize.X,
	["CanvasSize"] = UDim2.new(),
	v42({
		["Padding"] = UDim.new(0.01, 0),
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Left,
		["SortOrder"] = Enum.SortOrder.LayoutOrder,
		["FillDirection"] = Enum.FillDirection.Horizontal,
		["VerticalAlignment"] = Enum.VerticalAlignment.Center
	}),
	v39({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(0.02, 1),
		["LayoutOrder"] = v_u_58("totalRewards"):Add(1),
		v39({
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["BackgroundTransparency"] = 0.5,
			["Position"] = UDim2.fromScale(0.5, 0.15),
			["Size"] = UDim2.fromScale(0.2, 0.8),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			v40({
				["Rotation"] = 90,
				["Color"] = v5,
				["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
			})
		}),
		v34({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.5, 0.555),
			["Size"] = UDim2.fromScale(1, 0.7),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = "rbxassetid://92270137127393",
			["ZIndex"] = 2,
			v40("rainbowGradient")({
				["Rotation"] = -90
			}),
			v38({
				["AspectRatio"] = 0.2
			})
		})
	}),
	[v28.Created] = function(p_u_184)
		-- upvalues: (copy) v_u_58, (copy) v_u_12
		v_u_58.itemList = p_u_184
		local function v188()
			-- upvalues: (copy) p_u_184
			local v185 = p_u_184.AbsoluteSize.X * 0.01
			local v186 = 0
			for _, v187 in p_u_184:GetChildren() do
				if v187:IsA("GuiBase2d") then
					v186 = v186 + (v187.AbsoluteSize.X + v185)
				end
			end
			p_u_184.CanvasSize = UDim2.fromOffset(v186, 0)
		end
		v_u_12.ScreenUpdated:Connect(v188)
		p_u_184.ChildAdded:Connect(v188)
		p_u_184.ChildRemoved:Connect(v188)
	end
}
__set_list(v183, 1, {v41(v189), v36({})})
__set_list(v166, 1, {v169, v170, v175, v182, v39(v183), v35({
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.01, 0.15),
	["Size"] = UDim2.fromScale(0.5, 0.05),
	["TextColor3"] = Color3.fromRGB(110, 255, 250),
	["TextScaled"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	[v28.Created] = function(p_u_190)
		-- upvalues: (copy) v_u_58, (copy) v_u_8
		local v_u_191 = nil
		local function v194()
			-- upvalues: (ref) v_u_191, (ref) v_u_58, (copy) p_u_190, (ref) v_u_8
			if v_u_191 and coroutine.status(v_u_191) == "suspended" then
				task.cancel(v_u_191)
			end
			v_u_191 = coroutine.running()
			local v192 = v_u_58.endTimestamp
			if type(v192) ~= "number" then
				p_u_190.Text = v192
				return
			end
			if os.time() <= v192 then
				while task.wait(1) do
					local v193 = os.time()
					if v193 > v192 then
						break
					end
					p_u_190.Text = ("Season ends in [ %* ]"):format((v_u_8.ToTimeString2(v192 - v193, 4)))
				end
			end
			p_u_190.TextColor3 = Color3.fromRGB(255, 131, 133)
			p_u_190.Text = "<< Season Ended >>"
		end
		task.spawn(v194)
		v_u_58("endTimestamp"):Observe(v194)
	end
})})
local v195 = v39(v166)
local v196 = {
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1,
	["LayoutOrder"] = 1
}
local v197 = {
	["Position"] = UDim2.fromScale(0.01, 0),
	["Size"] = UDim2.fromScale(0.3, 0.05),
	["BackgroundTransparency"] = 1,
	["ImageTransparency"] = 1,
	v42({
		["FillDirection"] = Enum.FillDirection.Horizontal,
		["VerticalAlignment"] = Enum.VerticalAlignment.Bottom
	}),
	v34({
		["Size"] = UDim2.fromScale(0.875, 0.875),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Image"] = "http://www.roblox.com/asset/?id=6031094670",
		["BackgroundTransparency"] = 1,
		["ImageColor3"] = Color3.fromRGB(190, 190, 190)
	}),
	v35({
		["BackgroundTransparency"] = 1,
		["AutomaticSize"] = Enum.AutomaticSize.X,
		["Size"] = UDim2.fromScale(0, 1),
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["AutoLocalize"] = false,
		["Text"] = "Back",
		["TextScaled"] = true,
		["TextColor3"] = Color3.fromRGB(190, 190, 190)
	}),
	[v28("MouseButton1Down")] = function()
		-- upvalues: (copy) v_u_58
		v_u_58.pageLayout:Previous()
	end
}
local v198 = v37(v197)
local v199 = {
	["Position"] = UDim2.fromScale(0, 0.05),
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1,
	["BorderSizePixel"] = 0,
	["CanvasSize"] = UDim2.new(1, 2.2),
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	["ScrollBarThickness"] = 2
}
local v200 = v45({
	["PaddingRight"] = UDim.new(0, 3)
})
local v201 = v42({
	["FillDirection"] = Enum.FillDirection.Horizontal,
	["Wraps"] = true
})
local v203 = v52({
	["text"] = "Daily",
	[v28.Created] = function(p202)
		-- upvalues: (copy) v_u_58
		v_u_58.dailyHeader = p202
	end
})
local v205 = {
	["ZIndex"] = 1,
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 0),
	["AutomaticSize"] = Enum.AutomaticSize.Y,
	v42({
		["FillDirection"] = Enum.FillDirection.Horizontal,
		["Wraps"] = true
	}),
	[v28.Created] = function(p204)
		-- upvalues: (copy) v_u_58
		v_u_58.dailyMissions = p204
	end
}
local v206 = v39(v205)
local v208 = v52({
	["text"] = "Weekly",
	[v28.Created] = function(p207)
		-- upvalues: (copy) v_u_58
		v_u_58.weeklyHeader = p207
	end
})
local v210 = {
	["ZIndex"] = 1,
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 0),
	["AutomaticSize"] = Enum.AutomaticSize.Y,
	v42({
		["FillDirection"] = Enum.FillDirection.Horizontal,
		["Wraps"] = true
	}),
	[v28.Created] = function(p209)
		-- upvalues: (copy) v_u_58
		v_u_58.weeklyMissions = p209
	end
}
__set_list(v199, 1, {v200, v201, v203, v206, v208, v39(v210)})
__set_list(v196, 1, {v198, v41(v199)})
__set_list(v163, 1, {v165, v195, v39(v196)})
__set_list(v162, 1, {v39(v163), v46({
	["Size"] = 0.025
}), v36({})})
__set_list(v70, 1, {v71, v161, v39(v162), v35({
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(1, 0.08),
	["Text"] = "RNG PASS",
	["TextScaled"] = true,
	v37({
		["AnchorPoint"] = Vector2.new(1, 0.5),
		["Position"] = UDim2.fromScale(0.99, 0.5),
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1,
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		[v28("MouseButton1Down")] = function()
			-- upvalues: (copy) v_u_8, (copy) v_u_58
			v_u_8.PlaySFXv2("Click", "UISounds")
			v_u_58.mainWindow.Visible = false
		end
	}),
	v36({}),
	v46({})
}), v47({}), (v36({}))})
v70[v28.Created] = function(p211)
	-- upvalues: (copy) v_u_58
	v_u_58.mainWindow = p211
end
v39(v70)
v_u_27.AddObject("Window", v_u_58.mainWindow)
v_u_29(v_u_12.MainInterface, v_u_58.mainWindow)
v_u_58("currentLevel"):Observe(function()
	-- upvalues: (copy) v_u_58
	local v212 = v_u_58
	local v213 = 1.06 ^ v_u_58.currentLevel * 25
	v212.requiredXP = math.round(v213)
end)
function v_u_58.createItem(...)
	-- upvalues: (copy) v_u_49, (copy) v_u_29, (copy) v_u_58
	local v214 = v_u_49(...)
	v_u_29(v_u_58.itemList, v214)
	return v214
end
function v_u_58.createInfItem(...)
	-- upvalues: (copy) v_u_50, (copy) v_u_29, (copy) v_u_58
	local v215 = v_u_50(...)
	v_u_29(v_u_58.itemList, v215)
	return v215
end
task.spawn(function()
	-- upvalues: (copy) v_u_27, (copy) v_u_12, (copy) v_u_58
	repeat
		task.wait()
		local v216 = v_u_27.GetObject("MenuSeasonPassOpen")
	until v216
	function v216.Callback()
		-- upvalues: (ref) v_u_12, (ref) v_u_58
		v_u_12.CloseAllWindows()
		v_u_58.mainWindow.Visible = true
	end
end)
return v_u_58
