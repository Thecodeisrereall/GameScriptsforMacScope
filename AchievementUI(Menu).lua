-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
game:GetService("RunService")
local v1 = game:GetService("ReplicatedStorage")
local v2 = {}
local v_u_3 = {}
local v4 = v1:WaitForChild("Modules")
local v_u_5 = require(v4:WaitForChild("Utility"))
local v6 = v1:WaitForChild("Storage")
local v_u_7 = require(v6:WaitForChild("ItemDB"))
local v_u_8 = require(v6:WaitForChild("Buffs"))
local v_u_9 = require(v6:WaitForChild("Achievements"))
local v10 = v4:WaitForChild("UI")
local v11 = v10:WaitForChild("Components")
local v_u_12 = require(v10:WaitForChild("Quad"))
local v13 = v_u_12.Class
local v_u_14 = v_u_12.Mount
local v15 = v_u_12.Event
local v16 = v_u_12.Store
local v17 = require(v11:WaitForChild("Corner"))
local v18 = require(v11:WaitForChild("Shadow"))
local v19 = require(v11:WaitForChild("TextButton"))
local v20 = require(script:WaitForChild("RewardItem"))
local v21 = require(script:WaitForChild("Item"))
local v22 = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold)
local v23 = Font.new("rbxasset://fonts/families/Sarpanch.json")
local v24 = v13("ScrollingFrame")
local v25 = v13("Frame")
local v26 = v13("TextLabel")
local v27 = v13("ImageLabel")
local v28 = v13("ImageButton")
local v29 = v13("UIAspectRatioConstraint")
local v30 = v13("UIListLayout")
v13("UIPadding")
local v31 = v13("UIStroke")
v13("CanvasGroup")
local v32 = v13("UITextSizeConstraint")
local v33 = v13("UIGradient")
local v34 = v13("TextBox")
local v35 = v13(v19)
local v_u_36 = v13(v20)
local v37 = v13(v17)
local v38 = v13(v18)
local v_u_39 = v13(v21)
local v_u_40 = v16.GetStore("Search")
v_u_40.AchievementSearch = ""
v25.BorderSizePixel = 0
v25.BackgroundColor3 = Color3.new(1, 1, 1)
v27.BorderSizePixel = 0
v27.BackgroundColor3 = Color3.new(1, 1, 1)
v26.TextColor3 = Color3.new(1, 1, 1)
v26.BorderSizePixel = 0
v26.BackgroundColor3 = Color3.new(1, 1, 1)
v26.FontFace = v22
v28.BorderSizePixel = 0
v28.BackgroundColor3 = Color3.new(1, 1, 1)
v31.Transparency = 0.5
v31.Color = Color3.new(1, 1, 1)
v31.Thickness = 1.5
v33.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.2, 0.1),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
local v_u_41 = nil
local v_u_42 = nil
local v_u_43 = nil
local v_u_44 = nil
local v_u_45 = nil
local v_u_46 = nil
local v47 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.55),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false
}
local v48 = {
	["TextColor3"] = Color3.new(1, 1, 1),
	["Text"] = "Achievements",
	["Size"] = UDim2.fromScale(1, 0.08),
	["TextScaled"] = true,
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65
}
local v49 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.95, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v27({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1
	}),
	[v15("MouseButton1Down")] = function()
		-- upvalues: (copy) v_u_5, (ref) v_u_45
		v_u_5.PlaySFX("Click", "UISounds")
		v_u_45.Visible = false
	end
}
__set_list(v48, 1, {v28(v49), v37({})})
local v50 = v26(v48)
local v51 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.005, 0.09),
	["Size"] = UDim2.fromScale(0.29, 0.9)
}
local v53 = v35({
	["BackgroundColor3"] = Color3.fromRGB(58, 58, 58),
	["BackgroundTransparency"] = 0.65,
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.955),
	["Size"] = UDim2.fromScale(1, 0.09),
	["Text"] = "Claim Rewards",
	["TextSize"] = UDim2.fromScale(1, 1),
	["HoverScale"] = 1,
	["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(170, 255, 157), Color3.fromRGB(107, 255, 96)),
	[v15.CreatedAsync] = function(p52)
		-- upvalues: (ref) v_u_46
		v_u_46 = p52
	end
})
local v54 = {
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(1, 0.89)
}
local v55 = {
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(1, 0.42),
	["Position"] = UDim2.fromScale(0, 0.58)
}
local v56 = v26({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0),
	["Size"] = UDim2.fromScale(0.95, 0.2),
	["Text"] = "Rewards",
	["TextScaled"] = true
})
local v58 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.8,
	["BorderSizePixel"] = 0,
	["Position"] = UDim2.fromScale(0.5, 0.21),
	["Size"] = UDim2.fromScale(0.94, 0.75),
	["ScrollBarThickness"] = 0,
	["PaddingAll"] = UDim.new(0.02, 0),
	v31({}),
	v30({
		["Padding"] = UDim.new(0.02, 0)
	}),
	[v15.CreatedAsync] = function(p57)
		-- upvalues: (ref) v_u_41
		v_u_41 = p57
	end
}
__set_list(v55, 1, {v56, v24(v58), v38({}), v31({}), v37({
	["Size"] = 0.06
})})
local v59 = v25(v55)
local v61 = {
	["FontFace"] = v23,
	["BackgroundTransparency"] = 1,
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.3),
	["Size"] = UDim2.fromScale(0.9, 0.65),
	["Text"] = "\236\157\180\234\178\131\236\157\128 \236\151\132\236\178\173\235\130\156 \236\132\164\235\170\133\236\158\133\235\139\136\235\139\164 \236\153\156\235\131\144\237\149\152\235\169\180 \236\157\180\234\178\131\236\157\128 \235\173\148\236\167\128 \235\170\168\235\165\180\234\178\160\235\138\148 \236\149\148\237\138\188 \235\177\131\236\167\128\236\157\152 \236\132\164\235\170\133\236\157\184\235\141\176 \236\150\188\235\167\136\235\130\152 \234\184\184\234\178\140 \236\160\129\236\150\180\236\149\188 \236\157\180\234\178\140 \234\184\128\236\158\144\234\176\128 \235\132\152\236\185\160\234\185\140\236\154\148",
	["TextScaled"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextYAlignment"] = Enum.TextYAlignment.Top,
	v32({
		["MaxTextSize"] = 14,
		["MinTextSize"] = 1
	}),
	[v15.CreatedAsync] = function(p60)
		-- upvalues: (ref) v_u_43
		v_u_43 = p60
	end
}
__set_list(v54, 1, {v59, v26(v61), v25({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.5, 0.06),
	["Size"] = UDim2.fromScale(0.9, 0.17),
	v26({
		["Text"] = "Gaejook found",
		["TextScaled"] = true,
		["BackgroundTransparency"] = 1,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 0.8),
		[v15.CreatedAsync] = function(p62)
			-- upvalues: (ref) v_u_42
			v_u_42 = p62
		end
	}),
	v27({
		["Image"] = "rbxassetid://139156179732082",
		["AnchorPoint"] = Vector2.new(0.5, 1),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0),
		["Size"] = UDim2.fromScale(0.3, 0.15),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY
	}),
	v27({
		["Image"] = "rbxassetid://139156179732082",
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 1),
		["Size"] = UDim2.fromScale(0.3, 0.15),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Rotation"] = 180
	}),
	v25({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 2,
		v25({
			["Size"] = UDim2.new(1, 0, 0, 1),
			v33({})
		}),
		v25({
			["AnchorPoint"] = Vector2.new(0, 1),
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = UDim2.new(1, 0, 0, 1),
			v33({})
		})
	}),
	v33({})
}), v37({
	["Size"] = 0.04
}), v31({})})
__set_list(v51, 1, {v53, v25(v54)})
local v63 = v25(v51)
local v64 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.995, 0.09),
	["Size"] = UDim2.fromScale(0.69, 0.9)
}
local v65 = {
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(1, 0.05)
}
local v66 = v27({
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["Position"] = UDim2.fromScale(0.01, 0.5),
	["Size"] = UDim2.fromScale(0.9, 0.9),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Image"] = "rbxassetid://6031154871",
	["BackgroundTransparency"] = 1
})
local v69 = {
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["Position"] = UDim2.fromScale(0.05, 0.5),
	["Size"] = UDim2.fromScale(0.95, 0.8),
	["FontFace"] = v23,
	["TextColor3"] = Color3.new(1, 1, 1),
	["PlaceholderColor3"] = Color3.fromRGB(178, 178, 178),
	["TextScaled"] = true,
	["BackgroundTransparency"] = 1,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["PlaceholderText"] = "Search...",
	["Text"] = "",
	v32({
		["MaxTextSize"] = 20,
		["MinTextSize"] = 1
	}),
	[v15("Changed")] = function(p67, p68)
		-- upvalues: (copy) v_u_40
		if p68 == "Text" then
			v_u_40.AchievementSearch = p67.Text
		end
	end
}
__set_list(v65, 1, {v66, v34(v69), v38({}), v31({}), v37({
	["Size"] = 0.3
})})
__set_list(v64, 1, {v25(v65), v25({
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0, 0.07),
	["Size"] = UDim2.fromScale(1, 0.93),
	v24({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.96, 0.92),
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["CanvasSize"] = UDim2.fromScale(0, 0),
		["ScrollBarThickness"] = 0,
		[v15.CreatedAsync] = function(p_u_70)
			-- upvalues: (ref) v_u_44, (copy) v_u_12
			v_u_44 = p_u_70
			local v_u_71 = nil
			local function v_u_75()
				-- upvalues: (copy) p_u_70
				local v72 = 0
				local v73 = 0
				for _, v74 in ipairs(p_u_70:GetChildren()) do
					if v74:IsA("ImageButton") then
						v72 = v72 + 1
						v73 = v73 + v74.AbsoluteSize.Y
					end
				end
				p_u_70.CanvasSize = UDim2.fromOffset(0, v73 + 4 + p_u_70.AbsoluteSize.Y * 0.03 * (v72 - 1))
			end
			local function v76()
				-- upvalues: (ref) v_u_71, (copy) v_u_75
				if v_u_71 and v_u_71 ~= coroutine.running() then
					task.cancel(v_u_71)
				end
				v_u_71 = task.defer(v_u_75)
			end
			v_u_12.ScreenUpdated:Connect(v76)
			p_u_70.ChildAdded:Connect(v76)
		end,
		["PaddingAllOffset"] = 2,
		v30({
			["Padding"] = UDim.new(0.03, 0)
		})
	}),
	v31({}),
	v38({}),
	v37({
		["Size"] = 0.023
	})
})})
__set_list(v47, 1, {v50, v63, v25(v64), v31({}), v29({
	["AspectRatio"] = 1.823
}), v38({})})
v_u_45 = v25(v47)
function v2.AddAchievement(_, p77)
	-- upvalues: (copy) v_u_3, (copy) v_u_9, (copy) v_u_39, (copy) v_u_14, (ref) v_u_44
	if v_u_3[p77] then
		return v_u_3[p77]
	end
	local v78 = v_u_9:GetValue(p77)
	local v79 = v_u_39({
		["Name"] = v78.DisplayName or (v78.Name or "???"),
		["SubDescription"] = v78.Hidden and "???" or (v78.SmallDescription or "Empty"),
		["IsCompleted"] = false,
		["IsHidden"] = v78.Hidden,
		["Goal"] = v78.Goal,
		["Visible"] = true,
		["Index"] = p77
	})
	v_u_3[p77] = v79
	v_u_14(v_u_44, v79)
	return v79
