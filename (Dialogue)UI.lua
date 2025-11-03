-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("ReplicatedStorage")
local v2 = {}
local v_u_3 = nil
local v_u_4 = nil
local v_u_5 = nil
local v_u_6 = nil
local v_u_7 = nil
local v_u_8 = nil
local v_u_9 = nil
local v_u_10 = nil
local v11 = v1:WaitForChild("Modules"):WaitForChild("UI")
local v12 = v11:WaitForChild("Components")
local v13 = require(v11:WaitForChild("Quad"))
local v14 = require(v12:WaitForChild("Corner"))
local v15 = require(v12:WaitForChild("Shadow"))
local v16 = v13.Class
local _ = v13.Store
local _ = v13.Mount
local v17 = v13.Event
local v18 = v16("Frame")
v16("ScrollingFrame")
local v19 = v16("ViewportFrame")
local v20 = v16("TextLabel")
local v21 = v16("TextButton")
v16("TextBox")
local v22 = v16("ImageLabel")
v16("ImageButton")
local v23 = v16("UIAspectRatioConstraint")
local v24 = v16("UIListLayout")
local v25 = v16("UIGradient")
v16("UIGridLayout")
local v26 = v16("UIStroke")
local v27 = v16("UITextSizeConstraint")
local v28 = v16(v14)
local v29 = v16(v15)
local v30 = v16(script.Parent.Parent:WaitForChild("Choice"))
local v31 = v18("Dialog")
local v32 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 1.5),
	["Size"] = UDim2.fromScale(0.5, 0.27),
	["BackgroundTransparency"] = 1,
	["ZIndex"] = 200
}
local v33 = v18("Speaking")
local v34 = {
	["Size"] = UDim2.fromScale(1, 0.75),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4
}
local v38 = v18("Speaker")({
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["Position"] = UDim2.fromScale(0.02, 0.5),
	["Size"] = UDim2.fromScale(0.85, 0.85),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.8,
	v19("SpeakerViewport")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		[v17.CreatedAsync] = function(p35)
			-- upvalues: (ref) v_u_3, (ref) v_u_4
			local v36 = Instance.new("Camera")
			v36.Parent = p35
			v_u_3 = p35
			v_u_4 = v36
		end
	}),
	v22("SpeakerImage")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["Image"] = "",
		v29({}),
		[v17.CreatedAsync] = function(p37)
			-- upvalues: (ref) v_u_5
			v_u_5 = p37
		end
	}),
	v26({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v28({
		["Size"] = 0.05
	})
})
local v40 = v20("SpeakerName")({
	["Position"] = UDim2.fromScale(0.25, 0.074),
	["Size"] = UDim2.fromScale(0.7, 0.2),
	["BackgroundTransparency"] = 1,
	["Text"] = "",
	["TextColor3"] = Color3.new(1, 1, 1),
	["TextScaled"] = true,
	["RichText"] = true,
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	[v17.CreatedAsync] = function(p39)
		-- upvalues: (ref) v_u_6
		v_u_6 = p39
	end
})
local v41 = v20("Context")
local v44 = {
	["Position"] = UDim2.fromScale(0.25, 0.33),
	["Size"] = UDim2.fromScale(0.7, 0.52),
	["BackgroundTransparency"] = 1,
	["Text"] = "",
	["TextColor3"] = Color3.new(1, 1, 1),
	["TextScaled"] = true,
	["TextWrapped"] = true,
	["RichText"] = true,
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextYAlignment"] = Enum.TextYAlignment.Top,
	v21("SkipDetector")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["Text"] = "",
		[v17.CreatedAsync] = function(p42)
			-- upvalues: (ref) v_u_8
			v_u_8 = p42
		end
	}),
	v27("UITextSizeConstraint")({
		["MaxTextSize"] = 20,
		["MinTextSize"] = 10
	}),
	[v17.CreatedAsync] = function(p43)
		-- upvalues: (ref) v_u_7
		v_u_7 = p43
	end
}
__set_list(v34, 1, {v38, v40, v41(v44), v18("Bar")({
	["Position"] = UDim2.fromScale(0.249, 0.28),
	["Size"] = UDim2.new(0.6, 0, 0, 1),
	["BackgroundColor3"] = Color3.new(1, 1, 1),
	["BackgroundTransparency"] = 0.2,
	v25({
		["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0), NumberSequenceKeypoint.new(1, 1) })
	})
}), v20("Hold2Skip")({
	["AnchorPoint"] = Vector2.new(0, 1),
	["Position"] = UDim2.fromScale(0.25, 0.925),
	["Size"] = UDim2.fromScale(0.2, 0.075),
	["BackgroundTransparency"] = 1,
	["Text"] = "Click to skip.",
	["TextColor3"] = Color3.new(1, 1, 1),
	["TextTransparency"] = 0.5,
	["TextScaled"] = true,
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	["TextXAlignment"] = Enum.TextXAlignment.Left
}), v26({
	["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	["Color"] = Color3.new(1, 1, 1),
	["Transparency"] = 0.5,
	["Thickness"] = 1.5
}), v28({
	["Size"] = 0.05
}), v29({})})
local v45 = v33(v34)
local v46 = v18("Choices")
local v49 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.83),
	["Size"] = UDim2.fromScale(1, 0.17),
	["BackgroundTransparency"] = 1,
	v24({
		["Padding"] = UDim.new(0.1, 0),
		["FillDirection"] = Enum.FillDirection.Horizontal,
		["SortOrder"] = Enum.SortOrder.LayoutOrder,
		[v17.CreatedAsync] = function(p47)
			-- upvalues: (ref) v_u_10
			v_u_10 = p47
		end
	}),
	[v17.CreatedAsync] = function(p48)
		-- upvalues: (ref) v_u_9
		v_u_9 = p48
	end
}
__set_list(v32, 1, {v45, v46(v49), v23({
	["AspectRatio"] = 3.031
})})
v2.DialogFrame = v31(v32)
v2.SpeakerViewportFrame = v_u_3
v2.SpeakerViewportCamera = v_u_4
v2.SpeakerImageLabel = v_u_5
v2.SpeakerNameTextLabel = v_u_6
v2.ContextTextLabel = v_u_7
v2.SkipDetector = v_u_8
v2.ChoicesFrame = v_u_9
v2.ChoiceListLayout = v_u_10
v2.Choice = v30
return v2
