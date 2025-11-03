-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = game:GetService("RunService")
game:GetService("TextService")
local v_u_4 = {}
local v5 = v1.LocalPlayer
local v6 = v5:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v7 = v2:WaitForChild("Modules")
local v8 = v7:WaitForChild("Utility")
local v_u_9 = require(v8)
local v10 = v7:WaitForChild("UI")
local v11 = v10:WaitForChild("Quad")
local v12 = v10:WaitForChild("Components")
v2:WaitForChild("Storage")
local v13 = v2:WaitForChild("Packets")
local v_u_14 = require(v13:WaitForChild("Bank"))
local v_u_15 = require(v11)
local v16 = v_u_15.Class
local v17 = v_u_15.Event
local _ = v_u_15.Tween
local v18 = v_u_15.Mount
local v19 = v_u_15.Store
local _ = v_u_15.Style
local v20 = v16("Frame")
v16("ScrollingFrame")
v16("ViewportFrame")
local v21 = v16("TextLabel")
local v22 = v16("TextButton")
v16("TextBox")
local v23 = v16("ImageLabel")
v16("ImageButton")
local v24 = v16("UIAspectRatioConstraint")
v16("UIListLayout")
v16("UIGridLayout")
local v25 = v16("UIStroke")
local v26 = v16("UIGradient")
local v27 = v16(v12:WaitForChild("Corner"))
local v28 = v16(v12:WaitForChild("Shadow"))
local v_u_29 = v19.GetStore("BankStore")
local v_u_30 = v_u_9.Replica.WaitForReplica(v5)
v_u_29:Default("CurrentCoin", v_u_30.Data.Bank)
v_u_29:Default("BankCapacity", v_u_30.Data.BankCapacity)
local v_u_31 = nil
local v_u_32 = nil
local v_u_33 = nil
local function v_u_42(p34)
	local v35 = (p34 - p34 % 60) / 60
	local v36 = p34 - v35 * 60
	local v37 = (v35 - v35 % 60) / 60
	local v38 = v35 - v37 * 60
	local v39 = (v37 - v37 % 24) / 24
	local v40 = v37 - v39 * 24
	local v41 = {}
	if v39 > 0 then
		table.insert(v41, v39)
		table.insert(v41, "d ")
	end
	if v40 > 0 then
		table.insert(v41, v40)
		table.insert(v41, "h ")
	end
	if v38 > 0 then
		table.insert(v41, v38)
		table.insert(v41, "m ")
	end
	if v36 > 0 then
		table.insert(v41, v36)
		table.insert(v41, "s")
	end
	return table.concat(v41)
