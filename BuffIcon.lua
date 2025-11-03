-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("RunService")
game:GetService("HttpService")
local v_u_3 = game:GetService("UserInputService")
local v4 = game:GetService("ReplicatedStorage")
local v5 = v4:WaitForChild("Modules")
local v_u_6 = require(v5:WaitForChild("Utility"))
local v7 = v5:WaitForChild("UI")
local v_u_8 = require(v7:WaitForChild("Quad"))
local v9 = v4:WaitForChild("Storage")
local v_u_10 = require(v9:WaitForChild("Buffs"))
local v_u_11 = v4:WaitForChild("Assets"):WaitForChild("Icons")
local v12 = v1.LocalPlayer
local v_u_13 = v12:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v_u_14 = v_u_6.Replica.WaitForReplica(v12)
local v_u_15 = {}
local v16 = v7:WaitForChild("Components")
local v17 = require(v16:WaitForChild("Shadow"))
local v18 = require(v16:WaitForChild("Corner"))
local _ = v_u_8.Lang
local _ = v_u_8.Round
local v19 = v_u_8.Class
local v_u_20 = v_u_8.Mount
local v21 = v_u_8.Store
local v_u_22 = v_u_8.Event
local _ = v_u_8.Tween
local _ = v_u_8.Signal
local v_u_23 = v19("ImageLabel")
local v_u_24 = v19("Frame")
local v_u_25 = v19("TextLabel")
local v26 = v19("UIListLayout")
local v_u_27 = v19("UIGradient")
local v28 = v19("UIAspectRatioConstraint")
v19("CanvasGroup")
local v29 = v19("UITextSizeConstraint")
local v30 = v19(v17)
local v_u_31 = v19(v18)
local v_u_32 = v19("UIStroke")
local v_u_33 = v19("ImageButton")
local v34 = v21.GetStore("PlayerSettings")
local v_u_35 = v34.BuffEnabled or v_u_14.Data.Settings.BuffEnabled
local v36 = v19.Extend()
local v_u_37 = nil
local v_u_38 = nil
local v_u_39 = v30({
	["Visible"] = false
})
local v_u_40 = nil
local v_u_41 = nil
local v_u_42 = nil
v_u_40 = v_u_24({
	["AnchorPoint"] = Vector2.new(1, 1),
	["Position"] = UDim2.new(1, -5, 1, -5),
	["Size"] = UDim2.fromScale(0, 0.05),
	["BackgroundTransparency"] = 1,
	v26({
		["Padding"] = UDim.new(0, 3),
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Right,
		["VerticalAlignment"] = Enum.VerticalAlignment.Bottom,
		["FillDirection"] = Enum.FillDirection.Horizontal
	}),
	[v_u_22("ChildAdded")] = function(p43)
		-- upvalues: (ref) v_u_40, (copy) v_u_39
		local v44 = #v_u_40:GetChildren() - 2
		local v45 = UDim2.new
		local v46 = v44 * p43.AbsoluteSize.Y
		local v47 = v44 - 1
		p43.Size = v45(0, v46 + math.max(0, v47) * 3, 0.05, 0)
		v_u_39.Visible = v44 > 0
	end,
	[v_u_22("ChildRemoved")] = function(p48)
		-- upvalues: (ref) v_u_40, (copy) v_u_39
		local v49 = #v_u_40:GetChildren() - 2
		local v50 = UDim2.new
		local v51 = v49 * p48.AbsoluteSize.Y
		local v52 = v49 - 1
		p48.Size = v50(0, v51 + math.max(0, v52) * 3, 0.05, 0)
		v_u_39.Visible = v49 > 0
	end,
	[v_u_22.Created] = function(p53)
		-- upvalues: (copy) v_u_20, (copy) v_u_39
		local v54 = Instance.new("Folder")
		v_u_20(p53, v54)
		v_u_20(v54, v_u_39)
	end
})
local v_u_57 = v_u_24({
	["Size"] = UDim2.fromScale(0.2, 0.07),
	["AnchorPoint"] = Vector2.new(1, 1),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false,
	v_u_31({
		["Size"] = 0.1
	}),
	v30({}),
	v_u_32({
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v_u_25({
		["Size"] = UDim2.fromScale(1, 0.35),
		["TextScaled"] = true,
		["RichText"] = true,
		["Text"] = "",
		["BackgroundTransparency"] = 1,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = v_u_8.FontBold,
		[v_u_22.Created] = function(p55)
			-- upvalues: (ref) v_u_42
			v_u_42 = p55
		end
	}),
	v_u_24({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.375),
		["Size"] = UDim2.new(0.95, 0, 0, 1)
	}),
	v_u_25({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromScale(0.5, 0.45),
		["Size"] = UDim2.fromScale(0.97, 0.55),
		["TextScaled"] = true,
		["RichText"] = true,
		["Text"] = "",
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextYAlignment"] = Enum.TextYAlignment.Top,
		["BackgroundTransparency"] = 1,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = v_u_8.FontBold,
		v29({
			["MaxTextSize"] = 14,
			["MinTextSize"] = 1
		}),
		[v_u_22.Created] = function(p56)
			-- upvalues: (ref) v_u_41
			v_u_41 = p56
		end
	}),
	v28({
		["AspectRatio"] = 3.427
	}),
	["ZIndex"] = 200
})
local function v68()
	-- upvalues: (ref) v_u_35, (ref) v_u_38, (copy) v_u_15, (copy) v_u_57, (copy) v_u_3, (copy) v_u_13, (ref) v_u_40
	local v58 = workspace:GetServerTimeNow()
	if v_u_35 or not v_u_38 then
		v_u_38 = v58
	end
	for _, v59 in pairs(v_u_15) do
		v59:UpdateValues(v_u_38)
	end
	if v_u_57.Visible then
		local v60 = v_u_3:GetMouseLocation()
		local v61 = v_u_57
		local v62 = UDim2.fromOffset
		local v63 = v60.X - 10
		local v64 = v_u_13.AbsoluteSize.X
		local v65 = math.clamp(v63, 0, v64)
		local v66 = v60.Y - 10
		local v67 = v_u_13.AbsoluteSize.Y - v_u_40.AbsoluteSize.Y
		v61.Position = v62(v65, (math.clamp(v66, 0, v67)))
	end
end
function v36.Init(_, p69)
	p69:Default("BuffName", "")
	p69:Default("BuffStack", 0)
	p69:Default("BuffEnd", 0)
	p69:Default("Metadata", 0)
end
function v36.UpdateValues(p70, p71)
	-- upvalues: (copy) v_u_14, (ref) v_u_35, (copy) v_u_6, (ref) v_u_37, (ref) v_u_41, (copy) v_u_15, (copy) v_u_57
	local v72 = p70.__prop.BuffEnd - p71
	local v73 = p70.__buffData
	local v74 = v_u_14.Data.Buffs[p70.__prop.BuffName]
	local v75 = v74 and v74[1] or 0
	if v72 >= (1 / 0) or (p70.__buffData.SaveBuffData or not v_u_35) then
		p70.__timeText.Visible = false
	else
		p70.__timeText.Visible = true
	end
	p70.__stackText.Visible = p70.__buffData.StackVisible ~= false
	p70._Disabled.Visible = not v_u_35
	if p70.__timeText.Visible then
		p70.__timeText.Text = v_u_6.ToTimeString1(math.floor(v72), 3)
	end
	if v_u_37 == p70 and v73 then
		local v76 = v_u_41
		local v77 = ""
		local v78 = {
			["Stack"] = v75
		}
		local v79 = (v73.Luck or 0) * v75 * 100
		v78.Luck = math.floor(v79) / 100
		local v80 = (v73.Speed or 0) * v75 * 100
		v78.Speed = math.floor(v80) / 100
		local v81 = (v73.EffectPerBuff or 0) * v75 * 100
		v78.Effect = math.floor(v81) / 100
		if p70.__prop.Metadata and p70.__prop.Metadata ~= 0 then
			for v82, v83 in p70.__prop.Metadata do
				v78[("[%*]"):format(v82)] = v83
			end
		end
		if v73.IsCustomBuff then
			v77 = v73.Information or ""
		else
			if v73.Information then
				v77 = v77 .. v73.Information .. "\n"
			end
			if v73.Luck then
				local v84 = v73.Luck > 0
				v77 = v77 .. ("<font color=\"rgb(84,252,124)\"><font color=\"rgb(%*)\">%*{Luck}%%</font> Luck</font>"):format(v84 and "84,252,124" or "255, 79, 79", v84 and "+" or "")
			end
			if v73.Speed then
				local v85 = v73.Speed > 0
				v77 = v77 .. ("%*<font color=\"rgb(84,252,205)\"><font color=\"rgb(%*)\">%*{Speed}%%</font> Roll Speed</font>"):format(v73.Luck and ", " or "", v85 and "84,252,205" or "255, 79, 79", v85 and "+" or "")
			end
		end
		v76.Text = v_u_6.Format(v77, v78)
	end
	if v72 <= 0 then
		v_u_15[p70.__prop.BuffName] = nil
		p70:Destroy()
		if v_u_37 == p70 then
			v_u_37 = nil
			v_u_57.Visible = false
		end
		return
	elseif v_u_14.Data.Buffs[p70.__prop.BuffName] then
		v_u_14.Data.Buffs[p70.__prop.BuffName][2] = v72
	else
		v_u_15[p70.__prop.BuffName] = nil
		p70:Destroy()
	end
end
function v36.Render(p_u_86, p_u_87)
	-- upvalues: (copy) v_u_24, (copy) v_u_33, (copy) v_u_25, (copy) v_u_22, (copy) v_u_31, (copy) v_u_32, (copy) v_u_10, (copy) v_u_11, (copy) v_u_8, (copy) v_u_23, (copy) v_u_20, (copy) v_u_27, (ref) v_u_40, (copy) v_u_15, (copy) v_u_6, (ref) v_u_37, (ref) v_u_42, (copy) v_u_57
	local v88 = v_u_24
	local v95 = {
		["Size"] = UDim2.fromScale(1, 1),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BorderSizePixel"] = 1,
		["BackgroundTransparency"] = 0.4,
		["BackgroundColor3"] = Color3.new(),
		v_u_33({
			p_u_86("_Disabled"),
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.3,
			["Size"] = UDim2.fromScale(1, 1),
			["BorderSizePixel"] = 0,
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Image"] = "http://www.roblox.com/asset/?id=6034439645",
			["ImageTransparency"] = 0.5,
			["ZIndex"] = 10
		}),
		v_u_25({
			["AnchorPoint"] = Vector2.new(0, 0),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0, 0.5),
			["Size"] = UDim2.fromScale(1.4, 0.4),
			["TextScaled"] = true,
			["AutoLocalize"] = false,
			["TextColor3"] = Color3.new(1, 1, 1),
			["Text"] = p_u_87("BuffStack"):With(function(_, p89)
				return ("x%*"):format(p89)
			end),
			["Font"] = Enum.Font.GothamMedium,
			["TextStrokeTransparency"] = 0.5,
			["ZIndex"] = 2,
			[v_u_22.CreatedAsync] = function(p90)
				-- upvalues: (copy) p_u_86
				p_u_86.__stackText = p90
			end
		}),
		v_u_25({
			["BackgroundTransparency"] = 1,
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["Position"] = UDim2.fromScale(0.5, 0.1),
			["Size"] = UDim2.fromScale(1, 0.3),
			["TextScaled"] = true,
			["AutoLocalize"] = false,
			["TextColor3"] = Color3.new(1, 1, 1),
			["Font"] = Enum.Font.GothamMedium,
			["TextStrokeTransparency"] = 0.5,
			["ZIndex"] = 2,
			[v_u_22.CreatedAsync] = function(p91)
				-- upvalues: (copy) p_u_86
				p_u_86.__timeText = p91
			end
		}),
		v_u_31({
			["Size"] = 0.14,
			p_u_86("_Corner")
		}),
		v_u_32({
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5,
			p_u_86("_Stroke")
		}),
		[v_u_22.CreatedAsync] = function(p92)
			-- upvalues: (ref) v_u_10, (copy) p_u_87, (ref) v_u_11, (ref) v_u_25, (ref) v_u_8, (ref) v_u_23, (ref) v_u_20, (ref) v_u_27, (ref) v_u_32, (copy) p_u_86, (ref) v_u_40, (ref) v_u_15
			local v93 = v_u_10:GetValue(p_u_87.BuffName)
			local v94 = v93.IconAsset and v_u_11:WaitForChild(v93.IconAsset):Clone()
			if not v94 then
				if v93.IconText then
					v94 = v_u_25({
						["AnchorPoint"] = Vector2.new(0.5, 0.5),
						["Position"] = UDim2.fromScale(0.5, 0.5),
						["Size"] = UDim2.fromScale(v93.IconScale or 1, v93.IconScale or 1),
						["Text"] = v93.IconText,
						["TextColor3"] = v93.IconColor3 or Color3.new(1, 1, 1),
						["TextScaled"] = true,
						["FontFace"] = v_u_8.FontBold,
						["Rotation"] = v93.IconRotation or 0,
						["BackgroundTransparency"] = 1,
						["ZIndex"] = -10
					})
				else
					v94 = v_u_23({
						["AnchorPoint"] = Vector2.new(0.5, 0.5),
						["Position"] = UDim2.fromScale(0.5, 0.5),
						["Size"] = UDim2.fromScale(v93.IconScale or 1, v93.IconScale or 1),
						["Image"] = v93.IconId and (("rbxassetid://%*"):format(v93.IconId) or "http://www.roblox.com/asset/?id=6022668911") or "http://www.roblox.com/asset/?id=6022668911",
						["ImageColor3"] = v93.IconColor3 and v93.IconColor3 or Color3.new(1, 1, 1),
						["Rotation"] = v93.IconRotation or 0,
						["BackgroundTransparency"] = 1,
						["ZIndex"] = -10
					})
				end
			end
			if v93.IconGradient then
				v_u_20(v94, v_u_27({
					["Color"] = v93.IconGradient.Color or ColorSequence.new(Color3.new(1, 1, 1)),
					["Rotation"] = v93.IconGradient.Rotation,
					["Transparency"] = v93.IconGradient.Transparency or NumberSequence.new(0),
					["Offset"] = v93.IconGradient.Offset
				}))
			end
			if v93.IconStroke then
				v_u_20(v94, v_u_32({
					["Color"] = v93.IconStroke.Color or Color3.new(),
					["Thickness"] = v93.IconStroke.Thickness or 1
				}))
			end
			if v93.IconBorderColor3 then
				p_u_86._Corner.Color3 = v93.IconBorderColor3
				p_u_86._Stroke.Color = v93.IconBorderColor3
			end
			p92.BackgroundTransparency = v93.IconBackground and (v93.IconBackground.Transparency or 0.4) or 0.4
			p92.BackgroundColor3 = v93.IconBackground and v93.IconBackground.Color3 or Color3.new()
			p_u_86.__buffData = v93
			v_u_20(p92, v94)
			v_u_20(v_u_40, p92)
			v_u_15[p_u_87.BuffName] = p_u_86
		end,
		[v_u_22("MouseEnter")] = function(_)
			-- upvalues: (ref) v_u_6, (ref) v_u_37, (copy) p_u_86, (ref) v_u_42, (copy) p_u_87, (ref) v_u_57
			v_u_6.PlaySFX("MouseHover", "UISounds")
			v_u_37 = p_u_86
			v_u_42.Text = p_u_86.__buffData and p_u_86.__buffData.DisplayName or p_u_87.BuffName
			v_u_57.Visible = true
		end,
		[v_u_22("MouseLeave")] = function(_)
			-- upvalues: (ref) v_u_37, (copy) p_u_86, (ref) v_u_57
			task.wait()
			if v_u_37 == p_u_86 then
				v_u_37 = nil
				v_u_57.Visible = false
			end
		end
	}
	return v88(v95)
end
v_u_20(v_u_13, v_u_40)
v_u_20(v_u_13, v_u_57)
v2.RenderStepped:Connect(v68)
v34("BuffEnabled"):Observe(function(p96)
	-- upvalues: (ref) v_u_35
	v_u_35 = p96
end)
v_u_3.WindowFocused:Connect(function()
	-- upvalues: (ref) v_u_37, (copy) v_u_57
	task.wait()
	v_u_37 = nil
	v_u_57.Visible = false
end)
return {
	["Extend"] = v36
}
