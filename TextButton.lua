-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v_u_1 = game:GetService("SoundService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = v2:WaitForChild("Assets"):WaitForChild("Sounds")
local v4 = v2:WaitForChild("Modules"):WaitForChild("UI")
local v_u_5 = require(v4:WaitForChild("Quad"))
local v6 = v4:WaitForChild("Components")
local v7 = require(v6:WaitForChild("Shadow"))
local v8 = require(v6:WaitForChild("Corner"))
local function v_u_9() end
local _ = v_u_5.Lang
local _ = v_u_5.Round
local v10 = v_u_5.Class
local _ = v_u_5.Mount
local _ = v_u_5.Store
local v_u_11 = v_u_5.Event
local _ = v_u_5.Tween
local v_u_12 = v_u_5.Signal
local v_u_13 = v10("ImageButton")
local v_u_14 = v10("TextLabel")
local v_u_15 = v10("UIStroke")
local v_u_16 = v10("UIScale")
local v_u_17 = v10(v7)
local v_u_18 = v10(v8)
local v_u_19 = v10("UIGradient")
v10("TextButton")
local v_u_20 = v10("Frame")
local v21 = v10.Extend()
local function v_u_24(p22, ...)
	-- upvalues: (copy) v_u_3, (copy) v_u_1
	local v_u_23 = v_u_3:WaitForChild(p22):Clone()
	v_u_23.Name = math.random()
	v_u_23.Parent = v_u_1
	v_u_23:Play()
	v_u_23.Ended:Once(function()
		-- upvalues: (ref) v_u_23
		v_u_23:Destroy()
		v_u_23 = nil
	end)
end
function v21.Init(p25, p26)
	-- upvalues: (copy) v_u_5, (copy) v_u_9, (copy) v_u_12
	p26:Default("IsActive", true)
	p26:Default("Visible", true)
	p26:Default("Size", UDim2.fromOffset(200, 50))
	p26:Default("Position", UDim2.new())
	p26:Default("AnchorPoint", Vector2.new())
	p26:Default("SizeConstraint", Enum.SizeConstraint.RelativeXY)
	p26:Default("ZIndex", 1)
	p26:Default("BackgroundColor3", Color3.new(0, 0, 0))
	p26:Default("BackgroundTransparency", 0.4)
	p26:Default("GlobalColor3", ColorSequence.new(Color3.new(1, 1, 1)))
	p26:Default("GradientRotation", 90)
	p26:Default("Disabled", false)
	p26:Default("Processing", false)
	p26:Default("Text", "Button")
	p26:Default("TextColor3", Color3.new(1, 1, 1))
	p26:Default("TextTransparency", 0)
	p26:Default("TextSize", UDim2.fromScale(1, 0.75))
	p26:Default("CornerSize", 0.2)
	p26:Default("CornerColor3", Color3.new(1, 1, 1))
	p26:Default("CornerTransparency", 0)
	p26:Default("StrokeColor3", Color3.new(1, 1, 1))
	p26:Default("StrokeTransparency", 0.5)
	p26:Default("StrokeThickness", 1.5)
	p26:Default("ShadowVisible", true)
	p26:Default("ShadowTransparency", 0)
	p26:Default("Hover", false)
	p26:Default("AutoLocalize", true)
	p26:Default("HoverScale", 1.05)
	p26:Default("FontFace", v_u_5.FontBold)
	p26:Default("Callback", v_u_9)
	p26:Default("LayoutOrder", 0)
	p25.ClickedWhenDisabled = v_u_12.Bindable.New()
end
function v21.Render(p_u_27, p_u_28)
	-- upvalues: (copy) v_u_13, (copy) v_u_16, (copy) v_u_11, (copy) v_u_24, (copy) v_u_20, (copy) v_u_19, (copy) v_u_14, (copy) v_u_15, (copy) v_u_18, (copy) v_u_17
	local v29 = v_u_13
	local v30 = {
		["Visible"] = p_u_28("Visible"),
		["Size"] = p_u_28("Size"),
		["Position"] = p_u_28("Position"),
		["AnchorPoint"] = p_u_28("AnchorPoint"),
		["SizeConstraint"] = p_u_28("SizeConstraint"),
		["ZIndex"] = p_u_28("ZIndex"),
		["BackgroundColor3"] = p_u_28("BackgroundColor3"),
		["BackgroundTransparency"] = p_u_28("BackgroundTransparency"),
		["LayoutOrder"] = p_u_28("LayoutOrder")
	}
	local v31 = v_u_16
	local v33 = {
		["Scale"] = p_u_28("Hover"):With(function(_, p32)
			-- upvalues: (copy) p_u_28
			return not p32 and 1 or p_u_28.HoverScale
		end):Tween({
			["Easing"] = "Quart",
			["Time"] = 0.2
		})
	}
	__set_list(v30, 1, {v31(v33), v_u_13({
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 0.6,
	["BackgroundColor3"] = Color3.new(),
	["ZIndex"] = 2,
	["Visible"] = p_u_28("Disabled"),
	[v_u_11("MouseButton1Down")] = function(...)
		-- upvalues: (copy) p_u_28, (ref) v_u_24, (copy) p_u_27
		if p_u_28.Disabled then
			v_u_24("Click", "UISounds")
			p_u_27.ClickedWhenDisabled:Fire(...)
		end
	end
}), v_u_13({
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 0.6,
	["BackgroundColor3"] = Color3.new(),
	["ZIndex"] = 2,
	["Visible"] = p_u_28("Processing"),
	v_u_20({
		["Size"] = UDim2.fromScale(1, 1),
		v_u_19({
			[v_u_11.CreatedAsync] = function(p34)
				p34:SetAttribute("Follow", "Process")
			end
		})
	})
}), v_u_14({
	["Text"] = p_u_28("Text"),
	["TextColor3"] = p_u_28("TextColor3"),
	["TextTransparency"] = p_u_28("TextTransparency"),
	["Size"] = p_u_28("TextSize"),
	["TextScaled"] = true,
	["BackgroundTransparency"] = 1,
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["FontFace"] = p_u_28("FontFace"),
	["AutoLocalize"] = p_u_28("AutoLocalize"),
	v_u_19({
		["Rotation"] = p_u_28("GradientRotation"),
		["Color"] = p_u_28("GlobalColor3"):With(function(_, p35)
			if typeof(p35) == "Color3" then
				return ColorSequence.new(p35)
			else
				return p35
			end
		end)
	})
}), v_u_19({
	["Rotation"] = p_u_28("GradientRotation"),
	["Color"] = p_u_28("GlobalColor3"):With(function(_, p36)
		if typeof(p36) == "Color3" then
			return ColorSequence.new(p36)
		else
			return p36
		end
	end)
}), v_u_15({
	["Color"] = p_u_28("StrokeColor3"),
	["Transparency"] = p_u_28("StrokeTransparency"),
	["Thickness"] = p_u_28("StrokeThickness"),
	v_u_19({
		["Rotation"] = p_u_28("GradientRotation"),
		["Color"] = p_u_28("GlobalColor3"):With(function(_, p37)
			if typeof(p37) == "Color3" then
				return ColorSequence.new(p37)
			else
				return p37
			end
		end)
	})
}), v_u_18({
	["Size"] = p_u_28("CornerSize"),
	["Color3"] = p_u_28("CornerColor3"),
	["Transparency"] = p_u_28("CornerTransparency"),
	v_u_19({
		["Rotation"] = p_u_28("GradientRotation"),
		["Color"] = p_u_28("GlobalColor3"):With(function(_, p38)
			if typeof(p38) == "Color3" then
				return ColorSequence.new(p38)
			else
				return p38
			end
		end)
	})
}), (v_u_17({
	["Visible"] = p_u_28("ShadowVisible"),
	["Transparency"] = p_u_28("ShadowTransparency"),
	[v_u_11.Created] = function(p39)
		-- upvalues: (copy) p_u_27
		p_u_27._Shadow = p39
	end
}))})
	v30[v_u_11("MouseButton1Down")] = function(...)
		-- upvalues: (copy) p_u_28, (ref) v_u_24
		if p_u_28.IsActive and (not p_u_28.Disabled and (not p_u_28.Processing and p_u_28.Callback)) then
			v_u_24("Click", "UISounds")
			p_u_28.Callback(...)
		end
	end
	v30[v_u_11("MouseEnter")] = function(_)
		-- upvalues: (copy) p_u_28, (ref) v_u_24, (copy) p_u_27
		if p_u_28.IsActive and not (p_u_28.Disabled or p_u_28.Processing) then
			v_u_24("MouseHover", "UISounds")
			p_u_27.Hover = true
		end
	end
	v30[v_u_11("MouseLeave")] = function(_)
		-- upvalues: (copy) p_u_27
		p_u_27.Hover = false
	end
	v30[v_u_11.Created] = function(_)
		-- upvalues: (copy) p_u_28, (copy) p_u_27
		p_u_28("Disabled,Processing"):Observe(function()
			-- upvalues: (ref) p_u_28, (ref) p_u_27
			if p_u_28.Disabled or p_u_28.Processing then
				p_u_27.Hover = false
			end
		end)
	end
	return v29(v30)
end
return v21
