-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("GuiService")
local v3 = game:GetService("ReplicatedStorage")
game:GetService("RunService")
game:GetService("TextService")
local v_u_4 = game:GetService("HttpService")
local v5 = game:GetService("UserInputService")
local v_u_6 = game:GetService("MarketplaceService")
local v_u_7 = {}
local v_u_8 = v1.LocalPlayer
local v9 = v_u_8:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v10 = v3:WaitForChild("Modules")
local v11 = v10:WaitForChild("Utility")
local v_u_12 = require(v11)
local v13 = v10:WaitForChild("UI")
local v14 = v13:WaitForChild("Quad")
local v15 = v13:WaitForChild("Components")
require(v13:WaitForChild("Notification"))
local v_u_16 = require(v13:WaitForChild("GiftStorageUI"))
local v_u_17 = v_u_12.Replica.WaitForReplica(v_u_8)
local v_u_18 = v5.GamepadEnabled
local v19 = v3:WaitForChild("Storage")
local v_u_20 = require(v19:WaitForChild("Gamepasses"))
local v21 = v3:WaitForChild("Packets")
local v_u_22 = require(v21:WaitForChild("Gamepasses"))
local v_u_23 = require(v14)
local v24 = v_u_23.Class
local v25 = v_u_23.Event
local _ = v_u_23.Tween
local v26 = v_u_23.Mount
local v27 = v_u_23.Store
local _ = v_u_23.Style
local v28 = v24("Frame")
local v29 = v24("ScrollingFrame")
v24("ViewportFrame")
local v30 = v24("TextLabel")
local v31 = v24("TextButton")
local v32 = v24("TextBox")
local v33 = v24("ImageLabel")
local v34 = v24("ImageButton")
local v35 = v24("UIAspectRatioConstraint")
v24("UIListLayout")
local v36 = v24("UIGridLayout")
local v37 = v24("UIStroke")
local v38 = v24("UIPadding")
local v39 = v24("UIGradient")
local v40 = v24(v15:WaitForChild("Corner"))
local v41 = v24(v15:WaitForChild("Shadow"))
v24(v15:WaitForChild("SidebarButton"))
local v42 = v24(v15:WaitForChild("WarningFrame"))
local v43 = v24(script:WaitForChild("ItemNew"))
local v44 = v24(v15:WaitForChild("TextButton"))
local v_u_45 = v27.GetStore("Purchase")
v_u_45:Default("Alternative", "Points")
v_u_45:Default("AlternativeColor", Color3.new(0.482353, 0.113725, 1))
v_u_45:Default("PromptVisible", false)
v_u_45:Default("Purchasing", false)
v_u_45:Default("RobuxPrice", 100)
v_u_45:Default("Price", 100)
local v_u_46 = v27.GetStore("GiftStore")
v_u_46:Default("Name", "NONE")
v_u_46:Default("Price", 0)
v_u_46:Default("UserName", "")
v_u_46:Default("UserThumbnail", "")
v_u_46:Default("Searching", false)
v_u_46:Default("Disabled", true)
v_u_46:Default("DisabledReason", "")
v_u_46:Default("GiftDisabled", true)
v_u_46:Default("SelectedGamepassId", 0)
v_u_46:Default("SelectedProductId", 0)
v_u_46:Default("CanSearch", true)
local v_u_47 = nil
local v_u_48 = true
local v_u_49 = nil
local v_u_50 = nil
local v_u_51 = true
local v_u_52 = nil
local v_u_53 = {}
local v_u_54 = {}
local function v_u_59(p55)
	local _, _, v56, v57, v58 = tostring(p55):find("([-]?)(%d+)([.]?%d*)")
	if v57 then
		return v56 .. v57:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. v58
	else
		return tostring(p55)
	end
end
local function v_u_61(p60)
	-- upvalues: (copy) v_u_6
	return v_u_6:GetProductInfo(p60, Enum.InfoType.GamePass).PriceInRobux
end
local function v_u_63(p62)
	-- upvalues: (copy) v_u_6
	print(v_u_6:GetProductInfo(p62, Enum.InfoType.Product))
	return v_u_6:GetProductInfo(p62, Enum.InfoType.Product).PriceInRobux
end
local function v_u_76(p64)
	-- upvalues: (copy) v_u_54, (copy) v_u_63, (copy) v_u_61
	if v_u_54[p64.Id] then
		local v65 = v_u_54[p64.Id]
		return table.unpack(v65)
	end
	local v66, v67
	if p64.ProductId then
		print(p64.Id, p64.ProductId)
		v66, v67 = pcall(v_u_63, p64.ProductId)
	else
		v66, v67 = pcall(v_u_61, p64.PassId)
	end
	if v66 then
		::l7::
		local v68 = v67 or 100
		local v69 = v_u_54
		local v70 = p64.Id
		local v71 = {}
		local v72
		if p64.Alternatives then
			v72 = p64.Alternatives.Price == "Robux" and v68 and v68 or (p64.Alternatives.Price or nil)
		else
			v72 = nil
		end
		__set_list(v71, 1, {v68, v72})
		v69[v70] = v71
		local v73 = v_u_54[p64.Id]
		return table.unpack(v73)
	else
		local v74 = 0
		while true do
			if true then
				v74 = v74 + 1
				task.wait(2 ^ v74)
				local v75
				if p64.ProductId then
					v75, v67 = pcall(v_u_63, p64.ProductId)
				else
					v75, v67 = pcall(v_u_61, p64.PassId)
				end
			end
			if v75 or v74 >= 2 then
				if not v75 then
					return false
				end
				goto l7
			end
		end
	end
