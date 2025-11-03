-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v_u_1 = game:GetService("Debris")
local v2 = game:GetService("Players")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("TweenService")
local v_u_5 = game:GetService("UserInputService")
local v6 = game:GetService("ReplicatedStorage")
local v_u_7 = game.GameId == 5409827364
local v_u_8 = {
	["Time"] = 0.75,
	["Easing"] = "Quart",
	["Direction"] = "Out"
}
local v_u_9 = {
	["Time"] = 1.25,
	["Easing"] = "Quart",
	["Direction"] = "Out"
}
local v_u_10 = {
	["Time"] = 0.3,
	["Easing"] = "Quart",
	["Direction"] = "In"
}
local v_u_11 = {
	["Time"] = 0.75,
	["Easing"] = "Quart",
	["Direction"] = "InOut"
}
local v_u_12 = {
	["Fish"] = "Fish Caught!",
	["Failed"] = "Fishing Failed",
	["Trash"] = "Fish Caught...?"
}
local v_u_13 = {
	["Fish"] = "fishResultString",
	["Failed"] = "fishResultFailed",
	["Trash"] = "fishResultTrash"
}
local v_u_14 = v2.LocalPlayer
local v15 = v6:WaitForChild("Packets")
require(v15:WaitForChild("Fishing"))
local v16 = v6:WaitForChild("Storage")
local v_u_17 = require(v16:WaitForChild("FishStore"))
local v18 = v6:WaitForChild("Modules")
local v_u_19 = require(v18:WaitForChild("Utility"))
local v_u_20 = require(v18:WaitForChild("Translator"))
local v21 = v18:WaitForChild("UI")
local v_u_22 = require(v21:WaitForChild("Quad"))
local v_u_23 = require(v21:WaitForChild("SpriteClip2"))
local v24 = v21:WaitForChild("Components")
local v25 = require(v24:WaitForChild("Corner"))
local v26 = require(v24:WaitForChild("Shadow"))
local v27 = require(v24:WaitForChild("TextButton"))
local v28 = v_u_22.Store
local v29 = v_u_22.Class
local v_u_30 = v_u_22.Mount
local v31 = v_u_22.Event
local v_u_32 = v_u_22.Tween
local v_u_33 = math.lerp
local v_u_34 = math.min
local v_u_35 = v29("ImageLabel")
local v36 = v29("UIStroke")
local v37 = v29("UIPadding")
local v_u_38 = v29("TextLabel")
local v_u_39 = v29("ImageLabel")
local v40 = v29("ImageButton")
local v41 = v29("UIGradient")
local v_u_42 = v29("UIListLayout")
local v43 = v29("ViewportFrame")
local v44 = v29("ScrollingFrame")
local v45 = v29("UITextSizeConstraint")
local v_u_46 = v29("UIAspectRatioConstraint")
local v47 = v29(v25)
v29(v26)
local v48 = v29(v27)
local v_u_49 = v28.GetStore("FishUI")
local v_u_50 = 0
v36.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v36.Color = Color3.new(1, 1, 1)
v36.Thickness = 1.5
v_u_35.BackgroundTransparency = 0.8
v_u_35.BackgroundColor3 = Color3.new()
v_u_35.BorderSizePixel = 0
v43.BackgroundTransparency = 1
v43.BackgroundColor3 = Color3.new()
v43.BorderSizePixel = 0
v_u_39.BackgroundTransparency = 1
v_u_39.BorderSizePixel = 0
v_u_49.isResultMode = false
v_u_49.globalTransparency = v_u_50
v_u_49.readyTransparency = 0
v_u_49.fishingTransparency = 1
v_u_49.resultTransparency = 1
v_u_49.endingTime = 0
v_u_49.isFishing = false
v_u_49.fishingText = "\237\137\129\237\137\129\237\137\129\237\137\129\237\137\129\237\137\129\237\137\129\237\137\129\237\137\129"
v_u_49.difficulty = "Easy"
v_u_49.difficultyColor = Color3.new(1, 1, 1)
v_u_49.location = "Sol\'s Island"
v_u_49.successWidth = 0.3
v_u_49.successPosition = 0.5
v_u_49.fishProgress = 0
v_u_49.isMinigameMode = false
v_u_49.visible = false
v_u_49.isMinigameStarted = false
v_u_49.isConsole = false
v_u_49.catchProgress = 0
v_u_49.catchValue = 0
v_u_49.catchGoal = 0.9
v_u_49.startMessage = "It feels Lucky"
v_u_49.startColor = Color3.new(1, 1, 1)
v_u_49.resultBiome = "Normal"
v_u_49.localeId = v_u_14.LocaleId
v_u_49.netFishMode = false
v_u_49.netFishingText = ""
v_u_49.netFishResult = {}
v_u_49.rewardType = "Failed"
v_u_49.headerColor = Color3.new(1, 1, 1)
v_u_49.rewardName = "Geajook"
v_u_38.TextColor3 = Color3.new(1, 1, 1)
v_u_38.FontFace = v_u_22.FontBold
v_u_38.BackgroundTransparency = 1
v_u_38.TextScaled = true
local function v52(_, p51)
	return not p51
end
local function v54()
	-- upvalues: (copy) v_u_49, (copy) v_u_32
	local v53 = v_u_49.isMinigameMode
	if v_u_49.isResultMode then
		v_u_32.RunTween(v_u_49, {
			["Time"] = 0.5,
			["Easing"] = "Exp2"
		}, {
			["readyTransparency"] = 1,
			["fishingTransparency"] = 1,
			["resultTransparency"] = 0
		})
		return
	elseif v53 then
		v_u_32.RunTween(v_u_49, {
			["Time"] = 0.5,
			["Easing"] = "Exp2"
		}, {
			["readyTransparency"] = 1,
			["fishingTransparency"] = 0,
			["resultTransparency"] = 1
		})
	else
		v_u_32.RunTween(v_u_49, {
			["Time"] = 0.5,
			["Easing"] = "Exp2"
		}, {
			["readyTransparency"] = 0,
			["fishingTransparency"] = 1,
			["resultTransparency"] = 1
		})
	end
end
local function v56()
	-- upvalues: (copy) v_u_49, (ref) v_u_50
	local v55 = v_u_49.visible
	if v_u_49.isResultMode or v55 then
		v_u_50 = 0
	else
		v_u_50 = 1
	end
end
function v_u_49.createClick(p57)
	-- upvalues: (copy) v_u_39, (copy) v_u_22, (copy) v_u_4, (copy) v_u_1
	local v58 = v_u_39({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["ImageTransparency"] = 0,
		["Image"] = "rbxassetid://18959028778",
		["Size"] = UDim2.new(),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromOffset(p57.X, p57.Y),
		["Parent"] = v_u_22.MainInterface,
		["ZIndex"] = -10
	})
	v_u_4:Create(v58, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
		["ImageTransparency"] = 1,
		["Size"] = UDim2.fromScale(0.1, 0.1)
	}):Play()
	v_u_1:AddItem(v58, 1)
