-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = Vector2.new(2048, 1154)
local v3 = v1:WaitForChild("Modules"):WaitForChild("UI")
local v4 = require(v3:WaitForChild("Quad"))
local v5 = v3:WaitForChild("Components")
local v6 = require(v5:WaitForChild("Corner"))
local v7 = require(v5:WaitForChild("Shadow"))
local v8 = require(script:WaitForChild("Header1"))
local v9 = require(script:WaitForChild("Header2"))
local v10 = require(script:WaitForChild("Context"))
local v11 = require(script:WaitForChild("ImageFrame"))
local v12 = v4.Class
local v13 = v4.Store
local v_u_14 = v4.Event
local v_u_15 = v4.Mount
local _ = v4.Style
local v16 = v12("UIStroke")
local v17 = v12("ImageLabel")
local v18 = v12("ScrollingFrame")
local v19 = v12("TextLabel")
local v20 = v12("Frame")
local v21 = v12("UIGradient")
v12("UIPadding")
local v22 = v12("UIListLayout")
local v23 = v12("UIAspectRatioConstraint")
v12(v6)
local v24 = v12(v7)
local v_u_25 = v12(v8)
local v_u_26 = v12(v9)
local v_u_27 = v12(v10)
local v_u_28 = v12(v11)
local v_u_29 = v13.GetStore("ChangeLogUIStore")
v16.Color = Color3.new(1, 1, 1)
v16.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v16.Thickness = 1.5
v16.Transparency = 0.5
v17.BackgroundColor3 = Color3.new()
v17.BorderSizePixel = 0
v19.TextColor3 = Color3.new(1, 1, 1)
v19.FontFace = v4.FontBold
v19.BorderSizePixel = 0
v19.BackgroundColor3 = Color3.new()
v20.BackgroundColor3 = Color3.new()
v20.BorderSizePixel = 0
v22.SortOrder = Enum.SortOrder.LayoutOrder
v_u_29.mainImage = "rbxassetid://120271407941902"
v_u_29.mainImageExists = false
v_u_29.updateName = "Update - Name"
function v_u_29.renderItems(p30)
	-- upvalues: (copy) v_u_29, (copy) v_u_15, (copy) v_u_25, (copy) v_u_14, (copy) v_u_26, (copy) v_u_27, (copy) v_u_28
	for _, v31 in v_u_29.itemHolder:GetChildren() do
		if v31:HasTag("render") then
			v31:Destroy()
		end
	end
	v_u_29.mainImageExists = p30.mainImage ~= nil
	v_u_29.mainImage = p30.mainImage or "rbxassetid://120271407941902"
	v_u_29.updateName = p30.updateName
	for v32, v33 in p30.items do
		if v33.type == "Header1" then
			v_u_15(v_u_29.itemHolder, v_u_25({
				["Text"] = v33.text,
				["Order"] = v32,
				[v_u_14.Created] = function(p34)
					p34.__object:AddTag("render")
				end
			}))
		elseif v33.type == "Header2" then
			v_u_15(v_u_29.itemHolder, v_u_26({
				["Text"] = v33.text,
				["Order"] = v32,
				[v_u_14.Created] = function(p35)
					p35.__object:AddTag("render")
				end
			}))
		elseif v33.type == "Context" then
			v_u_15(v_u_29.itemHolder, v_u_27({
				["Text"] = v33.text,
				["Order"] = v32,
				[v_u_14.Created] = function(p36)
					p36.__object:AddTag("render")
				end
			}))
		elseif v33.type == "Image" then
			v_u_15(v_u_29.itemHolder, v_u_28({
				["Image"] = v33.image,
				["Order"] = v32,
				[v_u_14.Created] = function(p37)
					p37.__object:AddTag("render")
				end
			}))
		end
	end
end
local v38 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(1, 1)
}
local v40 = {
	["BackgroundTransparency"] = 1,
	["TopImage"] = "rbxassetid://6938920238",
	["MidImage"] = "rbxassetid://6938920238",
	["BottomImage"] = "rbxassetid://6938920238",
	["ScrollBarThickness"] = 2,
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(1, 1),
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	["CanvasSize"] = UDim2.new(),
	["BorderSizePixel"] = 0,
	v22({
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
	}),
	v20({
		["AutomaticSize"] = Enum.AutomaticSize.Y,
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 1),
		["LayoutOrder"] = -2,
		["Visible"] = v_u_29("mainImageExists"),
		v23({
			["AspectRatio"] = 1.77
		}),
		v17({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.95, 0.9),
			["Image"] = v_u_29("mainImage"),
			v16({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual,
				["Color"] = Color3.new()
			}),
			v24({})
		})
	}),
	v20({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 0.665,
		["Size"] = UDim2.fromScale(0.9, 0.07),
		["LayoutOrder"] = -1,
		v21({
			["Transparency"] = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.2, 0.1),
				NumberSequenceKeypoint.new(0.5, 0),
				NumberSequenceKeypoint.new(0.8, 0.1),
				NumberSequenceKeypoint.new(1, 1)
			})
		}),
		v19({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 0.9),
			["Text"] = v_u_29("updateName"),
			["TextScaled"] = true,
			v16({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual,
				["Color"] = Color3.new()
			}),
			v21({
				["Rotation"] = 90,
				["Color"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(111, 111, 111)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(111, 111, 111)) })
			})
		}),
		v20({
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(1, 1),
			v20({
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Size"] = UDim2.new(1, 0, 0, 1),
				v21({
					["Transparency"] = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(0.2, 0.1),
						NumberSequenceKeypoint.new(0.5, 0),
						NumberSequenceKeypoint.new(0.8, 0.1),
						NumberSequenceKeypoint.new(1, 1)
					})
				})
			}),
			v20({
				["AnchorPoint"] = Vector2.new(0, 1),
				["Position"] = UDim2.fromScale(0, 1),
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Size"] = UDim2.new(1, 0, 0, 1),
				v21({
					["Transparency"] = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(0.2, 0.1),
						NumberSequenceKeypoint.new(0.5, 0),
						NumberSequenceKeypoint.new(0.8, 0.1),
						NumberSequenceKeypoint.new(1, 1)
					})
				})
			})
		})
	}),
	[v_u_14.Created] = function(p39)
		-- upvalues: (copy) v_u_29
		v_u_29.itemHolder = p39
	end
}
__set_list(v38, 1, {v18(v40), v16({
	["Thickness"] = 3,
	["Transparency"] = 0,
	["LineJoinMode"] = Enum.LineJoinMode.Miter,
	[v_u_14.Created] = function(p41)
		-- upvalues: (copy) v_u_2
		while task.wait(3) and p41.Parent do
			local v42 = workspace.CurrentCamera.ViewportSize
			local v43 = v42.X
			local v44 = v42.Y
			local v45 = math.min(v43, v44)
			local v46 = v_u_2
			local v47 = v46.X
			local v48 = v46.Y
			p41.Thickness = 3 * (v45 / math.min(v47, v48))
		end
	end
})})
v_u_29.mainWindow = v20(v38)
return v_u_29
