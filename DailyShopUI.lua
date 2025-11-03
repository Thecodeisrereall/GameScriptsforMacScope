-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v3 = game:GetService("ReplicatedStorage")
local v4 = {}
local v_u_5 = {}
local v6 = v1.LocalPlayer
local v_u_7 = {
	["1"] = 1,
	["2"] = 2,
	["3"] = 3,
	["4"] = 4,
	["5"] = 5,
	["6"] = 6,
	["7"] = 7,
	["8"] = 8,
	["9"] = 9
}
local v8 = v3:WaitForChild("Packets")
local v_u_9 = require(v8:WaitForChild("Merchant"))
local v10 = v3:WaitForChild("Modules")
local v11 = v10:WaitForChild("UI")
local v12 = v11:WaitForChild("Components")
local v_u_13 = require(v10:WaitForChild("Squash"))
local v14 = require(v10:WaitForChild("GoodSignal"))
local v_u_15 = require(v10:WaitForChild("Utility"))
local v_u_16 = v_u_15.Replica.WaitForReplica(v6)
v14.new()
local v17 = require(v11:WaitForChild("Quad"))
local v18 = v17.Class
local v19 = v17.Event
local v_u_20 = v17.Mount
local v21 = v17.Store
local v_u_22 = v21.GetStore("DailyShopUIHolderStore")
v_u_22.currentPage = 1
v_u_22.hintTransparency = 0
v_u_22.latestPage = Instance.new("Frame")
local v23 = require(v12:WaitForChild("TextButton"))
local v24 = require(v12:WaitForChild("Corner"))
local v25 = require(v12:WaitForChild("Shadow"))
v18(v23)
local v26 = v18(v25)
local v27 = v18(v24)
local v_u_28 = v18(script:WaitForChild("Item"))
local v29 = v18("TextLabel")
local v30 = v18("UIStroke")
local v31 = v18("ImageLabel")
local v32 = v18("ImageButton")
local v33 = v18("Frame")
v18("UIPadding")
local v34 = v18("UIGridLayout")
local v35 = v18("UIGradient")
local v36 = v18("UIAspectRatioConstraint")
local v37 = v18("UIPageLayout")
v29.TextColor3 = Color3.new(1, 1, 1)
v29.FontFace = v17.FontBold
v29.BorderSizePixel = 0
v29.BackgroundColor3 = Color3.new()
v34.SortOrder = Enum.SortOrder.LayoutOrder
v37.SortOrder = Enum.SortOrder.LayoutOrder
v30.Color = Color3.new(1, 1, 1)
v30.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v30.Thickness = 1.5
v30.Transparency = 0.5
v31.BackgroundColor3 = Color3.new()
v31.BorderSizePixel = 0
v32.BackgroundColor3 = Color3.new()
v32.BorderSizePixel = 0
v33.BackgroundColor3 = Color3.new()
v33.BorderSizePixel = 0
local v38 = v_u_13.string()
local v39 = v_u_13.vlq()
local v40 = v_u_13.boolean()
local v41 = v_u_13.T
local v_u_42 = v_u_13.record({
	["ItemId"] = v41(v38),
	["Title"] = v41(v38),
	["Description"] = v41(v38),
	["Rank"] = v41(v38),
	["CoinPrice"] = v41(v39),
	["PointPrice"] = v41(v39),
	["Purchased"] = v41(v40),
	["Amount"] = v41(v39),
	["Discovered"] = v41(v40)
})
local v_u_43 = nil
local v_u_44 = nil
local v_u_45 = nil
local v_u_46 = nil
local v47 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.4, 0.4),
	["Visible"] = false
}
local v48 = v36({
	["AspectRatio"] = 1.823
})
local v49 = v30({})
local v50 = v26({})
local v51 = {
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(1, 0.08),
	["FontFace"] = v17.FontBold,
	["Text"] = "Daily Shop",
	["TextScaled"] = true
}
local v52 = {
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Position"] = UDim2.fromScale(1, 0),
	["AnchorPoint"] = Vector2.new(1, 0),
	v31({
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		["BackgroundTransparency"] = 1,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.8, 0.8)
	}),
	[v19("MouseButton1Click")] = function()
		-- upvalues: (copy) v_u_15, (ref) v_u_43
		v_u_15.PlaySFX("Click", "UISounds")
		v_u_43.Visible = false
	end
}
__set_list(v51, 1, {v32(v52), v27({
	["Size"] = 0.25
})})
local v53 = v29(v51)
local v54 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.09),
	["Size"] = UDim2.fromScale(0.99, 0.9)
}
local v55 = v30({})
local v56 = v26({})
local v57 = {
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(1, 1),
	["ClipsDescendants"] = true
}
local v63 = v37({
	["EasingStyle"] = Enum.EasingStyle.Quart,
	["TweenTime"] = 0.2,
	["GamepadInputEnabled"] = true,
	["TouchInputEnabled"] = true,
	["ScrollWheelInputEnabled"] = true,
	["SortOrder"] = Enum.SortOrder.LayoutOrder,
	[v19.CreatedAsync] = function(p_u_58)
		-- upvalues: (ref) v_u_44, (ref) v_u_45, (ref) v_u_46, (copy) v_u_22
		repeat
			task.wait()
		until v_u_44 and (v_u_45 and v_u_46)
		p_u_58:JumpToIndex(v_u_22.currentPage)
		v_u_22("currentPage"):Observe(function(p59)
			-- upvalues: (copy) p_u_58, (ref) v_u_44, (ref) v_u_45, (ref) v_u_46
			local v60 = p_u_58
			local v61
			if p59 == 1 then
				v61 = v_u_44
			elseif p59 == 2 then
				v61 = v_u_45
			elseif p59 == 3 then
				v61 = v_u_46
			else
				v61 = v_u_45
			end
			v60:JumpTo(v61)
		end)
		p_u_58.PageEnter:Connect(function(p62)
			-- upvalues: (ref) v_u_22
			v_u_22.latestPage = p62
		end)
	end
})
local v65 = {
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 1),
	["LayoutOrder"] = 1,
	v34({
		["CellPadding"] = UDim2.fromScale(0.015, 0.03),
		["CellSize"] = UDim2.fromScale(0.323, 1)
	}),
	[v19.Created] = function(p64)
		-- upvalues: (ref) v_u_44
		v_u_44 = p64
	end
}
local v66 = v33(v65)
local v68 = {
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 1),
	["LayoutOrder"] = 2,
	v34({
		["CellPadding"] = UDim2.fromScale(0.015, 0.03),
		["CellSize"] = UDim2.fromScale(0.323, 1)
	}),
	[v19.Created] = function(p67)
		-- upvalues: (ref) v_u_45
		v_u_45 = p67
	end
}
local v69 = v33(v68)
local v71 = {
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 1),
	["LayoutOrder"] = 3,
	v34({
		["CellPadding"] = UDim2.fromScale(0.015, 0.03),
		["CellSize"] = UDim2.fromScale(0.323, 1)
	}),
	[v19.Created] = function(p70)
		-- upvalues: (ref) v_u_46
		v_u_46 = p70
	end
}
__set_list(v57, 1, {v63, v66, v69, v33(v71)})
__set_list(v54, 1, {v55, v56, v33(v57), v32({
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["BackgroundTransparency"] = 0.3,
	["BackgroundColor3"] = Color3.new(),
	["AutoButtonColor"] = false,
	["Position"] = UDim2.fromScale(1.05, 0.5),
	["Size"] = UDim2.fromScale(0.075, 0.5),
	["Image"] = "http://www.roblox.com/asset/?id=6034315956",
	["ScaleType"] = Enum.ScaleType.Fit,
	["Visible"] = v_u_22("latestPage"):With(function(_, p72)
		-- upvalues: (ref) v_u_44, (ref) v_u_45, (ref) v_u_46
		return (p72 == v_u_44 and 1 or (p72 == v_u_45 and 2 or (p72 == v_u_46 and 3 or 1))) < 3
	end),
	[v19("MouseButton1Click")] = function()
		-- upvalues: (copy) v_u_15, (copy) v_u_22, (ref) v_u_44, (ref) v_u_45, (ref) v_u_46
		v_u_15.PlaySFX("Click")
		local v73 = v_u_22
		local v74 = v_u_22.latestPage
		local v75 = (v74 == v_u_44 and 1 or (v74 == v_u_45 and 2 or (v74 == v_u_46 and 3 or 1))) + 1
		v73.currentPage = math.clamp(v75, 1, 3)
	end,
	[v19("MouseEnter")] = function()
		-- upvalues: (copy) v_u_15
		v_u_15.PlaySFX("MouseHover")
	end,
	v30({}),
	v26({}),
	v27({
		["Size"] = 0.05
	})
}), v32({
	["AnchorPoint"] = Vector2.new(1, 0.5),
	["BackgroundTransparency"] = 0.3,
	["BackgroundColor3"] = Color3.new(),
	["AutoButtonColor"] = false,
	["Position"] = UDim2.fromScale(-0.05, 0.5),
	["Size"] = UDim2.fromScale(0.075, 0.5),
	["Image"] = "http://www.roblox.com/asset/?id=6034315956",
	["ScaleType"] = Enum.ScaleType.Fit,
	["Rotation"] = 180,
	["Visible"] = v_u_22("latestPage"):With(function(_, p76)
		-- upvalues: (ref) v_u_44, (ref) v_u_45, (ref) v_u_46
		return (p76 == v_u_44 and 1 or (p76 == v_u_45 and 2 or (p76 == v_u_46 and 3 or 1))) > 1
	end),
	[v19("MouseButton1Click")] = function()
		-- upvalues: (copy) v_u_15, (copy) v_u_22, (ref) v_u_44, (ref) v_u_45, (ref) v_u_46
		v_u_15.PlaySFX("Click")
		local v77 = v_u_22
		local v78 = v_u_22.latestPage
		local v79 = (v78 == v_u_44 and 1 or (v78 == v_u_45 and 2 or (v78 == v_u_46 and 3 or 1))) - 1
		v77.currentPage = math.clamp(v79, 1, 3)
	end,
	[v19("MouseEnter")] = function()
		-- upvalues: (copy) v_u_15
		v_u_15.PlaySFX("MouseHover")
	end,
	v30({}),
	v26({}),
	v27({
		["Size"] = 0.05
	})
})})
local v80 = v33(v54)
local v83 = v33({
	["AnchorPoint"] = Vector2.new(1, 1),
	["Position"] = UDim2.fromScale(1, -0.02),
	["Size"] = UDim2.fromScale(0.2, 0.1),
	["BackgroundTransparency"] = 0.3,
	["ZIndex"] = -1,
	v31({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.129, 0.5),
		["Size"] = UDim2.fromScale(0.785, 0.785),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Image"] = "http://www.roblox.com/asset/?id=6023426910",
		["BackgroundTransparency"] = 1
	}),
	v29({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.fromScale(0.258, 0.5),
		["Size"] = UDim2.fromScale(0.7, 1),
		["Text"] = "24:00:00",
		["BackgroundTransparency"] = 1,
		["AutoLocalize"] = false,
		["TextScaled"] = true,
		[v19.Created] = function(p_u_81)
			-- upvalues: (copy) v_u_2, (copy) v_u_16, (copy) v_u_15
			v_u_2.RenderStepped:Connect(function()
				-- upvalues: (ref) v_u_16, (copy) p_u_81, (ref) v_u_15
				local v82 = v_u_16.Data.DailyShopUpdateTime - os.time()
				if v82 <= 0 then
					p_u_81.Text = "..."
				else
					p_u_81.Text = v_u_15.ToTimeString1(math.floor(v82), 3)
				end
			end)
		end
	}),
	v30({}),
	v27({}),
	v26({})
})
local v84 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 1.02),
	["Size"] = UDim2.fromScale(0.65, 0.075),
	["BackgroundTransparency"] = v_u_22("hintTransparency"):Tween({
		["Time"] = 0.2,
		["Easing"] = "Exp4"
	})
}
local v85 = v35({
	["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
})
local v86 = {
	["Size"] = UDim2.fromScale(1, 1),
	["TextScaled"] = true,
	["Text"] = "Click to open products",
	["BackgroundTransparency"] = 1,
	["TextTransparency"] = v_u_22("hintTransparency"):Tween({
		["Time"] = 0.2,
		["Easing"] = "Exp4"
	})
}
__set_list(v84, 1, {v85, v29(v86)})
__set_list(v47, 1, {v48, v49, v50, v53, v80, v83, v33(v84)})
v_u_43 = v33(v47)
local function v_u_89()
	-- upvalues: (copy) v_u_22, (copy) v_u_5
	local v87 = v_u_22.currentPage == 1 and 1 or 4
	for v88 = v87, v87 + 2 do
		if not v_u_5[v88] then
			repeat
				task.wait()
			until v_u_5[v88]
		end
		if not v_u_5[v88].discovered then
			v_u_22.hintTransparency = 0
			return
		end
	end
	v_u_22.hintTransparency = 1
end
local function v101()
	-- upvalues: (copy) v_u_16, (copy) v_u_5, (copy) v_u_13, (ref) v_u_42, (copy) v_u_28, (copy) v_u_89, (copy) v_u_20, (ref) v_u_44, (ref) v_u_45, (ref) v_u_46, (copy) v_u_9
	local v90 = #v_u_16.Data.DailyShopProducts
	local v91 = 0
	while v90 < 3 do
		task.wait()
		v90 = #v_u_16.Data.DailyShopProducts
	end
	for v92 = 1, v90 do
		if v92 % 3 == 1 then
			v91 = v91 + 1
		end
		local v93 = v_u_5[v92]
		local v94 = v_u_16.Data.DailyShopProducts[v92]
		if typeof(v94) == "buffer" then
			local v95 = v_u_13.frombuffer(v94)
			local v96 = v_u_42.des(v95)
			if not v93 then
				local v_u_97 = v_u_28({
					["index"] = v92
				})
				v_u_97.__prop("discovered"):Observe(v_u_89)
				v_u_5[v92] = v_u_97
				v_u_16:ListenToChange({ "DailyShopProducts", v92 }, function(p98)
					-- upvalues: (ref) v_u_97, (ref) v_u_13, (ref) v_u_42
					local v99 = v_u_97
					local v100 = v_u_13.frombuffer(p98)
					v99.purchased = v_u_42.des(v100).Purchased
				end)
				if v91 == 1 then
					v_u_20(v_u_44, v_u_97)
					v93 = v_u_97
				elseif v91 == 2 then
					v_u_20(v_u_45, v_u_97)
					v93 = v_u_97
				else
					v_u_20(v_u_46, v_u_97)
					v93 = v_u_97
				end
			end
			v93.rank = v96.Rank or "Basic"
			v93.purchased = v96.Purchased
			v93.header = v96.Title
			v93.description = v96.Description
			v93.coinPrice = v96.CoinPrice
			v93.pointPrice = v96.PointPrice
			v93.discovered = v96.Discovered == true
			v93.vipRequired = v92 == 7
			v93.vipPlusRequired = v92 >= 8
		end
	end
	v_u_9.UpdateDailyShopPreviewModels.send()
	v_u_89()
end
v4.items = v_u_5
v4.Window = v_u_43
v21.AddObject("Window", v_u_43)
v_u_9.DailyShopPreviewModels.listen(function(p102)
	-- upvalues: (copy) v_u_5, (copy) v_u_7
	for v103, v104 in p102 do
		v_u_5[v_u_7[v103]].previewModelName = v104
	end
end)
task.defer(v101)
v_u_16:ListenToChange({ "DailyShopProducts" }, v101)
v_u_22("currentPage"):Observe(v_u_89)
v_u_20(v17.MainInterface, v_u_43)
return v4
