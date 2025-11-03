-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
game:GetService("RunService")
local v_u_2 = game:GetService("GuiService")
local v3 = game:GetService("ReplicatedStorage"):WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Utility"))
local v5 = v3:WaitForChild("UI")
local v6 = v5:WaitForChild("Components")
local v_u_7 = require(v5:WaitForChild("Quad"))
local v8 = {}
local _ = v_u_7.Lang
local _ = v_u_7.Round
local v9 = v_u_7.Class
local v_u_10 = v_u_7.Mount
local v11 = v_u_7.Store
local v12 = v_u_7.Event
local _ = v_u_7.Tween
local _ = v_u_7.Signal
local v13 = v9("ScrollingFrame")
local v14 = v9("UIListLayout")
local v15 = v9("Frame")
local v16 = v9("TextLabel")
local v17 = v9("ImageButton")
local v18 = v9("CanvasGroup")
local v19 = v9("ImageLabel")
local v20 = v9("UIStroke")
local v21 = v9("UIAspectRatioConstraint")
local v22 = v9("UIGradient")
local v23 = v9("TextBox")
local v24 = require(v6:WaitForChild("TextButton"))
local v25 = v9(v6:WaitForChild("Shadow"))
local v26 = v9(v6:WaitForChild("Corner"))
local v27 = v9(v24)
local v_u_28 = v9(script:WaitForChild("Item"))
local v_u_29 = v11.GetStore("Leaderboard")
local v_u_30 = v1.LocalPlayer
v_u_29.IsOpened = true
v_u_29.TitleName = "None"
v_u_29.Rolls = 0
v_u_29.TargetPlayer = v_u_30
v_u_29.IsPlayerBlocked = false
v_u_29.InfoVisible = false
v_u_29.TopbarSize = v_u_2.TopbarInset
v14.SortOrder = Enum.SortOrder.LayoutOrder
v15.BackgroundColor3 = Color3.new()
v15.BorderSizePixel = 0
v16.TextColor3 = Color3.new(1, 1, 1)
v16.FontFace = v_u_7.FontBold
v16.BorderSizePixel = 0
v16.BackgroundColor3 = Color3.new()
v17.BackgroundColor3 = Color3.new()
v17.BorderSizePixel = 0
v18.BackgroundColor3 = Color3.new()
v18.BorderSizePixel = 0
v19.BackgroundColor3 = Color3.new()
v19.BorderSizePixel = 0
v20.Color = Color3.new(1, 1, 1)
v20.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v20.Thickness = 1.5
v20.Transparency = 0.5
v27.TextColor3 = Color3.new(1, 1, 1)
v27.FontFace = v_u_7.FontBold
v27.BorderSizePixel = 0
v27.BackgroundColor3 = Color3.new()
local function v_u_39(p31)
	if p31.Parent and p31.Parent:IsA("Frame") then
		local v32 = 0
		local v33 = 0
		for _, v34 in p31:GetChildren() do
			if v34:IsA("Frame") then
				v32 = v32 + 1
				v33 = v33 + v34.AbsoluteSize.Y
			end
		end
		local v35 = p31.AbsoluteSize.Y * 0.01
		local v36 = v32 - 1
		local v37 = v33 + (v35 * math.max(v36, 0) + 1)
		p31.CanvasSize = UDim2.fromOffset(0, (math.ceil(v37)))
		p31.ScrollingEnabled = math.ceil(v37) >= p31.Parent.AbsoluteSize.Y * 0.94
		local v38 = p31:WaitForChild("UIPadding")
		if p31.ScrollingEnabled then
			v38.PaddingRight = UDim.new(0, 3)
		else
			v38.PaddingRight = UDim.new()
		end
	else
		return
	end
