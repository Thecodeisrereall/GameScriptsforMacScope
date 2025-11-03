-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v_u_1 = game:GetService("Debris")
game:GetService("Players")
game:GetService("RunService")
local v_u_2 = game:GetService("GuiService")
game:GetService("TextService")
local v_u_3 = game:GetService("TweenService")
local v4 = game:GetService("UserInputService")
local v5 = game:GetService("ReplicatedStorage"):WaitForChild("Modules")
local v6 = v5:WaitForChild("UI")
local v7 = v6:WaitForChild("Components")
local v8 = require(v5:WaitForChild("GoodSignal"))
local v_u_9 = require(v7:WaitForChild("SidebarButton"))
local v_u_10 = require(v6:WaitForChild("Quad"))
local v11 = v_u_10.Class
local _ = v_u_10.Event
local _ = v_u_10.Tween
local v_u_12 = v_u_10.Mount
local _ = v_u_10.Store
local _ = v_u_10.Style
local v13 = v11("Frame")
local v_u_14 = v11("TextLabel")
local v15 = v11("ImageLabel")
local v16 = v11("ImageButton")
local v_u_17 = nil
local v_u_18 = nil
local v_u_19 = TweenInfo.new(2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local v_u_20 = {
	["Position"] = UDim2.fromScale(-0.5, -0.5),
	["Size"] = UDim2.fromScale(2, 2)
}
local v_u_21 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
local v_u_22 = nil
local v_u_23 = {}
local v_u_24 = v8.new()
v_u_14.FontFace = Font.new("rbxassetid://12187365364")
v_u_14.TextColor3 = Color3.new(1, 1, 1)
v_u_14.BackgroundTransparency = 1
v_u_14.TextSize = 14
v_u_14.TextWrapped = true
v_u_14.TextStrokeTransparency = 0.5
local function v_u_30(p25)
	-- upvalues: (copy) v_u_10, (copy) v_u_2
	local v26
	if typeof(p25) == "Instance" then
		v26 = p25
	else
		v26 = Instance.new("Frame")
		v26.BackgroundTransparency = 1
		v26.Visible = false
		v26.AnchorPoint = p25.AnchorPoint or Vector2.zero
		v26.Position = p25.Position
		v26.Size = p25.Size
		v26.Parent = v_u_10.MainInterface
	end
	local v27 = v26.AbsolutePosition + v_u_2:GetGuiInset()
	local v28 = v26.AbsoluteSize
	local v29 = {
		["Position"] = UDim2.fromOffset(v27.X - 16, v27.Y - 16),
		["Size"] = UDim2.fromOffset(v28.X + 32, v28.Y + 32)
	}
	if typeof(p25) ~= "Instance" then
		v26:Destroy()
	end
	return v29
end
local v_u_31 = false
local function v32()
	-- upvalues: (copy) v_u_10, (copy) v_u_30, (ref) v_u_18, (copy) v_u_3, (ref) v_u_17, (copy) v_u_19
	local _ = v_u_10.MainInterface.AbsoluteSize
	v_u_3:Create(v_u_17, v_u_19, (v_u_30(v_u_18))):Play()
end
function v_u_23.updateMaskSize(p33)
	-- upvalues: (ref) v_u_31, (ref) v_u_18, (ref) v_u_17, (copy) v_u_10, (copy) v_u_30, (copy) v_u_3, (copy) v_u_19
	v_u_31 = false
	v_u_18 = p33
	v_u_17.Visible = true
	local _ = v_u_10.MainInterface.AbsoluteSize
	v_u_3:Create(v_u_17, v_u_19, (v_u_30(v_u_18))):Play()
end
function v_u_23.setMaskDefault()
	-- upvalues: (ref) v_u_18, (copy) v_u_20, (copy) v_u_10, (copy) v_u_30, (copy) v_u_3, (ref) v_u_17, (copy) v_u_19, (ref) v_u_31
	v_u_18 = v_u_20
	local _ = v_u_10.MainInterface.AbsoluteSize
	v_u_3:Create(v_u_17, v_u_19, (v_u_30(v_u_18))):Play()
	v_u_31 = true
	task.delay(2, function()
		-- upvalues: (ref) v_u_31, (ref) v_u_17
		if v_u_31 then
			v_u_17.Visible = false
		end
	end)
end
function v_u_23.waitInput()
	-- upvalues: (copy) v_u_24
	v_u_24:Wait()
end
local v_u_34 = {}
function v_u_23.newText(p35)
	-- upvalues: (copy) v_u_14, (copy) v_u_12, (copy) v_u_10, (copy) v_u_34, (copy) v_u_3, (copy) v_u_21, (copy) v_u_1, (copy) v_u_23
	local v36
	if p35.Position == UDim2.fromScale(0.5, 0.5) then
		v36 = Vector2.new(0.5, 0.5)
	else
		v36 = Vector2.zero
	end
	local v_u_37 = v_u_14({
		["TextTransparency"] = 1,
		["TextStrokeTransparency"] = 1,
		["ZIndex"] = 99999,
		["FontFace"] = p35.FontFace or Font.fromEnum(Enum.Font.Sarpanch),
		["Text"] = p35.Text,
		["TextSize"] = p35.TextSize,
		["TextScaled"] = p35.TextScaled,
		["Size"] = p35.Size,
		["AnchorPoint"] = p35.AnchorPoint or v36,
		["Position"] = p35.Position,
		["RichText"] = p35.RichText
	})
	local v_u_38 = false
	v_u_12(v_u_10.MainInterface, v_u_37)
	local v39 = v_u_34
	table.insert(v39, v_u_37)
	if p35.Delay then
		task.delay(p35.Delay, function()
			-- upvalues: (ref) v_u_38, (ref) v_u_3, (copy) v_u_37, (ref) v_u_21
			if not v_u_38 then
				v_u_3:Create(v_u_37, v_u_21, {
					["TextTransparency"] = 0,
					["TextStrokeTransparency"] = 0
				}):Play()
			end
		end)
	else
		v_u_3:Create(v_u_37, v_u_21, {
			["TextTransparency"] = 0,
			["TextStrokeTransparency"] = 0
		}):Play()
	end
	local function v40()
		-- upvalues: (ref) v_u_38, (ref) v_u_3, (copy) v_u_37, (ref) v_u_21, (ref) v_u_1
		v_u_38 = true
		v_u_3:Create(v_u_37, v_u_21, {
			["TextTransparency"] = 1,
			["TextStrokeTransparency"] = 1
		}):Play()
		v_u_1:AddItem(v_u_37, 1)
	end
	if p35.RemoveOnClick then
		task.wait(1)
		v_u_23.waitInput()
		v40()
	end
	return v40, v_u_37.TextBounds
end
function v_u_23.clearTexts()
	-- upvalues: (copy) v_u_34, (copy) v_u_3, (copy) v_u_21, (copy) v_u_1
	for _, v41 in ipairs(v_u_34) do
		if v41.Parent then
			v_u_3:Create(v41, v_u_21, {
				["TextTransparency"] = 1,
				["TextStrokeTransparency"] = 1
			}):Play()
			v_u_1:AddItem(v41, 1)
		end
	end
end
function v_u_23.setInputDisabled(p42)
	-- upvalues: (ref) v_u_22
	v_u_22.Visible = p42
end
function v_u_23.getSidebarButton(p43)
	-- upvalues: (copy) v_u_9
	return v_u_9:GetButton(p43)
end
function v_u_23.getSkipButtonPressedEvent()
	return tutorialSkipButton.MouseButton1Down
end
function v_u_23.HideSkipButton()
	tutorialSkipButton.Visible = false
end
function v_u_23.ShowSkipButton()
	tutorialSkipButton.Visible = true
end
v_u_17 = v13({
	["Visible"] = false,
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["ZIndex"] = 99999,
	v15({
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = UDim2.fromScale(251, 251),
		["BackgroundTransparency"] = 1,
		["ImageTransparency"] = 0.2,
		["Image"] = "rbxassetid://123830225007297",
		["ResampleMode"] = Enum.ResamplerMode.Pixelated,
		["Active"] = false
	})
})
v_u_22 = v16({
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(2, 2),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Visible"] = false,
	["ZIndex"] = 99999
})
tutorialSkipButton = v16({
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 0.05),
	["Position"] = UDim2.fromScale(0.5, 0.1),
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Visible"] = false,
	["ZIndex"] = 100000,
	v_u_14({
		["Size"] = UDim2.fromScale(1, 1),
		["TextScaled"] = true,
		["BackgroundTransparency"] = 1,
		["Text"] = "Click here to Skip Tutorial"
	})
})
v4.InputBegan:Connect(function(p44, p45)
	-- upvalues: (copy) v_u_24
	if p45 then
		if p44.UserInputType == Enum.UserInputType.MouseButton1 or p44.UserInputType == Enum.UserInputType.Touch then
			v_u_24:Fire()
			return
		end
	elseif p44.UserInputType ~= Enum.UserInputType.MouseMovement then
		v_u_24:Fire()
	end
end)
v_u_12(v_u_10.MainInterface, v_u_17)
v_u_12(v_u_10.MainInterface, v_u_22)
v_u_12(v_u_10.MainInterface, tutorialSkipButton)
v_u_10.ScreenUpdated:Connect(v32)
v_u_23.setMaskDefault()
return v_u_23
