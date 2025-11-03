-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = v2:WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Utility"))
local v5 = v2:WaitForChild("Packets")
require(v5:WaitForChild("Global"))
local v6 = v3:WaitForChild("UI")
local v7 = v6:WaitForChild("Components")
local v8 = require(v6:WaitForChild("Quad"))
local v9 = v1.LocalPlayer
local v10 = v_u_4.Replica.WaitForReplica(v9)
local _ = v8.Lang
local _ = v8.Round
local v11 = v8.Class
local v12 = v8.Mount
local v_u_13 = v8.Store
local v14 = v8.Event
local _ = v8.Tween
local _ = v8.Signal
local v15 = v11("ImageLabel")
local v16 = v11("TextLabel")
local v17 = v11("ImageButton")
local v18 = v11("CanvasGroup")
local v19 = v11("TextButton")
local v20 = v11("UIStroke")
local v21 = v11("Frame")
local v22 = v11("ScrollingFrame")
local v23 = v11("UIListLayout")
local v24 = v11("UIAspectRatioConstraint")
local v25 = v11("UIGradient")
local v26 = v11("UITextSizeConstraint")
local v27 = v_u_13.GetStore("PlayerSettings")
for v28, v29 in v10.Data.Settings do
	v27[v28] = v29
end
local v30 = v_u_13.GetStore("PlayerSettingsPre")
for v31, v32 in v10.Data.Settings do
	v30[v31] = v32