end
local v59 = {}
local v_u_60 = 0.4
v59.BackgroundTransparency = v_u_49("globalTransparency"):With(function(_, p61)
	-- upvalues: (copy) v_u_60, (copy) v_u_33
	return v_u_33(v_u_60, 1, p61)
end)
v59.BorderSizePixel = 1
v59.BorderColor3 = Color3.new(1, 1, 1)
v59.Size = v_u_49("isMinigameMode,isResultMode"):With(function()
	-- upvalues: (copy) v_u_49
	if v_u_49.isResultMode then
		return UDim2.new(0.185, 250, 0.185, 250)
	end
	if v_u_49.isMinigameMode then
		return UDim2.new(0.14, 230, 0.14, 230)
	end
	if v_u_49.mainWindow then
		task.wait(0.3)
	end
	return UDim2.new(0.12, 200, 0.12, 200)
end):Tween(v_u_8)
v59.AnchorPoint = v_u_49("isResultMode"):With(function(_, p62)
	return p62 and Vector2.new(0.5, 0.5) or Vector2.new(0.5, 1)
end):Tween(v_u_8)
v59.Position = v_u_49("isResultMode"):With(function(_, p63)
	return p63 and UDim2.fromScale(0.5, 0.5) or UDim2.fromScale(0.5, 0.797)
end):Tween(v_u_8)
local v64 = {}
local v_u_65 = 0.5
v64.Transparency = v_u_49("globalTransparency"):With(function(_, p66)
	-- upvalues: (copy) v_u_65, (copy) v_u_33
	return v_u_33(v_u_65, 1, p66)
end)
local v67 = v36(v64)
local v69 = v47({
	["Transparency"] = v_u_49("globalTransparency"),
	["Size"] = v_u_49("isResultMode"):With(function(_, p68)
		if p68 then
			return 0.02
		end
		task.wait(0.3)
		return 0.07
	end):Tween(v_u_8)
})
local v70 = v_u_46({
	["AspectRatio"] = v_u_49("isResultMode,isMinigameMode"):With(function()
		-- upvalues: (copy) v_u_49
		if v_u_49.isResultMode then
			return 0.8
		end
		if v_u_49.isMinigameMode then
			return 3.5
		end
		if v_u_49.mainWindow then
			task.wait(0.3)
		end
		return 3
	end):Tween(v_u_8)
})
local v71 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(1, 1),
	["ClipsDescendants"] = true
}
local v77 = v_u_35({
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(0.81, 0.229),
	["Visible"] = v_u_49("visible"),
	["Position"] = v_u_49("isMinigameMode,isResultMode"):With(function()
		-- upvalues: (copy) v_u_49
		if v_u_49.isResultMode or v_u_49.isMinigameMode then
			return UDim2.fromScale(0.05, 1)
		end
		task.wait(0.3)
		return UDim2.fromScale(0.05, 0.7)
	end):Tween(v_u_8),
	v_u_42({
		["Padding"] = UDim.new(0.04, 0),
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Left,
		["VerticalAlignment"] = Enum.VerticalAlignment.Center,
		["FillDirection"] = Enum.FillDirection.Horizontal
	}),
	v48({
		["BackgroundColor3"] = Color3.fromRGB(56, 56, 56),
		["Size"] = UDim2.fromScale(0.48, 0.8),
		["Text"] = "Fish",
		["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(120, 140, 255)),
		["Visible"] = v_u_49("isFishing"):With(v52),
		["TextSize"] = UDim2.fromScale(1, 0.85),
		["Disabled"] = v_u_49("isMinigameMode"),
		["ShadowTransparency"] = 1,
		["HoverScale"] = 1,
		[v31.Created] = function(p72)
			-- upvalues: (copy) v_u_49
			v_u_49.fishButton = p72
		end
	}),
	v48({
		["BackgroundColor3"] = Color3.fromRGB(56, 56, 56),
		["Size"] = UDim2.fromScale(0.48, 0.8),
		["Text"] = "Net Fish",
		["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(255, 186, 107)),
		["TextSize"] = UDim2.fromScale(1, 0.85),
		["Disabled"] = v_u_49("isMinigameMode"),
		["ShadowTransparency"] = 1,
		["HoverScale"] = 1,
		["Visible"] = v_u_49("isFishing"):With(function(_, p73)
			-- upvalues: (copy) v_u_7
			if v_u_7 then
				return not p73
			else
				return false
			end
		end),
		[v31.Created] = function(p74)
			-- upvalues: (copy) v_u_49
			p74.__object.LayoutOrder = 2
			v_u_49.netFishButton = p74
		end
	}),
	v48({
		["BackgroundColor3"] = Color3.fromRGB(56, 56, 56),
		["Size"] = UDim2.fromScale(0.48, 0.8),
		["Text"] = "",
		["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(255, 117, 117)),
		["Visible"] = v_u_49("isFishing"),
		["TextSize"] = UDim2.fromScale(1, 0.85),
		["Disabled"] = v_u_49("isMinigameMode"),
		["ShadowTransparency"] = 1,
		["HoverScale"] = 1,
		[v31.Created] = function(p75)
			-- upvalues: (copy) v_u_35, (copy) v_u_42, (copy) v_u_39, (copy) v_u_49, (copy) v_u_5, (copy) v_u_38, (copy) v_u_30
			p75.__object.LayoutOrder = 3
			v_u_30(p75, (v_u_35({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(1, 0.85),
				v_u_42({
					["Padding"] = UDim.new(0.035),
					["FillDirection"] = Enum.FillDirection.Horizontal,
					["HorizontalAlignment"] = Enum.HorizontalAlignment.Center,
					["VerticalAlignment"] = Enum.VerticalAlignment.Center
				}),
				v_u_39({
					["ImageColor3"] = Color3.fromRGB(255, 117, 117),
					["Size"] = UDim2.fromScale(0.675, 0.675),
					["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
					["BackgroundTransparency"] = 1,
					["Visible"] = v_u_49("isConsole"),
					["Image"] = v_u_49("isConsole"):With(function()
						-- upvalues: (ref) v_u_5
						return v_u_5:GetImageForKeyCode(Enum.KeyCode.ButtonB)
					end)
				}),
				v_u_38({
					["TextScaled"] = true,
					["Text"] = "Exit",
					["TextColor3"] = Color3.fromRGB(255, 117, 117),
					["LayoutOrder"] = 1,
					["Size"] = UDim2.fromScale(0, 1),
					["BackgroundTransparency"] = 1,
					["AutomaticSize"] = Enum.AutomaticSize.X
				})
			})))
			v_u_49.quitButton = p75
		end
	}),
	v48({
		["BackgroundColor3"] = Color3.fromRGB(56, 56, 56),
		["Size"] = UDim2.fromScale(0.48, 0.8),
		["Text"] = "Sell Options",
		["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(200, 200, 200)),
		["Visible"] = v_u_49("netFishMode"),
		["TextSize"] = UDim2.fromScale(1, 0.85),
		["Disabled"] = v_u_49("isMinigameMode"),
		["ShadowTransparency"] = 1,
		["HoverScale"] = 1,
		[v31.Created] = function(p76)
			-- upvalues: (copy) v_u_49
			p76.__object.LayoutOrder = 4
			v_u_49.netFishOptionButton = p76
		end
	})
})
local v79 = v_u_38({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Size"] = UDim2.fromScale(0.9, 0.25),
	["TextTransparency"] = v_u_49("globalTransparency"),
	["TextScaled"] = true,
	["Text"] = v_u_49("netFishMode"):With(function(_, p78)
		return p78 and "Net Fishing" or "Fishing"
	end),
	["Position"] = v_u_49("isMinigameMode,isResultMode"):With(function()
		-- upvalues: (copy) v_u_49
		if v_u_49.isResultMode or v_u_49.isMinigameMode then
			return UDim2.fromScale(0.5, -1)
		end
		task.wait(0.3)
		return UDim2.fromScale(0.5, 0.02)
	end):Tween(v_u_8)
})
local v80 = v_u_35({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundColor3"] = Color3.new(1, 1, 1),
	["Size"] = UDim2.new(0.9, 0, 0, 1),
	["BackgroundTransparency"] = v_u_49("globalTransparency"),
	v41({
		["Transparency"] = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.3, 0),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(0.7, 0),
			NumberSequenceKeypoint.new(1, 1)
		})
	}),
	["Position"] = v_u_49("isMinigameMode,isResultMode"):With(function()
		-- upvalues: (copy) v_u_49
		if v_u_49.isResultMode or v_u_49.isMinigameMode then
			return UDim2.fromScale(0.5, -0.25)
		end
		task.wait(0.3)
		return UDim2.fromScale(0.5, 0.28)
	end):Tween(v_u_8)
})
local v81 = {
	["Size"] = UDim2.fromScale(0.9, 0.38),
	["RichText"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextYAlignment"] = Enum.TextYAlignment.Top
}
local v_u_82 = 0
v81.TextTransparency = v_u_49("globalTransparency"):With(function(_, p83)
	-- upvalues: (copy) v_u_82, (copy) v_u_33
	return v_u_33(v_u_82, 1, p83)
end)
v81.AutoLocalize = false
v81.Text = v_u_49("location,localeId"):With(function()
	-- upvalues: (copy) v_u_20, (copy) v_u_49, (copy) v_u_19
	local v84 = {
		["location"] = v_u_20.translate(v_u_49.location) or v_u_49.location
	}
	return v_u_20.translateByKey("fishingPointInfoNew", v84) or v_u_19.Format("Location : {location}", v84)
end)
__set_list(v81, 1, {(v45({
	["MaxTextSize"] = 25
}))})
v81[v31.Created] = function(p_u_85)
	-- upvalues: (copy) v_u_49, (copy) v_u_32, (copy) v_u_10, (copy) v_u_8
	local v_u_86 = v_u_49.isResultMode
	local function v87()
		-- upvalues: (ref) v_u_49, (ref) v_u_32, (copy) p_u_85, (ref) v_u_10, (ref) v_u_86, (ref) v_u_8
		if v_u_49.isFishing or (v_u_49.isMinigameMode or v_u_49.isResultMode) then
			v_u_32.RunTween(p_u_85, v_u_10, {
				["Position"] = UDim2.fromScale(-0.9, 0.29)
			})
		else
			if v_u_86 == true then
				task.wait(0.3)
			end
			v_u_32.RunTween(p_u_85, v_u_8, {
				["Position"] = UDim2.fromScale(0.05, 0.29)
			})
		end
		if v_u_86 ~= v_u_49.isResultMode then
			v_u_86 = v_u_49.isResultMode
		end
	end
	v87()
	v_u_49("isFishing,isMinigameMode,isResultMode"):Observe(v87)
end
local v88 = v_u_38(v81)
local v89 = {
	["Size"] = UDim2.fromScale(0.9, 0.38),
	["RichText"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextYAlignment"] = Enum.TextYAlignment.Top
}
local v_u_90 = 0
v89.TextTransparency = v_u_49("globalTransparency"):With(function(_, p91)
	-- upvalues: (copy) v_u_90, (copy) v_u_33
	return v_u_33(v_u_90, 1, p91)
end)
v89.AutoLocalize = false
v89.Visible = v_u_49("netFishMode")
v89.FontFace = Font.new(v_u_22.FontBold.Family)
v89.Text = v_u_49("netFishingText")
__set_list(v89, 1, {(v45({
	["MaxTextSize"] = 25
}))})
v89[v31.CreatedAsync] = function(p_u_92)
	-- upvalues: (copy) v_u_49, (copy) v_u_32, (copy) v_u_10, (copy) v_u_8, (copy) v_u_17, (copy) v_u_20, (copy) v_u_19
	local v_u_93 = v_u_49.isResultMode
	local function v94()
		-- upvalues: (ref) v_u_49, (ref) v_u_32, (copy) p_u_92, (ref) v_u_10, (ref) v_u_93, (ref) v_u_8
		if v_u_49.isFishing and not (v_u_49.isMinigameMode or v_u_49.isResultMode) then
			if v_u_93 == true then
				task.wait(0.3)
			end
			v_u_32.RunTween(p_u_92, v_u_8, {
				["Position"] = UDim2.fromScale(0.05, 0.29)
			})
		else
			v_u_32.RunTween(p_u_92, v_u_10, {
				["Position"] = UDim2.fromScale(-0.9, 0.29)
			})
		end
		if v_u_93 ~= v_u_49.isResultMode then
			v_u_93 = v_u_49.isResultMode
		end
	end
	v94()
	v_u_49("isFishing,isMinigameMode,isResultMode"):Observe(v94)
	v_u_49.waitingDots = 0
	local function v105()
		-- upvalues: (ref) v_u_49, (ref) v_u_17, (ref) v_u_20, (ref) v_u_19
		if next(v_u_49.netFishResult) then
			local v95 = v_u_49.netFishResult
			if v95.tier == "trash" then
				local v96 = ("<b><font color=\"#ff4646\">%*</font></b>"):format(v_u_20.translate("(Sold)") or "(Sold)")
				local v97 = {
					["fishName"] = ("<b>%*</b>"):format(v95.fishName)
				}
				v_u_49.netFishingText = v_u_20.translateByKey("fishResultTrash", v97) or v_u_19.Format("You\'ve got {fishName}...", v97)
				local v98 = v_u_49
				v98.netFishingText = v98.netFishingText .. (" %*"):format(v96)
			else
				local v99 = v_u_17.getFishInfo(v95.fish.id)
				local v100 = v_u_20.translate(v99.name) or v99.name
				if v95.fish.biome then
					local v101 = v_u_17.getTagInfo(v95.fish.biome)
					local v102 = v_u_20.translate(v101.text) or v101.text
					v100 = ("<font color=\"#%*\">%*</font> %*"):format(v101.color:ToHex(), v102, v100)
				end
				local v103 = {}
				local v104 = v99.weight * v95.fish.scale * 100
				v103.weight = ("<b><font color=\"#ffff50\">%*</font></b>"):format(math.floor(v104) / 100)
				v103.fishName = ("<b>%*</b>"):format(v100)
				v103.sold = not v95.sold and "" or ("<b><font color=\"#ff4646\">%*</font></b>"):format(v_u_20.translate("(Sold)") or "(Sold)")
				v_u_49.netFishingText = v_u_20.translateByKey("netFishBase", v103) or v_u_19.Format("You\'ve got {fishName} weighing {weight}! {sold}", v103)
			end
		else
			v_u_49.netFishingText = ("<b>%*%*</b>"):format(v_u_20.translateByKey("netFishWait", {}) or "Waiting for the fish to get caught in the net.", (string.rep(".", v_u_49.waitingDots)))
			return
		end
	end
	v105()
	v_u_49("waitingDots,netFishResult,localeId"):Observe(v105)
	while task.wait(1) do
		v_u_49.waitingDots = (v_u_49.waitingDots + 1) % 3
	end
end
local v106 = v_u_38(v89)
local v107 = {
	["Size"] = UDim2.fromScale(0.9, 0.38),
	["RichText"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextYAlignment"] = Enum.TextYAlignment.Top
}
local v_u_108 = 0
v107.TextTransparency = v_u_49("globalTransparency"):With(function(_, p109)
	-- upvalues: (copy) v_u_108, (copy) v_u_33
	return v_u_33(v_u_108, 1, p109)
end)
v107.Visible = v_u_49("netFishMode"):With(v52)
v107.Text = v_u_49("fishingText"):With(function()
	-- upvalues: (copy) v_u_49
	return v_u_49.fishingText
end)
__set_list(v107, 1, {(v45({
	["MaxTextSize"] = 25
}))})
v107[v31.Created] = function(p_u_110)
	-- upvalues: (copy) v_u_49, (copy) v_u_32, (copy) v_u_10, (copy) v_u_8
	local v_u_111 = v_u_49.isResultMode
	local function v112()
		-- upvalues: (ref) v_u_49, (ref) v_u_32, (copy) p_u_110, (ref) v_u_10, (ref) v_u_111, (ref) v_u_8
		if v_u_49.isFishing and not (v_u_49.isMinigameMode or v_u_49.isResultMode) then
			if v_u_111 == true then
				task.wait(0.3)
			end
			v_u_32.RunTween(p_u_110, v_u_8, {
				["Position"] = UDim2.fromScale(0.05, 0.29)
			})
		else
			v_u_32.RunTween(p_u_110, v_u_10, {
				["Position"] = UDim2.fromScale(-0.9, 0.29)
			})
		end
		if v_u_111 ~= v_u_49.isResultMode then
			v_u_111 = v_u_49.isResultMode
		end
	end
	v112()
	v_u_49("isFishing,isMinigameMode,isResultMode"):Observe(v112)
end
__set_list(v71, 1, {v77, v79, v80, v88, v106, v_u_38(v107)})
local v113 = v_u_35(v71)
local v114 = {
	["BackgroundTransparency"] = 1,
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.9, 1),
	["ClipsDescendants"] = true
}
local v121 = v_u_35({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.75),
	["Size"] = UDim2.fromScale(0.9, 0.18),
	["ClipsDescendants"] = true,
	v_u_38({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 1),
		["TextScaled"] = true,
		["Position"] = UDim2.fromScale(0, 1),
		["Text"] = v_u_49("startMessage"),
		v41({
			["Rotation"] = 50,
			["Color"] = v_u_49("startColor"):With(function(_, p115)
				return ColorSequence.new({
					ColorSequenceKeypoint.new(0, p115),
					ColorSequenceKeypoint.new(0.4, Color3.new(1, 1, 1)),
					ColorSequenceKeypoint.new(0.6, Color3.new(1, 1, 1)),
					ColorSequenceKeypoint.new(1, p115)
				})
			end)
		}),
		[v31.Created] = function(p_u_116)
			-- upvalues: (copy) v_u_49, (copy) v_u_32, (copy) v_u_8
			local function v117()
				-- upvalues: (ref) v_u_49, (ref) v_u_32, (copy) p_u_116, (ref) v_u_8
				if v_u_49.isMinigameMode then
					if v_u_49.isMinigameStarted then
						v_u_32.RunTween(p_u_116, v_u_8, {
							["Position"] = UDim2.fromScale(0, -1)
						})
					else
						v_u_32.RunTween(p_u_116, v_u_8, {
							["Position"] = UDim2.fromScale(0, 0)
						})
					end
				else
					p_u_116.Position = UDim2.fromScale(0, 1)
					return
				end
			end
			v117()
			v_u_49("isMinigameMode,isMinigameStarted"):Observe(v117)
		end
	}),
	v_u_38({
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0, 1),
		["Size"] = UDim2.fromScale(1, 1),
		["TextScaled"] = true,
		["Text"] = v_u_49("isConsole"):With(function(_, p118)
			-- upvalues: (copy) v_u_5
			return not p118 and "Click / Touch Screen to Reel" or ("Press %* Button to Reel"):format((v_u_5:GetStringForKeyCode(Enum.KeyCode.ButtonA):gsub("Button", ""):upper()))
		end),
		[v31.Created] = function(p_u_119)
			-- upvalues: (copy) v_u_49, (copy) v_u_32, (copy) v_u_8, (copy) v_u_11
			local function v120()
				-- upvalues: (ref) v_u_49, (ref) v_u_32, (copy) p_u_119, (ref) v_u_8, (ref) v_u_11
				if v_u_49.isResultMode or not (v_u_49.isMinigameMode and v_u_49.isMinigameStarted) then
					v_u_32.RunTween(p_u_119, v_u_11, {
						["Position"] = UDim2.fromScale(0, 1)
					})
				else
					v_u_32.RunTween(p_u_119, v_u_8, {
						["Position"] = UDim2.fromScale(0, 0)
					})
				end
			end
			v120()
			v_u_49("isMinigameMode,isMinigameStarted,isResultMode"):Observe(v120)
		end
	})
})
local v122 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.6,
	["Size"] = UDim2.fromScale(0.8, 0.08),
	["Position"] = v_u_49("isMinigameMode,isResultMode"):With(function()
		-- upvalues: (copy) v_u_49
		if v_u_49.isMinigameMode and not v_u_49.isResultMode then
			return UDim2.fromScale(0.5, 0.615)
		else
			return UDim2.fromScale(0.5, 1)
		end
	end):Tween(v_u_8)
}
local v123 = {}
local v_u_124 = "fishingTransparency"
local v_u_125 = 0.3
v123.Transparency = v_u_49("fishingTransparency,globalTransparency"):With(function()
	-- upvalues: (copy) v_u_49, (copy) v_u_124, (copy) v_u_125, (copy) v_u_33
	local v126 = v_u_49[v_u_124]
	if v_u_125 then
		v126 = v_u_33(v_u_125, 1, v126)
	end
	return v_u_33(v126, 1, v_u_49.globalTransparency)
end)
local v127 = v36(v123)
local v128 = {
	["AnchorPoint"] = Vector2.new(0, 0.5)
}
local v_u_129 = "fishingTransparency"
local v_u_130 = nil
v128.BackgroundTransparency = v_u_49("fishingTransparency,globalTransparency"):With(function()
	-- upvalues: (copy) v_u_49, (copy) v_u_129, (copy) v_u_130, (copy) v_u_33
	local v131 = v_u_49[v_u_129]
	if v_u_130 then
		v131 = v_u_33(v_u_130, 1, v131)
	end
	return v_u_33(v131, 1, v_u_49.globalTransparency)
end)
v128.BackgroundColor3 = Color3.new(1, 1, 1)
v128.Position = UDim2.fromScale(0, 0.5)
v128.Size = v_u_49("catchProgress"):With(function(_, p132)
	return UDim2.fromScale(p132 / 100, 1)
end)
local v133 = v_u_35(v128)
local v134 = {
	["AnchorPoint"] = Vector2.new(0, 0)
}
local v_u_135 = "fishingTransparency"
local v_u_136 = nil
v134.BackgroundTransparency = v_u_49("fishingTransparency,globalTransparency"):With(function()
	-- upvalues: (copy) v_u_49, (copy) v_u_135, (copy) v_u_136, (copy) v_u_33
	local v137 = v_u_49[v_u_135]
	if v_u_136 then
		v137 = v_u_33(v_u_136, 1, v137)
	end
	return v_u_33(v137, 1, v_u_49.globalTransparency)
end)
v134.BackgroundColor3 = Color3.new(1, 0, 0)
v134.Size = UDim2.new(0, 2, 1, 0)
v134.Position = v_u_49("catchGoal"):With(function(_, p138)
	return UDim2.fromScale(p138, 0)
end)
__set_list(v122, 1, {v127, v133, v_u_35(v134)})
__set_list(v114, 1, {v121, v_u_35(v122), v_u_35({
	["AnchorPoint"] = Vector2.new(0.5, 1),
	["BackgroundTransparency"] = 0.4,
	["Size"] = UDim2.fromScale(0.9, 0.8),
	["Position"] = v_u_49("isMinigameMode,isResultMode"):With(function()
		-- upvalues: (copy) v_u_49
		if v_u_49.isMinigameMode and not v_u_49.isResultMode then
			return UDim2.fromScale(0.5, 0.45)
		else
			return UDim2.fromScale(0.5, 0)
		end
	end):Tween(v_u_8),
	v_u_46({
		["AspectRatio"] = 20
	}),
	v36({
		["Transparency"] = 0.5
	}),
	v_u_35({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 5),
		["BackgroundTransparency"] = 1,
		v_u_38({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 0.26),
			["TextStrokeTransparency"] = 0.5,
			["ZIndex"] = 3,
			[v31.Created] = function(p_u_139)
				-- upvalues: (copy) v_u_49, (copy) v_u_3
				local v_u_140 = nil
				local function v_u_142(_)
					-- upvalues: (ref) v_u_49, (copy) p_u_139, (ref) v_u_140
					if v_u_49.isMinigameStarted then
						local v141 = v_u_49.endingTime - tick()
						if v141 > 0 then
							p_u_139.Text = ("%.1f"):format(v141)
							if v141 < 1 then
								p_u_139.TextColor3 = Color3.fromRGB(255, 70, 70)
							else
								p_u_139.TextColor3 = Color3.new(1, 1, 1)
							end
						else
							v_u_140:Disconnect()
							v_u_140 = nil
							return
						end
					else
						p_u_139.TextColor3 = Color3.new(1, 1, 1)
						p_u_139.Text = "Ready!"
						return
					end
				end
				v_u_49("endingTime"):Observe(function()
					-- upvalues: (ref) v_u_140, (ref) v_u_3, (copy) v_u_142
					v_u_140 = v_u_3.RenderStepped:Connect(v_u_142)
				end)
			end
		}),
		v_u_35({
			["AnchorPoint"] = Vector2.new(0, 0.5),
			["BackgroundTransparency"] = 0.5,
			["BackgroundColor3"] = Color3.fromRGB(94, 255, 76),
			["ZIndex"] = 2,
			["Size"] = v_u_49("successWidth"):With(function(_, p143)
				return UDim2.fromScale(p143, 0.2)
			end),
			["Position"] = v_u_49("successPosition"):With(function(_, p144)
				return UDim2.fromScale(p144, 0.5) + UDim2.fromOffset(math.random() + 2, 0)
			end),
			v_u_35({
				["Size"] = UDim2.fromScale(1, 1),
				["BackgroundTransparency"] = 0.985,
				[v31.Created] = function(p_u_145)
					-- upvalues: (copy) v_u_3
					local v_u_146 = Random.new()
					v_u_3.Stepped:Connect(function()
						-- upvalues: (copy) p_u_145, (copy) v_u_146
						p_u_145.Visible = not p_u_145.Visible
						p_u_145.BackgroundTransparency = v_u_146:NextNumber(0.975, 0.995)
						p_u_145.BackgroundColor3 = Color3.new(v_u_146:NextNumber(), v_u_146:NextNumber(), v_u_146:NextNumber())
					end)
				end
			}),
			[v31.CreatedAsync] = function(p_u_147)
				-- upvalues: (copy) v_u_49
				p_u_147.BackgroundColor3 = Color3.fromHSV(math.random(), 0.8, 1)
				v_u_49("isMinigameMode"):Observe(function()
					-- upvalues: (copy) p_u_147
					p_u_147.BackgroundColor3 = Color3.fromHSV(math.random(), 0.8, 1)
				end)
			end
		}),
		v_u_35({
			["AnchorPoint"] = Vector2.new(0, 0.5),
			["BackgroundTransparency"] = 0.35,
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromScale(0, 0.5),
			["Size"] = v_u_49("fishProgress"):With(function(_, p148)
				return UDim2.fromScale(p148, 0.2)
			end),
			v_u_39({
				["AnchorPoint"] = Vector2.new(0.5, 1),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(1, -0.1),
				["Size"] = UDim2.fromScale(1.7, 1.7),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["Image"] = "rbxassetid://72187276564961",
				["ZIndex"] = 6,
				[v31.CreatedAsync] = function(p_u_149)
					-- upvalues: (copy) v_u_3, (copy) v_u_49
					local v_u_150 = Random.new()
					v_u_3.RenderStepped:Connect(function(_)
						-- upvalues: (ref) v_u_49, (copy) p_u_149, (copy) v_u_150
						if v_u_49.isMinigameStarted then
							p_u_149.ImageTransparency = 1 - v_u_150:NextNumber(0.9, 1)
							p_u_149.Position = UDim2.new(1, v_u_150:NextNumber(-1, 1), -0.1, 0)
						end
					end)
				end
			}),
			[v31.CreatedAsync] = function(p_u_151)
				-- upvalues: (copy) v_u_49
				local v_u_152 = Random.new()
				p_u_151.BackgroundColor3 = Color3.fromHSV(v_u_152:NextNumber(0.5, 0.6), 0.8, 1)
				v_u_49("isMinigameMode"):Observe(function()
					-- upvalues: (copy) p_u_151, (copy) v_u_152
					p_u_151.BackgroundColor3 = Color3.fromHSV(v_u_152:NextNumber(0.5, 0.6), 0.8, 1)
				end)
			end
		})
	})
})})
local v153 = v_u_35(v114)
local v166 = v_u_39({
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Image"] = "rbxassetid://70728023396046",
	["ImageTransparency"] = v_u_49("globalTransparency"),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Position"] = v_u_49("isResultMode"):With(function(_, p154)
		return p154 and UDim2.fromScale(0.96, 0.87) or UDim2.fromScale(0.96, 0.736)
	end):Tween(v_u_8),
	["Size"] = v_u_49("isResultMode"):With(function(_, p155)
		if p155 then
			return UDim2.new()
		end
		task.wait(0.3)
		return UDim2.fromScale(0.191, 0.25)
	end):Tween(v_u_8),
	v_u_46({
		["AspectRatio"] = 1
	}),
	v_u_39({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = 6,
		["Image"] = "rbxassetid://85205041765521",
		["ImageTransparency"] = v_u_49("globalTransparency"),
		[v31.Created] = function(p_u_156)
			-- upvalues: (copy) v_u_4, (copy) v_u_39, (copy) v_u_1, (copy) v_u_49, (copy) v_u_3
			local v_u_157 = v_u_4:Create(p_u_156, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true, 0.4), {
				["Position"] = UDim2.fromScale(0.5, 0.45)
			})
			local v_u_158 = v_u_4:Create(p_u_156, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
				["Position"] = UDim2.fromScale(0.5, 0.45)
			})
			local v_u_159 = v_u_4:Create(p_u_156, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
				["Position"] = UDim2.fromScale(0.5, 0.61)
			})
			local v_u_160 = nil
			Random.new()
			local v_u_161 = 0.2
			local function v_u_163()
				-- upvalues: (ref) v_u_39, (copy) p_u_156, (ref) v_u_4, (ref) v_u_1
				local v162 = v_u_39({
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["BackgroundTransparency"] = 1,
					["Image"] = "rbxassetid://70728023396046",
					["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
					["Position"] = UDim2.fromScale(0.5, 0.5),
					["Size"] = UDim2.fromScale(1, 1),
					["ImageTransparency"] = 0.5,
					["Parent"] = p_u_156.Parent
				})
				v_u_4:Create(v162, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
					["Size"] = UDim2.fromScale(2, 2),
					["ImageTransparency"] = 1
				}):Play()
				v_u_1:AddItem(v162, 0.2)
			end
			local function v165()
				-- upvalues: (ref) v_u_160, (ref) v_u_49, (copy) v_u_158, (ref) v_u_3, (ref) v_u_161, (copy) v_u_163, (copy) v_u_157, (copy) v_u_159
				if v_u_160 then
					v_u_160:Disconnect()
					v_u_160 = nil
				end
				if v_u_49.isMinigameMode and not v_u_49.isResultMode then
					v_u_158:Play()
					v_u_160 = v_u_3.RenderStepped:Connect(function(p164)
						-- upvalues: (ref) v_u_161, (ref) v_u_163
						v_u_161 = v_u_161 - p164
						if v_u_161 <= 0 then
							v_u_161 = 0.2
							v_u_163()
						end
					end)
					return
				elseif v_u_49.isFishing then
					v_u_157:Play()
				else
					v_u_159:Play()
				end
			end
			v165()
			v_u_49("isFishing,isMinigameMode"):Observe(v165)
		end
	})
})
local v167 = {
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 1),
	["ClipsDescendants"] = true
}
local v168 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, -0.11),
	["Size"] = UDim2.fromScale(0.9, 0.11),
	["TextScaled"] = true,
	["TextColor3"] = v_u_49("headerColor"),
	["TextYAlignment"] = Enum.TextYAlignment.Top
}
local v_u_169 = "resultTransparency"
local v_u_170 = nil
v168.TextTransparency = v_u_49("resultTransparency,globalTransparency"):With(function()
	-- upvalues: (copy) v_u_49, (copy) v_u_169, (copy) v_u_170, (copy) v_u_33
	local v171 = v_u_49[v_u_169]
	if v_u_170 then
		v171 = v_u_33(v_u_170, 1, v171)
	end
	return v_u_33(v171, 1, v_u_49.globalTransparency)
end)
v168.Text = v_u_49("rewardType"):With(function(_, p172)
	-- upvalues: (copy) v_u_12
	return v_u_12[p172] or "INVALID_TYPE_ERROR"
end)
v168[v31.Created] = function(p_u_173)
	-- upvalues: (copy) v_u_49, (copy) v_u_32, (copy) v_u_9, (copy) v_u_10
	local function v174()
		-- upvalues: (ref) v_u_49, (ref) v_u_32, (copy) p_u_173, (ref) v_u_9, (ref) v_u_10
		if v_u_49.isResultMode then
			task.wait(0.75)
			v_u_32.RunTween(p_u_173, v_u_9, {
				["Position"] = UDim2.fromScale(0.5, 0.035)
			})
		else
			v_u_32.RunTween(p_u_173, v_u_10, {
				["Position"] = UDim2.fromScale(0.5, -0.11)
			})
		end
	end
	v174()
	v_u_49("isResultMode"):Observe(v174)