end
local v43 = v20("BankFrame")
local v44 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.3, 0.3),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false
}
local v46 = v21("Title")({
	["Size"] = UDim2.fromScale(1, 0.12),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Text"] = v_u_29("BankCapacity"):With(function(_, _)
		-- upvalues: (copy) v_u_30
		return ("Bank [Lv.%*]"):format((v_u_30.Data.BankCapacity - 100000) / 50000 + 1)
	end),
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	v22("Close")({
		["Position"] = UDim2.fromScale(0.95, 0),
		["Size"] = UDim2.fromScale(1, 1),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1,
		["Text"] = "X",
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		[v17("MouseButton1Click")] = function(p45)
			-- upvalues: (copy) v_u_9
			v_u_9.PlaySFX("Click", "UISounds")
			p45.Parent.Parent.Visible = not p45.Parent.Parent.Visible
		end
	})
})
local v51 = v20("Contains")({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.18),
	["Size"] = UDim2.fromScale(0.96, 0.32),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	v20("Progressbar")({
		["Size"] = v_u_29("CurrentCoin,BankCapacity"):With(function()
			-- upvalues: (copy) v_u_29
			local v47 = v_u_29.CurrentCoin
			local v48 = v_u_29.BankCapacity
			return UDim2.fromScale(v47 / v48, 1)
		end),
		v26({
			["Color"] = ColorSequence.new(Color3.fromHex("fff395"), Color3.fromHex("ffbf1d")),
			["Rotation"] = 90
		})
	}),
	v21("Contain")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["Text"] = v_u_29("CurrentCoin,BankCapacity"):With(function()
			-- upvalues: (copy) v_u_29, (copy) v_u_9
			local v49 = v_u_29.BankCapacity
			local v50 = v_u_29.CurrentCoin
			return ("%* / %*"):format(v_u_9.FormatNumber(v50), (v_u_9.FormatNumber(v49)))
		end),
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		v26({
			["Color"] = ColorSequence.new(Color3.fromHex("fff395"), Color3.fromHex("ffbf1d")),
			["Rotation"] = 90
		})
	}),
	v25({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v27({
		["Size"] = 0.1,
		v26({
			["Color"] = ColorSequence.new(Color3.fromHex("fff395"), Color3.fromHex("ffbf1d")),
			["Rotation"] = 90
		})
	}),
	v28({})
})
local v52 = v22("Upgrade")
local v53 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.55),
	["Size"] = UDim2.fromScale(0.96, 0.2),
	["BackgroundColor3"] = Color3.fromRGB(35, 35, 35),
	["BackgroundTransparency"] = 0.65,
	["Text"] = v_u_29("BankCapacity"):With(function(_, _)
		-- upvalues: (copy) v_u_30
		return (v_u_30.Data.BankCapacity - 100000) / 50000 + 1 >= 3 and "Lv.MAX" or "x1 Lucky Penny Required"
	end),
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	v20("ImageContainer")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["ClipsDescendants"] = true,
		v23({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(5, 5),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["BackgroundTransparency"] = 1,
			["Image"] = "rbxassetid://6022668934",
			["ImageTransparency"] = 0.8,
			v26({
				["Color"] = ColorSequence.new(Color3.fromHex("abff87"), Color3.fromHex("3dff2f")),
				["Rotation"] = 90
			})
		})
	}),
	v26({
		["Color"] = ColorSequence.new(Color3.fromHex("abff87"), Color3.fromHex("3dff2f")),
		["Rotation"] = 90
	}),
	v25({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v27({
		["Size"] = 0.15,
		v26({
			["Color"] = ColorSequence.new(Color3.fromHex("abff87"), Color3.fromHex("3dff2f")),
			["Rotation"] = 90
		})
	}),
	v28({}),
	[v17("MouseButton1Click")] = function(_)
		-- upvalues: (copy) v_u_4
		v_u_4.SendUpgradeRequest()
	end
}
__set_list(v44, 1, {v46, v51, v52(v53), v20("UpgradeDisabled")({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.55),
	["Size"] = UDim2.fromScale(0.96, 0.2),
	["BackgroundColor3"] = Color3.fromRGB(35, 35, 35),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = v_u_29("BankCapacity"):With(function(_, _)
		-- upvalues: (copy) v_u_30
		return (v_u_30.Data.BankCapacity - 100000) / 50000 + 1 >= 3
	end)
}), v21("Refresh")({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.8),
	["Size"] = UDim2.fromScale(0.96, 0.15),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Text"] = "24h 20m left until refresh",
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	[v17.CreatedAsync] = function(p54)
		-- upvalues: (ref) v_u_33
		v_u_33 = p54
	end
}), v24({
	["AspectRatio"] = 2.5
}), v25({
	["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	["Color"] = Color3.new(1, 1, 1),
	["Transparency"] = 0.5,
	["Thickness"] = 1.5
}), v27({
	["Size"] = 0.03
}), v28({})})
local v_u_55 = v43(v44)
function v_u_4.Show()
	-- upvalues: (copy) v_u_15, (ref) v_u_55
	v_u_15.CloseAllWindows()
	v_u_55.Visible = true
end
function v_u_4.Disappear()
	-- upvalues: (ref) v_u_55
	v_u_55.Visible = false
end
function v_u_4.SendUpgradeRequest()
	-- upvalues: (ref) v_u_31, (copy) v_u_30, (ref) v_u_32, (copy) v_u_14
	if not v_u_31 then
		v_u_31 = true
		if (v_u_30.Data.BankCapacity - 100000) / 50000 + 1 >= 3 then
			v_u_31 = false
			return
		end
		if not v_u_30.Data.Inventory["Lucky Penny"] then
			v_u_31 = false
			return
		end
		v_u_32 = coroutine.running()
		v_u_14.UpgradeBank.send()
		coroutine.yield()
		v_u_31 = false
	end
end
v_u_14.UpgradeBank.listen(function()
	-- upvalues: (ref) v_u_32
	if v_u_32 then
		task.defer(v_u_32, true)
		v_u_32 = nil
	end
end)
v3.RenderStepped:Connect(function(_)
	-- upvalues: (copy) v_u_30, (ref) v_u_33, (copy) v_u_42
	local v56 = v_u_33
	local v57 = v_u_42
	local v58 = DateTime.fromUnixTimestamp(v_u_30.Data.BankRefreshTimeStamp).UnixTimestamp - DateTime.now().UnixTimestamp
	v56.Text = ("%* left until refresh"):format((v57((math.ceil(v58)))))
end)
v_u_30:ListenToChange("Bank", function()
	-- upvalues: (copy) v_u_30, (copy) v_u_29
	v_u_29.CurrentCoin = v_u_30.Data.Bank
end)
v_u_30:ListenToChange("BankCapacity", function()
	-- upvalues: (copy) v_u_30, (copy) v_u_29
	v_u_29.BankCapacity = v_u_30.Data.BankCapacity
end)
v18(v6, v_u_55)
v19.AddObject("Window", v_u_55)
return v_u_4
