-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
game:GetService("TextService")
local v_u_4 = {}
local v5 = v1.LocalPlayer
local v6 = v5:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v7 = v2:WaitForChild("Modules")
local v8 = v7:WaitForChild("Utility")
local v_u_9 = require(v8)
local v10 = v7:WaitForChild("UI")
local v11 = v10:WaitForChild("Quad")
local v12 = v10:WaitForChild("Components")
local v13 = v2:WaitForChild("Storage")
local v_u_14 = require(v13:WaitForChild("ItemDB"))
local v_u_15 = require(v13:WaitForChild("RecipesDB"))
local v_u_16 = require(v13:WaitForChild("PreviewModels"))
require(v13:WaitForChild("RarityDB"))
local v_u_17 = v2:WaitForChild("RecipeList")
local v_u_18 = v2:WaitForChild("TierList")
local v19 = v2:WaitForChild("Packets")
local v_u_20 = require(v19:WaitForChild("Crafting"))
local v_u_21 = require(v19:WaitForChild("Global"))
local v_u_22 = require(v11)
local v23 = v_u_22.Class
local v24 = v_u_22.Event
local _ = v_u_22.Tween
local v_u_25 = v_u_22.Mount
local v_u_26 = v_u_22.Store
local _ = v_u_22.Style
local v27 = v23("Frame")
local v28 = v23("ScrollingFrame")
local v29 = v23("ViewportFrame")
local v30 = v23("TextLabel")
local v31 = v23("TextButton")
local v32 = v23("TextBox")
local v33 = v23("ImageLabel")
v23("ImageButton")
local v34 = v23("UIAspectRatioConstraint")
local v35 = v23("UIListLayout")
v23("UIGridLayout")
local v36 = v23("UIStroke")
v23("UIGradient")
local v37 = v23(v12:WaitForChild("Corner"))
local v38 = v23(v12:WaitForChild("Shadow"))
local v_u_39 = v23(v12:WaitForChild("Ingredient"))
local v_u_40 = v23(v12:WaitForChild("AuraLabel"))
local v41 = v23(v12:WaitForChild("TextButton"))
local v_u_42 = v23(script:WaitForChild("Recipe"))
local v_u_43 = v23(script:WaitForChild("EffectIcon"))
local v_u_44 = v_u_26.GetStore("RecipeStore")
local v_u_45 = v_u_9.Replica.WaitForReplica(v5)
local v_u_46 = {}
local v_u_47 = {}
local v_u_48 = {}
local v_u_49 = false
local v_u_50 = nil
local v_u_51 = "Gears"
local v_u_52 = ""
local v_u_53 = {
	["Ingredient"] = true,
	["Craft"] = true,
	["AutoAdd"] = true
}
local v_u_54 = {
	["Ingredient"] = nil,
	["Craft"] = nil,
	["AutoAdd"] = nil
}
local v_u_55 = {
	["Item"] = nil,
	["Connection"] = nil
}
local v_u_56 = {}
local v_u_57 = nil
local v_u_58 = nil
local v_u_59 = nil
local v_u_60 = nil
local v_u_61 = nil
local function v_u_66(p62)
	-- upvalues: (copy) v_u_43, (copy) v_u_25, (ref) v_u_60, (copy) v_u_56
	for _, v63 in p62 do
		local v64 = v_u_43({
			["EffectName"] = v63,
			["EffectDuration"] = 0,
			["SizeConstraint"] = Enum.SizeConstraint.RelativeXX
		})
		v_u_25(v_u_60, v64)
		local v65 = v_u_56
		table.insert(v65, v64)
	end
end
local function v_u_68()
	-- upvalues: (copy) v_u_55, (ref) v_u_57, (copy) v_u_68
	local v67
	if v_u_55.Item and v_u_55.Connection then
		if v_u_57:FindFirstChild("Model") then
			v_u_57:FindFirstChild("Model"):Destroy()
			v_u_55.Connection:Disconnect()
			v_u_55.Item = nil
			v_u_55.Connection = nil
			v67 = true
		else
			v67 = nil
		end
	elseif v_u_57:FindFirstChild("Text") then
		v_u_57:FindFirstChild("Text"):Destroy()
		v67 = nil
	else
		v67 = nil
	end
	if v67 == false then
		v_u_68()
	end