end
local v40 = v_u_7.IsMobile and 1.5 or 1
local v_u_41 = nil
v_u_41 = v15({
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(0.225 * v40, 0.5 * v40),
	["Position"] = v_u_29("IsOpened,TopbarSize"):With(function()
		-- upvalues: (copy) v_u_29, (ref) v_u_41
		local v42 = v_u_29.IsOpened and UDim.new(1, -5)
		if not v42 then
			local v43 = UDim.new
			local v44 = v_u_41.AbsoluteSize.X + 1
			v42 = v43(1, (math.ceil(v44)))
		end
		local v45 = UDim.new(0, 10)
		return UDim2.new(v42, v45)
	end):Tween({
		["Time"] = 0.2
	}),
	v21({
		["AspectRatio"] = 0.769
	}),
	v15({
		["AnchorPoint"] = Vector2.new(1, 0),
		["BackgroundTransparency"] = 0.4,
		["Position"] = UDim2.fromScale(-0.031, 0.062),
		["Size"] = UDim2.fromScale(0.7, 0.507),
		["Visible"] = v_u_29("InfoVisible"),
		v21({
			["AspectRatio"] = 0.942
		}),
		v15({
			["AnchorPoint"] = Vector2.new(1, 0),
			["BackgroundTransparency"] = 0.8,
			["Size"] = UDim2.fromScale(0.498, 0.199),
			["Position"] = UDim2.fromScale(0.972, 0.336),
			v16({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0),
				["Size"] = UDim2.fromScale(0.9, 0.4),
				["Text"] = "Title",
				["TextScaled"] = true,
				v15({
					["AnchorPoint"] = Vector2.new(0, 1),
					["Size"] = UDim2.new(1, 0, 0, 1),
					["Position"] = UDim2.fromScale(0, 1.1),
					["BackgroundColor3"] = Color3.new(1, 1, 1),
					v22({
						["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
					})
				})
			}),
			v16({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.4),
				["Size"] = UDim2.fromScale(0.9, 0.55),
				["Text"] = v_u_29("TitleName"):With(function(_, p46)
					return p46 or "None"
				end),
				["TextScaled"] = true
			}),
			v20({}),
			v25({}),
			v26({
				["Size"] = 0.1
			})
		}),
		v15({
			["BackgroundTransparency"] = 0.8,
			["Size"] = UDim2.fromScale(0.4, 0.2),
			["Position"] = UDim2.fromScale(0.028, 0.336),
			v16({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0),
				["Size"] = UDim2.fromScale(0.9, 0.4),
				["Text"] = "Rolls",
				["TextScaled"] = true,
				v15({
					["AnchorPoint"] = Vector2.new(0, 1),
					["Size"] = UDim2.new(1, 0, 0, 1),
					["Position"] = UDim2.fromScale(0, 1.1),
					["BackgroundColor3"] = Color3.new(1, 1, 1),
					v22({
						["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
					})
				})
			}),
			v16({
				["AnchorPoint"] = Vector2.new(0.5, 0),
				["BackgroundTransparency"] = 1,
				["Position"] = UDim2.fromScale(0.5, 0.4),
				["Size"] = UDim2.fromScale(0.9, 0.55),
				["Text"] = v_u_29("Rolls"):With(function(_, p47)
					-- upvalues: (copy) v_u_4
					return v_u_4.FormatNumber(p47)
				end),
				["TextScaled"] = true
			}),
			v20({}),
			v25({}),
			v26({
				["Size"] = 0.1
			})
		}),
		v27({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.fromRGB(50, 50, 50),
			["BackgroundTransparency"] = 0.8,
			["Position"] = UDim2.fromScale(0.5, 0.611),
			["Size"] = UDim2.fromScale(0.939, 0.088),
			["HoverScale"] = 1,
			["TextSize"] = UDim2.fromScale(1, 0.925),
			["Text"] = "Visit Profile Space",
			["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(110, 166, 255), Color3.fromRGB(47, 127, 255)),
			v19({
				["Size"] = UDim2.fromScale(1, 1),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["Position"] = UDim2.fromScale(0.03, 0),
				["BackgroundTransparency"] = 1,
				["ZIndex"] = 0,
				["Image"] = "rbxassetid://73382067061499",
				v22({
					["Rotation"] = 90,
					["Color"] = ColorSequence.new(Color3.fromRGB(110, 166, 255), Color3.fromRGB(47, 127, 255))
				})
			}),
			[v12.Created] = function(p48)
				-- upvalues: (copy) v_u_29
				v_u_29.ProfileSpaceButton = p48
			end
		}),
		v27({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.fromRGB(50, 50, 50),
			["BackgroundTransparency"] = 0.8,
			["Position"] = UDim2.fromScale(0.5, 0.73),
			["Size"] = UDim2.fromScale(0.939, 0.088),
			["HoverScale"] = 1,
			["TextSize"] = UDim2.fromScale(1, 0.925),
			["Disabled"] = v_u_29("TargetPlayer"):With(function(_, p49)
				-- upvalues: (copy) v_u_30
				return p49 == v_u_30
			end),
			["Text"] = v_u_29("TargetPlayer"):With(function(_, p50)
				-- upvalues: (copy) v_u_30
				return p50:IsFriendsWith(v_u_30.UserId) and "Unfriend User" or "Friend Request"
			end),
			["GlobalColor3"] = v_u_29("TargetPlayer"):With(function(_, p51)
				-- upvalues: (copy) v_u_30
				if p51 == v_u_30 then
					return ColorSequence.new(Color3.fromRGB(191, 191, 191), Color3.fromRGB(107, 107, 107))
				elseif p51:IsFriendsWith(v_u_30.UserId) then
					return ColorSequence.new(Color3.fromHex("ffa0a2"), Color3.fromHex("ff3a3d"))
				else
					return ColorSequence.new(Color3.fromHex("aeffc5"), Color3.fromHex("37ff34"))
				end
			end),
			v19({
				["Size"] = UDim2.fromScale(1, 1),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["Position"] = UDim2.fromScale(0.03, 0),
				["BackgroundTransparency"] = 1,
				["ZIndex"] = 0,
				["Image"] = v_u_29("TargetPlayer"):With(function(_, p52)
					-- upvalues: (copy) v_u_30
					return p52:IsFriendsWith(v_u_30.UserId) and "http://www.roblox.com/asset/?id=6034267996" or "http://www.roblox.com/asset/?id=6034287519"
				end),
				v22({
					["Rotation"] = 90,
					["Color"] = v_u_29("TargetPlayer"):With(function(_, p53)
						-- upvalues: (copy) v_u_30
						if p53 == v_u_30 then
							return ColorSequence.new(Color3.fromRGB(191, 191, 191), Color3.fromRGB(107, 107, 107))
						elseif p53:IsFriendsWith(v_u_30.UserId) then
							return ColorSequence.new(Color3.fromHex("ffa0a2"), Color3.fromHex("ff3a3d"))
						else
							return ColorSequence.new(Color3.fromHex("aeffc5"), Color3.fromHex("37ff34"))
						end
					end)
				})
			}),
			[v12.Created] = function(p54)
				-- upvalues: (copy) v_u_29
				v_u_29.AddPlayerButton = p54
			end
		}),
		v27({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.fromRGB(50, 50, 50),
			["BackgroundTransparency"] = 0.8,
			["Position"] = UDim2.fromScale(0.5, 0.85),
			["Size"] = UDim2.fromScale(0.939, 0.088),
			["HoverScale"] = 1,
			["TextSize"] = UDim2.fromScale(1, 0.925),
			["Disabled"] = v_u_29("TargetPlayer"):With(function(_, p55)
				-- upvalues: (copy) v_u_30
				return p55 == v_u_30
			end),
			["Text"] = v_u_29("IsPlayerBlocked"):With(function(_, p56)
				return p56 and "Unblock" or "Block"
			end),
			["GlobalColor3"] = v_u_29("IsPlayerBlocked,TargetPlayer"):With(function()
				-- upvalues: (copy) v_u_29, (copy) v_u_30
				local v57 = v_u_29.TargetPlayer
				local v58 = v_u_29.IsPlayerBlocked
				if v57 == v_u_30 then
					return ColorSequence.new(Color3.fromRGB(191, 191, 191), Color3.fromRGB(107, 107, 107))
				elseif v58 then
					return ColorSequence.new(Color3.fromHex("aeffc5"), Color3.fromHex("37ff34"))
				else
					return ColorSequence.new(Color3.fromHex("ffa0a2"), Color3.fromHex("ff3a3d"))
				end
			end),
			v19({
				["Size"] = UDim2.fromScale(1, 1),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["Position"] = UDim2.fromScale(0.03, 0),
				["BackgroundTransparency"] = 1,
				["ZIndex"] = 0,
				["Image"] = v_u_29("IsPlayerBlocked"):With(function(_, p59)
					return p59 and "http://www.roblox.com/asset/?id=6023426909" or "http://www.roblox.com/asset/?id=6035047387"
				end),
				v22({
					["Rotation"] = 90,
					["Color"] = v_u_29("IsPlayerBlocked,TargetPlayer"):With(function()
						-- upvalues: (copy) v_u_29, (copy) v_u_30
						local v60 = v_u_29.TargetPlayer
						local v61 = v_u_29.IsPlayerBlocked
						if v60 == v_u_30 then
							return ColorSequence.new(Color3.fromRGB(191, 191, 191), Color3.fromRGB(107, 107, 107))
						elseif v61 then
							return ColorSequence.new(Color3.fromHex("aeffc5"), Color3.fromHex("37ff34"))
						else
							return ColorSequence.new(Color3.fromHex("ffa0a2"), Color3.fromHex("ff3a3d"))
						end
					end)
				})
			}),
			[v12.Created] = function(p62)
				-- upvalues: (copy) v_u_29
				v_u_29.BlockPlayerButton = p62
			end
		}),
		v27({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.fromRGB(50, 50, 50),
			["BackgroundTransparency"] = 0.8,
			["Position"] = UDim2.fromScale(0.5, 0.951),
			["Size"] = UDim2.fromScale(0.938, 0.062),
			["Text"] = "Close",
			["HoverScale"] = 1,
			["TextSize"] = UDim2.fromScale(1, 0.925),
			["Callback"] = function()
				-- upvalues: (copy) v_u_29
				v_u_29.InfoVisible = false
			end
		}),
		v23({
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.329, 0.013),
			["Size"] = UDim2.fromScale(0.66, 0.093),
			["Text"] = v_u_29("TargetPlayer"):With(function(_, p63)
				return p63.DisplayName
			end),
			["FontFace"] = v_u_7.FontBold,
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["TextEditable"] = false,
			["AutoLocalize"] = false,
			["ClearTextOnFocus"] = false,
			v15({
				["AnchorPoint"] = Vector2.new(0, 1),
				["Size"] = UDim2.new(1, 0, 0, 1),
				["Position"] = UDim2.fromScale(0, 1),
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				v22({
					["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
				})
			})
		}),
		v23({
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.329, 0.088),
			["Size"] = UDim2.fromScale(0.66, 0.093),
			["Text"] = v_u_29("TargetPlayer"):With(function(_, p64)
				return ("(@%*)"):format(p64.Name)
			end),
			["FontFace"] = v_u_7.FontBold,
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["TextEditable"] = false,
			["AutoLocalize"] = false,
			["ClearTextOnFocus"] = false
		}),
		v19({
			["BackgroundTransparency"] = 0.8,
			["Position"] = UDim2.fromScale(0.03, 0.035),
			["Size"] = UDim2.fromScale(0.254, 0.257),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = v_u_29("TargetPlayer"):With(function(_, p65)
				return ("rbxthumb://type=AvatarHeadShot&id=%*&w=420&h=420"):format(p65.UserId)
			end),
			v20({}),
			v25({}),
			v26({
				["Size"] = 0.1
			})
		}),
		v20({}),
		v25({}),
		v26({
			["Size"] = 0.03
		})
	}),
	v15({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0),
		["Size"] = UDim2.fromScale(1, 1),
		v13({
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.5, 0.06),
			["Size"] = UDim2.fromScale(1, 0.94),
			["CanvasSize"] = UDim2.new(),
			["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
			["ScrollBarThickness"] = 2,
			["ScrollingEnabled"] = false,
			["ZIndex"] = 2,
			["ScrollBarImageTransparency"] = 0.8,
			["BottomImage"] = "rbxassetid://2070896802",
			["MidImage"] = "rbxassetid://2070896802",
			["TopImage"] = "rbxassetid://2070896802",
			["BorderSizePixel"] = 0,
			v14({
				["Padding"] = UDim.new(0.01, 0)
			}),
			v9("UIPadding")({}),
			v15({
				["BackgroundTransparency"] = 1,
				["Size"] = UDim2.new(1, 0, 0, 3),
				["LayoutOrder"] = 1,
				v15({
					["AnchorPoint"] = Vector2.new(0, 0.5),
					["Position"] = UDim2.fromScale(0, 0.5),
					["BackgroundColor3"] = Color3.new(1, 1, 1),
					["Size"] = UDim2.new(1, 0, 0, 1),
					v22({
						["Rotation"] = 0,
						["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
					})
				})
			}),
			[v12("ChildAdded")] = v_u_39,
			[v12("ChildRemoved")] = v_u_39,
			[v12.Created] = function(p_u_66)
				-- upvalues: (copy) v_u_29, (copy) v_u_7, (copy) v_u_39
				v_u_29.PlayerList = p_u_66
				v_u_7.ScreenUpdated:Connect(function()
					-- upvalues: (ref) v_u_39, (copy) p_u_66
					v_u_39(p_u_66)
				end)
			end
		})
	}),
	v15({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 0.4,
		["Position"] = UDim2.fromScale(0.5, 0),
		["Size"] = UDim2.fromScale(1, 0.05),
		v16({
			["AnchorPoint"] = Vector2.new(0, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.18, 0.5),
			["Size"] = UDim2.fromScale(0.46, 0.8),
			["Text"] = "Player",
			["TextScaled"] = true
		}),
		v16({
			["AnchorPoint"] = Vector2.new(0, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.67, 0.5),
			["Size"] = UDim2.fromScale(0.3, 0.9),
			["Text"] = "Rolls",
			["TextScaled"] = true
		}),
		v17({
			["BackgroundTransparency"] = 0.4,
			["AnchorPoint"] = Vector2.new(1, 0),
			["Size"] = UDim2.fromScale(1, 1),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Position"] = UDim2.fromScale(-0.03, 0),
			["ImageTransparency"] = 1,
			v19({
				["Size"] = UDim2.fromScale(1, 1),
				["BackgroundTransparency"] = 1,
				["Image"] = "http://www.roblox.com/asset/?id=6031090994",
				["Rotation"] = v_u_29("IsOpened"):With(function(_, p67)
					return p67 and 0 or 180
				end):Tween({
					["Time"] = 0.2
				})
			}),
			[v12("MouseButton1Down")] = function()
				-- upvalues: (copy) v_u_4, (copy) v_u_29
				v_u_4.PlaySFX("Click", "UISounds")
				v_u_29.IsOpened = not v_u_29.IsOpened
			end,
			v20({}),
			v26({
				["Size"] = 0.3
			}),
			v25({})
		}),
		v25({}),
		v26({
			["Size"] = 0.3
		}),
		v20({})
	})
})
v_u_10(v_u_7.MainInterface, v_u_41)
local v_u_68 = {}
local v_u_69 = v_u_7.Signal.Bindable.New("PlayerItemCreated")
local function v_u_75(p70)
	if p70:GetAttribute("PlayBegin") then
		return true
	end
	local v_u_71 = coroutine.running()
	local v72 = p70.AncestryChanged:Once(function()
		-- upvalues: (copy) v_u_71
		task.defer(v_u_71, false)
	end)
	local v73 = p70:GetAttributeChangedSignal("PlayBegin"):Once(function()
		-- upvalues: (copy) v_u_71
		task.defer(v_u_71, true)
	end)
	local v74 = coroutine.yield()
	v72:Disconnect()
	v73:Disconnect()
	return v74
