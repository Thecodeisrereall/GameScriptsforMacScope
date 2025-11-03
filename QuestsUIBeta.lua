-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("CollectionService")
local v2 = game:GetService("Players")
local v3 = game:GetService("ReplicatedStorage")
game:GetService("RunService")
local v_u_4 = game:GetService("TextService")
local v_u_5 = {}
local v6 = v2.LocalPlayer
v6:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v7 = v3:WaitForChild("Modules")
local v_u_8 = require(v7:WaitForChild("Serializer"))
local v9 = v7:WaitForChild("Utility")
local v_u_10 = require(v9)
local v11 = v7:WaitForChild("UI")
local v12 = v11:WaitForChild("Quad")
local v13 = v11:WaitForChild("Components")
local v_u_14 = require(script.PunctuationMarks)
local v15 = v3:WaitForChild("Storage")
local v_u_16 = require(v15:WaitForChild("QuestDB"))
local v17 = v3:WaitForChild("Packets")
local v_u_18 = require(v17:WaitForChild("Quest"))
local v19 = require(v12)
local v20 = v19.Class
local v21 = v19.Event
local _ = v19.Tween
local v_u_22 = v19.Mount
local v23 = v19.Store
local _ = v19.Style
local v24 = v20("Frame")
local v25 = v20("ScrollingFrame")
v20("ViewportFrame")
local v26 = v20("TextLabel")
v20("TextButton")
v20("TextBox")
local v27 = v20("ImageLabel")
local v28 = v20("ImageButton")
local v29 = v20("UIAspectRatioConstraint")
local v30 = v20("UIListLayout")
v20("UIGridLayout")
local v31 = v20("UIGradient")
local v32 = v20("UIStroke")
local v33 = v20("UIPadding")
local v34 = v20(v13:WaitForChild("Corner"))
local v35 = v20(v13:WaitForChild("Shadow"))
v20(v13:WaitForChild("SidebarButton"))
local v36 = v20(v13:WaitForChild("TextButton"))
local v_u_37 = v20(script:WaitForChild("QuestInfo"))
local v_u_38 = v20(script:WaitForChild("RewardFrame"))
local v_u_39 = v23.GetStore("Global")
v_u_39:Default("QuestClaimButtonVisible", false)
v_u_39:Default("RerollButtonVisible", false)
v_u_39:Default("RerollLeft", 0)
v_u_39:Default("MaxReroll", (v6:GetAttribute("HasVIP") or v6:GetAttribute("HasVIP_Plus")) and 3 or 1)
v23.GetStore("QuestStore"):Default("CurrentTab", "Normal")
local v_u_40 = v_u_10.Replica.WaitForReplica(v6)
local v_u_41 = {}
local v_u_42 = nil
local function v_u_44()
	-- upvalues: (ref) v_u_42
	for _, v43 in v_u_42:GetChildren() do
		if v43:IsA("GuiObject") then
			v43:Destroy()
		end
	end
end
local function v_u_50(p45)
	-- upvalues: (copy) v_u_44, (copy) v_u_22, (ref) v_u_42, (copy) v_u_38
	v_u_44()
	if p45.Coin and p45.Coin > 0 then
		v_u_22(v_u_42, v_u_38({
			["Type"] = "Coin",
			["Content"] = p45.Coin
		}))
	end
	if p45.RP and p45.RP > 0 then
		v_u_22(v_u_42, v_u_38({
			["Type"] = "RP",
			["Content"] = p45.RP
		}))
	end
	if p45.Auras then
		for _, v46 in p45.Auras do
			v_u_22(v_u_42, v_u_38({
				["Type"] = "Aura",
				["AuraName"] = v46,
				["LayoutOrder"] = 200
			}))
		end
	end
	if p45.SpecialAuras then
		for _, v47 in p45.Auras do
			v_u_22(v_u_42, v_u_38({
				["Type"] = "Aura",
				["AuraName"] = v47,
				["LayoutOrder"] = 200
			}))
		end
	end
	if p45.Items then
		for _, v48 in p45.Items do
			v_u_22(v_u_42, v_u_38({
				["Type"] = "Item",
				["Content"] = v48.Amount,
				["ItemName"] = v48.ItemName,
				["LayoutOrder"] = 40000
			}))
		end
	end
	if p45.Custom then
		for _, v49 in p45.Custom do
			v_u_22(v_u_42, v_u_38({
				["Type"] = "Custom",
				["Content"] = v49.Content,
				["ContentColor3"] = v49.ContentColor3,
				["LayoutOrder"] = 40000
			}))
		end
	end
	if p45.HiddenRewards and p45.HiddenRewards > 0 then
		for _ = 1, p45.HiddenRewards do
			v_u_22(v_u_42, v_u_38({
				["Type"] = "Hidden",
				["LayoutOrder"] = 500000
			}))
		end
	end