end
local v_u_33 = v_u_13.GetStore("Global")
local v34 = v11(v7:WaitForChild("Corner"))
local v35 = v11(v7:WaitForChild("Shadow"))
local v36 = v11(script:WaitForChild("Line"))
local v37 = v11(script:WaitForChild("Checkbox"))
local v38 = v11(script:WaitForChild("RarityInput"))
local v39 = v11(script:WaitForChild("External"))
local v40 = v11(script:WaitForChild("Header"))
local v41 = v11(script:WaitForChild("Slider"))
v_u_33.HelpVisible = false
v_u_33.HelpText = ""
v23.SortOrder = Enum.SortOrder.LayoutOrder
v21.BackgroundColor3 = Color3.new()
v21.BorderSizePixel = 0
v18.BorderSizePixel = 0
v20.Color = Color3.new(1, 1, 1)
v20.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v20.Thickness = 1.5
v20.Transparency = 0.5
v16.TextColor3 = Color3.new(1, 1, 1)
v16.FontFace = v8.FontBold
v16.BorderSizePixel = 0
v16.BackgroundColor3 = Color3.new()
v19.TextColor3 = Color3.new(1, 1, 1)
v19.FontFace = v8.FontBold
v19.BorderSizePixel = 0
v19.BackgroundColor3 = Color3.new()
v25.Rotation = 90
local v_u_42 = nil
local v_u_43 = nil
local v_u_44 = nil
local v_u_45 = nil
local v_u_46 = nil
local v_u_47 = {}
local v48 = ColorSequence.new(Color3.fromHex("fffed9"), Color3.fromHex("ffeeac"))
local v49 = ColorSequence.new(Color3.fromHex("e6c9ff"), Color3.fromHex("e6c9ff"))
local v50 = ColorSequence.new(Color3.fromHex("d0ffd2"), Color3.fromHex("a5ffb3"))
local v51 = ColorSequence.new(Color3.fromHex("b5dbff"), Color3.fromHex("8eb0ff"))
local v52 = v8.IsMobile and 1.5 or 1
local v_u_53 = nil
v_u_53 = v21({
	["Visible"] = false,
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = v_u_33("HelpVisible"):With(function(_, p54)
		return UDim2.fromScale(p54 and 0.45 or 0.5, 0.5)
	end):Tween({
		["Time"] = 0.2,
		["Easing"] = "Quart"
	}),
	["Size"] = UDim2.fromScale(0.4 * v52, 0.4 * v52),
	["BackgroundTransparency"] = 0.4,
	v16({
		["BackgroundTransparency"] = 0.65,
		["Size"] = UDim2.fromScale(1, 0.08),
		["TextScaled"] = true,
		["Text"] = "Settings",
		v17({
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.95, 0),
			["Size"] = UDim2.fromScale(1, 1),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			v15({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Image"] = "http://www.roblox.com/asset/?id=6031094678",
				["Size"] = UDim2.fromScale(0.8, 0.8),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["BackgroundTransparency"] = 1
			}),
			[v14("MouseButton1Down")] = function()
				-- upvalues: (copy) v_u_4, (ref) v_u_53
				v_u_4.PlaySFX("Click", "UISounds")
				v_u_53.Visible = false
			end
		}),
		v34({
			["Size"] = 0.25
		}),
		v20({})
	}),
	v21({
		["BackgroundTransparency"] = 1,
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromScale(0.5, 0.09),
		["Size"] = UDim2.fromScale(0.99, 0.9),
		v21({
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(1, 0.05),
			v23({
				["Padding"] = UDim.new(0.013, 0),
				["FillDirection"] = Enum.FillDirection.Horizontal
			}),
			v19({
				["AnchorPoint"] = Vector2.new(1, 0),
				["BackgroundTransparency"] = 0.65,
				["LayoutOrder"] = 3,
				["Size"] = UDim2.fromScale(0.24, 1),
				["Text"] = "Miscellaneous",
				["TextScaled"] = true,
				[v14("MouseButton1Down")] = function(p55)
					-- upvalues: (copy) v_u_4, (ref) v_u_42, (ref) v_u_45, (ref) v_u_43, (ref) v_u_44, (copy) v_u_47
					v_u_4.PlaySFX("Click", "UISounds")
					v_u_42.Visible = false
					v_u_45.Visible = true
					v_u_43.Visible = false
					v_u_44.Visible = false
					for _, v56 in ipairs(v_u_47) do
						if v56 == p55 then
							p55.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
						else
							v56.BackgroundColor3 = Color3.new()
						end
					end
				end,
				[v14.CreatedAsync] = function(p57)
					-- upvalues: (copy) v_u_47
					local v58 = v_u_47
					table.insert(v58, p57)
				end,
				v25({
					["Color"] = v49
				}),
				v20({ v25({
						["Color"] = v49
					}) }),
				v34({
					["Size"] = 0.3,
					v25({
						["Color"] = v49
					})
				}),
				v35({})
			}),
			v19({
				["AnchorPoint"] = Vector2.new(1, 0),
				["BackgroundTransparency"] = 0.65,
				["LayoutOrder"] = 2,
				["Size"] = UDim2.fromScale(0.24, 1),
				["Text"] = "Notifications",
				["TextScaled"] = true,
				[v14("MouseButton1Down")] = function(p59)
					-- upvalues: (copy) v_u_4, (ref) v_u_42, (ref) v_u_45, (ref) v_u_43, (ref) v_u_44, (copy) v_u_47
					v_u_4.PlaySFX("Click", "UISounds")
					v_u_42.Visible = false
					v_u_45.Visible = false
					v_u_43.Visible = false
					v_u_44.Visible = true
					for _, v60 in ipairs(v_u_47) do
						if v60 == p59 then
							p59.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
						else
							v60.BackgroundColor3 = Color3.new()
						end
					end
				end,
				[v14.CreatedAsync] = function(p61)
					-- upvalues: (copy) v_u_47
					local v62 = v_u_47
					table.insert(v62, p61)
				end,
				v25({
					["Color"] = v51
				}),
				v20({ v25({
						["Color"] = v51
					}) }),
				v34({
					["Size"] = 0.3,
					v25({
						["Color"] = v51
					})
				}),
				v35({})
			}),
			v19({
				["AnchorPoint"] = Vector2.new(1, 0),
				["BackgroundColor3"] = Color3.fromRGB(50, 50, 50),
				["BackgroundTransparency"] = 0.65,
				["LayoutOrder"] = 0,
				["Size"] = UDim2.fromScale(0.24, 1),
				["Text"] = "Rolling",
				["TextScaled"] = true,
				[v14("MouseButton1Down")] = function(p63)
					-- upvalues: (copy) v_u_4, (ref) v_u_42, (ref) v_u_45, (ref) v_u_43, (ref) v_u_44, (copy) v_u_47
					v_u_4.PlaySFX("Click", "UISounds")
					v_u_42.Visible = true
					v_u_45.Visible = false
					v_u_43.Visible = false
					v_u_44.Visible = false
					for _, v64 in ipairs(v_u_47) do
						if v64 == p63 then
							p63.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
						else
							v64.BackgroundColor3 = Color3.new()
						end
					end
				end,
				[v14.CreatedAsync] = function(p65)
					-- upvalues: (copy) v_u_47
					local v66 = v_u_47
					table.insert(v66, p65)
				end,
				v25({
					["Color"] = v48
				}),
				v20({ v25({
						["Color"] = v48
					}) }),
				v34({
					["Size"] = 0.3,
					v25({
						["Color"] = v48
					})
				}),
				v35({})
			}),
			v19({
				["AnchorPoint"] = Vector2.new(1, 0),
				["BackgroundTransparency"] = 0.65,
				["LayoutOrder"] = 3,
				["Size"] = UDim2.fromScale(0.24, 1),
				["Text"] = "Sound Effects",
				["TextScaled"] = true,
				[v14("MouseButton1Down")] = function(p67)
					-- upvalues: (copy) v_u_4, (ref) v_u_42, (ref) v_u_45, (ref) v_u_43, (ref) v_u_44, (copy) v_u_47
					v_u_4.PlaySFX("Click", "UISounds")
					v_u_42.Visible = false
					v_u_45.Visible = false
					v_u_43.Visible = true
					v_u_44.Visible = false
					for _, v68 in ipairs(v_u_47) do
						if v68 == p67 then
							p67.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
						else
							v68.BackgroundColor3 = Color3.new()
						end
					end
				end,
				[v14.CreatedAsync] = function(p69)
					-- upvalues: (copy) v_u_47
					local v70 = v_u_47
					table.insert(v70, p69)
				end,
				v25({
					["Color"] = v50
				}),
				v20({ v25({
						["Color"] = v50
					}) }),
				v34({
					["Size"] = 0.3,
					v25({
						["Color"] = v50
					})
				}),
				v35({})
			})
		}),
		v21({
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0, 0.065),
			["Size"] = UDim2.fromScale(1, 0.94),
			v22({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.97, 1),
				["BackgroundTransparency"] = 1,
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["ScrollBarThickness"] = 0,
				v40({
					["Text"] = "Roll Settings",
					["Color"] = v48
				}),
				v38({
					["Name"] = "SkipWarningRarity",
					["EnabledName"] = "SkipWarningEnabled",
					["Text"] = "Skip Warning Rarity",
					["Order"] = 1,
					[v14.Created] = function(p71)
						-- upvalues: (copy) v_u_13
						v_u_13.AddObject("SkipWarningRarity", p71)
					end
				}),
				v38({
					["Name"] = "EquipWarningRarity",
					["EnabledName"] = "EquipWarningEnabled",
					["Text"] = "Swap Warning Rarity",
					["Order"] = 2
				}),
				v38({
					["Name"] = "AutoEquipRarity",
					["EnabledName"] = "AutoEquipEnabled",
					["Text"] = "Auto Equip Rarity",
					["Order"] = 3,
					[v14.Created] = function(p72)
						-- upvalues: (copy) v_u_13
						v_u_13.AddObject("AutoEquipRarity", p72)
					end
				}),
				v38({
					["Order"] = 4
				}),
				v36({
					["Order"] = 5,
					v37({
						["Order"] = 1
					}),
					v37({
						["Name"] = "StorageWarningEnabled",
						["Text"] = "Storage Full Warning",
						["Order"] = 2
					})
				}),
				v36({
					["Order"] = 6,
					v37({
						["Name"] = "NewAuraCutscene",
						["Text"] = "Play New Aura Cutscene",
						["CanModify"] = v27("SkipAuraEffectEnabled"),
						["Order"] = 1
					}),
					v39({
						["ExternalWindow"] = require(script:WaitForChild("FilterUI")),
						["Order"] = 2,
						[v14.Created] = function(p73)
							-- upvalues: (copy) v_u_13
							v_u_13.AddObject("FilterUI", p73)
						end
					})
				}),
				[v14.CreatedAsync] = function(p74)
					-- upvalues: (ref) v_u_42
					v_u_42 = p74
				end,
				["PaddingAllOffset"] = 2,
				v23({
					["Padding"] = UDim.new(0.02, 0),
					["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
				})
			}),
			v22({
				["Visible"] = false,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.97, 1),
				["BackgroundTransparency"] = 1,
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["ScrollBarThickness"] = 0,
				v40({
					["Text"] = "Notification Settings",
					["Color"] = v51
				}),
				v36({
					["Order"] = 1,
					v37({
						["Name"] = "AutoAddNotification",
						["Text"] = "Auto Add",
						["Order"] = 1,
						["Hint"] = "You can set notifications that appear when an aura or item is automatically added during crafting."
					}),
					v37({
						["Name"] = "CoinNotification",
						["Text"] = "Coin",
						["Order"] = 2,
						["Hint"] = "You can set the sounds that come from the Bank and the sound that plays when picking up coins."
					})
				}),
				v36({
					["Order"] = 2,
					v37({
						["Name"] = "ItemCollectNotification",
						["Text"] = "Item Collect",
						["Order"] = 1
					}),
					v37({
						["Name"] = "GlobalMessage",
						["Text"] = "Global Message Enabled",
						["Order"] = 2
					})
				}),
				v38({
					["Name"] = "ServerMessageIgnore",
					["Text"] = "Server Message Ignore Rarity",
					["HasEnabled"] = false,
					["Order"] = 4
				}),
				[v14.CreatedAsync] = function(p75)
					-- upvalues: (ref) v_u_44
					v_u_44 = p75
				end,
				["PaddingAllOffset"] = 2,
				v23({
					["Padding"] = UDim.new(0.02, 0),
					["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
				})
			}),
			v22({
				["Visible"] = false,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.97, 1),
				["BackgroundTransparency"] = 1,
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["ScrollBarThickness"] = 0,
				v40({
					["Text"] = "SFX Settings",
					["Color"] = v50
				}),
				v41({
					["Order"] = 1
				}),
				v41({
					["Order"] = 2,
					["Name"] = "OthersAuraSounds",
					["Text"] = "Others Aura BGM"
				}),
				v41({
					["Order"] = 3,
					["Name"] = "MyAuraSounds",
					["Text"] = "My Aura BGM"
				}),
				v41({
					["Order"] = 4,
					["Name"] = "UISounds",
					["Text"] = "UI"
				}),
				v41({
					["Order"] = 5,
					["Name"] = "ServerMessageSounds",
					["Text"] = "Server Messages"
				}),
				v41({
					["Order"] = 6,
					["Name"] = "SoundEffectSounds",
					["Text"] = "Sound Effects"
				}),
				[v14.CreatedAsync] = function(p76)
					-- upvalues: (ref) v_u_43
					v_u_43 = p76
				end,
				["PaddingAllOffset"] = 2,
				v23({
					["Padding"] = UDim.new(0.02, 0),
					["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
				})
			}),
			v22({
				["Visible"] = false,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.97, 1),
				["BackgroundTransparency"] = 1,
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["ScrollBarThickness"] = 0,
				v40({
					["Text"] = "Miscellaneous",
					["Color"] = v49
				}),
				v36({
					["Order"] = 1,
					v37({
						["Text"] = "PVP Mode",
						["Name"] = "PVP",
						["Order"] = 1
					}),
					v37({
						["Text"] = "Hide AFK",
						["Name"] = "HideAFK",
						["Order"] = 2
					})
				}),
				v36({
					["Order"] = 2,
					v37({
						["Text"] = "Gear Screen Effect",
						["Name"] = "GearScreenEffect",
						["Order"] = 1
					}),
					v37({
						["Name"] = "NewAuraEffect",
						["Text"] = "New Aura Effect",
						["Order"] = 2,
						["Hint"] = "Determines whether the new Aura will blink when it is acquired."
					})
				}),
				v38({
					["Text"] = "Deletion Warning Rarity",
					["Name"] = "AuraDeletionRarity",
					["Order"] = 3,
					["HasEnabled"] = false,
					["Hint"] = "When deleting an aura, if the rarity of that aura is higher than or the same as this setting, a warning will be displayed for 5 seconds. The aura cannot be deleted while the warning is displayed."
				}),
				v36({
					["Order"] = 4,
					v39({
						["Text"] = "Title Selection",
						["ExternalWindow"] = require(script:WaitForChild("TitleSelection"))
					}),
					v39({
						["Text"] = "Redeem Code",
						["ExternalWindow"] = require(script:WaitForChild("CodeUI")),
						["Order"] = 2
					})
				}),
				[v14.CreatedAsync] = function(p77)
					-- upvalues: (ref) v_u_45
					v_u_45 = p77
				end,
				["PaddingAllOffset"] = 2,
				v23({
					["Padding"] = UDim.new(0.02, 0),
					["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
				})
			}),
			v20({}),
			v35({}),
			v34({
				["Size"] = 0.026
			})
		})
	}),
	v21({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["BackgroundTransparency"] = 0.4,
		["Position"] = UDim2.fromScale(1.05, 0.5),
		["Size"] = UDim2.fromScale(0.3, 1),
		["Visible"] = v_u_33("HelpVisible"),
		v21({
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.5, 0.09),
			["Size"] = UDim2.fromScale(0.99, 0.9),
			v16({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.935, 0.961),
				["TextXAlignment"] = Enum.TextXAlignment.Left,
				["TextYAlignment"] = Enum.TextYAlignment.Top,
				["Text"] = v_u_33("HelpText"),
				["TextScaled"] = true,
				["FontFace"] = Font.new("rbxassetid://16658221428", Enum.FontWeight.SemiBold),
				v26({
					["MaxTextSize"] = 22,
					["MinTextSize"] = 1
				})
			})
		}),
		v16({
			["BackgroundTransparency"] = 0.65,
			["Size"] = UDim2.fromScale(1, 0.08),
			["TextScaled"] = true,
			["Text"] = "Help",
			v17({
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(1, 0),
				["Size"] = UDim2.fromScale(1, 1),
				["AnchorPoint"] = Vector2.new(1, 0),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				v15({
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["Position"] = UDim2.fromScale(0.5, 0.5),
					["Image"] = "http://www.roblox.com/asset/?id=6031094678",
					["Size"] = UDim2.fromScale(0.8, 0.8),
					["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
					["BackgroundTransparency"] = 1
				}),
				[v14("MouseButton1Down")] = function()
					-- upvalues: (copy) v_u_4, (copy) v_u_33
					v_u_4.PlaySFX("Click", "UISounds")
					v_u_33.HelpVisible = false
				end
			}),
			v34({
				["Size"] = 0.25
			}),
			v20({})
		}),
		[v14.Created] = function(p78)
			-- upvalues: (ref) v_u_46
			v_u_46 = p78
		end,
		v20({}),
		v35({})
	}),
	v35({}),
	v20({}),
	v24({
		["AspectRatio"] = 1.823
	})
})
local v79 = v_u_53
for _, v80 in pairs(v_u_13.GetObjects("ExternalOptions")) do
	v80.WindowToClose = v79
end
v12(v8.MainInterface, v79)
v_u_13.AddObject("Window", v79)
return v79