end
local function v_u_79()
	-- upvalues: (ref) v_u_49, (copy) v_u_68, (copy) v_u_46, (ref) v_u_50, (copy) v_u_16, (ref) v_u_57, (copy) v_u_55, (ref) v_u_51, (copy) v_u_3
	if not v_u_49 then
		v_u_49 = true
		v_u_68()
		local v_u_69 = v_u_16:GetValue(v_u_46[v_u_50].PreviewModelName):Clone()
		local v70 = v_u_57:FindFirstChild("Camera")
		v_u_69.Name = "Model"
		v_u_69.Parent = v_u_57
		v70.CFrame = CFrame.lookAt((Vector3.new(0, 0.5, 1)).Unit * (v_u_69:GetExtentsSize().Magnitude + 0.5 - 0.75), Vector3.new(0, 0, 0))
		v70.CFrame = v70.CFrame * CFrame.new(Vector3.new(0, 0.175, 0))
		local v_u_71 = 0
		v_u_55.Item = v_u_50;
		(function()
			-- upvalues: (ref) v_u_51, (copy) v_u_69
			if v_u_51 == "Gears" then
				local v72 = v_u_69:GetPivot()
				local _ = CFrame.lookAt(Vector3.new(0, 0, 0), v72.LookVector) * CFrame.fromMatrix(Vector3.new(0, 0, 0), v72.RightVector, v72.UpVector)
				local function v75(p73)
					for _, v74 in p73:GetDescendants() do
						if v74:IsA("BasePart") and v74.Size == Vector3.new(1, 2, 1) then
							return v74
						end
					end
				end
				if v_u_69:IsA("Model") then
					if #v_u_69:GetChildren() == 1 and not v_u_69:GetChildren()[1]:IsA("Model") then
						v_u_69.PrimaryPart = v_u_69:GetChildren()[1]
					else
						v_u_69.PrimaryPart = v75(v_u_69) or v_u_69:FindFirstChildOfClass("Model").PrimaryPart
					end
				end
				local v76 = CFrame.new(Vector3.new(0, 0, 0)) * CFrame.Angles(0, 3.141592653589793, 0)
				v_u_69:PivotTo(v76)
				return v76
			end
		end)()
		v_u_55.Connection = v_u_3.RenderStepped:Connect(function(p77)
			-- upvalues: (ref) v_u_71, (copy) v_u_69
			v_u_71 = v_u_71 + p77 * 90
			if v_u_71 > 360 then
				v_u_71 = 0
			end
			local v78 = v_u_71
			v_u_69:PivotTo(CFrame.Angles(0, math.rad(v78), 0))
		end)
		v_u_49 = false
	end
end
local function v_u_82(p80)
	-- upvalues: (copy) v_u_68, (copy) v_u_40, (copy) v_u_25, (ref) v_u_57
	v_u_68()
	local v81 = v_u_40({
		["Aura"] = p80,
		["Size"] = UDim2.fromScale(1, 1)
	})
	v81.__object.Name = "Text"
	v_u_25(v_u_57, v81)
