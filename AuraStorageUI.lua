-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
local v3 = v2:WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Utility"))
local v5 = v3:WaitForChild("UI")
local v6 = v5:WaitForChild("Components")
local v_u_7 = require(v5:WaitForChild("Quad"))
local v8 = v2:WaitForChild("Storage")
local v_u_9 = require(v8:WaitForChild("RarityDB"))
local v_u_10 = v1.LocalPlayer
local v11 = {}
local _ = v_u_7.Lang
local _ = v_u_7.Round
local v12 = v_u_7.Class
local v13 = v_u_7.Mount
local v14 = v_u_7.Store
local v15 = v_u_7.Event
local _ = v_u_7.Tween
local _ = v_u_7.Signal
local v16 = v12("ImageLabel")
v12("ImageButton")
local v17 = v12("TextLabel")
local v18 = v12("CanvasGroup")
local v19 = v12("UIStroke")
local v20 = v12("Frame")
local v21 = v12("UIGradient")
local v22 = v12("ScrollingFrame")
local v23 = v12("UIListLayout")
local v24 = v12("TextBox")
local v25 = v12("ImageButton")
local v26 = v12("UIGridLayout")
local v27 = v12("UIAspectRatioConstraint")
local v28 = require(v6:WaitForChild("TextButton"))
local v29 = require(v6:WaitForChild("WarningFrame"))
local v30 = v12(script:WaitForChild("Item"))
local v31 = v12(v28)
local v32 = v12(v29)
local v33 = v12(v6:WaitForChild("Shadow"))
local v34 = v12(v6:WaitForChild("Corner"))
local v35 = v12(v6:WaitForChild("AuraLabel"))
local v36 = require(v3:WaitForChild("GoodSignal"))
local v_u_37 = v14.GetStore("AuraStorage")
v_u_37.IsEquipped = false
v_u_37.IsRegularPage = true
v_u_37.SelectedName = "Common"
v_u_37.SelectedIndex = 1
v_u_37.IsSpecialAura = false
v_u_37.HasSerial = false
v_u_37.Serial = 0
v_u_37.DiscoverTime = 0
v_u_37.Luck = 0
v_u_37.Rolls = 0
v_u_37.ExpendCost = 10000
v_u_37.IsLocked = false
v_u_37.WarningFrameVisible = false
v_u_37.Auras = 1
v_u_37.MaxCapacity = 1
v_u_37.SearchText = ""
v_u_37.SortType = "Tier"
v_u_37.AuraAdded = v36.new()
v16.BackgroundColor3 = Color3.new()
v16.BorderSizePixel = 0
v17.TextColor3 = Color3.new(1, 1, 1)
v17.FontFace = v_u_7.FontBold
v17.BorderSizePixel = 0
v17.BackgroundColor3 = Color3.new()
v18.BackgroundColor3 = Color3.new()
v18.BorderSizePixel = 0
v31.TextColor3 = Color3.new(1, 1, 1)
v31.FontFace = v_u_7.FontBold
v31.BorderSizePixel = 0
v31.BackgroundColor3 = Color3.new()
v19.Color = Color3.new(1, 1, 1)
v19.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v19.Thickness = 1.5
v19.Transparency = 0.5
v20.BackgroundColor3 = Color3.new()
v20.BorderSizePixel = 0
v23.SortOrder = Enum.SortOrder.LayoutOrder
v25.BackgroundColor3 = Color3.new()
v25.BorderSizePixel = 0
local v38 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.2, 0.1),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
local v39 = v_u_7.IsMobile and 1.25 or 1
local v_u_40 = nil
v_u_40 = v20({
	["Visible"] = false,
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5 * v39, 0.55 * v39),
	v17({
		["TextColor3"] = Color3.new(1, 1, 1),
		["Text"] = "Aura Storage",
		["Size"] = UDim2.fromScale(1, 0.08),
		["TextScaled"] = true,
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		v25({
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.95, 0),
			["Size"] = UDim2.fromScale(1, 1),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			v16({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Image"] = "http://www.roblox.com/asset/?id=6031094678",
				["Size"] = UDim2.fromScale(0.8, 0.8),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["BackgroundTransparency"] = 1
			}),
			[v15("MouseButton1Down")] = function()
				-- upvalues: (copy) v_u_4, (ref) v_u_40
				v_u_4.PlaySFX("Click", "UISounds")
				v_u_40.Visible = false
			end
		}),
		v34({})
	}),
	v25({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.3,
		["Visible"] = v_u_37("WarningFrameVisible"),
		["ZIndex"] = 99,
		["AutoButtonColor"] = false,
		v32({
			["Size"] = UDim2.fromScale(0.4, 0.4),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["HeaderText"] = "[ Warning ]",
			["Description"] = "Are you sure to remove this aura?",
			["YesButtonText"] = "Remove",
			["YesButtonColor3"] = Color3.fromRGB(255, 53, 53),
			["NoButtonText"] = "Cancel",
			["NoButtonColor3"] = Color3.fromRGB(106, 173, 255),
			[v15.Created] = function(p41)
				-- upvalues: (copy) v_u_37
				v_u_37.WarningFrame = p41
			end
		})
	}),
	v20({
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.005, 0.09),
		["Size"] = UDim2.fromScale(0.29, 0.9),
		v20({
			["BackgroundTransparency"] = 0.65,
			["Size"] = UDim2.fromScale(1, 0.2),
			v20({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundTransparency"] = 0.65,
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.9, 0.65),
				v35({
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["Position"] = UDim2.fromScale(0.5, 0.4),
					["Size"] = UDim2.fromScale(1, 0.6),
					["Aura"] = v_u_37("SelectedName"),
					["Visible"] = v_u_37("SelectedIndex"):With(function(_, p42)
						return p42 ~= nil
					end)
				}),
				v35({
					["Visible"] = v_u_37("SelectedIndex"):With(function(_, p43)
						return p43 ~= nil
					end),
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["Position"] = UDim2.fromScale(0.5, 0.733),
					["Size"] = UDim2.fromScale(1, 0.3),
					["Aura"] = v_u_37("SelectedName"),
					["UseCustomText"] = true,
					["Text"] = v_u_37("SelectedName"):With(function(_, p44)
						-- upvalues: (copy) v_u_9
						return v_u_9:GetValue(p44).RarityString
					end)
				}),
				v21({
					["Transparency"] = v38
				}),
				v16({
					["Image"] = "rbxassetid://139156179732082",
					["AnchorPoint"] = Vector2.new(0.5, 1),
					["BackgroundTransparency"] = 1,
					["Position"] = UDim2.fromScale(0.5, 0),
					["Size"] = UDim2.fromScale(0.3, 0.15),
					["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
					["ZIndex"] = 3
				}),
				v16({
					["Image"] = "rbxassetid://139156179732082",
					["AnchorPoint"] = Vector2.new(0.5, 0),
					["BackgroundTransparency"] = 1,
					["Position"] = UDim2.fromScale(0.5, 1),
					["Size"] = UDim2.fromScale(0.3, 0.15),
					["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
					["Rotation"] = 180,
					["ZIndex"] = 3
				}),
				v20({
					["Size"] = UDim2.fromScale(1, 1),
					["BackgroundTransparency"] = 1,
					["ZIndex"] = 2,
					v20({
						["BackgroundColor3"] = Color3.new(1, 1, 1),
						["Size"] = UDim2.new(1, 0, 0, 1),
						v21({
							["Transparency"] = v38
						})
					}),
					v20({
						["BackgroundColor3"] = Color3.new(1, 1, 1),
						["AnchorPoint"] = Vector2.new(0, 1),
						["Position"] = UDim2.fromScale(0, 1),
						["Size"] = UDim2.new(1, 0, 0, 1),
						v21({
							["Transparency"] = v38
						})
					})
				})
			}),
			v33({}),
			v19({}),
			v34({
				["Size"] = 0.1
			})
		}),
		v20({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromScale(0.5, 0.225),
			["Size"] = UDim2.new(0.95, 0, 0, 1),
			v21({
				["Transparency"] = v38
			})
		}),
		v20({
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0, 0.25),
			["Size"] = UDim2.fromScale(1, 0.3),
			v20({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.05),
				["Size"] = UDim2.fromScale(0.95, 0.95),
				v23({
					["Padding"] = UDim.new(0.04, 0)
				}),
				v17({
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.14),
					["FontFace"] = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold),
					["Text"] = "[ Information ]",
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left
				}),
				v20({
					["BackgroundColor3"] = Color3.new(1, 1, 1),
					["Size"] = UDim2.new(0.9, 0, 0, 1),
					v21({
						["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0), NumberSequenceKeypoint.new(1, 1) })
					}),
					["LayoutOrder"] = 1
				}),
				v17({
					["Visible"] = v_u_37("SelectedIndex"):With(function(p45)
						return p45.SelectedIndex ~= nil
					end),
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.12),
					["FontFace"] = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Regular),
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left,
					["LayoutOrder"] = 2,
					["Text"] = v_u_37("Rolls,HasSerial,Serial"):With(function(p46)
						-- upvalues: (copy) v_u_4
						local v47 = p46.Rolls
						local v48 = p46.Serial
						if p46.HasSerial then
							return ("Serial #%*"):format((v_u_4.FormatNumber(v48)))
						else
							return ("Rolled at: %*"):format(not v47 and "[ Unknown ]" or v_u_4.FormatNumber(v47) .. " Rolls")
						end
					end),
					["TextColor3"] = v_u_37("HasSerial"):With(function(_, p49)
						if p49 then
							return Color3.fromRGB(120, 208, 255)
						else
							return Color3.new(1, 1, 1)
						end
					end)
				}),
				v17({
					["Visible"] = v_u_37("SelectedIndex,HasSerial"):With(function(p50)
						local v51
						if p50.SelectedIndex == nil then
							v51 = false
						else
							v51 = not p50.HasSerial
						end
						return v51
					end),
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.12),
					["FontFace"] = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Regular),
					["Text"] = v_u_37("Luck"):With(function(_, p52)
						-- upvalues: (copy) v_u_4
						local v53 = "With luck of %*"
						local v54
						if p52 then
							local v55 = v_u_4.FormatNumber
							local v56 = p52 * 100
							v54 = v55(math.floor(v56) / 100)
						else
							v54 = "[ Unknown ]"
						end
						return v53:format(v54)
					end),
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left,
					["LayoutOrder"] = 3
				}),
				v17({
					["Visible"] = v_u_37("SelectedIndex,HasSerial"):With(function(p57)
						local v58
						if p57.SelectedIndex == nil then
							v58 = false
						else
							v58 = not p57.HasSerial
						end
						return v58
					end),
					["BackgroundTransparency"] = 1,
					["Size"] = UDim2.fromScale(1, 0.12),
					["FontFace"] = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Regular),
					["Text"] = v_u_37("DiscoverTime"):With(function(_, p59)
						-- upvalues: (copy) v_u_10
						return "Time Discovered: " .. (p59 == nil and "[ Unknown ]" or DateTime.fromUnixTimestamp(p59):FormatLocalTime("LLL", v_u_10.LocaleId))
					end),
					["TextScaled"] = true,
					["TextXAlignment"] = Enum.TextXAlignment.Left,
					["LayoutOrder"] = 4
				})
			}),
			v19({}),
			v33({}),
			v34({
				["Size"] = 0.07
			})
		}),
		v20({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromScale(0.5, 0.575),
			["Size"] = UDim2.new(0.95, 0, 0, 1),
			v21({
				["Transparency"] = v38
			})
		}),
		v20({
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0, 0.6),
			["Size"] = UDim2.fromScale(1, 0.4),
			v20({
				["BackgroundTransparency"] = 1,
				["Size"] = UDim2.fromScale(0.9, 0.55),
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["Position"] = UDim2.fromScale(0.5, 0.07),
				v31({
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
					["BackgroundTransaprency"] = 0.65,
					["Position"] = UDim2.fromScale(0.5, 0.125),
					["Size"] = UDim2.fromScale(1, 0.25),
					["FontFace"] = v_u_7.FontDefault,
					["Text"] = v_u_37("IsEquipped"):With(function(_, p60)
						return p60 and "Unequip" or "Equip"
					end),
					["CornerSize"] = 0.27,
					["TextSize"] = UDim2.fromScale(1, 1),
					["HoverScale"] = 1.02,
					["Disabled"] = v_u_37("SelectedIndex"):With(function(_, p61)
						return p61 == nil
					end),
					["GlobalColor3"] = v_u_37("IsEquipped"):With(function(_, p62)
						return p62 and ColorSequence.new(Color3.fromHex("ffacdf"), Color3.fromHex("ff5356")) or ColorSequence.new(Color3.fromHex("aaff9d"), Color3.fromHex("6bff60"))
					end),
					[v15.Created] = function(p63)
						-- upvalues: (copy) v_u_37
						v_u_37.EquipButton = p63
					end
				}),
				v31({
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
					["BackgroundTransaprency"] = 0.65,
					["Position"] = UDim2.fromScale(0.5, 0.5),
					["Size"] = UDim2.fromScale(1, 0.25),
					["FontFace"] = v_u_7.FontDefault,
					["Text"] = "Remove",
					["CornerSize"] = 0.27,
					["TextSize"] = UDim2.fromScale(1, 1),
					["HoverScale"] = 1.02,
					["Visible"] = v_u_37("IsSpecialAura"):With(function(_, p64)
						return not p64
					end),
					["GlobalColor3"] = ColorSequence.new(Color3.fromHex("ffacdf"), Color3.fromHex("ff5356")),
					["Disabled"] = v_u_37("IsLocked,SelectedIndex"):With(function()
						-- upvalues: (copy) v_u_37
						return v_u_37.IsLocked or v_u_37.SelectedIndex == nil
					end),
					[v15.Created] = function(p65)
						-- upvalues: (copy) v_u_37
						v_u_37.RemoveButton = p65
					end
				}),
				v31({
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
					["BackgroundTransaprency"] = 0.65,
					["Position"] = UDim2.fromScale(0.5, 0.875),
					["Size"] = UDim2.fromScale(1, 0.25),
					["FontFace"] = v_u_7.FontDefault,
					["Text"] = v_u_37("IsLocked"):With(function(_, p66)
						return p66 and "Unlock" or "Lock"
					end),
					["CornerSize"] = 0.27,
					["TextSize"] = UDim2.fromScale(1, 1),
					["HoverScale"] = 1.02,
					["Visible"] = v_u_37("IsSpecialAura"):With(function(_, p67)
						return not p67
					end),
					["GlobalColor3"] = ColorSequence.new(Color3.fromHex("a9ecff"), Color3.fromHex("3e5bff")),
					["Disabled"] = v_u_37("SelectedIndex"):With(function(_, p68)
						return p68 == nil
					end),
					[v15.Created] = function(p69)
						-- upvalues: (copy) v_u_37
						v_u_37.LockButton = p69
					end
				})
			}),
			v31({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
				["BackgroundTransparency"] = 0.65,
				["Position"] = UDim2.fromScale(0.5, 0.87),
				["Size"] = UDim2.fromScale(0.9, 0.15),
				["HoverScale"] = 1.025,
				["GlobalColor3"] = ColorSequence.new(Color3.fromHex("ffffb3"), Color3.fromHex("ffbd54")),
				v17({
					["AnchorPoint"] = Vector2.new(0, 1),
					["BackgroundTransparency"] = 1,
					["Position"] = UDim2.fromScale(0, -0.2),
					["Size"] = UDim2.fromScale(1, 0.7),
					["Text"] = "[ Storage Upgrade ]",
					["TextScaled"] = true,
					v21({
						["Color"] = ColorSequence.new(Color3.fromHex("ffffb3"), Color3.fromHex("ffbd54")),
						["Rotation"] = 90
					})
				}),
				["Text"] = v_u_37("ExpendCost"):With(function(_, p70)
					-- upvalues: (copy) v_u_4
					return "\226\146\184 " .. v_u_4.FormatNumber(p70)
				end),
				[v15.Created] = function(p71)
					-- upvalues: (copy) v_u_37
					v_u_37.UpgradeButton = p71
				end
			}),
			v19({}),
			v33({}),
			v34({
				["Size"] = 0.06
			})
		})
	}),
	v20({
		["AnchorPoint"] = Vector2.new(1, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.995, 0.09),
		["Size"] = UDim2.fromScale(0.69, 0.9),
		v20({
			["BackgroundTransparency"] = 0.65,
			["Size"] = UDim2.fromScale(1, 0.87),
			["Position"] = UDim2.fromScale(0, 0.13),
			v20({
				["Size"] = UDim2.fromScale(1, 1),
				["BackgroundTransparency"] = 0.8,
				v21({
					["Rotation"] = 90,
					["Transparency"] = NumberSequence.new(1, 0)
				})
			}),
			v22({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.96, 0.92),
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["CanvasSize"] = UDim2.new(),
				["ScrollBarThickness"] = 0,
				["Visible"] = v_u_37("IsRegularPage"),
				["PaddingAllOffset"] = 2,
				v26({
					["CellPadding"] = UDim2.fromScale(0.028, 0.05),
					["CellSize"] = UDim2.fromScale(0.1, 0.168),
					["SortOrder"] = v_u_37("SortType"):With(function(_, p72)
						if p72 == "Name" then
							return Enum.SortOrder.Name
						else
							return Enum.SortOrder.LayoutOrder
						end
					end)
				}),
				[v15.CreatedAsync] = function(p_u_73)
					-- upvalues: (copy) v_u_37, (copy) v_u_7
					v_u_37.RegularList = p_u_73
					local function v81()
						-- upvalues: (copy) p_u_73
						local v74 = p_u_73.AbsoluteSize.Y * 0.05
						local v75 = math.ceil(v74)
						local v76 = p_u_73.AbsoluteSize.Y * 0.168
						local v77 = math.ceil(v76)
						local v78 = 0
						for _, v79 in p_u_73:GetChildren() do
							if v79:IsA("TextButton") then
								v78 = v78 + 1
							end
						end
						local v80 = v78 // 8 + 1
						p_u_73.CanvasSize = UDim2.new(0, 0, 0, v80 * v77 + (v80 - 1) * v75)
					end
					v81()
					p_u_73.ChildAdded:Connect(v81)
					p_u_73.ChildRemoved:Connect(v81)
					v_u_7.ScreenUpdated:Connect(v81)
				end
			}),
			v22({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.96, 0.92),
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["CanvasSize"] = UDim2.new(),
				["ScrollBarThickness"] = 0,
				["Visible"] = v_u_37("IsRegularPage"):With(function(_, p82)
					return not p82
				end),
				["PaddingAllOffset"] = 2,
				v26({
					["CellPadding"] = UDim2.fromScale(0.028, 0.05),
					["CellSize"] = UDim2.fromScale(0.1, 0.168),
					["SortOrder"] = v_u_37("SortType"):With(function(_, p83)
						if p83 == "Name" then
							return Enum.SortOrder.Name
						else
							return Enum.SortOrder.LayoutOrder
						end
					end)
				}),
				[v15.CreatedAsync] = function(p84)
					-- upvalues: (copy) v_u_37
					v_u_37.SpecialList = p84
				end
			}),
			v19({}),
			v34({
				["Size"] = 0.023
			}),
			v33({})
		}),
		v20({
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0, 0.065),
			["Size"] = UDim2.fromScale(1, 0.05),
			v24({
				["AnchorPoint"] = Vector2.new(0, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.05, 0.5),
				["Size"] = UDim2.fromScale(0.8, 0.8),
				["FontFace"] = v_u_7.FontDefault,
				["TextScaled"] = true,
				["TextXAlignment"] = Enum.TextXAlignment.Left,
				["TextColor3"] = Color3.new(1, 1, 1),
				["PlaceholderText"] = "Search...",
				["Text"] = "",
				v12("UITextSizeConstraint")({
					["MaxTextSize"] = 20,
					["MinTextSize"] = 1
				}),
				[v15("Changed")] = function(p85)
					-- upvalues: (copy) v_u_37
					v_u_37.SearchText = p85.Text
				end
			}),
			v16({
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
				["Position"] = UDim2.fromScale(0.87, 0.5),
				["Size"] = UDim2.fromScale(0.95, 0.95),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["Image"] = "http://www.roblox.com/asset/?id=6035078890",
				["ImageColor3"] = v_u_37("SortType"):With(function(_, p86)
					return p86 == "Name" and Color3.fromRGB(82, 180, 255) or Color3.new(1, 1, 1)
				end),
				[v15("MouseButton1Down")] = function()
					-- upvalues: (copy) v_u_37, (copy) v_u_4
					if v_u_37.SortType ~= "Name" then
						v_u_4.PlaySFX("Click", "UISounds")
						v_u_37.SortType = "Name"
					end
				end,
				v25({
					["AnchorPoint"] = Vector2.new(0, 0),
					["BackgroundTransparency"] = 1,
					["Position"] = UDim2.fromScale(1, 0),
					["Size"] = UDim2.fromScale(1, 1),
					["Image"] = "http://www.roblox.com/asset/?id=6031068423",
					["ImageColor3"] = v_u_37("SortType"):With(function(_, p87)
						return p87 == "Tier" and Color3.fromRGB(82, 180, 255) or Color3.new(1, 1, 1)
					end),
					[v15("MouseButton1Down")] = function()
						-- upvalues: (copy) v_u_37, (copy) v_u_4
						if v_u_37.SortType ~= "Tier" then
							v_u_4.PlaySFX("Click", "UISounds")
							v_u_37.SortType = "Tier"
						end
					end,
					v25({
						["AnchorPoint"] = Vector2.new(0, 0),
						["BackgroundTransparency"] = 1,
						["Position"] = UDim2.fromScale(1, 0),
						["Size"] = UDim2.fromScale(1, 1),
						["Image"] = "http://www.roblox.com/asset/?id=6022668951",
						["ImageColor3"] = v_u_37("SortType"):With(function(_, p88)
							return p88 == "Index" and Color3.fromRGB(82, 180, 255) or Color3.new(1, 1, 1)
						end),
						[v15("MouseButton1Down")] = function()
							-- upvalues: (copy) v_u_37, (copy) v_u_4
							if v_u_37.SortType ~= "Index" then
								v_u_4.PlaySFX("Click", "UISounds")
								v_u_37.SortType = "Index"
							end
						end
					})
				})
			}),
			v19({}),
			v33({}),
			v34({
				["Size"] = 0.3
			})
		}),
		v31({
			["BackgroundColor3"] = Color3.fromRGB(),
			["BackgroundTransparency"] = 0.65,
			["Text"] = v_u_37("MaxCapacity,Auras"):With(function()
				-- upvalues: (copy) v_u_37
				return ("Regular [ %* / %* ]"):format(v_u_37.Auras, v_u_37.MaxCapacity)
			end),
			["Size"] = UDim2.fromScale(0.495, 0.05),
			["HoverScale"] = 1,
			["GlobalColor3"] = v_u_37("IsRegularPage"):With(function(_, p89)
				return p89 and ColorSequence.new(Color3.new(1, 1, 1), Color3.fromHex("a393ff")) or Color3.new(1, 1, 1)
			end),
			["Callback"] = function()
				-- upvalues: (copy) v_u_37
				v_u_37.IsRegularPage = true
			end,
			[v15.CreatedAsync] = function(p90)
				-- upvalues: (copy) v_u_37
				v_u_37.RegularTabButton = p90
			end
		}),
		v31({
			["AnchorPoint"] = Vector2.new(1, 0),
			["Position"] = UDim2.fromScale(1, 0),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Text"] = "Special",
			["Size"] = UDim2.fromScale(0.495, 0.05),
			["HoverScale"] = 1,
			["GlobalColor3"] = v_u_37("IsRegularPage"):With(function(_, p91)
				return not p91 and ColorSequence.new(Color3.new(1, 1, 1), Color3.fromHex("a393ff")) or Color3.new(1, 1, 1)
			end),
			["Callback"] = function()
				-- upvalues: (copy) v_u_37
				v_u_37.IsRegularPage = false
			end
		})
	}),
	v19({}),
	v27({
		["AspectRatio"] = 1.823
	})
})
v13(v_u_7.MainInterface, v_u_40)
v14.AddObject("Window", v_u_40)
v11.Store = v_u_37
v11.Window = v_u_40
v11.Item = v30
v11.TierPriorities = {
	"Basic",
	"Epic",
	"Unique",
	"Legendary",
	"Mythic",
	"Exalted",
	"Glorious",
	"Transcendent",
	"Dimensional",
	"Sequential",
	"Challenged",
	"Event",
	"Unobtainable",
	"Dev-Exclusive"
}
return v11
