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
local v_u_12 = v5("UIAspectRatioConstraint")
local v13 = v3:WaitForChild("Components")
local v_u_14 = v5(v13:WaitForChild("Corner"))
local v_u_15 = v5(v13:WaitForChild("Shadow"))
local v_u_16 = v5(v13:WaitForChild("TextButton"))
local v17 = v5.Extend()
local function v_u_19(_, p18)
	return ColorSequence.new(p18:Lerp(Color3.new(1, 1, 1), 0.3), p18)
end
function v17.Init(p20, p21)
	-- upvalues: (copy) v_u_7
	p21:Default("HeaderText", "! Warning !")
	p21:Default("Description", "Description")
	p21:Default("Color3", Color3.new(1, 1, 1))
	p21:Default("ButtonColor3", Color3.fromRGB(106, 171, 255))
	p21:Default("ButtonText", "Ok")
	p20.OnSelected = v_u_7.Bindable.New()
	rawset(p20, "__isOpenend", false)
end
function v17.Render(p_u_22, p23)
	-- upvalues: (copy) v_u_8, (copy) v_u_9, (copy) v_u_11, (copy) v_u_10, (copy) v_u_6, (copy) v_u_2, (copy) v_u_14, (copy) v_u_4, (copy) v_u_16, (copy) v_u_19, (copy) v_u_12, (copy) v_u_15
	local v24 = v_u_8
	local v25 = {
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.22, 0.15),
		["Position"] = UDim2.fromScale(0.5, 0.72),
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 0.2,
		["BorderSizePixel"] = 1,
		["ZIndex"] = 3,
		["Visible"] = false
	}
	local v26 = v_u_9
	local v27 = {
		["TextColor3"] = Color3.new(1, 1, 1),
		["Text"] = p23("HeaderText"),
		["Size"] = UDim2.fromScale(1, 0.15),
		["TextScaled"] = true,
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65
	}
	local v28 = v_u_11
	local v29 = {
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.95, 0),
		["Size"] = UDim2.fromScale(1, 1),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		v_u_10({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Image"] = "http://www.roblox.com/asset/?id=6031094678",
			["Size"] = UDim2.fromScale(0.8, 0.8),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["BackgroundTransparency"] = 1
		}),
		[v_u_6("MouseButton1Down")] = function()
			-- upvalues: (ref) v_u_2, (copy) p_u_22
			v_u_2.PlaySFX("Click", "UISounds")
			p_u_22.OnSelected:Fire(false)
		end
	}
	__set_list(v27, 1, {v28(v29), v_u_14({})})
	__set_list(v25, 1, {v26(v27), v_u_9({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Size"] = UDim2.fromScale(0.95, 0.4),
	["Position"] = UDim2.fromScale(0.5, 0.17),
	["BackgroundTransparency"] = 1,
	["FontFace"] = v_u_4.FontDefault,
	["TextColor3"] = p23("Color3"),
	["Text"] = p23("Description"),
	["TextScaled"] = true
}), v_u_8({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundColor3"] = p23("Color3"),
	["Size"] = UDim2.new(1, 0, 0, 1),
	["Position"] = UDim2.fromScale(0.5, 0.6)
}), v_u_8({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.7),
	["Size"] = UDim2.fromScale(0.95, 0.23),
	v_u_16({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
		["BackgroundTransparency"] = 0.7,
		["GlobalColor3"] = p23("ButtonColor3"):With(v_u_19),
		["Text"] = p23("ButtonText"),
		["Size"] = UDim2.fromScale(0.6, 1),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["HoverScale"] = 1.02,
		["Callback"] = function()
			-- upvalues: (copy) p_u_22
			p_u_22.OnSelected:Fire(true)
		end
	})
}), v_u_12({
	["AspectRatio"] = 2.423
}), (v_u_15({}))})
	v25[v_u_6.CreatedAsync] = function(p30)
		-- upvalues: (copy) p_u_22
		p_u_22.__frame = p30
	end
	return v24(v25)
end
function v17.IsOpened(p31)
	return rawget(p31, "__isOpenend")
end
function v17.GetResult(p32)
	if not rawget(p32, "__isOpenend") then
		rawset(p32, "__isOpenend", true)
		p32.__frame.Visible = true
		local v33 = p32.OnSelected:Wait()
		p32.__frame.Visible = false
		rawset(p32, "__isOpenend", false)
		return v33
	end
end
return v17