end
local v_u_119 = v27("Crafting")({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.55),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false,
	v27("Index")({
		["Position"] = UDim2.fromScale(0.005, 0.09),
		["Size"] = UDim2.fromScale(0.385, 0.9),
		["BackgroundTransparency"] = 1,
		v27("ItemViewportHolder")({
			["Size"] = UDim2.fromScale(0.8424999999999999, 0.585),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			v29("ItemViewportFrame")({
				["AnchorPoint"] = Vector2.new(0.5),
				["Position"] = UDim2.fromScale(0.5, 0.05),
				["Size"] = UDim2.fromScale(0.9, 0.75),
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.8,
				v36({
					["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
					["Color"] = Color3.new(1, 1, 1),
					["Transparency"] = 0.5,
					["Thickness"] = 1.5
				}),
				v37({
					["Size"] = 0.05
				}),
				v38({}),
				[v24.CreatedAsync] = function(p83)
					-- upvalues: (ref) v_u_57
					v_u_57 = p83
					local v84 = Instance.new("Camera")
					v84.Parent = p83
					p83.CurrentCamera = v84
				end
			}),
			v31("CraftButton")({
				["AnchorPoint"] = Vector2.new(0, 0),
				["Position"] = UDim2.fromScale(0.1, 0.85),
				["Size"] = UDim2.fromScale(0.375, 0.11),
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.65,
				["Text"] = "Craft",
				["TextScaled"] = true,
				["TextColor3"] = Color3.new(1, 1, 1),
				["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
				v36({
					["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
					["Color"] = Color3.new(1, 1, 1),
					["Transparency"] = 0.5,
					["Thickness"] = 1.5
				}),
				v37({}),
				v38({}),
				[v24("MouseButton1Click")] = function(_)
					-- upvalues: (copy) v_u_45, (ref) v_u_50, (copy) v_u_9, (copy) v_u_46, (copy) v_u_4, (copy) v_u_48, (copy) v_u_47
					if v_u_45.Data.CraftingProgress[v_u_50] then
						local v85 = v_u_46[v_u_50]
						for _, v86 in v85.Ingredients do
							if not v_u_45.Data.CraftingProgress[v_u_50][v86[1]] then
								v_u_9.PlaySFX("Error", "UISounds")
								return
							end
							if v_u_45.Data.CraftingProgress[v_u_50][v86[1]] < v86[2] then
								v_u_9.PlaySFX("Error", "UISounds")
								return
							end
						end
						v_u_9.PlaySFX("Click", "UISounds")
						if v_u_4.SendCraftRequest(v_u_50) then
							for _, v87 in v_u_48[v_u_50] do
								v87.__prop.CurrentProgress = 0
							end
							if v85.OneTimeCraft then
								v_u_47[v_u_50].__prop.Disabled = true
							end
						end
					else
						v_u_9.PlaySFX("Error", "UISounds")
					end
				end
			}),
			v31("AutoAddButton")({
				["AnchorPoint"] = Vector2.new(1, 0),
				["Position"] = UDim2.fromScale(0.9, 0.85),
				["Size"] = UDim2.fromScale(0.375, 0.11),
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.65,
				["Text"] = "Auto",
				["TextScaled"] = true,
				["TextColor3"] = Color3.new(1, 1, 1),
				["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
				v36({
					["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
					["Color"] = Color3.new(1, 1, 1),
					["Transparency"] = 0.5,
					["Thickness"] = 1.5
				}),
				v37({
					["Size"] = 0.3
				}),
				v38({}),
				[v24("MouseButton1Click")] = function(_)
					-- upvalues: (copy) v_u_4, (ref) v_u_50, (copy) v_u_9, (copy) v_u_44, (copy) v_u_45
					if v_u_4.SendChangeAutoAddTargetRequest(v_u_50) then
						v_u_9.PlaySFX("Click", "UISounds")
						v_u_44.AutoAddTarget = v_u_45.Data.AutoAddTarget
					end
				end,
				v27("AutoAddEnabled")({
					["Size"] = UDim2.fromScale(1, 1),
					["BackgroundColor3"] = Color3.fromRGB(80, 255, 0),
					["BackgroundTransparency"] = 0.65,
					["Visible"] = v_u_44("AutoAddTarget"):With(function(_, p88)
						-- upvalues: (ref) v_u_50
						if v_u_50 then
							return p88 == v_u_50
						else
							return p88 == "Luck Glove"
						end
					end),
					[v24.CreatedAsync] = function(p89)
						-- upvalues: (copy) v_u_4, (copy) v_u_45
						v_u_4.AutoAddEnabled = p89
						if v_u_45.Data.AutoAddTarget == "Luck Glove" then
							v_u_4.AutoAddEnabled.Visible = true
						else
							v_u_4.AutoAddEnabled.Visible = false
						end
					end
				})
			}),
			v36({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
				["Color"] = Color3.new(1, 1, 1),
				["Transparency"] = 0.5,
				["Thickness"] = 1.5
			}),
			v37({
				["Size"] = 0.04
			})
		}),
		v27("IngredientsHolder")({
			["Position"] = UDim2.fromScale(0, 0.6),
			["Size"] = UDim2.fromScale(1, 0.4),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			v28("ScrollingFrame")({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(1, 0.95),
				["BackgroundTransparency"] = 1,
				["ClipsDescendants"] = true,
				["CanvasSize"] = UDim2.new(),
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["ScrollBarThickness"] = 0,
				v35("UIListLayout")({
					["Padding"] = UDim.new(0.05),
					["FillDirection"] = Enum.FillDirection.Vertical,
					["SortOrder"] = Enum.SortOrder.LayoutOrder,
					["HorizontalAlignment"] = Enum.HorizontalAlignment.Left,
					["VerticalAlignment"] = Enum.VerticalAlignment.Top
				}),
				[v24.CreatedAsync] = function(p90)
					-- upvalues: (ref) v_u_59
					v_u_59 = p90
				end
			}),
			v36({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
				["Color"] = Color3.new(1, 1, 1),
				["Transparency"] = 0.5,
				["Thickness"] = 1.5
			}),
			v37({
				["Size"] = 0.06
			})
		}),
		v27("Effects")({
			["Position"] = UDim2.fromScale(0.8574999999999999),
			["Size"] = UDim2.fromScale(0.1425, 0.585),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			v27({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(1, 1) - UDim2.fromOffset(10, 10),
				["BackgroundTransparency"] = 1,
				v35({
					["Padding"] = UDim.new(0, 2),
					["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
				}),
				[v24.CreatedAsync] = function(p91)
					-- upvalues: (ref) v_u_60
					v_u_60 = p91
				end
			}),
			v36({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
				["Color"] = Color3.new(1, 1, 1),
				["Transparency"] = 0.5,
				["Thickness"] = 1.5
			}),
			v37({
				["Size"] = 0.04
			}),
			v38({})
		}),
		v27("EffectsFrameDisabled")({
			["Position"] = UDim2.fromScale(0.8574999999999999),
			["Size"] = UDim2.fromScale(0.1425, 0.585),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.4,
			["Visible"] = false,
			[v24.CreatedAsync] = function(p92)
				-- upvalues: (ref) v_u_61
				v_u_61 = p92
			end
		})
	}),
	v27("Recipes")({
		["AnchorPoint"] = Vector2.new(1, 0),
		["Position"] = UDim2.fromScale(0.995, 0.09),
		["Size"] = UDim2.fromScale(0.6, 0.9),
		["BackgroundTransparency"] = 1,
		v27("RecipeItemGrid")({
			["Position"] = UDim2.fromScale(0, 0.13),
			["Size"] = UDim2.fromScale(1, 0.87),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			v28("RecipeItemGridScrollingFrame")({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(1.05, 0.96),
				["BackgroundTransparency"] = 1,
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["ScrollBarThickness"] = 0,
				v35({
					["FillDirection"] = Enum.FillDirection.Vertical,
					["SortOrder"] = Enum.SortOrder.LayoutOrder,
					["HorizontalAlignment"] = Enum.HorizontalAlignment.Left,
					["VerticalAlignment"] = Enum.VerticalAlignment.Top
				}),
				[v24.CreatedAsync] = function(p93)
					-- upvalues: (ref) v_u_58
					v_u_58 = p93
				end
			}),
			v36({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
				["Color"] = Color3.new(1, 1, 1),
				["Transparency"] = 0.5,
				["Thickness"] = 1.5
			}),
			v37({
				["Size"] = 0.026
			}),
			v38({})
		}),
		v27("Search")({
			["Position"] = UDim2.fromScale(0, 0.065),
			["Size"] = UDim2.fromScale(1, 0.05),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			v32("SearchContent")({
				["AnchorPoint"] = Vector2.new(0, 0.5),
				["Position"] = UDim2.fromScale(0.05, 0.5),
				["Size"] = UDim2.fromScale(0.95, 0.8),
				["BackgroundTransparency"] = 1,
				["Text"] = "",
				["PlaceholderText"] = "Search...",
				["TextScaled"] = true,
				["TextColor3"] = Color3.new(1, 1, 1),
				["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
				["TextXAlignment"] = Enum.TextXAlignment.Left,
				[v24.Prop("Text")] = function(_, p94)
					-- upvalues: (ref) v_u_52, (copy) v_u_26, (copy) v_u_46, (ref) v_u_51
					v_u_52 = p94
					v_u_26.GetObjects("Recipe\n_"):Each(function(p95, _)
						-- upvalues: (ref) v_u_52, (ref) v_u_46, (ref) v_u_51
						local v96 = p95.Name:match("^Recipe\n([%w%s%p]+)")
						if v96:gsub("%s", ""):lower():find(v_u_52:gsub("%s", ""):lower()) then
							local v97 = v_u_46[v96]
							local v98
							if v97 then
								if v_u_51 == "Gears" then
									v98 = v97.Type == "Gear"
								elseif v_u_51 == "Items" then
									v98 = v97.Type == "Item" and true or v97.Type == "Bank"
								elseif v_u_51 == "Auras" then
									v98 = v97.Type == "Aura"
								else
									v98 = false
								end
							else
								v98 = false
							end
							p95.Visible = v98
						else
							p95.Visible = false
						end
					end)
				end
			}),
			v33("Icon")({
				["AnchorPoint"] = Vector2.new(0, 0.5),
				["Position"] = UDim2.fromScale(0.01, 0.5),
				["Size"] = UDim2.fromScale(0.9, 0.9),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["BackgroundTransparency"] = 1,
				["Image"] = "rbxassetid://6031154871"
			}),
			v36({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
				["Color"] = Color3.new(1, 1, 1),
				["Transparency"] = 0.5,
				["Thickness"] = 1.5
			}),
			v37({
				["Size"] = 0.3
			}),
			v38({})
		}),
		v31("GearsTab")({
			["Size"] = UDim2.fromScale(0.32, 0.05),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Text"] = "Gears",
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
			v36({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
				["Color"] = Color3.new(1, 1, 1),
				["Transparency"] = 0.5,
				["Thickness"] = 1.5
			}),
			v37({
				["Size"] = 0.3
			}),
			v38({}),
			[v24("MouseButton1Click")] = function(_)
				-- upvalues: (copy) v_u_9, (ref) v_u_51, (copy) v_u_26, (ref) v_u_52, (copy) v_u_46
				v_u_9.PlaySFX("Click", "UISounds")
				v_u_51 = "Gears"
				v_u_26.GetObjects("Recipe\n_"):Each(function(p99, _)
					-- upvalues: (ref) v_u_52, (ref) v_u_46, (ref) v_u_51
					local v100 = p99.Name:match("^Recipe\n([%w%s%p]+)")
					if v100:gsub("%s", ""):lower():find(v_u_52:gsub("%s", ""):lower()) then
						local v101 = v_u_46[v100]
						local v102
						if v101 then
							if v_u_51 == "Gears" then
								v102 = v101.Type == "Gear"
							elseif v_u_51 == "Items" then
								v102 = v101.Type == "Item" and true or v101.Type == "Bank"
							elseif v_u_51 == "Auras" then
								v102 = v101.Type == "Aura"
							else
								v102 = false
							end
						else
							v102 = false
						end
						p99.Visible = v102
					else
						p99.Visible = false
					end
				end)
			end
		}),
		v31("AurasTab")({
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["Position"] = UDim2.fromScale(0.5, 0),
			["Size"] = UDim2.fromScale(0.32, 0.05),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Text"] = "Auras",
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
			v36({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
				["Color"] = Color3.new(1, 1, 1),
				["Transparency"] = 0.5,
				["Thickness"] = 1.5
			}),
			v37({
				["Size"] = 0.3
			}),
			v38({}),
			[v24("MouseButton1Click")] = function(_)
				-- upvalues: (copy) v_u_9, (ref) v_u_51, (copy) v_u_26, (ref) v_u_52, (copy) v_u_46, (copy) v_u_56
				v_u_9.PlaySFX("Click", "UISounds")
				v_u_51 = "Auras"
				v_u_26.GetObjects("Recipe\n_"):Each(function(p103, _)
					-- upvalues: (ref) v_u_52, (ref) v_u_46, (ref) v_u_51
					local v104 = p103.Name:match("^Recipe\n([%w%s%p]+)")
					if v104:gsub("%s", ""):lower():find(v_u_52:gsub("%s", ""):lower()) then
						local v105 = v_u_46[v104]
						local v106
						if v105 then
							if v_u_51 == "Gears" then
								v106 = v105.Type == "Gear"
							elseif v_u_51 == "Items" then
								v106 = v105.Type == "Item" and true or v105.Type == "Bank"
							elseif v_u_51 == "Auras" then
								v106 = v105.Type == "Aura"
							else
								v106 = false
							end
						else
							v106 = false
						end
						p103.Visible = v106
					else
						p103.Visible = false
					end
				end)
				for _, v107 in v_u_56 do
					v107:Destroy()
				end
			end
		}),
		v31("ItemsTab")({
			["AnchorPoint"] = Vector2.new(1, 0),
			["Position"] = UDim2.fromScale(1, 0),
			["Size"] = UDim2.fromScale(0.32, 0.05),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Text"] = "Items",
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
			v36({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
				["Color"] = Color3.new(1, 1, 1),
				["Transparency"] = 0.5,
				["Thickness"] = 1.5
			}),
			v37({
				["Size"] = 0.3
			}),
			v38({}),
			[v24("MouseButton1Click")] = function(_)
				-- upvalues: (copy) v_u_9, (ref) v_u_51, (copy) v_u_26, (ref) v_u_52, (copy) v_u_46, (copy) v_u_56
				v_u_9.PlaySFX("Click", "UISounds")
				v_u_51 = "Items"
				v_u_26.GetObjects("Recipe\n_"):Each(function(p108, _)
					-- upvalues: (ref) v_u_52, (ref) v_u_46, (ref) v_u_51
					local v109 = p108.Name:match("^Recipe\n([%w%s%p]+)")
					if v109:gsub("%s", ""):lower():find(v_u_52:gsub("%s", ""):lower()) then
						local v110 = v_u_46[v109]
						local v111
						if v110 then
							if v_u_51 == "Gears" then
								v111 = v110.Type == "Gear"
							elseif v_u_51 == "Items" then
								v111 = v110.Type == "Item" and true or v110.Type == "Bank"
							elseif v_u_51 == "Auras" then
								v111 = v110.Type == "Aura"
							else
								v111 = false
							end
						else
							v111 = false
						end
						p108.Visible = v111
					else
						p108.Visible = false
					end
				end)
				for _, v112 in v_u_56 do
					v112:Destroy()
				end
			end
		})
	}),
	v30("Title")({
		["Size"] = UDim2.fromScale(1, 0.08),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Text"] = "Jake\'s workshop",
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		v31("Close")({
			["Position"] = UDim2.fromScale(0.95),
			["Size"] = UDim2.fromScale(1, 1),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["BackgroundTransparency"] = 1,
			["Text"] = "X",
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
			[v24("MouseButton1Click")] = function(p113)
				-- upvalues: (copy) v_u_9
				v_u_9.PlaySFX("Click", "UISounds")
				p113.Parent.Parent.Visible = false
			end
		}),
		v36({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5
		}),
		v37({
			["Size"] = 0.25
		})
	}),
	v34({
		["AspectRatio"] = 1.823
	}),
	v36({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v41("WatchADForDuplicationEffect")({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Position"] = UDim2.fromScale(0.5, 1.02),
		["Size"] = UDim2.fromScale(0.95, 0.05),
		["Text"] = "Watch AD for 1 hour duplication effect (3% chance to duplicate 1/50,000> ingredients added by AUTO)",
		["Color"] = ColorSequence.new(Color3.fromHex("a9e8ff"), Color3.fromHex("5cbeff")),
		["Visible"] = false,
		["Callback"] = function()
			-- upvalues: (copy) v_u_4, (copy) v_u_21, (copy) v_u_9
			if v_u_4.ADButton.Visible == false then
				return
			else
				v_u_4.ADButton.Visible = false
				local v_u_114 = game:GetService("AdService")
				local v115, v116 = pcall(function()
					-- upvalues: (copy) v_u_114
					return v_u_114:GetAdAvailabilityNowAsync(Enum.AdFormat.RewardedVideo)
				end)
				if v115 and v116.AdAvailabilityResult == Enum.AdAvailabilityResult.IsAvailable then
					v_u_21.WatchAdRequest.send()
				else
					if v116.AdAvailabilityResult == Enum.AdAvailabilityResult.InternalError or v116.AdAvailabilityResult == Enum.AdAvailabilityResult.NoFill then
						v_u_9.Notify("AD Loading..", "Please try again later.", 5)
					elseif v116.AdAvailabilityResult == Enum.AdAvailabilityResult.DeviceIneligible then
						v_u_9.Notify("Device Ineligible", "Please try again with a different device.", 5)
					elseif v116.AdAvailabilityResult == Enum.AdAvailabilityResult.PlayerIneligible then
						v_u_9.Notify("Player Ineligible", "You are under 13 or in a blocked region.", 5)
					elseif v116.AdAvailabilityResult == Enum.AdAvailabilityResult.NoFill then
						v_u_9.Notify("No Fill", "There is no AD to show right now.", 5)
					else
						local v117 = v116 and v116.AdAvailabilityResult.Name or ""
						v_u_9.Notify("Could not find an AD ", v117 .. "; Please try again later.", 5)
					end
					v_u_4.ADButton.Visible = true
				end
			end
		end,
		[v24.CreatedAsync] = function(p118)
			-- upvalues: (copy) v_u_4
			v_u_4.ADButton = p118.__object
		end
	}),
	v38({})
})
v_u_25(v6, v_u_119)
v_u_44:Default("AutoAddTarget", v_u_45.Data.AutoAddTarget)
local function v_u_124(p120)
	-- upvalues: (copy) v_u_9, (ref) v_u_50, (copy) v_u_46, (copy) v_u_82, (ref) v_u_61, (copy) v_u_79, (copy) v_u_56, (copy) v_u_66, (ref) v_u_59, (copy) v_u_44, (copy) v_u_4
	v_u_9.PlaySFX("Click", "UISounds")
	v_u_50 = p120.Parent.Name:match("^Recipe\n([%s%w%p]+)")
	if v_u_46[v_u_50].Type == "Aura" then
		task.spawn(v_u_82, v_u_46[v_u_50].RecipeName)
		v_u_61.Visible = true
	elseif v_u_46[v_u_50].Type == "Item" or (v_u_46[v_u_50].Type == "Gear" or v_u_46[v_u_50].Type == "Bank") then
		task.spawn(v_u_79)
		if v_u_46[v_u_50].Type == "Gear" then
			v_u_61.Visible = false
			for _, v121 in v_u_56 do
				v121:Destroy()
			end
			v_u_66(v_u_46[v_u_50].Buffs)
		else
			v_u_61.Visible = true
		end
	end
	for _, v122 in v_u_59:GetChildren() do
		if v122:IsA("Frame") then
			local v123, _ = v122.Name:match("^Ingredient\n([%s%w%p]+)\n([%s%w%p]+)")
			if v123 == v_u_50 then
				v122.Visible = true
			else
				v122.Visible = false
			end
		end
	end
	if v_u_50 == v_u_44.AutoAddTarget then
		v_u_4.AutoAddEnabled.Visible = true
	else
		v_u_4.AutoAddEnabled.Visible = false
	end
end
function v_u_4.Show()
	-- upvalues: (copy) v_u_22, (copy) v_u_119
	v_u_22.CloseAllWindows()
	v_u_119.Visible = true
end
function v_u_4.Disappear()
	-- upvalues: (copy) v_u_119
	v_u_119.Visible = false
end
function v_u_4.SendAddIngredientRequest(p125, p126, p127)
	-- upvalues: (copy) v_u_53, (copy) v_u_54, (copy) v_u_20, (copy) v_u_45
	if not v_u_53.Ingredient then
		return false
	end
	v_u_53.Ingredient = false
	v_u_54.Ingredient = coroutine.running()
	v_u_20.AddIngredients.send({
		["amount"] = p127,
		["ingredientName"] = p126,
		["recipeName"] = p125
	})
	local v128 = coroutine.yield()
	repeat
		task.wait()
	until v_u_45.Data.CraftingProgress[p125] and v_u_45.Data.CraftingProgress[p125][p126] == v128
	v_u_53.Ingredient = true
	return true, v128
end
function v_u_4.SendCraftRequest(p129)
	-- upvalues: (copy) v_u_53, (copy) v_u_54, (copy) v_u_20, (copy) v_u_45
	if not v_u_53.Craft then
		return false
	end
	v_u_53.Craft = false
	v_u_54.Craft = coroutine.running()
	v_u_20.Craft.send(p129)
	coroutine.yield()
	repeat
		task.wait()
	until not v_u_45.Data.CraftingProgress[p129]
	v_u_53.Craft = true
	return true
end
function v_u_4.SendChangeAutoAddTargetRequest(p130)
	-- upvalues: (copy) v_u_53, (copy) v_u_54, (copy) v_u_20, (copy) v_u_45
	if not v_u_53.AutoAdd then
		return false
	end
	v_u_53.AutoAdd = false
	v_u_54.AutoAdd = coroutine.running()
	v_u_20.SetAutoAddTarget.send(p130)
	local v131 = coroutine.yield()
	repeat
		task.wait()
	until v_u_45.Data.AutoAddTarget == v131
	v_u_53.AutoAdd = true
	return true
end
v_u_20.AddIngredients.listen(function(p132)
	-- upvalues: (copy) v_u_54
	if v_u_54.Ingredient then
		task.defer(v_u_54.Ingredient, p132.amount)
		v_u_54.Ingredient = nil
	end
end)
v_u_20.Craft.listen(function(_)
	-- upvalues: (copy) v_u_54
	if v_u_54.Craft then
		task.defer(v_u_54.Craft, true)
		v_u_54.Craft = nil
	end
end)
v_u_20.SetAutoAddTarget.listen(function(p133)
	-- upvalues: (copy) v_u_54
	if v_u_54.AutoAdd then
		task.defer(v_u_54.AutoAdd, p133)
		v_u_54.AutoAdd = nil
	end
end)
local v_u_134 = v_u_58
local v_u_135 = v_u_52
local v_u_136 = v_u_59
local v_u_137 = v_u_50
local function v_u_149(p138)
	-- upvalues: (copy) v_u_9, (copy) v_u_18, (copy) v_u_45, (copy) v_u_14, (copy) v_u_4, (copy) v_u_48
	local v139, v140 = p138.Parent.Parent.Name:match("^Ingredient\n([%s%w%p]+)\n([%s%w%p]+)")
	local v141 = p138.Parent.AddAmount.Text
	local v142 = tonumber(v141)
	if not v142 or (v142 == (1 / 0) or (v142 == (0 / 0) or v142 < 1)) then
		v_u_9.PlaySFX("Error", "UISounds")
		return
	end
	if not v_u_18:FindFirstChild(v140) and v140 ~= "Eclipse" then
		if v_u_14:GetValueUnsafe(v140) and (not v_u_45.Data.Inventory[v140] or v_u_45.Data.Inventory[v140].Amount < v142) then
			v_u_9.PlaySFX("Error", "UISounds")
			return
		end
		::l22::
		v_u_9.PlaySFX("Click", "UISounds")
		local v143, v144 = v_u_4.SendAddIngredientRequest(v139, v140, v142)
		if v143 then
			v_u_48[v139][v140].__prop.CurrentProgress = v144
		end
		return
	end
	for _, v145 in v_u_45.Data.InventoryAuras do
		if v145.Name == v140 and not v145.Locked then
			v148 = true
			::l13::
			if not v148 then
				::l16::
				v_u_9.PlaySFX("Error", "UISounds")
				return
			end
			local v146 = 0
			for _, v147 in v_u_45.Data.InventoryAuras do
				if v147.Name == v140 and not v147.Locked then
					v146 = v146 + 1
				end
			end
			if v146 < v142 then
				goto l16
			end
			goto l22
		end
	end
	local v148 = false
	goto l13
end
repeat
	task.wait()
until #v_u_17:GetChildren() >= v_u_17:GetAttribute("Children")
for _, v150 in v_u_17:GetChildren() do
	local v151 = v150:GetAttribute("UnlockBy")
	if not v151 or table.find(v_u_45.Data.UnlockedRecipes, v151) then
		local v152 = v_u_15:GetValue(v150.Name)
		v_u_46[v150.Name] = v152
		local v153 = {
			["Name"] = ("Recipe\n%*"):format(v152.RecipeName),
			["RecipeName"] = v152.RecipeName,
			["RecipeDisplayName"] = v152.DisplayName or v152.RecipeName,
			["RecipeNameColor3"] = v152.RecipeNameColor3,
			["RecipeDescription"] = v152.Description
		}
		local v154
		if v152.Tier then
			v154 = v152.Tier
		else
			v154 = nil
		end
		v153.RecipeTier = v154
		local v155 = v152.Tier
		local v156 = v152.LayoutOrder
		if v155 then
			local v157 = string.match(v155, "[tT]%-(%d+)")
			if v157 then
				v156 = tonumber(v157) * 100 + v156
			else
				v156 = v156 or 0
			end
		end
		v153.LayoutOrder = v156
		local v158 = v152.OneTimeCraft
		local v159
		if v158 then
			local v160 = v152.RecipeName
			local v161 = v_u_46[v160]
			if v161 then
				if v161.Type ~= "Aura" then
					if v161.Type == "Item" or v161.Type == "Gear" then
						v158 = v_u_45.Data.Inventory[v160] and true or false
						v159 = v_u_42
					elseif v161.Type == "Bank" then
						v158 = v_u_45.Data.BankEnabled
						v159 = v_u_42
					else
						v159 = v_u_42
						v158 = nil
					end
					goto l20
				end
				v159 = v_u_42
				for _, v162 in v_u_45.Data.InventoryAuras do
					if v162.Name == v160 then
						v158 = true
						goto l20
					end
				end
				v158 = false
				goto l20
			end
			v159 = v_u_42
			v158 = false
		else
			v159 = v_u_42
		end
		::l20::
		v153.Disabled = v158
		v153.Visible = v152.Type == v_u_51:gsub(".$", "")
		v153.Click = v_u_124
		local v163 = v159(v153)
		v_u_25(v_u_134, v163)
		v_u_47[v150.Name] = v163
		if v152.RecipeName == "Luck Glove" then
			v_u_50 = v152.RecipeName
			v_u_66(v152.Buffs)
			v_u_137 = v_u_50
		end
		for v164, v165 in v152.Ingredients do
			local v166 = {
				["Name"] = ("Ingredient\n%*\n%*"):format(v152.RecipeName, v165[1]),
				["IngredientName"] = v165[1],
				["IngredientDisplayName"] = v_u_14:GetValueUnsafe(v165[1]).DisplayName,
				["IngredientNameColor3"] = v_u_14:GetValueUnsafe(v165[1]).ItemNameColor3,
				["MaxProgress"] = v165[2]
			}
			local v167 = v152.RecipeName
			local v168 = v165[1]
			v166.CurrentProgress = not v_u_45.Data.CraftingProgress[v167] and 0 or (not v_u_45.Data.CraftingProgress[v167][v168] and 0 or v_u_45.Data.CraftingProgress[v167][v168])
			v166.LayoutOrder = v164
			v166.Visible = v_u_137 == v152.RecipeName
			v166.Click = v_u_149
			local v169 = v_u_39(v166)
			v_u_25(v_u_136, v169)
			v_u_48[v150.Name] = v_u_48[v150.Name] or {}
			v_u_48[v150.Name][v165[1]] = v169
		end
	end
end
v_u_20.UnlockRecipe.listen(function(p170)
	-- upvalues: (copy) v_u_17, (copy) v_u_15, (copy) v_u_42, (copy) v_u_46, (copy) v_u_45, (ref) v_u_51, (copy) v_u_124, (copy) v_u_25, (ref) v_u_134, (copy) v_u_47, (copy) v_u_39, (copy) v_u_14, (ref) v_u_137, (copy) v_u_149, (ref) v_u_136, (copy) v_u_48, (copy) v_u_26, (ref) v_u_135
	for _, v171 in v_u_17:GetChildren() do
		if v171:GetAttribute("UnlockBy") == p170 then
			local v172 = v_u_15:GetValue(v171.Name)
			local v173 = v_u_42
			local v174 = {
				["Name"] = ("Recipe\n%*"):format(v172.RecipeName),
				["RecipeName"] = v172.RecipeName,
				["RecipeDisplayName"] = v172.DisplayName or v172.RecipeName,
				["RecipeNameColor3"] = v172.RecipeNameColor3,
				["RecipeDescription"] = v172.Description,
				["RecipeTier"] = v172.Tier
			}
			local v175 = v172.Tier
			local v176 = v172.LayoutOrder
			if v175 then
				local v177 = string.match(v175, "[tT]%-(%d+)")
				v176 = not v177 and (v176 or 0) or tonumber(v177) * 100 + v176
			end
			v174.LayoutOrder = v176
			local v178 = v172.OneTimeCraft
			if v178 then
				local v179 = v172.RecipeName
				local v180 = v_u_46[v179]
				if v180 then
					if v180.Type ~= "Aura" then
						if v180.Type == "Item" or v180.Type == "Gear" then
							v178 = v_u_45.Data.Inventory[v179] and true or false
						elseif v180.Type == "Bank" then
							v178 = v_u_45.Data.BankEnabled
						else
							v178 = nil
						end
						goto l12
					end
					for _, v181 in v_u_45.Data.InventoryAuras do
						if v181.Name == v179 then
							v178 = true
							goto l12
						end
					end
					v178 = false
					goto l12
				end
				v178 = false
			end
			::l12::
			v174.Disabled = v178
			v174.Visible = v172.Type == v_u_51:gsub(".$", "")
			v174.Click = v_u_124
			local v182 = v173(v174)
			v_u_25(v_u_134, v182)
			v_u_47[v171.Name] = v182
			v_u_46[v171.Name] = v172
			for v183, v184 in v172.Ingredients do
				local v185 = v_u_39
				local v186 = {
					["Name"] = ("Ingredient\n%*\n%*"):format(v172.RecipeName, v184[1]),
					["IngredientName"] = v184[1],
					["IngredientDisplayName"] = v_u_14:GetValueUnsafe(v184[1]).DisplayName,
					["IngredientNameColor3"] = v_u_14:GetValueUnsafe(v184[1]).ItemNameColor3,
					["MaxProgress"] = v184[2]
				}
				local v187 = v172.RecipeName
				local v188 = v184[1]
				v186.CurrentProgress = not v_u_45.Data.CraftingProgress[v187] and 0 or (not v_u_45.Data.CraftingProgress[v187][v188] and 0 or v_u_45.Data.CraftingProgress[v187][v188])
				v186.LayoutOrder = v183
				v186.Visible = v_u_137 == v172.RecipeName
				v186.Click = v_u_149
				local v189 = v185(v186)
				v_u_25(v_u_136, v189)
				v_u_48[v171.Name] = v_u_48[v171.Name] or {}
				v_u_48[v171.Name][v184[1]] = v189
			end
		end
	end
	v_u_26.GetObjects("Recipe\n_"):Each(function(p190, _)
		-- upvalues: (ref) v_u_135, (ref) v_u_46, (ref) v_u_51
		local v191 = p190.Name:match("^Recipe\n([%w%s%p]+)")
		if v191:gsub("%s", ""):lower():find(v_u_135:gsub("%s", ""):lower()) then
			local v192 = v_u_46[v191]
			local v193
			if v192 then
				if v_u_51 == "Gears" then
					v193 = v192.Type == "Gear"
				elseif v_u_51 == "Items" then
					v193 = v192.Type == "Item" and true or v192.Type == "Bank"
				elseif v_u_51 == "Auras" then
					v193 = v192.Type == "Aura"
				else
					v193 = false
				end
			else
				v193 = false
			end
			p190.Visible = v193
		else
			p190.Visible = false
		end
	end)
end)
v_u_20.AutoAdded.listen(function(p194)
	-- upvalues: (copy) v_u_48
	v_u_48[p194.recipeName][p194.ingredientName].__prop.CurrentProgress = p194.amount
end)
v_u_21.WatchAdResult.listen(function(p195)
	-- upvalues: (copy) v_u_9, (copy) v_u_4
	if p195[1] == false then
		v_u_9.Notify("AD play failed", p195[2], 5)
		v_u_4.ADButton.Visible = true
	end
end)
function v_u_4.getSelectedRecipe(_)
	-- upvalues: (ref) v_u_137
	return v_u_137
end
function v_u_4.getIngredientsScrollingFrame(_)
	-- upvalues: (ref) v_u_136
	return v_u_136
end
v_u_79()
v_u_26.AddObject("Window", v_u_119)
return v_u_4
