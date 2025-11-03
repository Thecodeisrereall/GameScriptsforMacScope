-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("ReplicatedStorage"):WaitForChild("Modules")
local v_u_2 = require(v1:WaitForChild("Utility"))
local v3 = v1:WaitForChild("UI")
local v_u_4 = require(v3:WaitForChild("Quad"))
local _ = v_u_4.Lang
local _ = v_u_4.Round
local v5 = v_u_4.Class
local _ = v_u_4.Mount
local _ = v_u_4.Store
local v_u_6 = v_u_4.Event
local _ = v_u_4.Tween
local v_u_7 = v_u_4.Signal
local v_u_8 = v5("Frame")
local v_u_9 = v5("TextLabel")
v5("TextButton")
local v_u_10 = v5("ImageLabel")
local v_u_11 = v5("ImageButton")
local v_u_12 = v5("UIStroke")
local v_u_13 = v5("UIAspectRatioConstraint")
local v14 = v3:WaitForChild("Components")
local v_u_15 = v5(v14:WaitForChild("Corner"))
local v_u_16 = v5(v14:WaitForChild("Shadow"))
local v_u_17 = v5(v14:WaitForChild("TextButton"))
local v18 = v5.Extend()
v_u_9.FontFace = v_u_4.FontBold
v_u_12.Color = Color3.new(1, 1, 1)
v_u_12.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v_u_12.Thickness = 1.5
v_u_12.Transparency = 0.5
require(v14:WaitForChild("TextButton"))
local function v_u_20(_, p19)
	if typeof(p19) == "Color3" then
		return ColorSequence.new(p19:Lerp(Color3.new(1, 1, 1), 0.3), p19)
	else
		return p19
	end
end
function v18.Init(p21, p22)
	-- upvalues: (copy) v_u_7
	p22:Default("Size", UDim2.fromScale(0.22, 0.15))
	p22:Default("Position", UDim2.fromScale(0.5, 0.72))
	p22:Default("HeaderText", "[ Warning ]")
	p22:Default("Description", "Description")
	p22:Default("Color3", Color3.new(1, 1, 1))
	p22:Default("YesButtonColor3", Color3.fromRGB(107, 255, 105))
	p22:Default("YesButtonText", "Yes")
	p22:Default("NoButtonColor3", Color3.fromRGB(255, 35, 35))
	p22:Default("NoButtonText", "No")
	p21.OnSelected = v_u_7.Bindable.New()
end
function v18.Render(p_u_23, p24)
	-- upvalues: (copy) v_u_8, (copy) v_u_12, (copy) v_u_9, (copy) v_u_11, (copy) v_u_10, (copy) v_u_6, (copy) v_u_2, (copy) v_u_15, (copy) v_u_4, (copy) v_u_17, (copy) v_u_20, (copy) v_u_13, (copy) v_u_16
	local v25 = v_u_8
	local v26 = {
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = p24("Size"),
		["Position"] = p24("Position"),
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 0.2,
		["BorderSizePixel"] = 0,
		["ZIndex"] = 3,
		["Visible"] = false,
		["SelectionGroup"] = true
	}
	local v27 = v_u_12({})
	local v28 = v_u_9
	local v29 = {
		["TextColor3"] = Color3.new(1, 1, 1),
		["Text"] = p24("HeaderText"),
		["Size"] = UDim2.fromScale(1, 0.15),
		["TextScaled"] = true,
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65
	}
	local v30 = v_u_11
	local v31 = {
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.92, 0),
		["Size"] = UDim2.fromScale(1, 1),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Selectable"] = true,
		v_u_10({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Image"] = "http://www.roblox.com/asset/?id=6031094678",
			["Size"] = UDim2.fromScale(0.8, 0.8),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["BackgroundTransparency"] = 1
		}),
		[v_u_6("MouseButton1Down")] = function()
			-- upvalues: (ref) v_u_2, (copy) p_u_23
			v_u_2.PlaySFX("Click", "UISounds")
			p_u_23.OnSelected:Fire(nil)
		end
	}
	__set_list(v29, 1, {v30(v31), v_u_12({}), v_u_15({})})
	__set_list(v26, 1, {v27, v28(v29), v_u_9({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Size"] = UDim2.fromScale(0.95, 0.4),
	["Position"] = UDim2.fromScale(0.5, 0.17),
	["BackgroundTransparency"] = 1,
	["FontFace"] = v_u_4.FontDefault,
	["TextColor3"] = p24("Color3"),
	["Text"] = p24("Description"),
	["TextScaled"] = true,
	["RichText"] = true
}), v_u_8({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundColor3"] = p24("Color3"),
	["Size"] = UDim2.new(1, 0, 0, 1),
	["Position"] = UDim2.fromScale(0.5, 0.6)
}), v_u_8({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.7),
	["Size"] = UDim2.fromScale(0.95, 0.23),
	v_u_17({
		p_u_23("_yesButton"),
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
		["BackgroundTransparency"] = 0.7,
		["GlobalColor3"] = p24("YesButtonColor3"):With(v_u_20),
		["Text"] = p24("YesButtonText"),
		["Size"] = UDim2.fromScale(0.47, 1),
		["Position"] = UDim2.fromScale(0.235, 0.5),
		["HoverScale"] = 1.02,
		["Selectable"] = true,
		["Callback"] = function()
			-- upvalues: (copy) p_u_23
			p_u_23.OnSelected:Fire(true)
		end
	}),
	v_u_17({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
		["BackgroundTransparency"] = 0.7,
		["GlobalColor3"] = p24("NoButtonColor3"):With(v_u_20),
		["Text"] = p24("NoButtonText"),
		["Size"] = UDim2.fromScale(0.47, 1),
		["Position"] = UDim2.fromScale(0.765, 0.5),
		["HoverScale"] = 1.02,
		["Selectable"] = true,
		["Callback"] = function()
			-- upvalues: (copy) p_u_23
			p_u_23.OnSelected:Fire(false)
		end
	})
}), v_u_13({
	["AspectRatio"] = 2.423
}), (v_u_16({}))})
	v26[v_u_6.CreatedAsync] = function(p32)
		-- upvalues: (copy) p_u_23
		p_u_23.__frame = p32
	end
	return v25(v26)
end
function v18.IsOpened(p33)
	return p33.__frame.Visible
end
function v18.GetResult(p34, p35)
	if p34.__frame.Visible then
		return
	else
		p34.__frame.Visible = true
		local v36 = p34.OnSelected:Wait()
		p34.__frame.Visible = false
		if p35 then
			return v36
		else
			return v36 == true
		end
	end
end
return v18
