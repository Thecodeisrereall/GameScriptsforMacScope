-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
debug.setmemorycategory("LeakTest-RegionUI")
local v1 = game:GetService("Players")
local v2 = game:GetService("TweenService")
local v3 = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("UI")
v3:WaitForChild("Components")
local v4 = require(v3:WaitForChild("Quad"))
local v_u_5 = v1.LocalPlayer
local _ = v4.Lang
local _ = v4.Round
local v6 = v4.Class
local v7 = v4.Mount
local v8 = v4.Store
local v9 = v4.Event
local _ = v4.Tween
local _ = v4.Signal
local v10 = v6("Frame")
local v11 = v6("UIGradient")
local v12 = v6("CanvasGroup")
local v13 = v6("TextLabel")
local v14 = v6("ImageLabel")
local v_u_15 = v8.GetStore("Global")
v_u_15.Region = "Main World"
v_u_15.RegionDescription = ""
v_u_15.RegionColor3 = Color3.new(1, 1, 1)
v10.BorderSizePixel = 0
v12.BackgroundColor3 = Color3.new()
v12.BorderSizePixel = 0
v13.TextColor3 = Color3.new(1, 1, 1)
v13.FontFace = v4.FontBold
v13.BorderSizePixel = 0
v13.BackgroundColor3 = Color3.new()
v14.BackgroundColor3 = Color3.new()
v14.BorderSizePixel = 0
v11.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.2, 0.1),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
local v16 = {}
local v_u_17 = nil
local v_u_18 = {}
local v_u_19 = nil
local v_u_20 = nil
local v_u_21 = v10({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.2),
	["Size"] = UDim2.fromScale(0.6, 0.15)
})
local v22 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.9, 0.39),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.8
}
local v23 = v14({
	["AnchorPoint"] = Vector2.new(0.5, 1),
	["Position"] = UDim2.fromScale(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(0.6, 0.3),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Image"] = "rbxassetid://139156179732082",
	["ImageColor3"] = v_u_15("RegionColor3")
})
local v24 = v14({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Rotation"] = 180,
	["Position"] = UDim2.fromScale(0.5, 1),
	["Size"] = UDim2.fromScale(0.6, 0.3),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Image"] = "rbxassetid://139156179732082",
	["ImageColor3"] = v_u_15("RegionColor3")
})
local v27 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.3),
	["Size"] = UDim2.fromScale(1, 0.6),
	["BackgroundTransparency"] = 1,
	["Text"] = v_u_15("Region"),
	["TextColor3"] = v_u_15("RegionColor3"),
	["TextScaled"] = true,
	v10({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundColor3"] = v_u_15("RegionColor3"),
		["BackgroundTransparency"] = 0.4,
		["Position"] = UDim2.fromScale(0.5, 0.95),
		["Size"] = UDim2.new(0.7, 0, 0, 1),
		v11({})
	}),
	v13({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 1),
		["Size"] = UDim2.fromScale(1, 0.5),
		["FontFace"] = v4.FontDefault,
		["Text"] = v_u_15("RegionDescription"),
		["TextColor3"] = v_u_15("RegionColor3"),
		["TextScaled"] = true,
		[v9.Created] = function(p25)
			-- upvalues: (ref) v_u_20
			v_u_20 = p25
		end
	}),
	[v9.Created] = function(p26)
		-- upvalues: (ref) v_u_19
		v_u_19 = p26
	end
}
__set_list(v22, 1, {v23, v24, v13(v27), v10({
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1,
	["ZIndex"] = 2,
	v10({
		["BackgroundColor3"] = v_u_15("RegionColor3"),
		["AnchorPoint"] = Vector2.new(0, 1),
		["BackgroundTransparency"] = 0,
		["Position"] = UDim2.fromScale(0, 1),
		["Size"] = UDim2.new(1, 0, 0, 1),
		v11({})
	}),
	v10({
		["BackgroundColor3"] = v_u_15("RegionColor3"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 0, 1),
		v11({})
	})
}), v11({})})
local v_u_28 = v10(v22)
local v29 = TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local v30 = TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
local v31 = TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
local v_u_32 = {
	["LowerTween"] = v2:Create(v_u_21, v29, {
		["Position"] = UDim2.fromScale(0.5, 0.2)
	}),
	["UpperTween"] = v2:Create(v_u_21, v30, {
		["Position"] = UDim2.fromScale(0.5, -0.1)
	}),
	["OpenTween"] = v2:Create(v_u_28, v31, {
		["Size"] = UDim2.fromScale(0.9, 0.65)
	})
}
local function v_u_45(p33, p34, p35)
	-- upvalues: (copy) v_u_32, (copy) v_u_21, (copy) v_u_28, (ref) v_u_19, (ref) v_u_20, (copy) v_u_5, (copy) v_u_15, (copy) v_u_18
	for _, v36 in pairs(v_u_32) do
		v36:Pause()
	end
	v_u_21.Position = UDim2.fromScale(0.5, -0.1)
	v_u_28.Size = UDim2.fromScale(0.9, 0)
	v_u_19.MaxVisibleGraphemes = 0
	v_u_20.MaxVisibleGraphemes = 0
	if v_u_5.GameplayPaused then
		v_u_5:GetPropertyChangedSignal("GameplayPaused"):Wait()
	end
	v_u_15.Region = p33
	v_u_15.RegionColor3 = p35 or Color3.new(1, 1, 1)
	v_u_15.RegionDescription = p34
	v_u_32.LowerTween:Play()
	task.wait(0.6)
	v_u_32.OpenTween:Play()
	local v39 = task.defer(function()
		-- upvalues: (ref) v_u_19
		task.wait(0.5)
		local v37 = 0
		for _, _ in utf8.graphemes(v_u_19.LocalizedText) do
			v37 = v37 + 1
		end
		for v38 = 1, v37 do
			v_u_19.MaxVisibleGraphemes = v38
			task.wait(0.5 / v37)
		end
		v_u_19.MaxVisibleGraphemes = -1
	end)
	local v42 = task.defer(function()
		-- upvalues: (ref) v_u_20
		task.wait(0.75)
		local v40 = 0
		for _, _ in utf8.graphemes(v_u_20.LocalizedText) do
			v40 = v40 + 1
		end
		for v41 = 1, v40 do
			v_u_20.MaxVisibleGraphemes = v41
			task.wait(0.25 / v40)
		end
		v_u_20.MaxVisibleGraphemes = -1
	end)
	local v43 = v_u_18
	table.insert(v43, v39)
	local v44 = v_u_18
	table.insert(v44, v42)
	task.wait(4)
	v_u_32.UpperTween:Play()
end
function v16.LoadRegion(p46, p47, p48)
	-- upvalues: (ref) v_u_17, (copy) v_u_18, (copy) v_u_45
	if v_u_17 and v_u_17 ~= coroutine.running() then
		task.cancel(v_u_17)
		for _, v49 in v_u_18 do
			task.cancel(v49)
		end
		table.clear(v_u_18)
	end
	v_u_17 = task.defer(v_u_45, p46, p48, p47)
end
v_u_21.Position = UDim2.fromScale(0.5, -0.1)
v_u_28.Size = UDim2.fromScale(0.9, 0)
v_u_19.MaxVisibleGraphemes = 0
v7(v4.MainInterface, v_u_21)
v7(v_u_21, v_u_28)
return v16