end
v1:GetInstanceAddedSignal("Quest"):Connect(function(p51)
	-- upvalues: (copy) v_u_18
	v_u_18.Require.send(p51)
end)
local v_u_52 = v_u_42
local v_u_53 = nil
local v_u_54 = nil
local function v_u_57(p55)
	-- upvalues: (copy) v_u_14
	for _, v56 in p55.Requirements do
		if v56.Value < v56.Goal then
			v_u_14.update(p55.QuestName, "...")
			return false
		end
	end
	v_u_14.update(p55.QuestName, "!")
	return true
end
local v_u_58 = nil
local v_u_59 = nil
local v_u_60 = nil
for _, v61 in v1:GetTagged("Quest") do
	v_u_18.Require.send(v61)
end
local v73 = v24("QuestsFrame")({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.55),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false,
	v26("Title")({
		["Size"] = UDim2.fromScale(1, 0.08),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Text"] = "Quests",
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		v28("Close")({
			["Position"] = UDim2.fromScale(0.95, 0),
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundTransparency"] = 1,
			["Image"] = "rbxassetid://6035047409",
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			[v21("MouseButton1Click")] = function(p62)
				-- upvalues: (copy) v_u_10
				v_u_10.PlaySFX("Click", "UISounds")
				p62.Parent.Parent.Visible = false
			end
		}),
		v32({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5
		}),
		v34({
			["Size"] = 0.3
		}),
		v35({})
	}),
	v24("Index")({
		["Position"] = UDim2.fromScale(0.005, 0.09),
		["Size"] = UDim2.fromScale(0.29, 0.9),
		["BackgroundTransparency"] = 1,
		v24("TopFrame")({
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			v24("QuestName")({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["Position"] = UDim2.fromScale(0.5, 0.04),
				["Size"] = UDim2.fromScale(0.95, 0.15),
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.65,
				v26("QuestNameTextLabel")({
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["Position"] = UDim2.fromScale(0.5, 0.5),
					["Size"] = UDim2.fromScale(1, 0.8),
					["BackgroundTransparency"] = 1,
					["RichText"] = true,
					["Text"] = "[ None ]",
					["TextScaled"] = true,
					["TextColor3"] = Color3.new(1, 1, 1),
					["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
					[v21.CreatedAsync] = function(p63)
						-- upvalues: (ref) v_u_54
						v_u_54 = p63
					end
				}),
				v27("Deco1")({
					["AnchorPoint"] = Vector2.new(0.5, 0),
					["Position"] = UDim2.fromScale(0.5, 1),
					["Size"] = UDim2.fromScale(0.3, 0.15),
					["Rotation"] = 180,
					["BackgroundTransparency"] = 1,
					["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
					["Image"] = "rbxassetid://139156179732082"
				}),
				v27("Deco2")({
					["AnchorPoint"] = Vector2.new(0.5, 1),
					["Position"] = UDim2.fromScale(0.5, 0),
					["Size"] = UDim2.fromScale(0.3, 0.15),
					["BackgroundTransparency"] = 1,
					["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
					["Image"] = "rbxassetid://139156179732082"
				}),
				v24("Bar1")({
					["Size"] = UDim2.new(1, 0, 0, 1),
					v31({
						["Transparency"] = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(0.2, 0.1),
							NumberSequenceKeypoint.new(0.5, 0),
							NumberSequenceKeypoint.new(0.8, 0.1),
							NumberSequenceKeypoint.new(1, 1)
						})
					})
				}),
				v24("Bar2")({
					["Position"] = UDim2.fromScale(0, 1),
					["Size"] = UDim2.new(1, 0, 0, 1),
					v31({
						["Transparency"] = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(0.2, 0.1),
							NumberSequenceKeypoint.new(0.5, 0),
							NumberSequenceKeypoint.new(0.8, 0.1),
							NumberSequenceKeypoint.new(1, 1)
						})
					})
				}),
				v31({
					["Transparency"] = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(0.2, 0.1),
						NumberSequenceKeypoint.new(0.5, 0),
						NumberSequenceKeypoint.new(0.8, 0.1),
						NumberSequenceKeypoint.new(1, 1)
					})
				})
			}),
			v24("QuestDescription")({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["Position"] = UDim2.fromScale(0.5, 0.25),
				["Size"] = UDim2.fromScale(1, 0.35),
				["BackgroundTransparency"] = 1,
				["BorderSizePixel"] = 0,
				v25({
					["AnchorPoint"] = Vector2.new(0.5, 0),
					["Position"] = UDim2.fromScale(0.5, 0),
					["Size"] = UDim2.fromScale(0.94, 1),
					["BackgroundTransparency"] = 1,
					["BorderSizePixel"] = 0.8,
					["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
					["ClipsDescendants"] = true,
					["CanvasSize"] = UDim2.new(),
					["ScrollBarThickness"] = 0,
					v33({
						["PaddingBottom"] = UDim.new(0.02, 0),
						["PaddingLeft"] = UDim.new(0.02, 0),
						["PaddingRight"] = UDim.new(0.02, 0),
						["PaddingTop"] = UDim.new(0.02, 0)
					}),
					v32({
						["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
						["Color"] = Color3.new(1, 1, 1),
						["Transparency"] = 0.5,
						["Thickness"] = 1.5
					}),
					v26({
						["AnchorPoint"] = Vector2.new(0.5, 0),
						["Position"] = UDim2.fromScale(0.5, 0.025),
						["Size"] = UDim2.new(0.95, 0, 0, 100),
						["BackgroundTransparency"] = 1,
						["BorderSizePixel"] = 0,
						["AutomaticSize"] = Enum.AutomaticSize.Y,
						["Text"] = "",
						["TextSize"] = 20,
						["TextWrapped"] = true,
						["TextColor3"] = Color3.new(1, 1, 1),
						["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
						["TextXAlignment"] = Enum.TextXAlignment.Left,
						["TextYAlignment"] = Enum.TextYAlignment.Top,
						["Visible"] = false,
						[v21.CreatedAsync] = function(p64)
							-- upvalues: (ref) v_u_60
							v_u_60 = p64
						end
					}),
					v26({
						["AnchorPoint"] = Vector2.new(0.5, 0.5),
						["Position"] = UDim2.fromScale(0.5, 0.5),
						["Size"] = UDim2.fromScale(0.95, 0.95),
						["BackgroundTransparency"] = 1,
						["BorderSizePixel"] = 0,
						["Text"] = "...",
						["TextScaled"] = true,
						["TextColor3"] = Color3.fromRGB(125, 125, 125),
						["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
						[v21.CreatedAsync] = function(p65)
							-- upvalues: (ref) v_u_53
							v_u_53 = p65
						end
					}),
					[v21.CreatedAsync] = function(p66)
						-- upvalues: (ref) v_u_59
						v_u_59 = p66
					end
				})
			}),
			v24("Rewards")({
				["Position"] = UDim2.fromScale(0, 0.57),
				["Size"] = v_u_39("QuestClaimButtonVisible"):With(function(_, p67)
					if p67 then
						return UDim2.fromScale(1, 0.32)
					else
						return UDim2.fromScale(1, 0.43)
					end
				end),
				["BackgroundTransparency"] = 1,
				["BorderSizePixel"] = 0,
				v26("Title")({
					["AnchorPoint"] = Vector2.new(0.5, 0),
					["Position"] = UDim2.fromScale(0.5, 0),
					["BackgroundTransparency"] = 1,
					["Text"] = "Rewards",
					["TextScaled"] = true,
					["TextColor3"] = Color3.new(1, 1, 1),
					["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold)
				}),
				v25("RewardsScrollingFrame")({
					["AnchorPoint"] = Vector2.new(0.5, 0),
					["Position"] = UDim2.fromScale(0.5, 0.23),
					["Size"] = UDim2.fromScale(0.94, 0.72),
					["BackgroundColor3"] = Color3.new(),
					["BackgroundTransparency"] = 0.8,
					["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
					["ClipsDescendants"] = true,
					["CanvasSize"] = UDim2.new(),
					["ScrollBarThickness"] = 0,
					v30({
						["Padding"] = UDim.new(0.02, 0),
						["FillDirection"] = Enum.FillDirection.Vertical,
						["SortOrder"] = Enum.SortOrder.LayoutOrder,
						["HorizontalAlignment"] = Enum.HorizontalAlignment.Left,
						["VerticalAlignment"] = Enum.VerticalAlignment.Top
					}),
					v33({
						["PaddingBottom"] = UDim.new(0.02, 0),
						["PaddingLeft"] = UDim.new(0.02, 0),
						["PaddingRight"] = UDim.new(0.02, 0),
						["PaddingTop"] = UDim.new(0.02, 0)
					}),
					v32({
						["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
						["Color"] = Color3.new(1, 1, 1),
						["Transparency"] = 0.5,
						["Thickness"] = 1.5
					}),
					[v21.CreatedAsync] = function(p68)
						-- upvalues: (ref) v_u_52
						v_u_52 = p68
					end
				})
			}),
			v36({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["Position"] = UDim2.fromScale(0.5, 0.895),
				["Size"] = UDim2.fromScale(0.94, 0.09),
				["GlobalColor3"] = ColorSequence.new(Color3.fromHex("aaff9d"), Color3.fromHex("6bff60")),
				["BackgroundTransparency"] = 0.65,
				["HoverScale"] = 1,
				["Text"] = "Claim Rewards",
				["Visible"] = v_u_39("QuestClaimButtonVisible"),
				[v21.Created] = function(p69)
					-- upvalues: (copy) v_u_5
					v_u_5.Button = p69
				end
			}),
			v36({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["Position"] = UDim2.fromScale(0.5, 0.525),
				["Size"] = UDim2.fromScale(0.94, 0.08),
				["GlobalColor3"] = ColorSequence.new(Color3.fromHex("a9e8ff"), Color3.fromHex("5cbeff")),
				["BackgroundTransparency"] = 0.65,
				["HoverScale"] = 1,
				["Text"] = v_u_39("RerollLeft"):With(function(_, p70)
					return p70 <= 0 and "Buy Reroll" or "Reroll Quest"
				end),
				["Visible"] = v_u_39("RerollButtonVisible"),
				[v21.Created] = function(p71)
					-- upvalues: (copy) v_u_5
					v_u_5.Reroll = p71
				end,
				v26({
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["Size"] = UDim2.fromScale(1, 0.45),
					["BackgroundTransparency"] = 1,
					["TextColor3"] = Color3.new(0.537255, 0.815686, 1),
					["FontFace"] = v19.FontBold,
					["TextScaled"] = true,
					["ZIndex"] = 10,
					["Position"] = UDim2.fromScale(0.5, 1),
					["Text"] = v_u_39("RerollLeft,MaxReroll"):With(function()
						-- upvalues: (copy) v_u_39
						return v_u_39.RerollLeft <= 0 and "10R$" or ("[%*/%*]"):format(v_u_39.RerollLeft, v_u_39.MaxReroll)
					end)
				})
			}),
			v32({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
				["Color"] = Color3.new(1, 1, 1),
				["Transparency"] = 0.5,
				["Thickness"] = 1.5
			}),
			v34({
				["Size"] = 0.025
			}),
			v35({})
		})
	}),
	v24("Items")({
		["AnchorPoint"] = Vector2.new(1, 0),
		["Position"] = UDim2.fromScale(0.995, 0.09),
		["Size"] = UDim2.fromScale(0.69, 0.9),
		["BackgroundTransparency"] = 1,
		v24("ItemGrid")({
			["Position"] = UDim2.fromScale(0, 0),
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			v25("Normal")({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.49),
				["Size"] = UDim2.fromScale(1, 1),
				["BackgroundTransparency"] = 1,
				["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
				["CanvasSize"] = UDim2.new(),
				["ScrollBarThickness"] = 0,
				["Visible"] = true,
				v30({
					["Padding"] = UDim.new(0.02, 0),
					["FillDirection"] = Enum.FillDirection.Vertical,
					["SortOrder"] = Enum.SortOrder.LayoutOrder,
					["HorizontalAlignment"] = Enum.HorizontalAlignment.Left,
					["VerticalAlignment"] = Enum.VerticalAlignment.Top
				}),
				v33({
					["PaddingTop"] = UDim.new(0, 10),
					["PaddingBottom"] = UDim.new(0, 10),
					["PaddingLeft"] = UDim.new(0, 5),
					["PaddingRight"] = UDim.new(0, 5)
				}),
				[v21.CreatedAsync] = function(p72)
					-- upvalues: (ref) v_u_58
					v_u_58 = p72
				end
			})
		}),
		v32({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5
		}),
		v34({
			["Size"] = 0.026
		})
	}),
	v29({
		["AspectRatio"] = 1.823
	}),
	v32({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v35({})
})
local function v_u_78(p74, p75)
	-- upvalues: (ref) v_u_54, (copy) v_u_16, (copy) v_u_39, (copy) v_u_50, (ref) v_u_60, (ref) v_u_53, (copy) v_u_4
	if v_u_54.Text == p75 then
		return
	else
		local v76 = v_u_16:GetValue(p74)
		if v76.NotAQuest then
			return
		else
			v_u_39.QuestClaimButtonVisible = false
			v_u_39.RerollButtonVisible = false
			v_u_54.Text = p75 or p74
			v_u_50(v76.RewardData)
			if v76.Description then
				v_u_60.Visible = true
				v_u_53.Visible = false
				local v77 = v_u_4:GetTextSize(v76.Description, 20, Enum.Font.Sarpanch, Vector2.new(v_u_60.AbsoluteSize.X, (1 / 0)))
				v_u_60.Size = UDim2.new(0.95, 0, 0, v77.Y)
				v_u_60.Text = v76.Description
			else
				v_u_60.Visible = false
				v_u_53.Visible = true
				v_u_60.Size = UDim2.new(0.95, 0, 0, 0)
				v_u_60.Text = ""
			end
		end
	end
end
v_u_18.QuestRegistered.listen(function(p79)
	-- upvalues: (copy) v_u_8, (copy) v_u_40, (copy) v_u_16, (copy) v_u_37, (copy) v_u_57, (copy) v_u_78, (copy) v_u_41, (copy) v_u_22, (ref) v_u_58
	local v80 = v_u_8.Decode(p79)
	repeat
		task.wait()
	until v_u_40.Data.Quests[v80.QuestName]
	local v81 = v_u_16:GetValue(v80.QuestName)
	if not v81.NotAQuest then
		local v82 = v_u_37({
			["QuestName"] = v81.QuestName,
			["DisplayName"] = v81.DisplayName,
			["Requirements"] = v80.Requirements,
			["Completed"] = v_u_57(v80),
			["Click"] = v_u_78
		})
		v_u_41[v81.QuestName] = v82
		v_u_22(v_u_58, v82)
	end
end)
v_u_18.QuestUnregistered.listen(function(p83)
	-- upvalues: (copy) v_u_41, (ref) v_u_54, (copy) v_u_44, (ref) v_u_60, (ref) v_u_53, (copy) v_u_14
	if v_u_41[p83] then
		v_u_41[p83]:Destroy()
		v_u_41[p83] = nil
		if v_u_54.Text == p83 then
			v_u_44()
			v_u_60.Visible = false
			v_u_53.Visible = true
			v_u_60.Size = UDim2.new(0.95, 0, 0, 0)
			v_u_60.Text = ""
		end
		v_u_14.update(p83, "")
	end
end)
local function v_u_88(p84)
	-- upvalues: (copy) v_u_40, (copy) v_u_41, (copy) v_u_57
	repeat
		task.wait()
	until v_u_40.Data.Quests[p84.QuestName]
	local v85 = v_u_41[p84.QuestName]
	for v86, v87 in p84.Requirements do
		if v85 then
			v85:UpdateProgress(v86, v87.Value)
		end
	end
	v_u_57(p84)
end
v_u_18.QuestUpdated.listen(function(p89)
	-- upvalues: (copy) v_u_8, (copy) v_u_41, (copy) v_u_88
	local v90 = v_u_8.Decode(p89)
	local v91 = 0
	repeat
		v91 = v91 + task.wait()
	until v91 > 5 or v_u_41[v90.QuestName]
	if v91 <= 5 then
		v_u_88(v90)
	end
end)
v_u_18.QuestListUpdated.listen(function(p92)
	-- upvalues: (copy) v_u_8, (copy) v_u_88
	for _, v93 in p92 do
		v_u_88((v_u_8.Decode(v93)))
	end
end)
v_u_22(v19.MainInterface, v73)
v_u_5.Window = v73
v23.AddObject("Window", v73)
v_u_5.FillRewardFrame = v_u_50
v_u_5.Title = v_u_54
v_u_5.NormalQuestItemGrid = v_u_58
v_u_18.ClientLoaded.send("QuestsUI")
if v_u_40.Data.Quests.Stella then
	repeat
		task.wait()
	until not v_u_40.Data.Quests.Stella
end
if not v6:GetAttribute("OkDone_Quest") then
	repeat
		task.wait()
	until v6:GetAttribute("OkDone_Quest")
end
for _, v94 in v_u_40.Data.Quests do
	local v95 = v_u_16:GetValue(v94.QuestName)
	if not v95.NotAQuest then
		if v94.Rewarded then
			v_u_14.update(v94.QuestName, "")
		else
			v_u_14.update(v94.QuestName, "...")
			local v96 = v_u_37({
				["QuestName"] = v95.QuestName,
				["DisplayName"] = v95.DisplayName,
				["Requirements"] = v94.Requirements,
				["Completed"] = v_u_57(v94),
				["Click"] = v_u_78
			})
			v_u_41[v95.QuestName] = v96
			v_u_22(v_u_58, v96)
		end
	end
end
if v_u_39.MaxReroll == 1 then
	v6:GetAttributeChangedSignal("HasVIP"):Once(function()
		-- upvalues: (copy) v_u_39
		v_u_39.MaxReroll = 3
	end)
	v6:GetAttributeChangedSignal("HasVIP_Plus"):Once(function()
		-- upvalues: (copy) v_u_39
		v_u_39.MaxReroll = 3
	end)
end
return v_u_5