end
local v175 = v_u_38(v168)
local v202 = v_u_35({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.407),
	["Size"] = UDim2.fromScale(0, 0),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeXX,
	v_u_46({
		["AspectRatio"] = 1
	}),
	v43({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 2,
		[v31.Created] = function(p_u_176)
			-- upvalues: (copy) v_u_49, (copy) v_u_3
			local v_u_177 = Instance.new("Camera", p_u_176)
			p_u_176.CurrentCamera = v_u_177
			local v_u_178 = nil
			v_u_49("rewardModel"):Observe(function(p179)
				-- upvalues: (copy) p_u_176, (copy) v_u_177, (ref) v_u_178, (ref) v_u_3
				for _, v180 in p_u_176:GetChildren() do
					if v180 ~= v_u_177 and not v180:IsA("ImageLabel") then
						v180:Destroy()
					end
				end
				if v_u_178 then
					v_u_178:Disconnect()
				end
				if p179 then
					local v_u_181 = p179:Clone()
					local v_u_182 = 0
					v_u_181.Parent = p_u_176
					local v183
					if p179:IsA("Model") then
						v183 = p179:GetExtentsSize()
					else
						v183 = p179.Size
					end
					v_u_177.CFrame = CFrame.lookAt((Vector3.new(0, 0.5, 1)).Unit * (v183.Magnitude + 0.5), Vector3.new(0, 0, 0))
					v_u_178 = v_u_3.RenderStepped:Connect(function(p184)
						-- upvalues: (ref) v_u_182, (copy) v_u_181
						v_u_182 = v_u_182 + p184 * 100
						if v_u_182 > 360 then
							v_u_182 = 0
						end
						local v185 = v_u_182
						v_u_181:PivotTo(CFrame.Angles(0, math.rad(v185), 0))
					end)
				end
			end)
		end
	}),
	v_u_35({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.89, 0.89),
		["Visible"] = v_u_49("rewardType"):With(function(_, p186)
			return p186 == "Fish"
		end),
		v36({
			["Thickness"] = 1,
			["Transparency"] = 0,
			["Color"] = v_u_49("headerColor"),
			[v31.CreatedAsync] = function(p_u_187)
				repeat
					task.wait()
				until p_u_187.Parent
				local function v188()
					-- upvalues: (copy) p_u_187
					if p_u_187.Parent then
						if p_u_187.Parent.AbsoluteSize.Magnitude > 3 then
							p_u_187.Thickness = 1
						else
							p_u_187.Thickness = 0
						end
					else
						p_u_187.Thickness = 0
						return
					end
				end
				if p_u_187.Parent then
					if p_u_187.Parent.AbsoluteSize.Magnitude > 3 then
						p_u_187.Thickness = 1
					else
						p_u_187.Thickness = 0
					end
				else
					p_u_187.Thickness = 0
				end
				if p_u_187.Parent then
					p_u_187.Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(v188)
				end
			end
		}),
		v47({
			["Size"] = 0.075,
			["Color3"] = v_u_49("headerColor")
		})
	}),
	v_u_39({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.4, 0.4),
		["Image"] = "rbxassetid://77290968045649",
		["ImageColor3"] = Color3.fromRGB(255, 65, 65),
		["Visible"] = v_u_49("rewardType"):With(function(_, p189)
			return p189 == "Failed"
		end)
	}),
	v_u_39({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["ZIndex"] = 3,
		["Size"] = UDim2.fromScale(0.89, 0.89),
		["Visible"] = v_u_49("rewardType"):With(function(_, p190)
			return p190 == "Fish"
		end),
		[v31.CreatedAsync] = function(p_u_191)
			-- upvalues: (copy) v_u_39, (copy) v_u_46, (copy) v_u_49, (copy) v_u_23, (copy) v_u_17, (copy) v_u_30
			local v_u_192 = v_u_39({
				["Size"] = UDim2.fromScale(1, 1),
				["BackgroundTransparency"] = 1
			})
			local v193 = v_u_39
			local v195 = {
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(1.05, 1.05),
				["Image"] = "rbxassetid://95208858508425",
				["ImageTransparency"] = 0.6,
				v_u_46({
					["AspectRatio"] = 1
				}),
				["Visible"] = v_u_49("rewardType"):With(function(_, p194)
					return p194 ~= "Failed"
				end)
			}
			local v_u_196 = v193(v195)
			debug.setmemorycategory("fish_debug fish ui biome")
			local v_u_197 = v_u_23.ImageSprite.new({
				["adornee"] = v_u_192
			})
			local function v199()
				-- upvalues: (copy) v_u_197, (ref) v_u_49, (ref) v_u_17, (copy) p_u_191, (copy) v_u_192, (copy) v_u_196
				if v_u_197.isPlaying then
					v_u_197:Stop()
				end
				if v_u_49.resultBiome == "Normal" then
					v_u_192.Visible = false
					p_u_191.Image = ""
					v_u_196.ImageColor3 = Color3.fromRGB(200, 200, 200)
				else
					local v198 = v_u_17.getTagInfo(v_u_49.resultBiome)
					if v198.animation then
						p_u_191.Image = ""
						v_u_197.spriteSheetId = v198.image
						v_u_197.spriteCount = v198.animation.spriteCount
						v_u_197.columnCount = v198.animation.columnCount
						v_u_197.spriteSize = v198.animation.spriteSize
						v_u_197.frameRate = v198.animation.frameRate
						v_u_192.ResampleMode = v198.pixelImage and Enum.ResamplerMode.Pixelated or Enum.ResamplerMode.Default
						v_u_192.Visible = true
						v_u_197:Play()
					else
						p_u_191.Image = v198.image
						p_u_191.ResampleMode = v198.pixelImage and Enum.ResamplerMode.Pixelated or Enum.ResamplerMode.Default
						v_u_192.Visible = false
					end
					v_u_196.ImageColor3 = v198.color:Lerp(Color3.new(1, 1, 1), 0.2)
				end
			end
			v_u_30(p_u_191, v_u_192)
			v199()
			v_u_49("resultBiome"):Observe(v199)
			repeat
				task.wait()
			until p_u_191.Parent
			v_u_30(p_u_191.Parent, v_u_196)
		end
	}),
	[v31.Created] = function(p_u_200)
		-- upvalues: (copy) v_u_49, (copy) v_u_32, (copy) v_u_9, (copy) v_u_10
		local function v201()
			-- upvalues: (ref) v_u_49, (ref) v_u_32, (copy) p_u_200, (ref) v_u_9, (ref) v_u_10
			if v_u_49.isResultMode then
				task.wait(0.75)
				v_u_32.RunTween(p_u_200, v_u_9, {
					["Size"] = UDim2.fromScale(0.5, 0.5),
					["Rotation"] = 0
				})
			else
				v_u_32.RunTween(p_u_200, v_u_10, {
					["Size"] = UDim2.new(),
					["Rotation"] = 45
				})
			end
		end
		v201()
		v_u_49("isResultMode"):Observe(v201)
	end
})
local v203 = {
	["AnchorPoint"] = Vector2.new(0.5, 0)
}
local v_u_204 = 0.2
v203.BackgroundTransparency = v_u_49("globalTransparency"):With(function(_, p205)
	-- upvalues: (copy) v_u_204, (copy) v_u_33
	return v_u_33(v_u_204, 1, p205)
end)
v203.BackgroundColor3 = Color3.new(1, 1, 1)
v203.Position = UDim2.fromScale(0.5, 0.65)
v203.Size = UDim2.new(0, 0, 0, 1)
__set_list(v203, 1, {(v41({
	["Transparency"] = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.3, 0),
		NumberSequenceKeypoint.new(0.5, 0),
		NumberSequenceKeypoint.new(0.7, 0),
		NumberSequenceKeypoint.new(1, 1)
	})
}))})
v203[v31.Created] = function(p_u_206)
	-- upvalues: (copy) v_u_49, (copy) v_u_32, (copy) v_u_9, (copy) v_u_10
	local function v207()
		-- upvalues: (ref) v_u_49, (ref) v_u_32, (copy) p_u_206, (ref) v_u_9, (ref) v_u_10
		if v_u_49.isResultMode then
			task.wait(0.75)
			v_u_32.RunTween(p_u_206, v_u_9, {
				["Size"] = UDim2.new(0.9, 0, 0, 1)
			})
		else
			v_u_32.RunTween(p_u_206, v_u_10, {
				["Size"] = UDim2.new(0, 0, 0, 1)
			})
		end
	end
	v207()
	v_u_49("isResultMode"):Observe(v207)