end
function v2.LoadAchievement(_, p80)
	-- upvalues: (copy) v_u_9, (ref) v_u_41, (ref) v_u_43, (ref) v_u_42, (copy) v_u_14, (copy) v_u_36, (copy) v_u_7, (copy) v_u_8
	local v81 = v_u_9:GetValue(p80)
	for _, v82 in ipairs(v_u_41:GetChildren()) do
		if v82:IsA("CanvasGroup") then
			v82:Destroy()
		end
	end
	if v81.Hidden then
		v_u_43.Text = "???"
		v_u_42.Text = "???"
		return
	else
		v_u_43.Text = v81.Description
		v_u_42.Text = v81.DisplayName or v81.Name
		if v81.Rewards and (next(v81.Rewards) and not v81.Rewards.Locked) then
			if not v81.Rewards.Locked then
				v_u_41.Visible = true
				if v81.Rewards.Coins then
					v_u_14(v_u_41, v_u_36({
						["Name"] = "Coin",
						["Amount"] = v81.Rewards.Coins,
						["Color3"] = Color3.fromRGB(255, 251, 137)
					}))
				end
				if v81.Rewards.Items then
					for v83, v84 in pairs(v81.Rewards.Items) do
						local v85 = v_u_7:GetValueUnsafe(v83)
						v_u_14(v_u_41, v_u_36({
							["Name"] = v85.DisplayName or v85.ItemName,
							["Amount"] = v84,
							["Color3"] = v85.ItemNameColor3
						}))
					end
				end
				if v81.Rewards.BuffUnlock then
					local v86 = v_u_8:GetValueData(v81.Rewards.BuffUnlock)
					v_u_14(v_u_41, v_u_36({
						["Name"] = "Buff - " .. v86.Name,
						["Amount"] = 0,
						["Color3"] = v86.Color
					}))
				end
			end
		else
			v_u_41.Visible = false
		end
	end
end
v2.ClaimButton = v_u_46
v2.Frame = v_u_45
v_u_14(v_u_12.MainInterface, v_u_45)
v2:LoadAchievement(1)
v16.AddObject("Window", v_u_45)
return v2
