-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
local v3 = {}
local v_u_4 = v1.LocalPlayer
local v5 = v2:WaitForChild("Modules")
local v6 = v5:WaitForChild("UI")
local v7 = v6:WaitForChild("Components")
local v8 = v2:WaitForChild("Storage")
require(v8:WaitForChild("FishStore"))
local v_u_9 = require(v5:WaitForChild("Utility"))
v_u_9.Replica.WaitForReplica(v_u_4)
local v10 = require(v6:WaitForChild("Quad"))
local v11 = require(v7:WaitForChild("SidebarButton"))
local v12 = require(v7:WaitForChild("Corner"))
local v13 = require(v7:WaitForChild("Shadow"))
local v14 = require(v7:WaitForChild("TextButton"))
local v15 = require(script:WaitForChild("Item"))
local v16 = require(script:WaitForChild("FishFrame"))
local v17 = v10.Class
local v18 = v10.Store
local v19 = v10.Event
local v20 = v10.Mount
local _ = v10.Style
local _ = v10.Tween
v17("UIScale")
local v21 = v17("ViewportFrame")
local v22 = v17("ImageLabel")
local v23 = v17("TextLabel")
local v24 = v17("TextButton")
local v25 = v17("TextBox")
local v26 = v17("UIStroke")
local v27 = v17("ImageButton")
local v28 = v17("UIAspectRatioConstraint")
local v29 = v17("Frame")
local v30 = v17("UIGradient")
local v31 = v17("ScrollingFrame")
local v32 = v17("UIListLayout")
v17("UIGridLayout")
local v33 = v17("CanvasGroup")
local v34 = v17("UITextSizeConstraint")
local v35 = v17(v12)
local v36 = v17(v13)
local v37 = v17(v14)
v17(v11)
local v38 = v17(v15)
local v39 = v17(v16)
local v40 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
local v41 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local v42 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.2, 0.1),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
local v_u_43 = v18.GetStore("FishingInventoryUI")
v_u_43.IsEquipped = false
v_u_43.IsInventoryPage = true
v_u_43.SelectedFishUID = ""
v_u_43.SelectedCollection = ""
v_u_43.InventoryFishName = "..."
v_u_43.CaughtAt = ""
v_u_43.Weight = "-"
v_u_43.CollectionFishName = "..."
v_u_43.biggestWeight = "-"
v_u_43.everCaught = "-"
v_u_43.firstDiscover = ""
v_u_43.Description = "Empty."
v_u_43.IsLocked = false
v_u_43.ExpendCost = 10000
v_u_43.Fishes = 1
v_u_43.MaxCapacity = 1
v_u_43.SortType = "Name"
v_u_43.SearchText = ""
v22.BackgroundColor3 = Color3.new()
v22.BorderSizePixel = 0
v23.TextColor3 = Color3.new(1, 1, 1)
v23.FontFace = v10.FontBold
v23.BorderSizePixel = 0
v23.BackgroundColor3 = Color3.new()
v25.TextColor3 = Color3.new(1, 1, 1)
v25.FontFace = v10.FontDefault
v25.BorderSizePixel = 0
v25.BackgroundColor3 = Color3.new()
v33.BackgroundColor3 = Color3.new()
v33.BorderSizePixel = 0
v24.TextColor3 = Color3.new(1, 1, 1)
v24.FontFace = v10.FontBold
v24.BorderSizePixel = 0
v24.BackgroundColor3 = Color3.new()
v26.Color = Color3.new(1, 1, 1)
v26.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v26.Thickness = 1.5
v26.Transparency = 0.5
v29.BackgroundColor3 = Color3.new()
v29.BorderSizePixel = 0
v32.SortOrder = Enum.SortOrder.LayoutOrder
v27.BackgroundColor3 = Color3.new()
v27.BorderSizePixel = 0
local v44 = v10.IsMobile and 1.25 or 1
local v_u_45 = nil
v_u_45 = v29({
	["Visible"] = false,
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.55 * v44, 0.55 * v44),
	v26({}),
	v36({}),
	v23({
		["TextColor3"] = Color3.new(1, 1, 1),
		["Text"] = "Fish Storage",
		["Size"] = UDim2.fromScale(1, 0.08),
		["TextScaled"] = true,
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		v26({}),
		v27({
			["AnchorPoint"] = Vector2.new(1, 0),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.995, 0),
			["Size"] = UDim2.fromScale(1, 1),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			v22({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Image"] = "http://www.roblox.com/asset/?id=6031094678",
				["Size"] = UDim2.fromScale(0.8, 0.8),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["BackgroundTransparency"] = 1
			}),
			[v19("MouseButton1Down")] = function()
				-- upvalues: (copy) v_u_9, (ref) v_u_45
				v_u_9.PlaySFX("Click", "UISounds")
				v_u_45.Visible = false
			end
		}),
		v35({})
	}),
	v29({
		["Visible"] = v_u_43("IsInventoryPage"),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.005, 0.09),
		["Size"] = UDim2.fromScale(0.29, 0.9),
		v29({
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(1, 0.58),
			v29({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.65,
				["Size"] = UDim2.fromScale(1, 1),
				v26({}),
				v36({}),
				v28({
					["AspectType"] = Enum.AspectType.ScaleWithParentSize
				}),
				v35({
					["Size"] = 0.025
				}),
				v23({
					["AnchorPoint"] = Vector2.new(0.5, 1),
					["BackgroundTransparency"] = 1,
					["Position"] = UDim2.fromScale(0.5, 1),
					["Size"] = UDim2.fromScale(0.95, 0.15),
					["Text"] = v_u_43("InventoryFishName"),
					["RichText"] = true,
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left,
					["AutoLocalize"] = false,
					v26({
						["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual,
						["Color"] = Color3.new(),
						["Thickness"] = 1.5,
						["Transparency"] = 0.5
					})
				}),
				[v19.Created] = function(p46)
					-- upvalues: (copy) v_u_43
					v_u_43.FishModelInInventoryFrame = p46
				end
			})
		}),
		v29({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromScale(0.5, 0.605),
			["Size"] = UDim2.new(0.95, 0, 0, 1),
			v30({
				["Color"] = ColorSequence.new(Color3.new(1, 1, 1)),
				["Transparency"] = v42
			})
		}),
		v29({
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0, 0.62),
			["Size"] = UDim2.fromScale(1, 0.2),
			v26({}),
			v36({}),
			v31({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.05),
				["Size"] = UDim2.fromScale(0.95, 0.95),
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["CanvasSize"] = UDim2.new(),
				["ScrollBarThickness"] = 0,
				v32({
					["Padding"] = UDim.new(0.04, 0),
					["FillDirection"] = Enum.FillDirection.Vertical,
					["ItemLineAlignment"] = Enum.ItemLineAlignment.Automatic
				}),
				v23({
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.2),
					["Text"] = "[ Information ]",
					["FontFace"] = v41,
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left
				}),
				v29({
					["BackgroundColor3"] = Color3.new(1, 1, 1),
					["Size"] = UDim2.new(0.9, 0, 0, 1),
					["LayoutOrder"] = 1,
					v30({
						["Color"] = ColorSequence.new(Color3.new(1, 1, 1)),
						["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0), NumberSequenceKeypoint.new(1, 1) })
					})
				}),
				v23({
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.19),
					["LayoutOrder"] = 2,
					["Text"] = v_u_43("CaughtAt"):With(function(_, p47)
						-- upvalues: (copy) v_u_4
						return "Caught At: " .. (p47 == "" and "[ Unknown ]" or DateTime.fromUnixTimestamp(p47):FormatLocalTime("LLL", v_u_4.LocaleId))
					end),
					["FontFace"] = v40,
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left
				}),
				v23({
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.19),
					["LayoutOrder"] = 3,
					["Text"] = v_u_43("Weight"):With(function(_, p48)
						return ("Weight: %*"):format(p48)
					end),
					["FontFace"] = v40,
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left
				})
			}),
			v35({
				["Size"] = 0.075
			})
		}),
		v29({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromScale(0.5, 0.835),
			["Size"] = UDim2.new(0.95, 0, 0, 1),
			v30({
				["Color"] = ColorSequence.new(Color3.new(1, 1, 1)),
				["Transparency"] = v42
			})
		}),
		v29({
			["AnchorPoint"] = Vector2.new(0, 1),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = UDim2.fromScale(1, 0.15),
			v26({}),
			v36({}),
			v37({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
				["BackgroundTransparency"] = 0.65,
				["Position"] = UDim2.fromScale(0.5, 0.08),
				["Size"] = UDim2.fromScale(0.95, 0.37),
				["HoverScale"] = 1.02,
				["Text"] = v_u_43("IsEquipped"):With(function(_, p49)
					return p49 and "Unequip" or "Equip"
				end),
				["GlobalColor3"] = v_u_43("IsEquipped"):With(function(_, p50)
					return p50 and ColorSequence.new(Color3.fromHex("ffacdf"), Color3.fromHex("ff5356")) or ColorSequence.new(Color3.fromHex("aaff9d"), Color3.fromHex("6bff60"))
				end),
				["GradientRotation"] = 90,
				["Disabled"] = v_u_43("SelectedFishUID"):With(function(_, p51)
					return p51 == nil
				end),
				[v19.Created] = function(p52)
					-- upvalues: (copy) v_u_43
					v_u_43.EquipButton = p52
				end
			}),
			v37({
				["AnchorPoint"] = Vector2.new(0.5, 1),
				["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
				["BackgroundTransparency"] = 0.65,
				["Position"] = UDim2.fromScale(0.5, 0.93),
				["Size"] = UDim2.fromScale(0.95, 0.37),
				["GlobalColor3"] = ColorSequence.new(Color3.fromHex("ffffb3"), Color3.fromHex("ffbd54")),
				["HoverScale"] = 1.025,
				["Text"] = v_u_43("ExpendCost"):With(function(_, p53)
					-- upvalues: (copy) v_u_9
					return "\226\146\184 " .. v_u_9.FormatNumber(p53)
				end),
				v23({
					["AnchorPoint"] = Vector2.new(0, 0.5),
					["BackgroundTransparency"] = 1,
					["Position"] = UDim2.fromScale(0, 1.1),
					["Size"] = UDim2.fromScale(1, 0.7),
					["Text"] = "[ Storage Upgrade ]",
					["TextScaled"] = true,
					v30({
						["Color"] = ColorSequence.new(Color3.fromHex("ffffb3"), Color3.fromHex("ffbd54")),
						["Rotation"] = 90
					})
				}),
				[v19.Created] = function(p54)
					-- upvalues: (copy) v_u_43
					v_u_43.UpgradeButton = p54
				end
			}),
			v35({
				["Size"] = 0.1
			})
		})
	}),
	v29({
		["Visible"] = v_u_43("IsInventoryPage"):With(function(_, p55)
			return not p55
		end),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.005, 0.09),
		["Size"] = UDim2.fromScale(0.29, 0.9),
		v29({
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(1, 0.58),
			v21({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.65,
				["Size"] = UDim2.fromScale(1, 1),
				v26({}),
				v36({}),
				v28({
					["AspectType"] = Enum.AspectType.ScaleWithParentSize
				}),
				v35({
					["Size"] = 0.025
				}),
				v23({
					["AnchorPoint"] = Vector2.new(0.5, 1),
					["BackgroundTransparency"] = 1,
					["Position"] = UDim2.fromScale(0.5, 1),
					["Size"] = UDim2.fromScale(0.95, 0.15),
					["Text"] = v_u_43("CollectionFishName"),
					["RichText"] = true,
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left,
					["AutoLocalize"] = false,
					v26({
						["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual,
						["Color"] = Color3.new(),
						["Thickness"] = 1.5,
						["Transparency"] = 0.5
					})
				}),
				[v19.Created] = function(p56)
					-- upvalues: (copy) v_u_43
					v_u_43.FishModelInCollectionFrame = p56
				end
			})
		}),
		v29({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromScale(0.5, 0.62),
			["Size"] = UDim2.new(0.95, 0, 0, 1),
			v30({
				["Color"] = ColorSequence.new(Color3.new(1, 1, 1)),
				["Transparency"] = v42
			})
		}),
		v29({
			["AnchorPoint"] = Vector2.new(0, 1),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = UDim2.fromScale(1, 0.35),
			v26({}),
			v36({}),
			v31({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.95, 0.96),
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["CanvasSize"] = UDim2.new(),
				["ScrollBarThickness"] = 0,
				v32({
					["Padding"] = UDim.new(0.01, 0),
					["FillDirection"] = Enum.FillDirection.Vertical,
					["ItemLineAlignment"] = Enum.ItemLineAlignment.Automatic
				}),
				v23({
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.12),
					["Text"] = "[ Information ]",
					["FontFace"] = v41,
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left
				}),
				v29({
					["BackgroundColor3"] = Color3.new(1, 1, 1),
					["Size"] = UDim2.new(0.9, 0, 0, 1),
					["LayoutOrder"] = 1,
					v30({
						["Color"] = ColorSequence.new(Color3.new(1, 1, 1)),
						["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0), NumberSequenceKeypoint.new(1, 1) })
					})
				}),
				v23({
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.08),
					["LayoutOrder"] = 2,
					["Text"] = v_u_43("biggestWeight"):With(function(_, p57)
						return ("Biggest Weight: %*"):format(p57)
					end),
					["FontFace"] = v40,
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left
				}),
				v23({
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.08),
					["LayoutOrder"] = 3,
					["Text"] = v_u_43("everCaught"):With(function(_, p58)
						return ("Amount Caught: %*"):format(p58)
					end),
					["FontFace"] = v40,
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left
				}),
				v23({
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.08),
					["LayoutOrder"] = 4,
					["Text"] = v_u_43("firstDiscover"):With(function(_, p59)
						-- upvalues: (copy) v_u_4
						return "First Discover: " .. (p59 == "" and "[ Unknown ]" or DateTime.fromUnixTimestamp(p59):FormatLocalTime("LLL", v_u_4.LocaleId))
					end),
					["FontFace"] = v40,
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left
				}),
				v29({
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.new(0.9, 0, 0.05, 0),
					["LayoutOrder"] = 5
				}),
				v31({
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(0.9, 0.76),
					["LayoutOrder"] = 6,
					["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
					["CanvasSize"] = UDim2.new(),
					["ScrollBarThickness"] = 2,
					["ScrollBarImageTransparency"] = 0.5,
					v23({
						["BackgroundTransparency"] = 1,
						["AutomaticSize"] = Enum.AutomaticSize.XY,
						["Text"] = v_u_43("Description"),
						["FontFace"] = v40,
						["TextScaled"] = true,
						["TextXAlignment"] = Enum.TextXAlignment.Left,
						["TextYAlignment"] = Enum.TextYAlignment.Top,
						v34({
							["MaxTextSize"] = 13,
							["MinTextSize"] = 3
						})
					})
				})
			}),
			v35({
				["Size"] = 0.02
			})
		})
	}),
	v29({
		["AnchorPoint"] = Vector2.new(1, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.995, 0.09),
		["Size"] = UDim2.fromScale(0.69, 0.9),
		v37({
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Size"] = UDim2.fromScale(0.495, 0.05),
			["Text"] = v_u_43("Fishes,MaxCapacity"):With(function()
				-- upvalues: (copy) v_u_43
				return ("Inventory [%* / %*]"):format(v_u_43.Fishes, v_u_43.MaxCapacity)
			end),
			["GlobalColor3"] = v_u_43("IsInventoryPage"):With(function(_, p60)
				if p60 then
					return ColorSequence.new(Color3.fromHex("fff"), Color3.fromHex("ffe195"))
				else
					return Color3.new(1, 1, 1)
				end
			end),
			["HoverScale"] = 1,
			["Callback"] = function()
				-- upvalues: (copy) v_u_43
				v_u_43.IsInventoryPage = true
			end
		}),
		v37({
			["AnchorPoint"] = Vector2.new(1, 0),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(1, 0),
			["Size"] = UDim2.fromScale(0.495, 0.05),
			["Text"] = "Collection",
			["GlobalColor3"] = v_u_43("IsInventoryPage"):With(function(_, p61)
				if p61 then
					return Color3.new(1, 1, 1)
				else
					return ColorSequence.new(Color3.fromHex("fff"), Color3.fromHex("ffe195"))
				end
			end),
			["HoverScale"] = 1,
			["Callback"] = function()
				-- upvalues: (copy) v_u_43
				v_u_43.IsInventoryPage = false
				v_u_43.SortType = "Tier"
			end
		}),
		v29({
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0, 0.065),
			["Size"] = UDim2.fromScale(1, 0.05),
			v26({}),
			v36({}),
			v22({
				["AnchorPoint"] = Vector2.new(0, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.01, 0.5),
				["Size"] = UDim2.fromScale(0.9, 0.9),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["Image"] = "rbxassetid://6031154871"
			}),
			v25({
				["AnchorPoint"] = Vector2.new(0, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.05, 0.5),
				["Size"] = UDim2.fromScale(0.95, 0.8),
				["PlaceholderText"] = "Search...",
				["Text"] = "",
				["TextScaled"] = true,
				["TextXAlignment"] = Enum.TextXAlignment.Left,
				[v19("Changed")] = function(p62)
					-- upvalues: (copy) v_u_43
					v_u_43.SearchText = p62.Text
				end
			}),
			v27({
				["AnchorPoint"] = Vector2.new(0, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.9, 0.5),
				["Size"] = UDim2.fromScale(0.95, 0.95),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["Image"] = "rbxassetid://6035078890",
				["ImageColor3"] = v_u_43("SortType"):With(function(_, p63)
					return p63 == "Name" and Color3.fromRGB(82, 180, 255) or Color3.new(1, 1, 1)
				end),
				[v19("MouseButton1Down")] = function()
					-- upvalues: (copy) v_u_43, (copy) v_u_9
					if v_u_43.SortType ~= "Name" then
						v_u_9.PlaySFX("Click", "UISounds")
						v_u_43.SortType = "Name"
					end
				end,
				v27({
					["BackgroundTransparency"] = 1,
					["Position"] = UDim2.fromScale(1, 0),
					["Size"] = UDim2.fromScale(1, 1),
					["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
					["Image"] = "rbxassetid://6031068423",
					["ImageColor3"] = v_u_43("SortType"):With(function(_, p64)
						return p64 == "Tier" and Color3.fromRGB(82, 180, 255) or Color3.new(1, 1, 1)
					end),
					[v19("MouseButton1Down")] = function()
						-- upvalues: (copy) v_u_43, (copy) v_u_9
						if v_u_43.SortType ~= "Tier" then
							v_u_9.PlaySFX("Click", "UISounds")
							v_u_43.SortType = "Tier"
						end
					end
				})
			}),
			v35({})
		}),
		v29({
			["Visible"] = v_u_43("IsInventoryPage"):With(function(_, p65)
				return p65
			end),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0, 0.13),
			["Size"] = UDim2.fromScale(1, 0.87),
			v26({}),
			v36({}),
			v29({
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.8,
				["Size"] = UDim2.fromScale(1, 1),
				v30({
					["Color"] = ColorSequence.new(Color3.fromHex("fff")),
					["Transparency"] = NumberSequence.new(1, 0)
				})
			}),
			v31({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.99, 0.98),
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["CanvasSize"] = UDim2.new(),
				["ScrollBarThickness"] = 0,
				v32({
					["FillDirection"] = Enum.FillDirection.Horizontal,
					["Wraps"] = true,
					["SortOrder"] = v_u_43("SortType"):With(function(_, p66)
						if p66 == "Name" then
							return Enum.SortOrder.Name
						else
							return Enum.SortOrder.LayoutOrder
						end
					end)
				}),
				[v19.Created] = function(p67)
					-- upvalues: (copy) v_u_43
					v_u_43.ItemGrid = p67
				end
			}),
			v35({
				["Size"] = 0.015
			})
		}),
		v29({
			["Visible"] = v_u_43("IsInventoryPage"):With(function(_, p68)
				return not p68
			end),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0, 0.13),
			["Size"] = UDim2.fromScale(1, 0.87),
			v26({}),
			v36({}),
			v29({
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.8,
				["Size"] = UDim2.fromScale(1, 1),
				v30({
					["Color"] = ColorSequence.new(Color3.fromHex("fff")),
					["Transparency"] = NumberSequence.new(1, 0)
				})
			}),
			v31({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.99, 0.98),
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["CanvasSize"] = UDim2.new(),
				["ScrollBarThickness"] = 0,
				v32({
					["FillDirection"] = Enum.FillDirection.Horizontal,
					["Wraps"] = true,
					["SortOrder"] = v_u_43("SortType"):With(function(_, p69)
						if p69 == "Name" then
							return Enum.SortOrder.Name
						else
							return Enum.SortOrder.LayoutOrder
						end
					end)
				}),
				[v19.Created] = function(p70)
					-- upvalues: (copy) v_u_43
					v_u_43.CollectionGrid = p70
				end
			}),
			v35({
				["Size"] = 0.015
			})
		})
	})
})
v20(v10.MainInterface, v_u_45)
v18.AddObject("Window", v_u_45)
v3.Window = v_u_45
v3.Store = v_u_43
v3.Item = v38
v3.FishFrame = v39
return v3
