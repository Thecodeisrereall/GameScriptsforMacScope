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
local v_u_15 = require(v13:WaitForChild("PotionRecipesDB"))
local v_u_16 = require(v13:WaitForChild("PreviewModels"))
require(v13:WaitForChild("RarityDB"))
local v_u_17 = v2:WaitForChild("PotionRecipeList")
local v_u_18 = v2:WaitForChild("TierList")
local v19 = v2:WaitForChild("Packets")
local v_u_20 = require(v19:WaitForChild("PotionCrafting"))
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
v23(v12:WaitForChild("AuraLabel"))
local v40 = v23(v12:WaitForChild("TextButton"))
local v_u_41 = v23(script:WaitForChild("Recipe"))
local v_u_42 = v23(script:WaitForChild("EffectIcon"))
local v_u_43 = v_u_26.GetStore("RecipeStore")
local v_u_44 = v_u_9.Replica.WaitForReplica(v5)
local v_u_45 = {}
local v_u_46 = {}
local v_u_47 = {}
local v_u_48 = nil
local v_u_49 = ""
local v_u_50 = {
	["Ingredient"] = true,
	["Craft"] = true,
	["AutoAdd"] = true
}
local v_u_51 = {
	["Ingredient"] = nil,
	["Craft"] = nil,
	["AutoAdd"] = nil
}
local v_u_52 = {
	["Item"] = nil,
	["Connection"] = nil
}
local v_u_53 = {}
local v_u_54 = nil
local v_u_55 = nil
local v_u_56 = nil
local v_u_57 = nil
local v_u_58 = nil
local function v_u_63(p59)
	-- upvalues: (copy) v_u_42, (copy) v_u_25, (ref) v_u_58, (copy) v_u_53
	for _, v60 in p59 do
		local v61 = v_u_42({
			["EffectName"] = v60,
			["EffectDuration"] = 0,
			["SizeConstraint"] = Enum.SizeConstraint.RelativeXX
		})
		v_u_25(v_u_58, v61)
		local v62 = v_u_53
		table.insert(v62, v61)
	end
end
local function v_u_65()
	-- upvalues: (copy) v_u_52, (ref) v_u_55, (copy) v_u_65
	local v64
	if v_u_52.Item and v_u_52.Connection then
		if v_u_55:FindFirstChild("Model") then
			v_u_55:FindFirstChild("Model"):Destroy()
			v_u_52.Connection:Disconnect()
			v_u_52.Item = nil
			v_u_52.Connection = nil
			v64 = true
		else
			v64 = nil
		end
	elseif v_u_55:FindFirstChild("Text") then
		v_u_55:FindFirstChild("Text"):Destroy()
		v64 = nil
	else
		v64 = nil
	end
	if v64 == false then
		v_u_65()
	end
end
local function v_u_76()
	-- upvalues: (copy) v_u_65, (copy) v_u_45, (ref) v_u_48, (copy) v_u_16, (ref) v_u_55, (copy) v_u_52, (copy) v_u_3
	v_u_65()
	local v_u_66 = v_u_16:GetValue(v_u_45[v_u_48].PreviewModelName):Clone()
	local v67 = v_u_55:FindFirstChild("Camera")
	v_u_66.Name = "Model"
	v_u_66.Parent = v_u_55
	v67.CFrame = CFrame.lookAt((Vector3.new(0, 0.5, 1)).Unit * (v_u_66:GetExtentsSize().Magnitude + 0.5 - 0.75), Vector3.new(0, 0, 0))
	v67.CFrame = v67.CFrame * CFrame.new(Vector3.new(0, 0.175, 0))
	local v_u_68 = 0
	v_u_52.Item = v_u_48;
	(function()
		-- upvalues: (copy) v_u_66
		local v69 = v_u_66:GetPivot()
		local _ = CFrame.lookAt(Vector3.new(0, 0, 0), v69.LookVector) * CFrame.fromMatrix(Vector3.new(0, 0, 0), v69.RightVector, v69.UpVector)
		local function v72(p70)
			for _, v71 in p70:GetDescendants() do
				if v71:IsA("BasePart") and v71.Size == Vector3.new(1, 2, 1) then
					return v71
				end
			end
		end
		if v_u_66:IsA("Model") then
			v_u_66.PrimaryPart = v72(v_u_66) or v_u_66:FindFirstChildOfClass("Model").PrimaryPart
		end
		local v73 = CFrame.new(Vector3.new(0, 0, 0)) * CFrame.Angles(0, 3.141592653589793, 0)
		v_u_66:PivotTo(v73)
		return v73
	end)()
	if v_u_52.Connection then
		v_u_52.Connection:Disconnect()
	end
	v_u_52.Connection = v_u_3.RenderStepped:Connect(function(p74)
		-- upvalues: (ref) v_u_68, (copy) v_u_66
		v_u_68 = v_u_68 + p74 * 90
		if v_u_68 > 360 then
			v_u_68 = 0
		end
		local v75 = v_u_68
		v_u_66:PivotTo(CFrame.Angles(0, math.rad(v75), 0))
	end)
