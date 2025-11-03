-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = {}
local v4 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.2, 0.1),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
local v5 = v1.LocalPlayer
local v6 = v2:WaitForChild("Modules")
local v7 = v6:WaitForChild("UI")
local v8 = v7:WaitForChild("Components")
local v9 = v2:WaitForChild("Storage")
local v_u_10 = require(v9:WaitForChild("ItemDB"))
local v_u_11 = require(v9:WaitForChild("Buffs"))
local v_u_12 = require(v6:WaitForChild("Utility"))
local v_u_13 = v_u_12.Replica.WaitForReplica(v5)
local v_u_14 = require(v7:WaitForChild("Quad"))
local v15 = require(v8:WaitForChild("Shadow"))
local v16 = require(v8:WaitForChild("Corner"))
local v17 = require(v8:WaitForChild("TextButton"))
local v18 = require(v8:WaitForChild("SidebarButton"))
local v19 = v_u_14.Class
local v20 = v_u_14.Event
local v_u_21 = v_u_14.Mount
local v22 = v_u_14.Store
local v_u_23 = v22.GetStore("DailyQuestUIStore")
v_u_23.questName = "[ None ]"
v_u_23.claimButtonVisible = false
v_u_23.rerollButtonVisible = false
v_u_23.rerollWithADButtonVisible = false
v_u_23.isADAvailable = false
v_u_23.rerollLeft = 1
v_u_23.adRerollLeft = 1
v_u_23.maxReroll = 1
v_u_23.dailyQuestStreak = 1
local v24 = v19(v16)
local v25 = v19(v15)
local v26 = v19(v17)
local v27 = v19(v18)
local v_u_28 = v19(script:WaitForChild("RewardItem"))
local v29 = v19("TextLabel")
local v30 = v19("ImageButton")
local v31 = v19("UIStroke")
local v32 = v19("ImageLabel")
local v33 = v19("UIGradient")
local v34 = v19("Frame")
local v35 = v19("ScrollingFrame")
local v36 = v19("UIListLayout")
local v_u_37 = v19("UIPadding")
v19("UIScale")
local v38 = v19("UIAspectRatioConstraint")
v29.TextColor3 = Color3.new(1, 1, 1)
v29.FontFace = v_u_14.FontBold
v29.BorderSizePixel = 0
v29.BackgroundColor3 = Color3.new()
v30.BackgroundColor3 = Color3.new()
v30.BorderSizePixel = 0
v31.Color = Color3.new(1, 1, 1)
v31.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v31.Thickness = 1.5
v31.Transparency = 0.5
v32.BackgroundColor3 = Color3.new()
v32.BorderSizePixel = 0
v34.BackgroundColor3 = Color3.new()
v34.BorderSizePixel = 0
v36.SortOrder = Enum.SortOrder.LayoutOrder
local v_u_39 = nil
local v40 = v27({
	["UsageText"] = "Daily Quests",
	["Icon"] = "http://www.roblox.com/asset/?id=6023426951",
	["LayoutOrder"] = 4,
	["Callback"] = function()
		-- upvalues: (ref) v_u_39, (copy) v_u_14, (copy) v_u_3
		if v_u_39.Visible then
			v_u_39.Visible = false
		else
			v_u_14.CloseAllWindows()
			v_u_39.Visible = true
			v_u_3.SideBar:clear()
		end
	end
})
local v41 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.55),
	["Visible"] = false
}
local v42 = {
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(1, 0.08),
	["Text"] = "Daily Quests",
	["TextScaled"] = true
}
local v43 = {
	["BackgroundTransparency"] = 1,
	["AnchorPoint"] = Vector2.new(1, 0),
	["Position"] = UDim2.fromScale(1, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v32({
		["BackgroundTransparency"] = 1,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "rbxassetid://6035047409",
		["Size"] = UDim2.fromScale(0.6, 0.6)
	}),
	[v20("MouseButton1Click")] = function()
		-- upvalues: (copy) v_u_12, (ref) v_u_39
		v_u_12.PlaySFX("Click")
		v_u_39.Visible = false
	end
}
__set_list(v42, 1, {v30(v43), v25({}), v31({}), v24({
	["Size"] = 0.2
})})
local v44 = v29(v42)
local v45 = v34("Left")
local v46 = {
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.005, 0.09),
	["Size"] = UDim2.fromScale(0.29, 0.9)
}
local v47 = v34({
	["BackgroundTransparency"] = 0.65,
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.04),
	["Size"] = UDim2.fromScale(0.95, 0.15),
	v33({
		["Transparency"] = v4
	}),
	v34({
		["Size"] = UDim2.new(1, 0, 0, 1),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		v33({
			["Transparency"] = v4
		})
	}),
	v32({
		["AnchorPoint"] = Vector2.new(0.5, 1),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0),
		["Size"] = UDim2.fromScale(0.3, 0.15),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Image"] = "rbxassetid://139156179732082"
	}),
	v34({
		["AnchorPoint"] = Vector2.new(0, 1),
		["Position"] = UDim2.fromScale(0, 1),
		["Size"] = UDim2.new(1, 0, 0, 1),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		v33({
			["Transparency"] = v4
		})
	}),
	v32({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 1),
		["Rotation"] = 180,
		["Size"] = UDim2.fromScale(0.3, 0.15),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Image"] = "rbxassetid://139156179732082"
	}),
	v29({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 0.8),
		["Text"] = v_u_23("questName"),
		["TextScaled"] = true,
		["RichText"] = true
	})
})
local v49 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0, 0.57),
	["Size"] = v_u_23("claimButtonVisible"):With(function(_, p48)
		if p48 then
			return UDim2.fromScale(1, 0.32)
		else
			return UDim2.fromScale(1, 0.43)
		end
	end)
}
local v53 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.23),
	["BackgroundColor3"] = Color3.new(),
	["BorderSizePixel"] = 0,
	["ScrollBarImageColor3"] = Color3.new(1, 1, 1),
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	["ScrollBarThickness"] = 2,
	["CanvasSize"] = UDim2.new(),
	["Size"] = UDim2.fromScale(0.94, 0.72),
	["BackgroundTransparency"] = 0.5,
	v36({
		["Padding"] = UDim.new(0.02, 0)
	}),
	v31({}),
	[v20.Created] = function(p_u_50)
		-- upvalues: (copy) v_u_37, (copy) v_u_23
		local v_u_51 = v_u_37({})
		local function v52()
			-- upvalues: (copy) p_u_50, (copy) v_u_51
			if p_u_50.AbsoluteCanvasSize.Y >= p_u_50.AbsoluteWindowSize.Y then
				v_u_51.PaddingLeft = UDim.new(0, 3)
			else
				v_u_51.PaddingLeft = UDim.new()
			end
		end
		if p_u_50.AbsoluteCanvasSize.Y >= p_u_50.AbsoluteWindowSize.Y then
			v_u_51.PaddingLeft = UDim.new(0, 3)
		else
			v_u_51.PaddingLeft = UDim.new()
		end
		p_u_50:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(v52)
		v_u_23.rewardContainer = p_u_50
	end
}
__set_list(v49, 1, {v35(v53), v29({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0),
	["Size"] = UDim2.fromScale(0.94, 0.2),
	["BackgroundTransparency"] = 1,
	["Text"] = "Rewards",
	["TextScaled"] = true
})})
local v54 = v34(v49)
local v55 = v29("RerollOptionsTextLabel")({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.32),
	["Size"] = UDim2.fromScale(0.94, 0.07),
	["Visible"] = v_u_23("rerollWithADButtonVisible"),
	["TextColor3"] = Color3.fromHex("a9e8ff"),
	["TextScaled"] = true,
	["Text"] = "Reroll Options"
})
local v58 = v26("DailyQuestRerollWithADButton")({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.5, 0.4),
	["Size"] = UDim2.fromScale(0.94, 0.07),
	["HoverScale"] = 1,
	["Visible"] = v_u_23("rerollWithADButtonVisible,isADAvailable"):With(function()
		-- upvalues: (copy) v_u_23
		local v56 = v_u_23.rerollWithADButtonVisible
		if v56 then
			v56 = v_u_23.isADAvailable
		end
		return v56
	end),
	["GlobalColor3"] = ColorSequence.new(Color3.fromHex("a9e8ff"), Color3.fromHex("5cbeff")),
	["Text"] = v_u_23("adRerollLeft"):With(function()
		-- upvalues: (copy) v_u_23
		return ("Watch AD [%*/1]"):format(v_u_23.adRerollLeft)
	end),
	[v20.Created] = function(p57)
		-- upvalues: (copy) v_u_23
		v_u_23.rerollWithADButton = p57
	end
})
local v59 = v26("DailyQuestRerollButton")
local v61 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.5, 0.48),
	["Size"] = UDim2.fromScale(0.94, 0.07),
	["HoverScale"] = 1,
	["Visible"] = v_u_23("rerollButtonVisible"),
	["GlobalColor3"] = ColorSequence.new(Color3.fromHex("a9e8ff"), Color3.fromHex("5cbeff")),
	["Text"] = v_u_23("rerollLeft,rerollWithADButtonVisible"):With(function()
		-- upvalues: (copy) v_u_23
		return v_u_23.rerollLeft <= 0 and (v_u_23.rerollWithADButtonVisible and "10R$" or "Buy Reroll") or "Reroll Quest"
	end),
	v29({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 1),
		["Size"] = UDim2.fromScale(1, 0.45),
		["ZIndex"] = 10,
		["TextColor3"] = Color3.fromRGB(137, 207, 255),
		["TextScaled"] = true,
		["Text"] = v_u_23("rerollLeft,maxReroll,rerollWithADButtonVisible"):With(function()
			-- upvalues: (copy) v_u_23
			return v_u_23.rerollLeft <= 0 and (v_u_23.rerollWithADButtonVisible and "" or "10R$") or ("[%*/%*]"):format(v_u_23.rerollLeft, v_u_23.maxReroll)
		end)
	}),
	[v20.Created] = function(p60)
		-- upvalues: (copy) v_u_23
		v_u_23.rerollButton = p60
	end
}
__set_list(v46, 1, {v47, v54, v55, v58, v59(v61), v26("DailyQuestClaimButton")({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.895),
	["Size"] = UDim2.fromScale(0.94, 0.09),
	["GlobalColor3"] = ColorSequence.new(Color3.fromHex("aaff9d"), Color3.fromHex("6bff60")),
	["BackgroundTransparency"] = 0.65,
	["HoverScale"] = 1,
	["Text"] = "Claim Rewards",
	["Visible"] = v_u_23("claimButtonVisible"),
	[v20.Created] = function(p62)
		-- upvalues: (copy) v_u_23
		v_u_23.claimButton = p62
	end
}), v31({}), v25({}), v24({
	["Size"] = 0.025
})})
local v63 = v45(v46)
local v64 = v34("Right")
local v65 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.995, 0.09),
	["Size"] = UDim2.fromScale(0.69, 0.9)
}
local v66 = v34("List")
local v75 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.49),
	["Size"] = UDim2.fromScale(0.96, 0.92),
	v34({
		["Size"] = UDim2.fromScale(1, 0.13),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.6,
		v29({
			["Size"] = UDim2.fromScale(1, 0.6),
			["BackgroundTransparency"] = 1,
			["Text"] = "Daily Quests | 0000.00.00 | 1d Streak",
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
			["RichText"] = true,
			[v20.CreatedAsync] = function(p_u_67)
				-- upvalues: (copy) v_u_13, (copy) v_u_23
				local function v69()
					-- upvalues: (ref) v_u_13, (copy) p_u_67, (ref) v_u_23
					local v68 = DateTime.fromUnixTimestamp(v_u_13.Data.QuestExpireTimeStamp - 1):ToUniversalTime()
					p_u_67.Text = ("Daily Quest | %*.%*.%*%*"):format(v68.Year, v68.Month, v68.Day, v_u_23.dailyQuestStreak <= 0 and "" or (" | <font color=\"#ff9b69\">%*d Streak</font>"):format(v_u_23.dailyQuestStreak))
				end
				local v70 = DateTime.fromUnixTimestamp(v_u_13.Data.QuestExpireTimeStamp - 1):ToUniversalTime()
				p_u_67.Text = ("Daily Quest | %*.%*.%*%*"):format(v70.Year, v70.Month, v70.Day, v_u_23.dailyQuestStreak <= 0 and "" or (" | <font color=\"#ff9b69\">%*d Streak</font>"):format(v_u_23.dailyQuestStreak))
				v_u_13:ListenToChange("QuestExpireTimeStamp", v69)
				v_u_23("dailyQuestStreak"):Observe(v69)
			end
		}),
		v29({
			["Position"] = UDim2.fromScale(0, 0.5),
			["Size"] = UDim2.fromScale(1, 0.4),
			["BackgroundTransparency"] = 1,
			["Text"] = "Refresh in 00m 00s",
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
			[v20.CreatedAsync] = function(p71)
				-- upvalues: (copy) v_u_12, (copy) v_u_13
				while task.wait(1) do
					local v72 = v_u_12.ToTimeString2
					local v73 = v_u_13.Data.QuestExpireTimeStamp - os.time()
					p71.Text = ("Refresh in %*"):format((v72(math.floor(v73), 3)))
				end
			end
		}),
		v34({
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = UDim2.new(1, 0, 0, 1),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["BackgroundTransparency"] = 0.6
		}),
		v34({
			["AnchorPoint"] = Vector2.new(1, 1),
			["Position"] = UDim2.new(0, 0, 1, 1),
			["Size"] = UDim2.new(0, 1, 0.7, 0),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["BackgroundTransparency"] = 0.6,
			v33({
				["Transparency"] = NumberSequence.new(1, 0),
				["Rotation"] = 90
			})
		}),
		v34({
			["AnchorPoint"] = Vector2.new(0, 1),
			["Position"] = UDim2.new(1, 0, 1, 1),
			["Size"] = UDim2.new(0, 1, 0.7, 0),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["BackgroundTransparency"] = 0.6,
			v33({
				["Transparency"] = NumberSequence.new(1, 0),
				["Rotation"] = 90
			})
		})
	}),
	v36({
		["Padding"] = UDim.new(0.02, 0)
	}),
	[v20.Created] = function(p74)
		-- upvalues: (copy) v_u_23
		v_u_23.container = p74
	end
}
__set_list(v65, 1, {v66(v75), v31({}), v25({}), v24({
	["Size"] = 0.02
})})
__set_list(v41, 1, {v44, v63, v64(v65), v25({}), v31({}), v38({
	["AspectRatio"] = 1.823
})})
v_u_39 = v34(v41)
function v_u_3.fillRewards(p76)
	-- upvalues: (copy) v_u_23, (copy) v_u_21, (copy) v_u_28, (copy) v_u_10, (copy) v_u_11, (copy) v_u_12
	for _, v77 in v_u_23.rewardContainer:GetChildren() do
		if v77:IsA("CanvasGroup") then
			v77:Destroy()
		end
	end
	for _, v78 in p76 do
		if v78.Type == "Coin" then
			v_u_21(v_u_23.rewardContainer, v_u_28({
				["Name"] = "Coins",
				["Amount"] = v78.Amount,
				["Color3"] = Color3.fromRGB(255, 233, 70)
			}))
		elseif v78.Type == "Point" then
			v_u_21(v_u_23.rewardContainer, v_u_28({
				["Name"] = "Points",
				["Amount"] = v78.Amount,
				["Color3"] = Color3.fromRGB(195, 76, 255)
			}))
		elseif v78.Type == "Item" then
			local v79 = v_u_10:GetValueUnsafe(v78.Name)
			v_u_21(v_u_23.rewardContainer, v_u_28({
				["Name"] = v79.DisplayName or v79.ItemName,
				["Amount"] = v78.Amount,
				["Color3"] = v79.ItemNameColor3
			}))
		elseif v78.Type == "Buff" then
			local v80 = v_u_11:GetValueData(v78.Name)
			v_u_21(v_u_23.rewardContainer, v_u_28({
				["Name"] = ("%* %*[%*]"):format(v80.Name, (v78.Stack or 1) > 1 and (("[x%*]"):format(v78.Stack) or "") or "", (v_u_12.ToTimeString2(v78.Duration, 3))),
				["Color3"] = v80.Color
			}))
		end
	end
end
v_u_3.Window = v_u_39
v_u_3.Store = v_u_23
v_u_3.SideBar = v40
v_u_21(v_u_14.MainInterface, v_u_39)
v22.AddObject("Window", v_u_39)
return v_u_3
