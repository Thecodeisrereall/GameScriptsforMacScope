-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = v2:WaitForChild("Packets")
require(v3:WaitForChild("SideQuest"))
local v4 = v2:WaitForChild("Modules")
local v5 = require(v4:WaitForChild("Utility"))
local v6 = v1.LocalPlayer
v5.Replica.WaitForReplica(v6)
local v7 = v4:WaitForChild("UI")
local v8 = v7:WaitForChild("Components")
local v9 = require(v7:WaitForChild("Quad"))
local v10 = require(v8:WaitForChild("TextButton"))
local v11 = require(v8:WaitForChild("Corner"))
local v12 = require(v8:WaitForChild("Shadow"))
local v13 = {}
local function v15(_, p14)
	return not p14
end
local v16 = v9.Class
local v_u_17 = v9.Mount
local v18 = v9.Store
local v19 = v9.Event
v9.Style("lineTransparency")({
	["Transparency"] = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.2, 0.1),
		NumberSequenceKeypoint.new(0.5, 0),
		NumberSequenceKeypoint.new(0.8, 0.1),
		NumberSequenceKeypoint.new(1, 1)
	})
})
local v_u_20 = v18.GetStore("SideQuestUIStore")
v_u_20.completed = false
v_u_20.accepted = false
v_u_20.visible = false
v_u_20.title = "None"
v_u_20.description = "None"
v_u_20.objects = {}
v_u_20.difficulty = 5
v_u_20.rewards = {}
local v21 = v16(v10)
local v22 = v16(v12)
local v23 = v16(v11)
local v24 = v16("ImageLabel")
local v25 = v16("UIStroke")
local v26 = v16("Frame")
local v27 = v16("UIGradient")
local v_u_28 = v16("TextLabel")
local v29 = v16("UIListLayout")
local v30 = v16("ScrollingFrame")
local v31 = v16("UIPadding")
local v32 = v16("UIAspectRatioConstraint")
v_u_28.TextColor3 = Color3.new(1, 1, 1)
v_u_28.FontFace = v9.FontBold
v_u_28.BorderSizePixel = 0
v_u_28.BackgroundColor3 = Color3.new()
v29.SortOrder = Enum.SortOrder.LayoutOrder
v24.BackgroundColor3 = Color3.new()
v24.BorderSizePixel = 0
v25.Color = Color3.new(1, 1, 1)
v25.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v25.Thickness = 1.5
v25.Transparency = 0.5
v26.BackgroundColor3 = Color3.new()
v26.BorderSizePixel = 0
v30.ScrollBarImageColor3 = Color3.new(1, 1, 1)
v30.BackgroundColor3 = Color3.new()
v30.BorderSizePixel = 0
local v33 = {
	["AnchorPoint"] = Vector2.new(1, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.98, 0.5),
	["Size"] = UDim2.fromScale(0.2, 0.6),
	["Visible"] = v_u_20("visible")
}
local v34 = v26({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.5, 0.1),
	["Size"] = UDim2.fromScale(0.9, 0.1),
	v27("lineTransparency")({}),
	v_u_28({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 0.9),
		["Text"] = v_u_20("title"),
		["TextScaled"] = true
	}),
	v26({
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 0, 1),
		v27("lineTransparency")({})
	}),
	v26({
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 0, 1),
		["AnchorPoint"] = Vector2.new(0, 1),
		["Position"] = UDim2.fromScale(0, 1),
		v27("lineTransparency")({})
	})
})
local v35 = v26({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.5, 0.215),
	["Size"] = UDim2.fromScale(0.9, 0.12),
	["Visible"] = false,
	v30({
		["ScrollBarThickness"] = 2,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.98, 0.94),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["CanvasSize"] = UDim2.new(),
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["BackgroundTransparency"] = 1,
		v31({
			["PaddingRight"] = UDim.new(0.025, 0),
			["PaddingLeft"] = UDim.new(0.025, 0)
		}),
		v_u_28({
			["BackgroundTransparency"] = 1,
			["Font"] = Enum.Font.GothamMedium,
			["Text"] = v_u_20("description"),
			["TextSize"] = 16,
			["AutomaticSize"] = Enum.AutomaticSize.Y,
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["TextYAlignment"] = Enum.TextYAlignment.Top,
			["Size"] = UDim2.new(0.95),
			["TextWrapped"] = true
		})
	}),
	v25({}),
	v23({
		["Size"] = 0.12
	}),
	v27({
		["Rotation"] = 90,
		["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.4, 0.8), NumberSequenceKeypoint.new(1, 0.8) })
	})
})
local v36 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.5, 0.22),
	["Size"] = UDim2.fromScale(0.9, 0.4)
}
local v37 = v27({
	["Rotation"] = 90,
	["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.4, 0.8), NumberSequenceKeypoint.new(1, 0.8) })
})
local v42 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(0.98, 1),
	["ScrollBarThickness"] = 2,
	["CanvasSize"] = UDim2.new(),
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	v31({
		["PaddingLeft"] = UDim.new(0, 3),
		["PaddingRight"] = UDim.new(0, 3)
	}),
	v29({
		["Padding"] = UDim.new(0.01, 0),
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
	}),
	v_u_28({
		["BackgroundTransparency"] = 1,
		["Text"] = "Objects",
		["TextScaled"] = true,
		["Size"] = UDim2.fromScale(1, 0.24),
		v26({
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["Position"] = UDim2.fromScale(0.5, 1),
			["BackgroundTransparency"] = 0.3,
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Size"] = UDim2.new(0.9, 0, 0, 1),
			v27("lineTransparency")({})
		})
	}),
	[v19.Created] = function(p_u_38)
		-- upvalues: (copy) v_u_20, (copy) v_u_17, (copy) v_u_28
		local function v41()
			-- upvalues: (copy) p_u_38, (ref) v_u_20, (ref) v_u_17, (ref) v_u_28
			for _, v39 in p_u_38:GetChildren() do
				if v39:IsA("TextLabel") and v39.Text ~= "Objects" then
					v39:Destroy()
				end
			end
			for _, v40 in v_u_20.objects do
				v_u_17(p_u_38, v_u_28({
					["BackgroundTransparency"] = 1,
					["Text"] = ("- %*"):format(v40),
					["Size"] = UDim2.fromScale(0.95, 0),
					["TextXAlignment"] = Enum.TextXAlignment.Left,
					["TextYAlignment"] = Enum.TextYAlignment.Top,
					["TextSize"] = 20,
					["TextWrapped"] = true,
					["AutomaticSize"] = Enum.AutomaticSize.Y
				}))
			end
		end
		v41()
		v_u_20("objects"):Observe(v41)
	end
}
__set_list(v36, 1, {v37, v30(v42), v22({}), v25({}), v23({
	["Size"] = 0.03
})})
local v43 = v26(v36)
local v44 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.5, 0.65),
	["Size"] = UDim2.fromScale(0.9, 0.23)
}
local v45 = v27({
	["Rotation"] = 90,
	["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.4, 0.8), NumberSequenceKeypoint.new(1, 0.8) })
})
local v50 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(0.98, 1),
	["ScrollBarThickness"] = 2,
	["CanvasSize"] = UDim2.new(),
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	v31({
		["PaddingLeft"] = UDim.new(0, 3),
		["PaddingRight"] = UDim.new(0, 3)
	}),
	v29({
		["Padding"] = UDim.new(0.01, 0),
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
	}),
	v_u_28({
		["BackgroundTransparency"] = 1,
		["Text"] = "Rewards",
		["TextScaled"] = true,
		["Size"] = UDim2.fromScale(1, 0.24),
		v26({
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["Position"] = UDim2.fromScale(0.5, 1),
			["BackgroundTransparency"] = 0.3,
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Size"] = UDim2.new(0.9, 0, 0, 1),
			v27("lineTransparency")({})
		})
	}),
	[v19.Created] = function(p_u_46)
		-- upvalues: (copy) v_u_20, (copy) v_u_17, (copy) v_u_28
		local function v49()
			-- upvalues: (copy) p_u_46, (ref) v_u_20, (ref) v_u_17, (ref) v_u_28
			for _, v47 in p_u_46:GetChildren() do
				if v47:IsA("TextLabel") and v47.Text ~= "Rewards" then
					v47:Destroy()
				end
			end
			for _, v48 in v_u_20.rewards do
				v_u_17(p_u_46, v_u_28({
					["BackgroundTransparency"] = 1,
					["Text"] = ("- <font color=\"#%*\">%*</font>"):format((v48.color or Color3.new(1, 1, 1)):ToHex(), v48.text),
					["Size"] = UDim2.fromScale(0.95, 0.16),
					["TextXAlignment"] = Enum.TextXAlignment.Left,
					["TextScaled"] = true,
					["RichText"] = true
				}))
			end
		end
		v49()
		v_u_20("rewards"):Observe(v49)
	end
}
__set_list(v44, 1, {v45, v30(v50), v22({}), v25({}), v23({
	["Size"] = 0.05
})})
__set_list(v33, 1, {v34, v35, v43, v26(v44), v26({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.5,
	["Position"] = UDim2.fromScale(0.5, 0.157),
	["Size"] = UDim2.fromScale(0.9, 0.045),
	v_u_28({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0, 0.9),
		["TextScaled"] = true,
		["AutomaticSize"] = Enum.AutomaticSize.X,
		["Text"] = v_u_20("difficulty"):With(function(_, p51)
			return ("\226\152\133"):rep(p51)
		end),
		v27({
			["Rotation"] = 80,
			["Color"] = v_u_20("difficulty"):With(function(_, p52)
				if p52 == 1 then
					return ColorSequence.new(Color3.fromHex("#ffffff"), Color3.fromHex("#cacaca"))
				end
				if p52 == 2 then
					return ColorSequence.new(Color3.fromHex("#6bff89"), Color3.fromHex("#69b880"))
				end
				if p52 == 3 then
					return ColorSequence.new(Color3.fromHex("#5389ff"), Color3.fromHex("#a7e5ff"))
				end
				if p52 == 4 then
					return ColorSequence.new(Color3.fromHex("#ff3d3d"), Color3.fromHex("#ff6969"))
				end
				if p52 == 5 then
					return ColorSequence.new(Color3.fromHex("#bf65ff"), Color3.fromHex("#2fdcff"))
				end
			end)
		}),
		v25({
			["Color"] = Color3.new(),
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual
		})
	}),
	v27("lineTransparency")({})
}), v26({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.91),
	["Size"] = UDim2.fromScale(0.9, 0.07),
	v21({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.2375, 0.5),
		["Size"] = UDim2.fromScale(0.475, 1),
		["Text"] = "Accept",
		["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(69, 255, 81)),
		["Visible"] = v_u_20("accepted"):With(v15),
		[v19.Created] = function(p53)
			-- upvalues: (copy) v_u_20
			v_u_20.accept = p53
		end
	}),
	v21({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.7625, 0.5),
		["Size"] = UDim2.fromScale(0.475, 1),
		["Text"] = "Dismiss",
		["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(255, 70, 70)),
		[v19.Created] = function(p54)
			-- upvalues: (copy) v_u_20
			v_u_20.reject = p54
		end
	}),
	v21({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.2375, 0.5),
		["Size"] = UDim2.fromScale(0.475, 1),
		["Text"] = "Claim Rewards",
		["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(255, 221, 49)),
		["Visible"] = v_u_20("accepted"),
		["Disabled"] = v_u_20("completed"):With(v15),
		[v19.Created] = function(p55)
			-- upvalues: (copy) v_u_20
			v_u_20.claim = p55
		end
	})
}), v32({
	["AspectRatio"] = 0.623
}), v25({}), v22({}), v23({
	["Size"] = 0.015
})})
local v56 = v26(v33)
local v59 = v26({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.465, 0.05),
	["Visible"] = v_u_20("visible"),
	v21({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 0.4,
		["Position"] = UDim2.fromScale(0.95, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["Text"] = ">",
		["FontFace"] = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Bold),
		[v19.Created] = function(p57)
			-- upvalues: (copy) v_u_20
			p57.__object.SizeConstraint = Enum.SizeConstraint.RelativeYY
			v_u_20.next = p57
		end
	}),
	v21({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 0.4,
		["Position"] = UDim2.fromScale(0.05, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["Text"] = "<",
		["FontFace"] = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Bold),
		[v19.Created] = function(p58)
			-- upvalues: (copy) v_u_20
			p58.__object.SizeConstraint = Enum.SizeConstraint.RelativeYY
			v_u_20.prev = p58
		end
	})
})
v_u_17(v9.MainInterface, v26({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.87),
	["Size"] = UDim2.fromScale(0.4, 0.05),
	["Visible"] = v_u_20("visible"),
	v26({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.7, 1),
		v21({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.6, 1),
			["Text"] = "Exit",
			["GlobalColor3"] = ColorSequence.new(Color3.new(1, 1, 1)),
			["Callback"] = function(_)
				-- upvalues: (copy) v_u_20
				v_u_20.visible = false
			end
		})
	})
}))
v_u_17(v9.MainInterface, v59)
v_u_17(v9.MainInterface, v56)
v13.Window = v56
v13.Buttons = v59
v13.Store = v_u_20
return v13