end
local v_u_77 = nil
local v_u_84 = v28("Gamepasses")({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.525, 0.525),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false,
	v30("Title")({
		["Size"] = UDim2.fromScale(1, 0.08),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Text"] = "Gamepasses",
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		v31("Close")({
			["Position"] = UDim2.fromScale(0.95, 0),
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundTransparency"] = 1,
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Text"] = "X",
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
			[v25("MouseButton1Click")] = function(p78)
				-- upvalues: (copy) v_u_12
				v_u_12.PlaySFX("Click", "UISounds")
				p78.Parent.Parent.Visible = false
			end
		}),
		v37({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5
		}),
		v40({
			["Size"] = 0.25
		})
	}),
	v28("Items")({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromScale(0.5, 0.09),
		["Size"] = UDim2.fromScale(0.99, 0.9),
		["BackgroundTransparency"] = 1,
		v28("Holder")({
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["ClipsDescendants"] = true,
			v29("ScrollingFrame")({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.98, 0.97),
				["BackgroundTransparency"] = 1,
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["CanvasSize"] = UDim2.new(),
				["ClipsDescendants"] = false,
				["ScrollBarThickness"] = 2,
				v36({
					["CellPadding"] = UDim2.fromScale(0.01, 0.025),
					["CellSize"] = UDim2.fromScale(0.495, 0.4),
					["FillDirection"] = Enum.FillDirection.Horizontal,
					["SortOrder"] = Enum.SortOrder.LayoutOrder,
					["HorizontalAlignment"] = Enum.HorizontalAlignment.Left,
					["VerticalAlignment"] = Enum.VerticalAlignment.Top
				}),
				v38({
					["PaddingRight"] = UDim.new(0, 2)
				}),
				[v25.CreatedAsync] = function(p79)
					-- upvalues: (ref) v_u_47
					v_u_47 = p79
				end
			})
		}),
		v37({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5
		}),
		v40({
			["Size"] = 0.026
		}),
		v41({})
	}),
	v34({
		["Size"] = UDim2.fromScale(1, 0.92),
		["Position"] = UDim2.fromScale(0, 0.08),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.3,
		["Visible"] = v_u_45("PromptVisible"),
		["ZIndex"] = 10,
		["AutoButtonColor"] = false,
		["Selectable"] = true,
		v42({
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.7, 0.8),
			["HeaderText"] = "[ Purchase Method Selection ]",
			["Description"] = "Choose the way you want to purchase.",
			["YesButtonText"] = v_u_45("RobuxPrice"):With(function(_, p80)
				-- upvalues: (copy) v_u_59
				return ("%* Robux"):format((v_u_59(p80)))
			end),
			["YesButtonColor3"] = Color3.fromRGB(125, 255, 78),
			["NoButtonText"] = v_u_45("Alternative,Price"):With(function(p81)
				-- upvalues: (copy) v_u_59
				return ("%* %*"):format(v_u_59(p81.Price), p81.Alternative)
			end),
			["NoButtonColor3"] = v_u_45("AlternativeColor"),
			["Visible"] = v_u_45("PromptVisible"),
			[v25.Created] = function(p82)
				-- upvalues: (ref) v_u_77
				v_u_77 = p82
			end
		}),
		v28({
			["ZIndex"] = -1,
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["BorderSizePixel"] = 0,
			["Visible"] = v_u_45("Purchasing"),
			v39({
				[v25.Created] = function(p83)
					p83:SetAttribute("Follow", "Process")
				end
			})
		})
	}),
	v28({
		["AnchorPoint"] = Vector2.new(1, 0),
		["Position"] = UDim2.new(1, 0, 1, 10),
		["Size"] = UDim2.fromScale(0.2, 0.1),
		["BackgroundTransparency"] = 1,
		v44({
			["Text"] = "Code Inventory",
			["Size"] = UDim2.fromScale(1, 1),
			["AnchorPoint"] = Vector2.one * 0.5,
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Callback"] = function()
				-- upvalues: (copy) v_u_23, (copy) v_u_16
				v_u_23.CloseAllWindows()
				v_u_16.Visible = true
			end
		})
	}),
	v35({
		["AspectRatio"] = 1.823
	}),
	v37({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v41({})
})
local v89 = v28("Gamepass_Gifting")({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.4, 0.4),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false,
	v31("Searching")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.3,
		["Text"] = "",
		["Visible"] = v_u_46("Searching"),
		["AutoButtonColor"] = false,
		["ZIndex"] = 200,
		v30("Title")({
			["BackgroundTransparency"] = 1,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 0.25),
			["Text"] = "Searching User...",
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold)
		})
	}),
	v31("Disabled123")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.3,
		["Text"] = "",
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		["Visible"] = v_u_46("CanSearch"):With(function(_, p85)
			return not p85
		end),
		["AutoButtonColor"] = false,
		["ZIndex"] = 200
	}),
	v30("Title")({
		["Size"] = UDim2.fromScale(1, 0.11),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Text"] = "Gamepass Gifting",
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		v31("Close")({
			["Position"] = UDim2.fromScale(0.95, 0),
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundTransparency"] = 1,
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Text"] = "X",
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
			[v25("MouseButton1Click")] = function(_)
				-- upvalues: (copy) v_u_12, (copy) v_u_23, (ref) v_u_84, (copy) v_u_7
				v_u_12.PlaySFX("Click", "UISounds")
				v_u_23.CloseAllWindows()
				v_u_84.Visible = true
				v_u_7.Clear()
			end
		}),
		v37({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5
		}),
		v40({
			["Size"] = 0.25
		})
	}),
	v28("Gifting")({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromScale(0.5, 0.13),
		["Size"] = UDim2.fromScale(0.985, 0.85),
		["BackgroundTransparency"] = 1,
		v28("Holder")({
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			v33("TargetPlayerImage")({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.15, 0.5),
				["Size"] = UDim2.fromScale(0.26, 0.9),
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.8,
				["Image"] = v_u_46("UserThumbnail"),
				v28("Disabled")({
					["Size"] = UDim2.fromScale(1, 1),
					["BackgroundColor3"] = Color3.new(),
					["BackgroundTransparency"] = 0.3,
					["Visible"] = v_u_46("Disabled"),
					["ZIndex"] = 200,
					v30({
						["AnchorPoint"] = Vector2.new(0.5, 0.5),
						["Position"] = UDim2.fromScale(0.5, 0.5),
						["Size"] = UDim2.fromScale(0.8, 0.8),
						["BackgroundTransparency"] = 1,
						["Text"] = v_u_46("DisabledReason"),
						["TextScaled"] = true,
						["TextColor3"] = Color3.new(1, 1, 1),
						["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold)
					})
				}),
				v30("TargetPlayerName")({
					["AnchorPoint"] = Vector2.new(0.5, 1),
					["Position"] = UDim2.fromScale(0.5, 1),
					["Size"] = UDim2.fromScale(0.8, 0.15),
					["BackgroundTransparency"] = 1,
					["Text"] = v_u_46("UserName"),
					["TextScaled"] = true,
					["TextColor3"] = Color3.new(1, 1, 1),
					["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
					["TextStrokeTransparency"] = 0.4
				}),
				v37({
					["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
					["Color"] = Color3.new(1, 1, 1),
					["Transparency"] = 0.5,
					["Thickness"] = 1.5
				}),
				v40({
					["Size"] = 0.05
				}),
				v41({})
			}),
			v30("Title")({
				["Position"] = UDim2.fromScale(0.32, 0.05),
				["Size"] = UDim2.fromScale(0.6, 0.2),
				["BackgroundTransparency"] = 1,
				["Text"] = v_u_46("Name"):With(function(_, p86)
					return ("Gifting %*"):format(p86)
				end),
				["TextScaled"] = true,
				["TextColor3"] = Color3.new(1, 1, 1),
				["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
				["TextXAlignment"] = Enum.TextXAlignment.Left
			}),
			v30("Price")({
				["Position"] = UDim2.fromScale(0.32, 0.27),
				["Size"] = UDim2.fromScale(0.6, 0.1),
				["BackgroundTransparency"] = 1,
				["Text"] = v_u_46("Price"):With(function(_, p87)
					-- upvalues: (copy) v_u_59
					return ("[ %*R$ ]"):format((v_u_59(p87)))
				end),
				["TextScaled"] = true,
				["TextColor3"] = Color3.new(1, 1, 1),
				["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
				["TextXAlignment"] = Enum.TextXAlignment.Left,
				v39({
					["Color"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(172, 255, 186)), ColorSequenceKeypoint.new(1, Color3.fromRGB(57, 255, 106)) }),
					["Rotation"] = 90
				})
			}),
			v32("TargetPlayerTextBox")({
				["Position"] = UDim2.fromScale(0.32, 0.555),
				["Size"] = UDim2.fromScale(0.35, 0.12),
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.8,
				["Text"] = "",
				["PlaceholderText"] = "Search User...",
				["TextScaled"] = true,
				["TextColor3"] = Color3.new(1, 1, 1),
				["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json"),
				v37({
					["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
					["Color"] = Color3.new(1, 1, 1),
					["Transparency"] = 0.5,
					["Thickness"] = 1.5
				}),
				v40({}),
				v41({}),
				[v25.Prop("Text")] = function(_, p88)
					-- upvalues: (ref) v_u_50
					v_u_50 = p88
				end
			}),
			v31("SearchButton")({
				["Position"] = UDim2.fromScale(0.685, 0.555),
				["Size"] = UDim2.fromScale(0.135, 0.12),
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.65,
				["Text"] = "Search",
				["TextScaled"] = true,
				["TextColor3"] = Color3.new(1, 1, 1),
				["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
				v37({
					["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
					["Color"] = Color3.new(1, 1, 1),
					["Transparency"] = 0.5,
					["Thickness"] = 1.5
				}),
				v40({}),
				v41({})
			}),
			v31("GiftButton")({
				["Position"] = UDim2.fromScale(0.32, 0.72),
				["Size"] = UDim2.fromScale(0.5, 0.24),
				["BackgroundColor3"] = Color3.fromRGB(50, 50, 50),
				["BackgroundTransparency"] = 0.6,
				["Text"] = "Gift",
				["TextScaled"] = true,
				["TextColor3"] = Color3.new(1, 1, 1),
				["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
				v39({
					["Color"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(116, 169, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(198, 223, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(167, 205, 255)) }),
					["Rotation"] = 70
				}),
				v37({
					["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
					["Color"] = Color3.new(1, 1, 1),
					["Transparency"] = 0.5,
					["Thickness"] = 1.5,
					v39({
						["Color"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(116, 169, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(198, 223, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(167, 205, 255)) }),
						["Rotation"] = 70
					})
				}),
				v40({
					["Size"] = 0.15,
					v39({
						["Color"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(116, 169, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(198, 223, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(167, 205, 255)) }),
						["Rotation"] = 70
					})
				}),
				v41({}),
				[v25("MouseButton1Click")] = function(_)
					-- upvalues: (copy) v_u_46, (copy) v_u_12, (copy) v_u_6, (copy) v_u_8
					if v_u_46.UserName ~= "" then
						v_u_12.PlaySFX("Click", "UISounds")
						v_u_6:PromptProductPurchase(v_u_8, v_u_46.SelectedProductId)
						v_u_46.CanSearch = false
					end
				end
			}),
			v31("GiftButtonDisabled")({
				["Position"] = UDim2.fromScale(0.32, 0.72),
				["Size"] = UDim2.fromScale(0.5, 0.24),
				["AutoButtonColor"] = false,
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.3,
				["Text"] = "",
				["Visible"] = v_u_46("GiftDisabled"),
				["ZIndex"] = 200
			})
		}),
		v37({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5
		}),
		v40({
			["Size"] = 0.04
		}),
		v41({})
	}),
	v35({
		["AspectRatio"] = 3
	}),
	v37({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v41({})
})
v26(v9, v_u_84)
v26(v9, v89)
local v_u_90 = false
local v_u_91 = nil
local v_u_92 = nil
local v_u_93 = nil
function v_u_7.SearchUser(p94, p95)
	-- upvalues: (ref) v_u_48, (copy) v_u_46, (ref) v_u_49, (copy) v_u_22
	if not v_u_48 then
		return false
	end
	v_u_48 = false
	v_u_46.Searching = true
	v_u_49 = coroutine.running()
	v_u_22.SearchUser.send({
		["UserName"] = p94,
		["GamepassId"] = p95
	})
	local v96 = coroutine.yield()
	v_u_48 = true
	v_u_46.Searching = false
	return v96
end
function v_u_7.Clear()
	-- upvalues: (ref) v_u_51, (copy) v_u_46, (ref) v_u_52, (copy) v_u_22
	if not v_u_51 then
		return false
	end
	v_u_51 = false
	v_u_46.CanSearch = false
	v_u_52 = coroutine.running()
	v_u_22.Clear.send(nil)
	local v97 = coroutine.yield()
	v_u_51 = true
	v_u_46.CanSearch = true
	return v97
end
v_u_7.Frame = v_u_84
v_u_22.SearchUserResult.listen(function(p98)
	-- upvalues: (ref) v_u_49
	if v_u_49 then
		task.spawn(v_u_49, p98)
		v_u_49 = nil
	end
end)
v_u_22.Clear.listen(function(_)
	-- upvalues: (ref) v_u_52
	if v_u_52 then
		task.spawn(v_u_52, true)
		v_u_52 = nil
	end
end)
v_u_22.CurrencyPurchaseResult.listen(function(p99)
	-- upvalues: (ref) v_u_91, (copy) v_u_12, (ref) v_u_92, (ref) v_u_90, (copy) v_u_45
	if p99.RayId == v_u_91 then
		if p99.Success then
			v_u_12.Notify("Purchase Complete", (("You\'ve purchased \"%*\" with %*."):format(v_u_92.DisplayName or v_u_92.Id, v_u_92.Alternatives.Name)))
		else
			v_u_12.Notify("Purchase Failed", p99.Result, 15, "Warn")
		end
		if p99.Cleared then
			v_u_92 = nil
			v_u_91 = nil
			v_u_90 = false
			v_u_45.Purchasing = false
			v_u_45.PromptVisible = false
		end
	end
end)
v_u_22.ProductPurchased.listen(function(p100)
	-- upvalues: (copy) v_u_53
	local v101 = v_u_53[p100.ProductName]
	if v101 then
		v101.__prop.PurchaseCount = p100.PurchaseCount
	end
end)
v_u_6.PromptPurchaseFinished:Connect(function(p102, _, _)
	-- upvalues: (copy) v_u_8, (copy) v_u_45, (ref) v_u_90
	if v_u_8 == p102 then
		v_u_45.PromptVisible = false
		v_u_90 = false
	end
end)
v_u_6.PromptProductPurchaseFinished:Connect(function(p103, p104, p105)
	-- upvalues: (copy) v_u_8, (ref) v_u_93, (ref) v_u_92, (ref) v_u_91, (ref) v_u_90, (copy) v_u_45, (copy) v_u_20, (copy) v_u_53, (copy) v_u_12, (copy) v_u_46
	if v_u_8.UserId ~= p103 then
		return
	end
	if v_u_93 ~= p104 then
		v_u_46.CanSearch = true
		if p105 then
			v_u_46.Disabled = true
			v_u_46.GiftDisabled = true
			v_u_46.DisabledReason = "This user already has that game pass"
			v_u_46.GiftDisabled = true
		end
		goto l6
	end
	v_u_92 = nil
	v_u_91 = nil
	v_u_93 = nil
	v_u_90 = false
	v_u_45.Purchasing = false
	v_u_45.PromptVisible = false
	if not p105 then
		::l6::
		return
	end
	for _, v107 in pairs(v_u_20) do
		if v107.ProductId == p104 then
			goto l10
		end
	end
	local v107 = nil
	::l10::
	local _ = v_u_53[v107.Id]
	v_u_12.Notify("Purchase Complete", (("You\'ve purchased \"%*\"."):format(v107.DisplayName or v107.Id)))
end)
v27.AddObject("Window", v_u_84)
v27.AddObject("Window", v89)
local v_u_108, v_u_109, v_u_110, v_u_111, v_u_112
if v_u_8:GetAttribute("PlayBegin") then
	v_u_108 = v_u_90
	v_u_109 = v_u_91
	v_u_110 = v_u_93
	v_u_111 = v_u_77
	v_u_112 = v_u_92
else
	v_u_112 = v_u_92
	v_u_109 = v_u_91
	v_u_110 = v_u_93
	v_u_111 = v_u_77
	v_u_108 = v_u_90
	repeat
		task.wait()
	until v_u_8:GetAttribute("PlayBegin")
end
local v113 = v24(script:WaitForChild("PackageItem"))
local v114 = require(script.PotionChest)
local v115 = require(script.RarePotionChest)
local v116 = require(script.MegaPotionChest)
local v117 = require(script.SeasonPass)
local v_u_118 = v_u_20.Container.SeasonIIIPremiumPass
local v119 = v_u_47
local v120 = {
	["PassId"] = "SeasonIIIPremiumPass",
	["Name"] = v_u_118.DisplayName or v_u_118.Id,
	["Description"] = v_u_118.Description,
	["ImageId"] = v_u_118.ImageId,
	["Timestamp"] = v_u_118.LimitedTime or 0,
	["PurchaseCount"] = v_u_17.Data.ProductPurchaseCounts[v_u_118.Id] or 0,
	["PurchaseLimit"] = v_u_118.PurchaseLimit,
	["Price"] = v_u_118.Price,
	["LayoutOrder"] = 1,
	["isPremiumTrack"] = true
}
local v_u_121 = nil
function v120.PurchaseButtonClick()
	-- upvalues: (ref) v_u_108, (copy) v_u_17, (copy) v_u_118, (copy) v_u_12, (copy) v_u_121, (copy) v_u_76, (copy) v_u_45, (copy) v_u_2, (ref) v_u_111, (ref) v_u_110, (copy) v_u_6, (copy) v_u_8, (ref) v_u_109, (copy) v_u_4, (ref) v_u_112, (copy) v_u_22
	if v_u_108 then
		return
	elseif table.find(v_u_17.Data.OwnedPasses, v_u_118.PassId) then
		return v_u_12.Notify("Error", "You already purchased this product.", 10, "Warn")
	elseif v_u_118.PurchaseLimit and (v_u_17.Data.ProductPurchaseCounts[v_u_118.Id] and v_u_17.Data.ProductPurchaseCounts[v_u_118.Id] >= v_u_118.PurchaseLimit) then
		return v_u_12.Notify("Error", "You\'ve reached the purchase limit", 7, "Warn")
	elseif v_u_118.Alternatives and not v_u_121 and (not v_u_118.Alternatives.PurchaseLimit or (v_u_17.Data.AlternativePurchaseCounts[v_u_118.Id] or 0) < v_u_118.Alternatives.PurchaseLimit) then
		v_u_108 = true
		local v122, v123 = v_u_76(v_u_118)
		if v122 then
			local v124 = v_u_118.Alternatives
			v_u_45.Alternative = v124.Name
			v_u_45.AlternativeColor = v124.Color or Color3.new(1, 1, 1)
			v_u_45.PromptVisible = true
			v_u_45.Price = v123
			v_u_45.RobuxPrice = v122
			task.defer(function()
				-- upvalues: (ref) v_u_2, (ref) v_u_111
				task.wait()
				if v_u_2.SelectedObject ~= nil then
					v_u_2.SelectedObject = v_u_111._yesButton.__object
				end
			end)
			local v125 = v_u_111:GetResult(true)
			if v125 == true then
				if v_u_118.ProductId then
					v_u_110 = v_u_118.ProductId
					v_u_6:PromptProductPurchase(v_u_8, v_u_118.ProductId)
				else
					v_u_6:PromptGamePassPurchase(v_u_8, v_u_118.PassId)
				end
			elseif v125 == false then
				v_u_109 = v_u_4:GenerateGUID(false)
				v_u_112 = v_u_118
				v_u_22.CurrencyPurchase.send({
					["CurrencyType"] = v124.Name,
					["ProductName"] = v_u_118.Id,
					["RayId"] = v_u_109
				})
				v_u_45.Purchasing = true
			else
				v_u_45.PromptVisible = false
				v_u_108 = false
			end
		else
			v_u_108 = false
			return v_u_12.Notify("Error", "Price fetch failed. Please try later.", 15, "Warn")
		end
	elseif v_u_118.ProductId then
		v_u_110 = v_u_118.ProductId
		v_u_6:PromptProductPurchase(v_u_8, v_u_118.ProductId)
	else
		v_u_6:PromptGamePassPurchase(v_u_8, v_u_118.PassId)
	end
end
function v120.GiftButtonClick()
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_118
	v_u_12.PlaySFX("Click", "UISounds")
	v_u_6:PromptProductPurchase(v_u_8, v_u_118.GamepassGiftProductId)
end
v120.ProductList = {
	{
		["name"] = "Premium Track",
		["items"] = v117
	}
}
v120[v25.Created] = function(p126)
	-- upvalues: (copy) v_u_53
	v_u_53[p126.PassId] = p126
end
v26(v119, v113(v120))
task.wait()
local v_u_127 = v_u_20.Container["2025HalloweenPackageVol1"]
local v128 = v_u_47
local v129 = {
	["PassId"] = "2025HalloweenPackageVol1",
	["Name"] = v_u_127.DisplayName or v_u_127.Id,
	["Description"] = v_u_127.Description,
	["ImageId"] = v_u_127.ImageId,
	["Timestamp"] = v_u_127.LimitedTime or 0,
	["PurchaseCount"] = v_u_17.Data.ProductPurchaseCounts[v_u_127.Id] or 0,
	["PurchaseLimit"] = v_u_127.PurchaseLimit,
	["Price"] = v_u_127.Price,
	["LayoutOrder"] = 1,
	["showDescription"] = true,
	["isPackage"] = true
}
local v_u_130 = nil
function v129.PurchaseButtonClick()
	-- upvalues: (ref) v_u_108, (copy) v_u_17, (copy) v_u_127, (copy) v_u_12, (copy) v_u_130, (copy) v_u_76, (copy) v_u_45, (copy) v_u_2, (ref) v_u_111, (ref) v_u_110, (copy) v_u_6, (copy) v_u_8, (ref) v_u_109, (copy) v_u_4, (ref) v_u_112, (copy) v_u_22
	if v_u_108 then
		return
	elseif table.find(v_u_17.Data.OwnedPasses, v_u_127.PassId) then
		return v_u_12.Notify("Error", "You already purchased this product.", 10, "Warn")
	elseif v_u_127.PurchaseLimit and (v_u_17.Data.ProductPurchaseCounts[v_u_127.Id] and v_u_17.Data.ProductPurchaseCounts[v_u_127.Id] >= v_u_127.PurchaseLimit) then
		return v_u_12.Notify("Error", "You\'ve reached the purchase limit", 7, "Warn")
	elseif v_u_127.Alternatives and not v_u_130 and (not v_u_127.Alternatives.PurchaseLimit or (v_u_17.Data.AlternativePurchaseCounts[v_u_127.Id] or 0) < v_u_127.Alternatives.PurchaseLimit) then
		v_u_108 = true
		local v131, v132 = v_u_76(v_u_127)
		if v131 then
			local v133 = v_u_127.Alternatives
			v_u_45.Alternative = v133.Name
			v_u_45.AlternativeColor = v133.Color or Color3.new(1, 1, 1)
			v_u_45.PromptVisible = true
			v_u_45.Price = v132
			v_u_45.RobuxPrice = v131
			task.defer(function()
				-- upvalues: (ref) v_u_2, (ref) v_u_111
				task.wait()
				if v_u_2.SelectedObject ~= nil then
					v_u_2.SelectedObject = v_u_111._yesButton.__object
				end
			end)
			local v134 = v_u_111:GetResult(true)
			if v134 == true then
				if v_u_127.ProductId then
					v_u_110 = v_u_127.ProductId
					v_u_6:PromptProductPurchase(v_u_8, v_u_127.ProductId)
				else
					v_u_6:PromptGamePassPurchase(v_u_8, v_u_127.PassId)
				end
			elseif v134 == false then
				v_u_109 = v_u_4:GenerateGUID(false)
				v_u_112 = v_u_127
				v_u_22.CurrencyPurchase.send({
					["CurrencyType"] = v133.Name,
					["ProductName"] = v_u_127.Id,
					["RayId"] = v_u_109
				})
				v_u_45.Purchasing = true
			else
				v_u_45.PromptVisible = false
				v_u_108 = false
			end
		else
			v_u_108 = false
			return v_u_12.Notify("Error", "Price fetch failed. Please try later.", 15, "Warn")
		end
	elseif v_u_127.ProductId then
		v_u_110 = v_u_127.ProductId
		v_u_6:PromptProductPurchase(v_u_8, v_u_127.ProductId)
	else
		v_u_6:PromptGamePassPurchase(v_u_8, v_u_127.PassId)
	end
end
function v129.GiftButtonClick()
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_127
	v_u_12.PlaySFX("Click", "UISounds")
	v_u_6:PromptProductPurchase(v_u_8, v_u_127.GamepassGiftProductId)
end
v129.ProductList = {
	{
		["name"] = "",
		["items"] = require(script.HalloweenPackages)[1]
	}
}
v129[v25.Created] = function(p135)
	-- upvalues: (copy) v_u_53
	v_u_53[p135.PassId] = p135
end
v26(v128, v113(v129))
task.wait()
local v_u_136 = v_u_20.Container["2025HalloweenPackageVol2"]
local v137 = v_u_47
local v138 = {
	["PassId"] = "2025HalloweenPackageVol2",
	["Name"] = v_u_136.DisplayName or v_u_136.Id,
	["Description"] = v_u_136.Description,
	["ImageId"] = v_u_136.ImageId,
	["Timestamp"] = v_u_136.LimitedTime or 0,
	["PurchaseCount"] = v_u_17.Data.ProductPurchaseCounts[v_u_136.Id] or 0,
	["PurchaseLimit"] = v_u_136.PurchaseLimit,
	["Price"] = v_u_136.Price,
	["LayoutOrder"] = 2,
	["showDescription"] = true,
	["isPackage"] = true
}
local v_u_139 = nil
function v138.PurchaseButtonClick()
	-- upvalues: (ref) v_u_108, (copy) v_u_17, (copy) v_u_136, (copy) v_u_12, (copy) v_u_139, (copy) v_u_76, (copy) v_u_45, (copy) v_u_2, (ref) v_u_111, (ref) v_u_110, (copy) v_u_6, (copy) v_u_8, (ref) v_u_109, (copy) v_u_4, (ref) v_u_112, (copy) v_u_22
	if v_u_108 then
		return
	elseif table.find(v_u_17.Data.OwnedPasses, v_u_136.PassId) then
		return v_u_12.Notify("Error", "You already purchased this product.", 10, "Warn")
	elseif v_u_136.PurchaseLimit and (v_u_17.Data.ProductPurchaseCounts[v_u_136.Id] and v_u_17.Data.ProductPurchaseCounts[v_u_136.Id] >= v_u_136.PurchaseLimit) then
		return v_u_12.Notify("Error", "You\'ve reached the purchase limit", 7, "Warn")
	elseif v_u_136.Alternatives and not v_u_139 and (not v_u_136.Alternatives.PurchaseLimit or (v_u_17.Data.AlternativePurchaseCounts[v_u_136.Id] or 0) < v_u_136.Alternatives.PurchaseLimit) then
		v_u_108 = true
		local v140, v141 = v_u_76(v_u_136)
		if v140 then
			local v142 = v_u_136.Alternatives
			v_u_45.Alternative = v142.Name
			v_u_45.AlternativeColor = v142.Color or Color3.new(1, 1, 1)
			v_u_45.PromptVisible = true
			v_u_45.Price = v141
			v_u_45.RobuxPrice = v140
			task.defer(function()
				-- upvalues: (ref) v_u_2, (ref) v_u_111
				task.wait()
				if v_u_2.SelectedObject ~= nil then
					v_u_2.SelectedObject = v_u_111._yesButton.__object
				end
			end)
			local v143 = v_u_111:GetResult(true)
			if v143 == true then
				if v_u_136.ProductId then
					v_u_110 = v_u_136.ProductId
					v_u_6:PromptProductPurchase(v_u_8, v_u_136.ProductId)
				else
					v_u_6:PromptGamePassPurchase(v_u_8, v_u_136.PassId)
				end
			elseif v143 == false then
				v_u_109 = v_u_4:GenerateGUID(false)
				v_u_112 = v_u_136
				v_u_22.CurrencyPurchase.send({
					["CurrencyType"] = v142.Name,
					["ProductName"] = v_u_136.Id,
					["RayId"] = v_u_109
				})
				v_u_45.Purchasing = true
			else
				v_u_45.PromptVisible = false
				v_u_108 = false
			end
		else
			v_u_108 = false
			return v_u_12.Notify("Error", "Price fetch failed. Please try later.", 15, "Warn")
		end
	elseif v_u_136.ProductId then
		v_u_110 = v_u_136.ProductId
		v_u_6:PromptProductPurchase(v_u_8, v_u_136.ProductId)
	else
		v_u_6:PromptGamePassPurchase(v_u_8, v_u_136.PassId)
	end
end
function v138.GiftButtonClick()
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_136
	v_u_12.PlaySFX("Click", "UISounds")
	v_u_6:PromptProductPurchase(v_u_8, v_u_136.GamepassGiftProductId)
end
v138.ProductList = {
	{
		["name"] = "",
		["items"] = require(script.HalloweenPackages)[2]
	}
}
v138[v25.Created] = function(p144)
	-- upvalues: (copy) v_u_53
	v_u_53[p144.PassId] = p144
end
v26(v137, v113(v138))
task.wait()
local v_u_145 = v_u_20.Container["2025HalloweenPackageVol3"]
local v146 = v_u_47
local v147 = {
	["PassId"] = "2025HalloweenPackageVol3",
	["Name"] = v_u_145.DisplayName or v_u_145.Id,
	["Description"] = v_u_145.Description,
	["ImageId"] = v_u_145.ImageId,
	["Timestamp"] = v_u_145.LimitedTime or 0,
	["PurchaseCount"] = v_u_17.Data.ProductPurchaseCounts[v_u_145.Id] or 0,
	["PurchaseLimit"] = v_u_145.PurchaseLimit,
	["Price"] = v_u_145.Price,
	["LayoutOrder"] = 3,
	["showDescription"] = true,
	["isPackage"] = true
}
local v_u_148 = nil
function v147.PurchaseButtonClick()
	-- upvalues: (ref) v_u_108, (copy) v_u_17, (copy) v_u_145, (copy) v_u_12, (copy) v_u_148, (copy) v_u_76, (copy) v_u_45, (copy) v_u_2, (ref) v_u_111, (ref) v_u_110, (copy) v_u_6, (copy) v_u_8, (ref) v_u_109, (copy) v_u_4, (ref) v_u_112, (copy) v_u_22
	if v_u_108 then
		return
	elseif table.find(v_u_17.Data.OwnedPasses, v_u_145.PassId) then
		return v_u_12.Notify("Error", "You already purchased this product.", 10, "Warn")
	elseif v_u_145.PurchaseLimit and (v_u_17.Data.ProductPurchaseCounts[v_u_145.Id] and v_u_17.Data.ProductPurchaseCounts[v_u_145.Id] >= v_u_145.PurchaseLimit) then
		return v_u_12.Notify("Error", "You\'ve reached the purchase limit", 7, "Warn")
	elseif v_u_145.Alternatives and not v_u_148 and (not v_u_145.Alternatives.PurchaseLimit or (v_u_17.Data.AlternativePurchaseCounts[v_u_145.Id] or 0) < v_u_145.Alternatives.PurchaseLimit) then
		v_u_108 = true
		local v149, v150 = v_u_76(v_u_145)
		if v149 then
			local v151 = v_u_145.Alternatives
			v_u_45.Alternative = v151.Name
			v_u_45.AlternativeColor = v151.Color or Color3.new(1, 1, 1)
			v_u_45.PromptVisible = true
			v_u_45.Price = v150
			v_u_45.RobuxPrice = v149
			task.defer(function()
				-- upvalues: (ref) v_u_2, (ref) v_u_111
				task.wait()
				if v_u_2.SelectedObject ~= nil then
					v_u_2.SelectedObject = v_u_111._yesButton.__object
				end
			end)
			local v152 = v_u_111:GetResult(true)
			if v152 == true then
				if v_u_145.ProductId then
					v_u_110 = v_u_145.ProductId
					v_u_6:PromptProductPurchase(v_u_8, v_u_145.ProductId)
				else
					v_u_6:PromptGamePassPurchase(v_u_8, v_u_145.PassId)
				end
			elseif v152 == false then
				v_u_109 = v_u_4:GenerateGUID(false)
				v_u_112 = v_u_145
				v_u_22.CurrencyPurchase.send({
					["CurrencyType"] = v151.Name,
					["ProductName"] = v_u_145.Id,
					["RayId"] = v_u_109
				})
				v_u_45.Purchasing = true
			else
				v_u_45.PromptVisible = false
				v_u_108 = false
			end
		else
			v_u_108 = false
			return v_u_12.Notify("Error", "Price fetch failed. Please try later.", 15, "Warn")
		end
	elseif v_u_145.ProductId then
		v_u_110 = v_u_145.ProductId
		v_u_6:PromptProductPurchase(v_u_8, v_u_145.ProductId)
	else
		v_u_6:PromptGamePassPurchase(v_u_8, v_u_145.PassId)
	end
end
function v147.GiftButtonClick()
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_145
	v_u_12.PlaySFX("Click", "UISounds")
	v_u_6:PromptProductPurchase(v_u_8, v_u_145.GamepassGiftProductId)
end
v147.ProductList = {
	{
		["name"] = "",
		["items"] = require(script.HalloweenPackages)[3]
	}
}
v147[v25.Created] = function(p153)
	-- upvalues: (copy) v_u_53
	v_u_53[p153.PassId] = p153
end
v26(v146, v113(v147))
task.wait()
local v_u_154 = v_u_20.Container.UpdatePack1
local v155 = v_u_47
local v156 = {
	["PassId"] = "UpdatePack1",
	["Name"] = v_u_154.DisplayName or v_u_154.Id,
	["Description"] = v_u_154.Description,
	["ImageId"] = v_u_154.ImageId,
	["Timestamp"] = v_u_154.LimitedTime or 0,
	["PurchaseCount"] = v_u_17.Data.ProductPurchaseCounts[v_u_154.Id] or 0,
	["PurchaseLimit"] = v_u_154.PurchaseLimit,
	["Price"] = v_u_154.Price,
	["LayoutOrder"] = 4
}
local v_u_157 = nil
function v156.PurchaseButtonClick()
	-- upvalues: (ref) v_u_108, (copy) v_u_17, (copy) v_u_154, (copy) v_u_12, (copy) v_u_157, (copy) v_u_76, (copy) v_u_45, (copy) v_u_2, (ref) v_u_111, (ref) v_u_110, (copy) v_u_6, (copy) v_u_8, (ref) v_u_109, (copy) v_u_4, (ref) v_u_112, (copy) v_u_22
	if v_u_108 then
		return
	elseif table.find(v_u_17.Data.OwnedPasses, v_u_154.PassId) then
		return v_u_12.Notify("Error", "You already purchased this product.", 10, "Warn")
	elseif v_u_154.PurchaseLimit and (v_u_17.Data.ProductPurchaseCounts[v_u_154.Id] and v_u_17.Data.ProductPurchaseCounts[v_u_154.Id] >= v_u_154.PurchaseLimit) then
		return v_u_12.Notify("Error", "You\'ve reached the purchase limit", 7, "Warn")
	elseif v_u_154.Alternatives and not v_u_157 and (not v_u_154.Alternatives.PurchaseLimit or (v_u_17.Data.AlternativePurchaseCounts[v_u_154.Id] or 0) < v_u_154.Alternatives.PurchaseLimit) then
		v_u_108 = true
		local v158, v159 = v_u_76(v_u_154)
		if v158 then
			local v160 = v_u_154.Alternatives
			v_u_45.Alternative = v160.Name
			v_u_45.AlternativeColor = v160.Color or Color3.new(1, 1, 1)
			v_u_45.PromptVisible = true
			v_u_45.Price = v159
			v_u_45.RobuxPrice = v158
			task.defer(function()
				-- upvalues: (ref) v_u_2, (ref) v_u_111
				task.wait()
				if v_u_2.SelectedObject ~= nil then
					v_u_2.SelectedObject = v_u_111._yesButton.__object
				end
			end)
			local v161 = v_u_111:GetResult(true)
			if v161 == true then
				if v_u_154.ProductId then
					v_u_110 = v_u_154.ProductId
					v_u_6:PromptProductPurchase(v_u_8, v_u_154.ProductId)
				else
					v_u_6:PromptGamePassPurchase(v_u_8, v_u_154.PassId)
				end
			elseif v161 == false then
				v_u_109 = v_u_4:GenerateGUID(false)
				v_u_112 = v_u_154
				v_u_22.CurrencyPurchase.send({
					["CurrencyType"] = v160.Name,
					["ProductName"] = v_u_154.Id,
					["RayId"] = v_u_109
				})
				v_u_45.Purchasing = true
			else
				v_u_45.PromptVisible = false
				v_u_108 = false
			end
		else
			v_u_108 = false
			return v_u_12.Notify("Error", "Price fetch failed. Please try later.", 15, "Warn")
		end
	elseif v_u_154.ProductId then
		v_u_110 = v_u_154.ProductId
		v_u_6:PromptProductPurchase(v_u_8, v_u_154.ProductId)
	else
		v_u_6:PromptGamePassPurchase(v_u_8, v_u_154.PassId)
	end
end
function v156.GiftButtonClick()
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_154
	v_u_12.PlaySFX("Click", "UISounds")
	v_u_6:PromptProductPurchase(v_u_8, v_u_154.GamepassGiftProductId)
end
v156.ProductList = {
	{
		["name"] = "20 Potion Chests",
		["items"] = v114
	},
	{
		["name"] = "5 Rare Potion Chests",
		["items"] = v115
	}
}
v156[v25.Created] = function(p162)
	-- upvalues: (copy) v_u_53
	v_u_53[p162.PassId] = p162
end
v26(v155, v113(v156))
task.wait()
local v_u_163 = v_u_20.Container.UpdatePack2
local v164 = v_u_47
local v165 = {
	["PassId"] = "UpdatePack2",
	["Name"] = v_u_163.DisplayName or v_u_163.Id,
	["Description"] = v_u_163.Description,
	["ImageId"] = v_u_163.ImageId,
	["Timestamp"] = v_u_163.LimitedTime or 0,
	["PurchaseCount"] = v_u_17.Data.ProductPurchaseCounts[v_u_163.Id] or 0,
	["PurchaseLimit"] = v_u_163.PurchaseLimit,
	["Price"] = v_u_163.Price,
	["LayoutOrder"] = 5
}
local v_u_166 = nil
function v165.PurchaseButtonClick()
	-- upvalues: (ref) v_u_108, (copy) v_u_17, (copy) v_u_163, (copy) v_u_12, (copy) v_u_166, (copy) v_u_76, (copy) v_u_45, (copy) v_u_2, (ref) v_u_111, (ref) v_u_110, (copy) v_u_6, (copy) v_u_8, (ref) v_u_109, (copy) v_u_4, (ref) v_u_112, (copy) v_u_22
	if v_u_108 then
		return
	elseif table.find(v_u_17.Data.OwnedPasses, v_u_163.PassId) then
		return v_u_12.Notify("Error", "You already purchased this product.", 10, "Warn")
	elseif v_u_163.PurchaseLimit and (v_u_17.Data.ProductPurchaseCounts[v_u_163.Id] and v_u_17.Data.ProductPurchaseCounts[v_u_163.Id] >= v_u_163.PurchaseLimit) then
		return v_u_12.Notify("Error", "You\'ve reached the purchase limit", 7, "Warn")
	elseif v_u_163.Alternatives and not v_u_166 and (not v_u_163.Alternatives.PurchaseLimit or (v_u_17.Data.AlternativePurchaseCounts[v_u_163.Id] or 0) < v_u_163.Alternatives.PurchaseLimit) then
		v_u_108 = true
		local v167, v168 = v_u_76(v_u_163)
		if v167 then
			local v169 = v_u_163.Alternatives
			v_u_45.Alternative = v169.Name
			v_u_45.AlternativeColor = v169.Color or Color3.new(1, 1, 1)
			v_u_45.PromptVisible = true
			v_u_45.Price = v168
			v_u_45.RobuxPrice = v167
			task.defer(function()
				-- upvalues: (ref) v_u_2, (ref) v_u_111
				task.wait()
				if v_u_2.SelectedObject ~= nil then
					v_u_2.SelectedObject = v_u_111._yesButton.__object
				end
			end)
			local v170 = v_u_111:GetResult(true)
			if v170 == true then
				if v_u_163.ProductId then
					v_u_110 = v_u_163.ProductId
					v_u_6:PromptProductPurchase(v_u_8, v_u_163.ProductId)
				else
					v_u_6:PromptGamePassPurchase(v_u_8, v_u_163.PassId)
				end
			elseif v170 == false then
				v_u_109 = v_u_4:GenerateGUID(false)
				v_u_112 = v_u_163
				v_u_22.CurrencyPurchase.send({
					["CurrencyType"] = v169.Name,
					["ProductName"] = v_u_163.Id,
					["RayId"] = v_u_109
				})
				v_u_45.Purchasing = true
			else
				v_u_45.PromptVisible = false
				v_u_108 = false
			end
		else
			v_u_108 = false
			return v_u_12.Notify("Error", "Price fetch failed. Please try later.", 15, "Warn")
		end
	elseif v_u_163.ProductId then
		v_u_110 = v_u_163.ProductId
		v_u_6:PromptProductPurchase(v_u_8, v_u_163.ProductId)
	else
		v_u_6:PromptGamePassPurchase(v_u_8, v_u_163.PassId)
	end
end
function v165.GiftButtonClick()
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_163
	v_u_12.PlaySFX("Click", "UISounds")
	v_u_6:PromptProductPurchase(v_u_8, v_u_163.GamepassGiftProductId)
end
v165.ProductList = {
	{
		["name"] = "50 Potion Chests",
		["items"] = v114
	},
	{
		["name"] = "10 Rare Potion Chests",
		["items"] = v115
	},
	{
		["name"] = "3 Mega Potion Chests",
		["items"] = v116
	}
}
v165[v25.Created] = function(p171)
	-- upvalues: (copy) v_u_53
	v_u_53[p171.PassId] = p171
end
v26(v164, v113(v165))
task.wait()
local v_u_172 = v_u_20.Container.UpdatePack3
local v173 = v_u_47
local v174 = {
	["PassId"] = "UpdatePack3",
	["Name"] = v_u_172.DisplayName or v_u_172.Id,
	["Description"] = v_u_172.Description,
	["ImageId"] = v_u_172.ImageId,
	["Timestamp"] = v_u_172.LimitedTime or 0,
	["PurchaseCount"] = v_u_17.Data.ProductPurchaseCounts[v_u_172.Id] or 0,
	["PurchaseLimit"] = v_u_172.PurchaseLimit,
	["Price"] = v_u_172.Price,
	["LayoutOrder"] = 6
}
local v_u_175 = nil
function v174.PurchaseButtonClick()
	-- upvalues: (ref) v_u_108, (copy) v_u_17, (copy) v_u_172, (copy) v_u_12, (copy) v_u_175, (copy) v_u_76, (copy) v_u_45, (copy) v_u_2, (ref) v_u_111, (ref) v_u_110, (copy) v_u_6, (copy) v_u_8, (ref) v_u_109, (copy) v_u_4, (ref) v_u_112, (copy) v_u_22
	if v_u_108 then
		return
	elseif table.find(v_u_17.Data.OwnedPasses, v_u_172.PassId) then
		return v_u_12.Notify("Error", "You already purchased this product.", 10, "Warn")
	elseif v_u_172.PurchaseLimit and (v_u_17.Data.ProductPurchaseCounts[v_u_172.Id] and v_u_17.Data.ProductPurchaseCounts[v_u_172.Id] >= v_u_172.PurchaseLimit) then
		return v_u_12.Notify("Error", "You\'ve reached the purchase limit", 7, "Warn")
	elseif v_u_172.Alternatives and not v_u_175 and (not v_u_172.Alternatives.PurchaseLimit or (v_u_17.Data.AlternativePurchaseCounts[v_u_172.Id] or 0) < v_u_172.Alternatives.PurchaseLimit) then
		v_u_108 = true
		local v176, v177 = v_u_76(v_u_172)
		if v176 then
			local v178 = v_u_172.Alternatives
			v_u_45.Alternative = v178.Name
			v_u_45.AlternativeColor = v178.Color or Color3.new(1, 1, 1)
			v_u_45.PromptVisible = true
			v_u_45.Price = v177
			v_u_45.RobuxPrice = v176
			task.defer(function()
				-- upvalues: (ref) v_u_2, (ref) v_u_111
				task.wait()
				if v_u_2.SelectedObject ~= nil then
					v_u_2.SelectedObject = v_u_111._yesButton.__object
				end
			end)
			local v179 = v_u_111:GetResult(true)
			if v179 == true then
				if v_u_172.ProductId then
					v_u_110 = v_u_172.ProductId
					v_u_6:PromptProductPurchase(v_u_8, v_u_172.ProductId)
				else
					v_u_6:PromptGamePassPurchase(v_u_8, v_u_172.PassId)
				end
			elseif v179 == false then
				v_u_109 = v_u_4:GenerateGUID(false)
				v_u_112 = v_u_172
				v_u_22.CurrencyPurchase.send({
					["CurrencyType"] = v178.Name,
					["ProductName"] = v_u_172.Id,
					["RayId"] = v_u_109
				})
				v_u_45.Purchasing = true
			else
				v_u_45.PromptVisible = false
				v_u_108 = false
			end
		else
			v_u_108 = false
			return v_u_12.Notify("Error", "Price fetch failed. Please try later.", 15, "Warn")
		end
	elseif v_u_172.ProductId then
		v_u_110 = v_u_172.ProductId
		v_u_6:PromptProductPurchase(v_u_8, v_u_172.ProductId)
	else
		v_u_6:PromptGamePassPurchase(v_u_8, v_u_172.PassId)
	end
end
function v174.GiftButtonClick()
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_172
	v_u_12.PlaySFX("Click", "UISounds")
	v_u_6:PromptProductPurchase(v_u_8, v_u_172.GamepassGiftProductId)
end
v174.ProductList = {
	{
		["name"] = "100 Potion Chests",
		["items"] = v114
	},
	{
		["name"] = "25 Rare Potion Chests",
		["items"] = v115
	},
	{
		["name"] = "10 Mega Potion Chests",
		["items"] = v116
	}
}
v174[v25.Created] = function(p180)
	-- upvalues: (copy) v_u_53
	v_u_53[p180.PassId] = p180
end
v26(v173, v113(v174))
task.wait()
local v_u_181 = v_u_20.Container.UpdatePack4
local v182 = v_u_47
local v183 = {
	["PassId"] = "UpdatePack4",
	["Name"] = v_u_181.DisplayName or v_u_181.Id,
	["Description"] = v_u_181.Description,
	["ImageId"] = v_u_181.ImageId,
	["Timestamp"] = v_u_181.LimitedTime or 0,
	["PurchaseCount"] = v_u_17.Data.ProductPurchaseCounts[v_u_181.Id] or 0,
	["PurchaseLimit"] = v_u_181.PurchaseLimit,
	["Price"] = v_u_181.Price,
	["LayoutOrder"] = 7
}
local v_u_184 = nil
function v183.PurchaseButtonClick()
	-- upvalues: (ref) v_u_108, (copy) v_u_17, (copy) v_u_181, (copy) v_u_12, (copy) v_u_184, (copy) v_u_76, (copy) v_u_45, (copy) v_u_2, (ref) v_u_111, (ref) v_u_110, (copy) v_u_6, (copy) v_u_8, (ref) v_u_109, (copy) v_u_4, (ref) v_u_112, (copy) v_u_22
	if v_u_108 then
		return
	elseif table.find(v_u_17.Data.OwnedPasses, v_u_181.PassId) then
		return v_u_12.Notify("Error", "You already purchased this product.", 10, "Warn")
	elseif v_u_181.PurchaseLimit and (v_u_17.Data.ProductPurchaseCounts[v_u_181.Id] and v_u_17.Data.ProductPurchaseCounts[v_u_181.Id] >= v_u_181.PurchaseLimit) then
		return v_u_12.Notify("Error", "You\'ve reached the purchase limit", 7, "Warn")
	elseif v_u_181.Alternatives and not v_u_184 and (not v_u_181.Alternatives.PurchaseLimit or (v_u_17.Data.AlternativePurchaseCounts[v_u_181.Id] or 0) < v_u_181.Alternatives.PurchaseLimit) then
		v_u_108 = true
		local v185, v186 = v_u_76(v_u_181)
		if v185 then
			local v187 = v_u_181.Alternatives
			v_u_45.Alternative = v187.Name
			v_u_45.AlternativeColor = v187.Color or Color3.new(1, 1, 1)
			v_u_45.PromptVisible = true
			v_u_45.Price = v186
			v_u_45.RobuxPrice = v185
			task.defer(function()
				-- upvalues: (ref) v_u_2, (ref) v_u_111
				task.wait()
				if v_u_2.SelectedObject ~= nil then
					v_u_2.SelectedObject = v_u_111._yesButton.__object
				end
			end)
			local v188 = v_u_111:GetResult(true)
			if v188 == true then
				if v_u_181.ProductId then
					v_u_110 = v_u_181.ProductId
					v_u_6:PromptProductPurchase(v_u_8, v_u_181.ProductId)
				else
					v_u_6:PromptGamePassPurchase(v_u_8, v_u_181.PassId)
				end
			elseif v188 == false then
				v_u_109 = v_u_4:GenerateGUID(false)
				v_u_112 = v_u_181
				v_u_22.CurrencyPurchase.send({
					["CurrencyType"] = v187.Name,
					["ProductName"] = v_u_181.Id,
					["RayId"] = v_u_109
				})
				v_u_45.Purchasing = true
			else
				v_u_45.PromptVisible = false
				v_u_108 = false
			end
		else
			v_u_108 = false
			return v_u_12.Notify("Error", "Price fetch failed. Please try later.", 15, "Warn")
		end
	elseif v_u_181.ProductId then
		v_u_110 = v_u_181.ProductId
		v_u_6:PromptProductPurchase(v_u_8, v_u_181.ProductId)
	else
		v_u_6:PromptGamePassPurchase(v_u_8, v_u_181.PassId)
	end
end
function v183.GiftButtonClick()
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_181
	v_u_12.PlaySFX("Click", "UISounds")
	v_u_6:PromptProductPurchase(v_u_8, v_u_181.GamepassGiftProductId)
end
v183.ProductList = {
	{
		["name"] = "100 Potion Chests",
		["items"] = v114
	},
	{
		["name"] = "60 Rare Potion Chests",
		["items"] = v115
	},
	{
		["name"] = "40 Mega Potion Chests",
		["items"] = v116
	}
}
v183[v25.Created] = function(p189)
	-- upvalues: (copy) v_u_53
	v_u_53[p189.PassId] = p189
end
v26(v182, v113(v183))
for v190, v_u_191 in ipairs(v_u_20) do
	local v192 = {
		["PassId"] = v_u_191.Id,
		["Name"] = v_u_191.DisplayName or v_u_191.Id,
		["Description"] = v_u_191.Description,
		["ImageId"] = v_u_191.ImageId,
		["Timestamp"] = v_u_191.LimitedTime or 0,
		["PurchaseCount"] = v_u_17.Data.ProductPurchaseCounts[v_u_191.Id] or 0,
		["PurchaseLimit"] = v_u_191.PurchaseLimit
	}
	local v_u_193 = nil
	function v192.PurchaseButtonClick()
		-- upvalues: (ref) v_u_108, (copy) v_u_17, (copy) v_u_191, (copy) v_u_12, (copy) v_u_193, (copy) v_u_76, (copy) v_u_45, (copy) v_u_2, (ref) v_u_111, (ref) v_u_110, (copy) v_u_6, (copy) v_u_8, (ref) v_u_109, (copy) v_u_4, (ref) v_u_112, (copy) v_u_22
		if v_u_108 then
			return
		elseif table.find(v_u_17.Data.OwnedPasses, v_u_191.PassId) then
			return v_u_12.Notify("Error", "You already purchased this product.", 10, "Warn")
		elseif v_u_191.PurchaseLimit and (v_u_17.Data.ProductPurchaseCounts[v_u_191.Id] and v_u_17.Data.ProductPurchaseCounts[v_u_191.Id] >= v_u_191.PurchaseLimit) then
			return v_u_12.Notify("Error", "You\'ve reached the purchase limit", 7, "Warn")
		elseif v_u_191.Alternatives and not v_u_193 and (not v_u_191.Alternatives.PurchaseLimit or (v_u_17.Data.AlternativePurchaseCounts[v_u_191.Id] or 0) < v_u_191.Alternatives.PurchaseLimit) then
			v_u_108 = true
			local v194, v195 = v_u_76(v_u_191)
			if v194 then
				local v196 = v_u_191.Alternatives
				v_u_45.Alternative = v196.Name
				v_u_45.AlternativeColor = v196.Color or Color3.new(1, 1, 1)
				v_u_45.PromptVisible = true
				v_u_45.Price = v195
				v_u_45.RobuxPrice = v194
				task.defer(function()
					-- upvalues: (ref) v_u_2, (ref) v_u_111
					task.wait()
					if v_u_2.SelectedObject ~= nil then
						v_u_2.SelectedObject = v_u_111._yesButton.__object
					end
				end)
				local v197 = v_u_111:GetResult(true)
				if v197 == true then
					if v_u_191.ProductId then
						v_u_110 = v_u_191.ProductId
						v_u_6:PromptProductPurchase(v_u_8, v_u_191.ProductId)
					else
						v_u_6:PromptGamePassPurchase(v_u_8, v_u_191.PassId)
					end
				elseif v197 == false then
					v_u_109 = v_u_4:GenerateGUID(false)
					v_u_112 = v_u_191
					v_u_22.CurrencyPurchase.send({
						["CurrencyType"] = v196.Name,
						["ProductName"] = v_u_191.Id,
						["RayId"] = v_u_109
					})
					v_u_45.Purchasing = true
				else
					v_u_45.PromptVisible = false
					v_u_108 = false
				end
			else
				v_u_108 = false
				return v_u_12.Notify("Error", "Price fetch failed. Please try later.", 15, "Warn")
			end
		elseif v_u_191.ProductId then
			v_u_110 = v_u_191.ProductId
			v_u_6:PromptProductPurchase(v_u_8, v_u_191.ProductId)
		else
			v_u_6:PromptGamePassPurchase(v_u_8, v_u_191.PassId)
		end
	end
	function v192.GiftButtonClick()
		-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_191
		v_u_12.PlaySFX("Click", "UISounds")
		v_u_6:PromptProductPurchase(v_u_8, v_u_191.GamepassGiftProductId)
	end
	v192.IsLast = v190 == #v_u_20
	v192.Price = v_u_191.Price
	v192.altExists = v_u_191.Alternatives ~= nil
	v192.altLimit = v_u_191.Alternatives and (v_u_191.Alternatives.PurchaseLimit or (1 / 0)) or (1 / 0)
	v192.LayoutOrder = v190 + 7
	local v198 = v43(v192)
	if not v_u_191.DontRender then
		v26(v_u_47, v198)
		v_u_53[v_u_191.Id] = v198
	end
end
v5.LastInputTypeChanged:Connect(function(p199)
	-- upvalues: (ref) v_u_18
	if p199.Name:lower():find("gamepad") then
		v_u_18 = true
	else
		v_u_18 = false
	end
end)
return v_u_7