end
local v208 = v_u_35(v203)
local v209 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 1),
	["Size"] = UDim2.fromScale(0.85, 0.2),
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	["ScrollBarImageColor3"] = Color3.new(1, 1, 1),
	["ScrollBarThickness"] = 2,
	["BorderSizePixel"] = 0,
	["CanvasSize"] = UDim2.new()
}
local v210 = v37({
	["PaddingRight"] = UDim.new(0, 4)
})
local v211 = {
	["AutomaticSize"] = Enum.AutomaticSize.Y,
	["Size"] = UDim2.fromScale(1, 0),
	["TextScaled"] = true,
	["RichText"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextYAlignment"] = Enum.TextYAlignment.Top
}
local v_u_212 = 0
v211.TextTransparency = v_u_49("globalTransparency"):With(function(_, p213)
	-- upvalues: (copy) v_u_212, (copy) v_u_33
	return v_u_33(v_u_212, 1, p213)
end)
v211.BackgroundTransparency = 1
v211.AutoLocalize = false
v211.FontFace = Font.new(v_u_22.FontBold.Family)
v211.Text = v_u_49("rewardName,rewardType,localeId"):With(function()
	-- upvalues: (copy) v_u_13, (copy) v_u_49, (copy) v_u_20
	local v214 = v_u_13[v_u_49.rewardType]
	return not v214 and "INVALID_TYPE_ERROR" or (v_u_20.translateByKey(v214, {
		["fishName"] = v_u_49.rewardName
	}) or v214)
end)
v211[v31.CreatedAsync] = function(p_u_215)
	local v_u_216 = false
	local function v_u_219()
		-- upvalues: (copy) p_u_215, (ref) v_u_216, (copy) v_u_219
		if p_u_215.Parent then
			p_u_215.TextScaled = false
			local v217 = p_u_215
			local v218 = p_u_215.Parent.AbsoluteSize.Y * 0.27
			v217.TextSize = math.floor(v218)
			if not v_u_216 then
				v_u_216 = true
				p_u_215.Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(v_u_219)
				return
			end
		else
			p_u_215.TextSize = 25
		end
	end
	if p_u_215.Parent then
		p_u_215.TextScaled = false
		local v220 = p_u_215.Parent.AbsoluteSize.Y * 0.27
		p_u_215.TextSize = math.floor(v220)
		if not v_u_216 then
			v_u_216 = true
			p_u_215.Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(v_u_219)
		end
	else
		p_u_215.TextSize = 25
	end
	p_u_215.AncestryChanged:Once(v_u_219)
end
__set_list(v209, 1, {v210, (v_u_38(v211))})
v209[v31.Created] = function(p_u_221)
	-- upvalues: (copy) v_u_49, (copy) v_u_32, (copy) v_u_9, (copy) v_u_10
	local function v222()
		-- upvalues: (ref) v_u_49, (ref) v_u_32, (copy) p_u_221, (ref) v_u_9, (ref) v_u_10
		if v_u_49.isResultMode then
			task.wait(0.75)
			v_u_32.RunTween(p_u_221, v_u_9, {
				["Position"] = UDim2.fromScale(0.5, 0.67)
			})
		else
			v_u_32.RunTween(p_u_221, v_u_10, {
				["Position"] = UDim2.fromScale(0.5, 1)
			})
		end
	end
	v222()
	v_u_49("isResultMode"):Observe(v222)
end
__set_list(v167, 1, {v175, v202, v208, v44(v209), v40({
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(1, 0),
	["Size"] = UDim2.fromScale(0.12, 0.12),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v_u_39({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Image"] = "http://www.roblox.com/asset/?id=6031094678"
	}),
	[v31.Created] = function(p_u_223)
		-- upvalues: (copy) v_u_49, (copy) v_u_32, (copy) v_u_8, (copy) v_u_10
		local function v224()
			-- upvalues: (ref) v_u_49, (ref) v_u_32, (copy) p_u_223, (ref) v_u_8, (ref) v_u_10
			if v_u_49.isResultMode then
				task.wait(1.75)
				v_u_32.RunTween(p_u_223, v_u_8, {
					["Position"] = UDim2.fromScale(1, 0)
				})
			else
				v_u_32.RunTween(p_u_223, v_u_10, {
					["Position"] = UDim2.fromScale(1, -0.15)
				})
			end
		end
		v224()
		v_u_49("isResultMode"):Observe(v224)
		p_u_223.MouseButton1Down:Connect(function()
			-- upvalues: (ref) v_u_49
			v_u_49.isResultMode = false
		end)
	end
})})
__set_list(v59, 1, {v67, v69, v70, v113, v153, v166, (v_u_35(v167))})
v59[v31.Created] = function(p225)
	-- upvalues: (copy) v_u_49
	v_u_49.mainWindow = p225
end
v_u_35(v59)
v54()
v_u_49("isMinigameMode,isResultMode"):Observe(v54)
local v226 = v_u_49.visible
if v_u_49.isResultMode or v226 then
	v_u_50 = 0
else
	v_u_50 = 1
end
v_u_49("visible,isResultMode"):Observe(v56)
v_u_30(v_u_22.MainInterface, v_u_49.mainWindow)
v_u_14:GetPropertyChangedSignal("LocaleId"):Connect(function()
	-- upvalues: (copy) v_u_20, (copy) v_u_14, (copy) v_u_49
	v_u_20.setLanguage(v_u_14.LocaleId)
	v_u_49.localeId = v_u_14.LocaleId
end)
v_u_3.RenderStepped:Connect(function(p227)
	-- upvalues: (copy) v_u_49, (ref) v_u_50, (copy) v_u_34, (copy) v_u_33
	v_u_49.globalTransparency = v_u_33(v_u_49.globalTransparency, v_u_50, (v_u_34(p227 * 5, 1)))
end)
return v_u_49