end
local function v78(p_u_76)
	-- upvalues: (copy) v_u_75, (copy) v_u_28, (copy) v_u_68, (copy) v_u_10, (copy) v_u_29, (copy) v_u_69
	if v_u_75(p_u_76) then
		local v_u_77 = v_u_28({
			["Player"] = p_u_76
		})
		v_u_68[p_u_76] = v_u_77
		v_u_10(v_u_29.PlayerList, v_u_77)
		v_u_69:Fire(p_u_76)
		p_u_76.AncestryChanged:Once(function()
			-- upvalues: (ref) v_u_68, (copy) p_u_76, (copy) v_u_77
			v_u_68[p_u_76] = nil
			v_u_77:Destroy()
		end)
	end
end
for _, v79 in v1:GetPlayers() do
	task.defer(v78, v79)
end
v1.PlayerAdded:Connect(v78)
function v8.GetPlayerItem(p_u_80)
	-- upvalues: (copy) v_u_68, (copy) v_u_69
	if p_u_80 then
		if p_u_80:IsDescendantOf(game) and not v_u_68[p_u_80] then
			local v_u_81 = coroutine.running()
			local v82 = p_u_80.AncestryChanged:Once(function()
				-- upvalues: (copy) v_u_81
				task.defer(v_u_81, false)
			end)
			local v84 = v_u_69:Connect(function(p83)
				-- upvalues: (copy) p_u_80, (copy) v_u_81
				if p83 == p_u_80 then
					task.defer(v_u_81, true)
				end
			end)
			coroutine.yield()
			v82:Disconnect()
			v84:Disconnect()
		end
		return v_u_68[p_u_80]
	end
end
v_u_2:GetPropertyChangedSignal("TopbarInset"):Connect(function()
	-- upvalues: (copy) v_u_29, (copy) v_u_2
	v_u_29.TopbarSize = v_u_2.TopbarInset
end)
v8.Store = v_u_29
return v8