end
local v_u_95 = v27("PotionCrafting")({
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
				[v24.CreatedAsync] = function(p77)
					-- upvalues: (ref) v_u_55
					v_u_55 = p77
					local v78 = Instance.new("Camera")
					v78.Parent = p77
					p77.CurrentCamera = v78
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
					-- upvalues: (copy) v_u_44, (ref) v_u_48, (copy) v_u_9, (copy) v_u_45, (copy) v_u_4, (copy) v_u_47, (copy) v_u_46
					if v_u_44.Data.PotionCraftingProgress[v_u_48] then
						local v79 = v_u_45[v_u_48]
						for _, v80 in v79.Ingredients do
							if not v_u_44.Data.PotionCraftingProgress[v_u_48][v80[1]] then
								v_u_9.PlaySFX("Error", "UISounds")
								return
							end
							if v_u_44.Data.PotionCraftingProgress[v_u_48][v80[1]] < v80[2] then
								v_u_9.PlaySFX("Error", "UISounds")
								return
							end
						end
						v_u_9.PlaySFX("Click", "UISounds")
						if v_u_4.SendCraftRequest(v_u_48) then
							for _, v81 in v_u_47[v_u_48] do
								v81.__prop.CurrentProgress = 0
							end
							if v79.OneTimeCraft then
								v_u_46[v_u_48].__prop.Disabled = true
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
					-- upvalues: (copy) v_u_4, (ref) v_u_48, (copy) v_u_9, (copy) v_u_43, (copy) v_u_44
					if v_u_4.SendChangeAutoAddTargetRequest(v_u_48) then
						v_u_9.PlaySFX("Click", "UISounds")
						v_u_43.AutoAddTarget = v_u_44.Data.AutoAddTarget
					end
				end,
				v27("AutoAddEnabled")({
					["Size"] = UDim2.fromScale(1, 1),
					["BackgroundColor3"] = Color3.fromRGB(80, 255, 0),
					["BackgroundTransparency"] = 0.65,
					["Visible"] = v_u_43("AutoAddTarget"):With(function(_, p82)
						-- upvalues: (ref) v_u_48
						if v_u_48 then
							return p82 == v_u_48
						else
							return p82 == "Fortune Potion I"
						end
					end),
					[v24.CreatedAsync] = function(p83)
						-- upvalues: (copy) v_u_4, (copy) v_u_44
						v_u_4.AutoAddEnabled = p83
						if v_u_44.Data.AutoAddTarget == "Fortune Potion I" then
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
				[v24.CreatedAsync] = function(p84)
					-- upvalues: (ref) v_u_57
					v_u_57 = p84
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
				[v24.CreatedAsync] = function(p85)
					-- upvalues: (ref) v_u_58
					v_u_58 = p85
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
		})
	}),
	v27("Recipes")({
		["AnchorPoint"] = Vector2.new(1, 0),
		["Position"] = UDim2.fromScale(0.995, 0.09),
		["Size"] = UDim2.fromScale(0.6, 0.9),
		["BackgroundTransparency"] = 1,
		v27("RecipeItemGrid")({
			["Position"] = UDim2.fromScale(0, 0.065),
			["Size"] = UDim2.fromScale(1, 0.935),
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
				[v24.CreatedAsync] = function(p86)
					-- upvalues: (ref) v_u_56
					v_u_56 = p86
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
			["Position"] = UDim2.fromScale(0, 0),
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
				[v24.Prop("Text")] = function(_, p87)
					-- upvalues: (ref) v_u_49, (copy) v_u_26
					v_u_49 = p87
					v_u_26.GetObjects("PotionRecipe\n_"):Each(function(p88, _)
						-- upvalues: (ref) v_u_49
						if p88.Name:match("^PotionRecipe\n([%w%s%p]+)"):gsub("%s", ""):lower():find(v_u_49:gsub("%s", ""):lower()) then
							p88.Visible = true
						else
							p88.Visible = false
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
		})
	}),
	v30("Title")({
		["Size"] = UDim2.fromScale(1, 0.08),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Text"] = "Stella\'s Cauldron",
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
			[v24("MouseButton1Click")] = function(p89)
				-- upvalues: (copy) v_u_9
				v_u_9.PlaySFX("Click", "UISounds")
				p89.Parent.Parent.Visible = false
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
	v40("WatchADForDuplicationEffectPotion")({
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
				local v_u_90 = game:GetService("AdService")
				local v91, v92 = pcall(function()
					-- upvalues: (copy) v_u_90
					return v_u_90:GetAdAvailabilityNowAsync(Enum.AdFormat.RewardedVideo)
				end)
				if v91 and v92.AdAvailabilityResult == Enum.AdAvailabilityResult.IsAvailable then
					v_u_21.WatchAdRequest.send()
				else
					if v92.AdAvailabilityResult == Enum.AdAvailabilityResult.InternalError or v92.AdAvailabilityResult == Enum.AdAvailabilityResult.NoFill then
						v_u_9.Notify("AD Loading..", "Please try again later.", 5)
					elseif v92.AdAvailabilityResult == Enum.AdAvailabilityResult.DeviceIneligible then
						v_u_9.Notify("Device Ineligible", "Please try again with a different device.", 5)
					elseif v92.AdAvailabilityResult == Enum.AdAvailabilityResult.PlayerIneligible then
						v_u_9.Notify("Player Ineligible", "You are under 13 or in a blocked region.", 5)
					elseif v92.AdAvailabilityResult == Enum.AdAvailabilityResult.NoFill then
						v_u_9.Notify("No Fill", "There is no AD to show right now.", 5)
					else
						local v93 = v92 and v92.AdAvailabilityResult.Name or ""
						v_u_9.Notify("Could not find an AD ", v93 .. "; Please try again later.", 5)
					end
					v_u_4.ADButton.Visible = true
				end
			end
		end,
		[v24.CreatedAsync] = function(p94)
			-- upvalues: (copy) v_u_4
			v_u_4.ADButton = p94.__object
		end
	}),
	v38({})
})
v_u_25(v6, v_u_95)
v_u_43:Default("AutoAddTarget", v_u_44.Data.AutoAddTarget)
local function v_u_100(p96)
	-- upvalues: (copy) v_u_9, (ref) v_u_48, (ref) v_u_54, (copy) v_u_76, (copy) v_u_53, (copy) v_u_63, (copy) v_u_45, (ref) v_u_57, (copy) v_u_43, (copy) v_u_4
	v_u_9.PlaySFX("Click", "UISounds")
	v_u_48 = p96.Parent.Name:match("^PotionRecipe\n([%s%w%p]+)")
	if v_u_54 then
		task.cancel(v_u_54)
	end
	v_u_54 = task.spawn(v_u_76)
	for _, v97 in v_u_53 do
		v97:Destroy()
	end
	v_u_63(v_u_45[v_u_48].Buffs)
	for _, v98 in v_u_57:GetChildren() do
		if v98:IsA("Frame") then
			local v99, _ = v98.Name:match("^Ingredient\n([%s%w%p]+)\n([%s%w%p]+)")
			if v99 == v_u_48 then
				v98.Visible = true
			else
				v98.Visible = false
			end
		end
	end
	if v_u_48 == v_u_43.AutoAddTarget then
		v_u_4.AutoAddEnabled.Visible = true
	else
		v_u_4.AutoAddEnabled.Visible = false
	end
end
function v_u_4.Show()
	-- upvalues: (copy) v_u_22, (copy) v_u_95
	v_u_22.CloseAllWindows()
	v_u_95.Visible = true
end
function v_u_4.Disappear()
	-- upvalues: (copy) v_u_95
	v_u_95.Visible = false
end
function v_u_4.SendAddIngredientRequest(p101, p102, p103)
	-- upvalues: (copy) v_u_50, (copy) v_u_51, (copy) v_u_20, (copy) v_u_44
	if not v_u_50.Ingredient then
		return false
	end
	v_u_50.Ingredient = false
	v_u_51.Ingredient = coroutine.running()
	v_u_20.AddIngredients.send({
		["amount"] = p103,
		["ingredientName"] = p102,
		["recipeName"] = p101
	})
	local v104 = coroutine.yield()
	repeat
		task.wait()
	until v_u_44.Data.PotionCraftingProgress[p101] and v_u_44.Data.PotionCraftingProgress[p101][p102] == v104
	v_u_50.Ingredient = true
	return true, v104
end
function v_u_4.SendCraftRequest(p105)
	-- upvalues: (copy) v_u_50, (copy) v_u_51, (copy) v_u_20, (copy) v_u_44
	if not v_u_50.Craft then
		return false
	end
	v_u_50.Craft = false
	v_u_51.Craft = coroutine.running()
	v_u_20.Craft.send(p105)
	coroutine.yield()
	repeat
		task.wait()
	until not v_u_44.Data.PotionCraftingProgress[p105]
	v_u_50.Craft = true
	return true
end
function v_u_4.SendChangeAutoAddTargetRequest(p106)
	-- upvalues: (copy) v_u_50, (copy) v_u_51, (copy) v_u_20, (copy) v_u_44
	if not v_u_50.AutoAdd then
		return false
	end
	v_u_50.AutoAdd = false
	v_u_51.AutoAdd = coroutine.running()
	v_u_20.SetAutoAddTarget.send(p106)
	local v107 = coroutine.yield()
	repeat
		task.wait()
	until v_u_44.Data.AutoAddTarget == v107
	v_u_50.AutoAdd = true
	return true
end
v_u_20.AddIngredients.listen(function(p108)
	-- upvalues: (copy) v_u_51
	if v_u_51.Ingredient then
		task.defer(v_u_51.Ingredient, p108.amount)
		v_u_51.Ingredient = nil
	end
end)
v_u_20.Craft.listen(function(_)
	-- upvalues: (copy) v_u_51
	if v_u_51.Craft then
		task.defer(v_u_51.Craft, true)
		v_u_51.Craft = nil
	end
end)
v_u_20.SetAutoAddTarget.listen(function(p109)
	-- upvalues: (copy) v_u_51
	if v_u_51.AutoAdd then
		task.defer(v_u_51.AutoAdd, p109)
		v_u_51.AutoAdd = nil
	end
end)
local v_u_110 = v_u_56
local v_u_111 = v_u_57
local v_u_112 = v_u_48
local v_u_113 = v_u_49
local function v_u_125(p114)
	-- upvalues: (copy) v_u_9, (copy) v_u_18, (copy) v_u_44, (copy) v_u_14, (copy) v_u_4, (copy) v_u_47
	local v115, v116 = p114.Parent.Parent.Name:match("^Ingredient\n([%s%w%p]+)\n([%s%w%p]+)")
	local v117 = p114.Parent.AddAmount.Text
	local v118 = tonumber(v117)
	if not v118 or (v118 == (1 / 0) or (v118 == (0 / 0) or v118 < 1)) then
		v_u_9.PlaySFX("Error", "UISounds")
		return
	end
	if not v_u_18:FindFirstChild(v116) then
		if v_u_14:GetValueUnsafe(v116) and (not v_u_44.Data.Inventory[v116] or v_u_44.Data.Inventory[v116].Amount < v118) then
			v_u_9.PlaySFX("Error", "UISounds")
			return
		end
		::l21::
		v_u_9.PlaySFX("Click", "UISounds")
		local v119, v120 = v_u_4.SendAddIngredientRequest(v115, v116, v118)
		if v119 then
			v_u_47[v115][v116].__prop.CurrentProgress = v120
		end
		return
	end
	for _, v121 in v_u_44.Data.InventoryAuras do
		if v121.Name == v116 and not v121.Locked then
			v124 = true
			::l12::
			if not v124 then
				::l15::
				v_u_9.PlaySFX("Error", "UISounds")
				return
			end
			local v122 = 0
			for _, v123 in v_u_44.Data.InventoryAuras do
				if v123.Name == v116 and not v123.Locked then
					v122 = v122 + 1
				end
			end
			if v122 < v118 then
				goto l15
			end
			goto l21
		end
	end
	local v124 = false
	goto l12
end
repeat
	task.wait()
until #v_u_17:GetChildren() >= v_u_17:GetAttribute("Children")
for _, v126 in v_u_17:GetChildren() do
	local v127 = v126:GetAttribute("UnlockBy")
	if not v127 or table.find(v_u_44.Data.UnlockedRecipes, v127) then
		local v128 = v_u_15:GetValue(v126.Name)
		v_u_45[v126.Name] = v128
		local v129 = {
			["Name"] = ("PotionRecipe\n%*"):format(v128.RecipeName),
			["RecipeName"] = v128.RecipeName,
			["RecipeDisplayName"] = v128.DisplayName or v128.RecipeName,
			["RecipeNameColor3"] = v128.RecipeNameColor3,
			["RecipeDescription"] = v128.Description
		}
		local v130
		if v128.Tier then
			v130 = v128.Tier
		else
			v130 = nil
		end
		v129.RecipeTier = v130
		v129.LayoutOrder = v128.LayoutOrder
		local v131 = v128.OneTimeCraft
		if v131 then
			local v132 = v128.RecipeName
			if v_u_45[v132] then
				v131 = v_u_44.Data.Inventory[v132] and true or false
			else
				v131 = false
			end
		end
		v129.Disabled = v131
		v129.Visible = true
		v129.Click = v_u_100
		local v133 = v_u_41(v129)
		v_u_25(v_u_110, v133)
		v_u_46[v126.Name] = v133
		if v128.RecipeName == "Fortune Potion I" then
			v_u_48 = v128.RecipeName
			v_u_63(v128.Buffs)
			v_u_112 = v_u_48
		end
		for v134, v135 in v128.Ingredients do
			local v136 = {
				["Name"] = ("Ingredient\n%*\n%*"):format(v128.RecipeName, v135[1]),
				["IngredientName"] = v135[1],
				["IngredientDisplayName"] = v_u_14:GetValueUnsafe(v135[1]).DisplayName,
				["IngredientNameColor3"] = v_u_14:GetValueUnsafe(v135[1]).ItemNameColor3,
				["MaxProgress"] = v135[2]
			}
			local v137 = v128.RecipeName
			local v138 = v135[1]
			v136.CurrentProgress = not v_u_44.Data.PotionCraftingProgress[v137] and 0 or (not v_u_44.Data.PotionCraftingProgress[v137][v138] and 0 or v_u_44.Data.PotionCraftingProgress[v137][v138])
			v136.LayoutOrder = v134
			v136.Visible = v_u_112 == v128.RecipeName
			v136.Click = v_u_125
			local v139 = v_u_39(v136)
			v_u_25(v_u_111, v139)
			v_u_47[v126.Name] = v_u_47[v126.Name] or {}
			v_u_47[v126.Name][v135[1]] = v139
		end
	end
end
v_u_20.UnlockRecipe.listen(function(p140)
	-- upvalues: (copy) v_u_17, (copy) v_u_15, (copy) v_u_41, (copy) v_u_45, (copy) v_u_44, (copy) v_u_100, (copy) v_u_25, (ref) v_u_110, (copy) v_u_46, (copy) v_u_39, (copy) v_u_14, (ref) v_u_112, (copy) v_u_125, (ref) v_u_111, (copy) v_u_47, (copy) v_u_26, (ref) v_u_113
	for _, v141 in v_u_17:GetChildren() do
		if v141:GetAttribute("UnlockBy") == p140 then
			local v142 = v_u_15:GetValue(v141.Name)
			local v143 = v_u_41
			local v144 = {
				["Name"] = ("PotionRecipe\n%*"):format(v142.RecipeName),
				["RecipeName"] = v142.RecipeName,
				["RecipeDisplayName"] = v142.DisplayName or v142.RecipeName,
				["RecipeNameColor3"] = v142.RecipeNameColor3,
				["RecipeDescription"] = v142.Description,
				["RecipeTier"] = v142.Tier,
				["LayoutOrder"] = v142.LayoutOrder
			}
			local v145 = v142.OneTimeCraft
			if v145 then
				local v146 = v142.RecipeName
				if v_u_45[v146] then
					v145 = v_u_44.Data.Inventory[v146] and true or false
				else
					v145 = false
				end
			end
			v144.Disabled = v145
			v144.Visible = true
			v144.Click = v_u_100
			local v147 = v143(v144)
			v_u_25(v_u_110, v147)
			v_u_46[v141.Name] = v147
			v_u_45[v141.Name] = v142
			for v148, v149 in v142.Ingredients do
				local v150 = v_u_39
				local v151 = {
					["Name"] = ("Ingredient\n%*\n%*"):format(v142.RecipeName, v149[1]),
					["IngredientName"] = v149[1],
					["IngredientDisplayName"] = v_u_14:GetValueUnsafe(v149[1]).DisplayName,
					["IngredientNameColor3"] = v_u_14:GetValueUnsafe(v149[1]).ItemNameColor3,
					["MaxProgress"] = v149[2]
				}
				local v152 = v142.RecipeName
				local v153 = v149[1]
				v151.CurrentProgress = not v_u_44.Data.PotionCraftingProgress[v152] and 0 or (not v_u_44.Data.PotionCraftingProgress[v152][v153] and 0 or v_u_44.Data.PotionCraftingProgress[v152][v153])
				v151.LayoutOrder = v148
				v151.Visible = v_u_112 == v142.RecipeName
				v151.Click = v_u_125
				local v154 = v150(v151)
				v_u_25(v_u_111, v154)
				v_u_47[v141.Name] = v_u_47[v141.Name] or {}
				v_u_47[v141.Name][v149[1]] = v154
			end
		end
	end
	v_u_26.GetObjects("PotionRecipe\n_"):Each(function(p155, _)
		-- upvalues: (ref) v_u_113
		if p155.Name:match("^PotionRecipe\n([%w%s%p]+)"):gsub("%s", ""):lower():find(v_u_113:gsub("%s", ""):lower()) then
			p155.Visible = true
		else
			p155.Visible = false
		end
	end)
end)
v_u_20.AutoAdded.listen(function(p156)
	-- upvalues: (copy) v_u_47
	v_u_47[p156.recipeName][p156.ingredientName].__prop.CurrentProgress = p156.amount
end)
v_u_21.WatchAdResult.listen(function(p157)
	-- upvalues: (copy) v_u_9, (copy) v_u_4
	if p157[1] == false then
		v_u_9.Notify("AD play failed", p157[2], 5)
		v_u_4.ADButton.Visible = true
	end
end)
v_u_76()
v_u_26.AddObject("Window", v_u_95)
return v_u_4
