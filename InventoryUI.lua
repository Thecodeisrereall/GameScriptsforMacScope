-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("TextService")
local v_u_5 = {}
local v_u_6 = v1.LocalPlayer
local v7 = v_u_6:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v8 = v2:WaitForChild("Modules")
local v9 = v8:WaitForChild("Utility")
local v_u_10 = require(v9)
local v11 = v8:WaitForChild("UI")
local v12 = v11:WaitForChild("Quad")
local v13 = v11:WaitForChild("Components")
local v_u_14 = require(v11:WaitForChild("Notification"))
local v15 = v2:WaitForChild("Storage")
local v_u_16 = require(v15:WaitForChild("ItemDB"))
local v_u_17 = require(v15:WaitForChild("PreviewModels"))
local v18 = v2:WaitForChild("Packets")
local v_u_19 = require(v18:WaitForChild("Inventory"))
local v_u_20 = require(v12)
local v21 = v_u_20.Class
local v22 = v_u_20.Event
local _ = v_u_20.Tween
local v_u_23 = v_u_20.Mount
local v_u_24 = v_u_20.Store
local _ = v_u_20.Style
local v_u_25 = v21("Frame")
local v26 = v21("ScrollingFrame")
local v27 = v21("ViewportFrame")
local v28 = v21("TextLabel")
local v29 = v21("TextButton")
local v30 = v21("TextBox")
local v31 = v21("ImageLabel")
local v32 = v21("ImageButton")
local v33 = v21("UIAspectRatioConstraint")
local v34 = v21("UIListLayout")
v21("UIGridLayout")
local v35 = v21("UIStroke")
local v36 = v21(v13:WaitForChild("Corner"))
local v37 = v21(v13:WaitForChild("Shadow"))
local v38 = v21(v13:WaitForChild("SidebarButton"))
local v_u_39 = v21(script:WaitForChild("Item"))
local v_u_40 = v21((require(script:WaitForChild("Category"))))
local v41 = v38({
	["UsageText"] = "Inventory",
	["Icon"] = "rbxassetid://114415250399047",
	["LayoutOrder"] = 3,
	["IconScale"] = 1.25
}).__object
local v_u_42 = v_u_24.GetStore("ItemMountStore")
local v43 = v_u_24.GetStore("InventoryStore")
local v_u_44 = v_u_10.Replica.WaitForReplica(v_u_6)
local v_u_45 = {}
local v_u_46 = nil
local v_u_47 = nil
local v_u_48 = "Gears"
local v_u_49 = nil
local v_u_50 = nil
local v_u_51 = ""
local v_u_52 = {
	["Item"] = nil,
	["Connection"] = nil
}
local v_u_53 = {
	["RightGear"] = true,
	["LeftGear"] = true,
	["UseItem"] = true
}
local v_u_54 = {
	["RightGear"] = nil,
	["LeftGear"] = nil,
	["UseItem"] = nil
}
local v_u_55 = nil
local v_u_56 = nil
local v_u_57 = nil
local v_u_58 = nil
local v_u_59 = nil
local v_u_60 = v2:WaitForChild("Assets"):WaitForChild("InventoryDummy"):Clone()
local function v_u_63()
	-- upvalues: (ref) v_u_46, (ref) v_u_47, (copy) v_u_24, (copy) v_u_52, (ref) v_u_55, (ref) v_u_59
	v_u_46 = nil
	v_u_47 = nil
	v_u_24.GetObject("DescriptionTextLabel").Text = "Empty."
	if v_u_52.Item then
		v_u_52.Connection:Disconnect()
		v_u_52.Connection = nil
		v_u_52.Item = nil
		if v_u_55:FindFirstChild("Model") then
			v_u_55:FindFirstChild("Model"):Destroy()
		end
	end
	local v61 = v_u_24.GetObject("UseAmountDisabled")
	local v62 = v_u_24.GetObject("UseButtonDisabled")
	v61.Visible = true
	v62.Visible = true
	v_u_59.Interactable = false
end
local v64 = v_u_25("Inventory")
local v65 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.55),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false
}
local v67 = v28("Title")({
	["Size"] = UDim2.fromScale(1, 0.08),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Text"] = "Inventory",
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	v29("Close")({
		["Position"] = UDim2.fromScale(0.95, 0),
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["Text"] = "X",
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		[v22("MouseButton1Click")] = function(p66)
			-- upvalues: (copy) v_u_10
			v_u_10.PlaySFX("Click", "UISounds")
			p66.Parent.Parent.Visible = false
		end
	}),
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.3
	}),
	v37({})
})
local v68 = v_u_25("QuickCategory")({
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(1.01, 0.5),
	["Size"] = UDim2.fromScale(0.05, 1),
	v34({
		["Padding"] = UDim.new(0.02, 0),
		["SortOrder"] = Enum.SortOrder.LayoutOrder,
		["VerticalAlignment"] = Enum.VerticalAlignment.Center,
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
	})
})
local v69 = v_u_25("Index")
local v70 = {
	["Position"] = UDim2.fromScale(0.005, 0.09),
	["Size"] = UDim2.fromScale(0.29, 0.9),
	["BackgroundTransparency"] = 1
}
local v71 = v_u_25("GearIndex")
local v72 = {
	["Size"] = UDim2.fromScale(1, 0.585),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65
}
local v73 = v27("Character")
local v74 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.95, 0.95),
	["BackgroundTransparency"] = 1
}
local v75 = v29("LeftGearButton")
local v76 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.8, 0.65),
	["Size"] = UDim2.fromScale(0.25, 0.25),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["SizeConstraint"] = Enum.SizeConstraint.RelativeXX,
	["Text"] = ""
}
local v77 = v28("GearType")({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.9, 0.9),
	["BackgroundTransparency"] = 1,
	["Text"] = "L",
	["TextScaled"] = true,
	["TextColor3"] = Color3.fromRGB(99, 99, 99),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	["TextXAlignment"] = Enum.TextXAlignment.Center,
	["TextYAlignment"] = Enum.TextYAlignment.Center
})
local v80 = v27("LeftGearButtonViewport")({
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1,
	[v22.CreatedAsync] = function(p78)
		local v79 = Instance.new("Camera")
		v79.Parent = p78
		p78.CurrentCamera = v79
	end
})
local v81 = v32("LeftGearVisible")
local v84 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 1.2),
	["Size"] = UDim2.fromScale(1, 0.2),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Image"] = "rbxassetid://6031075931",
	["ImageColor3"] = Color3.fromRGB(99, 99, 99),
	["ScaleType"] = Enum.ScaleType.Fit,
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.3
	}),
	v37({}),
	[v22.CreatedAsync] = function(p_u_82)
		-- upvalues: (copy) v_u_6, (copy) v_u_44, (ref) v_u_56
		if not v_u_6:GetAttribute("Loaded") then
			v_u_6:GetAttributeChangedSignal("Loaded"):Wait()
		end
		p_u_82.Visible = v_u_6:GetAttribute("HasInvisible_Gear")
		if v_u_44.Data.LeftGearVisible then
			p_u_82.Image = "rbxassetid://6031075931"
		else
			p_u_82.Image = "rbxassetid://6031075929"
		end
		v_u_6:GetAttributeChangedSignal("HasInvisible_Gear"):Once(function()
			-- upvalues: (copy) p_u_82
			p_u_82.Visible = true
		end)
		v_u_56 = p_u_82
	end,
	[v22("MouseButton1Click")] = function(p83)
		-- upvalues: (copy) v_u_10, (copy) v_u_5
		v_u_10.PlaySFX("Click", "UISounds")
		if v_u_5.SendInvisibleGearRequest("Left") then
			p83.Image = "rbxassetid://6031075931"
		else
			p83.Image = "rbxassetid://6031075929"
		end
	end
}
__set_list(v76, 1, {v77, v80, v81(v84), v35({
	["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	["Color"] = Color3.new(1, 1, 1),
	["Transparency"] = 0.5,
	["Thickness"] = 1.5
}), v36({}), (v37({}))})
v76[v22("MouseButton1Click")] = function(_)
	-- upvalues: (copy) v_u_10, (copy) v_u_24, (copy) v_u_44, (copy) v_u_5, (ref) v_u_46, (copy) v_u_53, (ref) v_u_47, (copy) v_u_17
	v_u_10.PlaySFX("Click", "UISounds")
	local v85 = v_u_24.GetObject("LeftGearButtonViewport")
	if v_u_44.Data.LeftGear == "" then
		if v_u_46 and (v_u_53.LeftGear and (v_u_47 and (v_u_47.GearConfig and v_u_47.GearConfig.GearType == "Left"))) then
			if v_u_5.SendGearEquipRequest("Left", v_u_46) then
				local v86 = v_u_17:GetValue(v_u_47.ModelName):Clone()
				local v87 = v85.CurrentCamera
				if v85:FindFirstChild("Model") then
					v85:FindFirstChild("Model"):Destroy()
				end
				v86.Name = "Model"
				v86.Parent = v85
				v86:PivotTo(CFrame.new())
				v87.CFrame = (v86:GetPivot() + v86:GetPivot().LookVector * 3) * CFrame.Angles(0, 3.141592653589793, 1.5707963267948966)
				v86:PivotTo(CFrame.Angles(3.141592653589793, -3.141592653589793, 1.5707963267948966))
				return
			end
		else
			v_u_10.PlaySFX("Error", "UISounds")
		end
	else
		v_u_5.SendGearUnequipRequest("Left")
		if v85:FindFirstChild("Model") then
			v85:FindFirstChild("Model"):Destroy()
			return
		end
	end
end
local v88 = v75(v76)
local v89 = v29("RightGearButton")
local v90 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.2, 0.65),
	["Size"] = UDim2.fromScale(0.25, 0.25),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["SizeConstraint"] = Enum.SizeConstraint.RelativeXX,
	["Text"] = ""
}
local v91 = v28("GearType")({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.9, 0.9),
	["BackgroundTransparency"] = 1,
	["Text"] = "R",
	["TextScaled"] = true,
	["TextColor3"] = Color3.fromRGB(99, 99, 99),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	["TextXAlignment"] = Enum.TextXAlignment.Center,
	["TextYAlignment"] = Enum.TextYAlignment.Center
})
local v94 = v27("RightGearButtonViewport")({
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1,
	[v22.CreatedAsync] = function(p92)
		local v93 = Instance.new("Camera")
		v93.Parent = p92
		p92.CurrentCamera = v93
	end
})
local v95 = v32("RightGearVisible")
local v98 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 1.2),
	["Size"] = UDim2.fromScale(1, 0.2),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Image"] = "rbxassetid://6031075931",
	["ImageColor3"] = Color3.fromRGB(99, 99, 99),
	["ScaleType"] = Enum.ScaleType.Fit,
	["Visible"] = false,
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.3
	}),
	v37({}),
	[v22.CreatedAsync] = function(p_u_96)
		-- upvalues: (copy) v_u_6, (copy) v_u_44, (ref) v_u_57
		if not v_u_6:GetAttribute("Loaded") then
			v_u_6:GetAttributeChangedSignal("Loaded"):Wait()
		end
		p_u_96.Visible = v_u_6:GetAttribute("HasInvisible_Gear")
		if v_u_44.Data.RightGearVisible then
			p_u_96.Image = "rbxassetid://6031075931"
		else
			p_u_96.Image = "rbxassetid://6031075929"
		end
		v_u_6:GetAttributeChangedSignal("HasInvisible_Gear"):Once(function()
			-- upvalues: (copy) p_u_96
			p_u_96.Visible = true
		end)
		v_u_57 = p_u_96
	end,
	[v22("MouseButton1Click")] = function(p97)
		-- upvalues: (copy) v_u_10, (copy) v_u_5
		v_u_10.PlaySFX("Click", "UISounds")
		if v_u_5.SendInvisibleGearRequest("Right") then
			p97.Image = "rbxassetid://6031075931"
		else
			p97.Image = "rbxassetid://6031075929"
		end
	end
}
__set_list(v90, 1, {v91, v94, v95(v98), v35({
	["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	["Color"] = Color3.new(1, 1, 1),
	["Transparency"] = 0.5,
	["Thickness"] = 1.5
}), v36({}), (v37({}))})
v90[v22("MouseButton1Click")] = function(_)
	-- upvalues: (copy) v_u_10, (copy) v_u_24, (copy) v_u_44, (copy) v_u_5, (ref) v_u_46, (copy) v_u_53, (ref) v_u_47, (copy) v_u_17
	v_u_10.PlaySFX("Click", "UISounds")
	local v99 = v_u_24.GetObject("RightGearButtonViewport")
	if v_u_44.Data.RightGear == "" then
		if v_u_46 and (v_u_53.RightGear and (v_u_47 and (v_u_47.GearConfig and v_u_47.GearConfig.GearType == "Right"))) then
			if v_u_5.SendGearEquipRequest("Right", v_u_46) then
				local v100 = v_u_17:GetValue(v_u_47.ModelName):Clone()
				local v101 = v99.CurrentCamera
				if v99:FindFirstChild("Model") then
					v99:FindFirstChild("Model"):Destroy()
				end
				v100.Name = "Model"
				v100.Parent = v99
				v100:PivotTo(CFrame.new())
				v101.CFrame = (v100:GetPivot() + v100:GetPivot().LookVector * 3) * CFrame.Angles(0, 3.141592653589793, 1.5707963267948966)
				v100:PivotTo(CFrame.Angles(-3.141592653589793, 3.141592653589793, 1.5707963267948966))
				return
			end
		else
			v_u_10.PlaySFX("Error", "UISounds")
		end
	else
		v_u_5.SendGearUnequipRequest("Right")
		if v99:FindFirstChild("Model") then
			v99:FindFirstChild("Model"):Destroy()
			return
		end
	end
end
__set_list(v74, 1, {v88, (v89(v90))})
v74[v22.CreatedAsync] = function(p102)
	-- upvalues: (copy) v_u_60
	local v103 = Instance.new("Camera")
	v103.Parent = p102
	p102.CurrentCamera = v103
	v_u_60.Parent = p102
	v_u_60.HumanoidRootPart:PivotTo(CFrame.new())
	v103.CFrame = CFrame.lookAt((v_u_60:WaitForChild("Torso").CFrame * CFrame.new(0, 0, -4)).Position, v_u_60:WaitForChild("Torso").Position)
end
__set_list(v72, 1, {v73(v74), v35({
	["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	["Color"] = Color3.new(1, 1, 1),
	["Transparency"] = 0.5,
	["Thickness"] = 1.5
}), v36({
	["Size"] = 0.05
}), v37({})})
local v104 = v71(v72)
local v105 = v_u_25("ItemIndex")
local v106 = {
	["Size"] = UDim2.fromScale(1, 0.585),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Visible"] = false
}
local v109 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Size"] = UDim2.fromScale(0.9, 0.75),
	["Position"] = UDim2.fromScale(0.5, 0.05),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.05
	}),
	v37({}),
	[v22.CreatedAsync] = function(p107)
		-- upvalues: (ref) v_u_55
		local v108 = Instance.new("Camera")
		v108.Parent = p107
		p107.CurrentCamera = v108
		v_u_55 = p107
	end
}
local v110 = v27(v109)
local v111 = v_u_25("UseHolder")
local v112 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.86),
	["Size"] = UDim2.fromScale(0.8, 0.11),
	["BackgroundTransparency"] = 1
}
local v113 = v30("UseAmount")
local v115 = {
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["Position"] = UDim2.fromScale(0, 0.5),
	["Size"] = UDim2.fromScale(0.48, 1),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["PlaceholderText"] = "",
	["Text"] = "1",
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
	["ClearTextOnFocus"] = false,
	v_u_25("UseAmountDisabled")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.35
	}),
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.3
	}),
	v37({}),
	[v22.CreatedAsync] = function(p114)
		-- upvalues: (ref) v_u_58
		v_u_58 = p114
	end
}
local v116 = v113(v115)
local v117 = v29("UseButton")
local v122 = {
	["AnchorPoint"] = Vector2.new(1, 0.5),
	["Position"] = UDim2.fromScale(1, 0.5),
	["Size"] = UDim2.fromScale(0.48, 1),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Text"] = "Use",
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
	v_u_25("UseButtonDisabled")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.35
	}),
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.3
	}),
	v37({}),
	[v22.CreatedAsync] = function(p118)
		-- upvalues: (ref) v_u_59
		v_u_59 = p118
	end,
	[v22("MouseButton1Click")] = function(p119)
		-- upvalues: (ref) v_u_47, (copy) v_u_10, (copy) v_u_14, (ref) v_u_58, (copy) v_u_44, (ref) v_u_46, (copy) v_u_5, (copy) v_u_52, (ref) v_u_55
		if v_u_47.CanUse then
			v_u_10.PlaySFX("Click", "UISounds")
			local v120 = p119.Parent.UseAmount.Text:gsub("%D", "")
			local v121 = tonumber(v120)
			if v_u_47.MaximumConsumptionAtATime and v_u_47.MaximumConsumptionAtATime < v121 then
				v_u_14.Create(v_u_47.DisplayName or v_u_47.ItemName, ("You can only use %* %* at a time"):format(v_u_47.MaximumConsumptionAtATime, v_u_47.DisplayName or v_u_47.ItemName), 5, "Warn")
				v_u_10.PlaySFX("Error", "UISounds")
				v_u_58.Text = v_u_47.MaximumConsumptionAtATime
				return
			elseif v_u_44.Data.Inventory[v_u_46] and (v121 <= v_u_44.Data.Inventory[v_u_46].Amount and v121 > 0) then
				if v_u_5.SendItemUseRequest(v_u_46, v121) and (v_u_52.Item and (v_u_52.Item ~= v_u_46 and v_u_52.Connection)) then
					if v_u_55:FindFirstChild("Model") then
						v_u_55:FindFirstChild("Model"):Destroy()
					end
					v_u_52.Connection:Disconnect()
					v_u_52.Connection = nil
					v_u_52.Item = nil
				end
			else
				v_u_10.PlaySFX("Error", "UISounds")
				return
			end
		else
			v_u_10.PlaySFX("Error", "UISounds")
			return
		end
	end
}
__set_list(v112, 1, {v116, v117(v122)})
__set_list(v106, 1, {v110, v111(v112), v35({
	["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	["Color"] = Color3.new(1, 1, 1),
	["Transparency"] = 0.5,
	["Thickness"] = 1.5
}), v36({
	["Size"] = 0.04
}), v37({})})
__set_list(v70, 1, {v104, v105(v106), v_u_25("DescriptionHolder")({
	["Position"] = UDim2.fromScale(0, 0.6),
	["Size"] = UDim2.fromScale(1, 0.4),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	v26("DescriptionScrollingFrame")({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.95, 0.95),
		["BackgroundTransparency"] = 1,
		["BorderSizePixel"] = 0,
		["ClipsDescendants"] = true,
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["CanvasSize"] = UDim2.new(),
		["ScrollBarThickness"] = 0,
		v28("DescriptionTextLabel")({
			["Size"] = UDim2.new(1, 0, 0, 1),
			["BackgroundTransparency"] = 1,
			["Text"] = "Empty.",
			["TextSize"] = 16,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Gotham.json", Enum.FontWeight.Bold),
			["TextWrapped"] = true,
			["RichText"] = true,
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["TextYAlignment"] = Enum.TextYAlignment.Top
		})
	}),
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.06
	}),
	v37({})
})})
local v123 = v69(v70)
local v124 = v_u_25("Items")
local v125 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["Position"] = UDim2.fromScale(0.995, 0.09),
	["Size"] = UDim2.fromScale(0.69, 0.9),
	["BackgroundTransparency"] = 1
}
local v126 = v29("GearsTab")
local v132 = {
	["Size"] = UDim2.fromScale(0.495, 0.05),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Text"] = "Gears",
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.3
	}),
	v37({}),
	[v22("MouseButton1Click")] = function(_)
		-- upvalues: (copy) v_u_10, (ref) v_u_48, (copy) v_u_24, (copy) v_u_63, (copy) v_u_16, (ref) v_u_51
		v_u_10.PlaySFX("Click", "UISounds")
		v_u_48 = "Gears"
		local v127 = v_u_24.GetObject("GearIndex")
		local v128 = v_u_24.GetObject("ItemIndex")
		v127.Visible = true
		v128.Visible = false
		v_u_63()
		v_u_24.GetObjects("Item\n_"):Each(function(p129, _)
			-- upvalues: (ref) v_u_16, (ref) v_u_51, (ref) v_u_48
			local v130 = p129.Name:match("^Item\n([%w%s%p]+)")
			if v130 then
				if (v_u_16:GetValueUnsafe(v130).DisplayName or v130):gsub("%s", ""):lower():find(v_u_51:gsub("%s", ""):lower()) then
					local v131
					if v_u_48 == "Gears" then
						v131 = v_u_16:IsGear(v130)
					elseif v_u_48 == "Items" then
						v131 = not v_u_16:IsGear(v130)
					else
						v131 = false
					end
					p129.Visible = v131
				else
					p129.Visible = false
				end
			else
				return
			end
		end)
	end
}
local v133 = v126(v132)
local v134 = v29("ItemsTab")
local v140 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["Position"] = UDim2.fromScale(1, 0),
	["Size"] = UDim2.fromScale(0.495, 0.05),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Text"] = "Items",
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.3
	}),
	v37({}),
	[v22("MouseButton1Click")] = function(_)
		-- upvalues: (copy) v_u_10, (ref) v_u_48, (copy) v_u_24, (copy) v_u_63, (copy) v_u_16, (ref) v_u_51
		v_u_10.PlaySFX("Click", "UISounds")
		v_u_48 = "Items"
		local v135 = v_u_24.GetObject("GearIndex")
		local v136 = v_u_24.GetObject("ItemIndex")
		v135.Visible = false
		v136.Visible = true
		v_u_63()
		v_u_24.GetObjects("Item\n_"):Each(function(p137, _)
			-- upvalues: (ref) v_u_16, (ref) v_u_51, (ref) v_u_48
			local v138 = p137.Name:match("^Item\n([%w%s%p]+)")
			if v138 then
				if (v_u_16:GetValueUnsafe(v138).DisplayName or v138):gsub("%s", ""):lower():find(v_u_51:gsub("%s", ""):lower()) then
					local v139
					if v_u_48 == "Gears" then
						v139 = v_u_16:IsGear(v138)
					elseif v_u_48 == "Items" then
						v139 = not v_u_16:IsGear(v138)
					else
						v139 = false
					end
					p137.Visible = v139
				else
					p137.Visible = false
				end
			else
				return
			end
		end)
	end
}
__set_list(v125, 1, {v133, v134(v140), v_u_25("Search")({
	["Position"] = UDim2.fromScale(0, 0.065),
	["Size"] = UDim2.fromScale(1, 0.05),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	v31("SearchIcon")({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.fromScale(0.01, 0.5),
		["Size"] = UDim2.fromScale(0.9, 0.9),
		["BackgroundTransparency"] = 1,
		["Image"] = "rbxassetid://6031154871",
		["ImageColor3"] = Color3.new(1, 1, 1),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY
	}),
	v30("Content")({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.fromScale(0.05, 0.5),
		["Size"] = UDim2.fromScale(0.95, 0.8),
		["Text"] = "",
		["PlaceholderText"] = "Search...",
		["TextSize"] = 20,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Medium),
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["BackgroundTransparency"] = 1,
		[v22.Prop("Text")] = function(_, p141)
			-- upvalues: (ref) v_u_51, (copy) v_u_24, (copy) v_u_16, (ref) v_u_48
			v_u_51 = p141
			v_u_24.GetObjects("Item\n_"):Each(function(p142, _)
				-- upvalues: (ref) v_u_16, (ref) v_u_51, (ref) v_u_48
				local v143 = p142.Name:match("^Item\n([%w%s%p]+)")
				if v143 then
					if (v_u_16:GetValueUnsafe(v143).DisplayName or v143):gsub("%s", ""):lower():find(v_u_51:gsub("%s", ""):lower()) then
						local v144
						if v_u_48 == "Gears" then
							v144 = v_u_16:IsGear(v143)
						elseif v_u_48 == "Items" then
							v144 = not v_u_16:IsGear(v143)
						else
							v144 = false
						end
						p142.Visible = v144
					else
						p142.Visible = false
					end
				else
					return
				end
			end)
		end
	}),
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.3
	}),
	v37({})
}), v_u_25("ItemGrid")({
	["Position"] = UDim2.fromScale(0, 0.13),
	["Size"] = UDim2.fromScale(1, 0.87),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["ClipsDescendants"] = true,
	v26("ItemGridScrollingFrame")({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.925, 0.95),
		["BackgroundTransparency"] = 1,
		["ClipsDescendants"] = false,
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["CanvasSize"] = UDim2.new(),
		["ScrollBarThickness"] = 0,
		v34({
			["FillDirection"] = Enum.FillDirection.Horizontal,
			["SortOrder"] = Enum.SortOrder.LayoutOrder,
			["Wraps"] = true
		})
	}),
	v35({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v36({
		["Size"] = 0.032600000000000004
	}),
	v37({})
})})
__set_list(v65, 1, {v67, v68, v123, v124(v125), v33("Aspect")({
	["AspectRatio"] = 1.823,
	["DominantAxis"] = Enum.DominantAxis.Width
}), v35({
	["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	["Color"] = Color3.new(1, 1, 1),
	["Transparency"] = 0.5,
	["Thickness"] = 1.5
})})
local v_u_145 = v64(v65)
v_u_23(v7, v_u_145)
function v_u_5.FindItemFrame(p146)
	-- upvalues: (copy) v_u_45
	return v_u_45[p146]
end
local v_u_147 = {
	{
		["text"] = "Potion",
		["color"] = ColorSequence.new(Color3.fromRGB(185, 255, 185), Color3.fromRGB(130, 255, 155)),
		["rotation"] = 80,
		["icon"] = "rbxassetid://88590044556450"
	},
	{
		["text"] = "Rune",
		["color"] = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 116, 255)),
			ColorSequenceKeypoint.new(0.3, Color3.fromRGB(143, 244, 255)),
			ColorSequenceKeypoint.new(0.6, Color3.fromRGB(133, 255, 133)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 73, 73))
		}),
		["rotation"] = 80,
		["icon"] = "rbxassetid://77782264251843"
	},
	{
		["text"] = "Tool",
		["color"] = ColorSequence.new(Color3.fromRGB(250, 255, 161), Color3.fromRGB(255, 156, 98)),
		["rotation"] = 80,
		["icon"] = "rbxassetid://100436585165147"
	},
	{
		["text"] = "Material",
		["color"] = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.3, Color3.fromRGB(167, 167, 167)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(234, 234, 234)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(99, 99, 99))
		}),
		["rotation"] = 80,
		["icon"] = "rbxassetid://126880654218478"
	},
	{
		["text"] = "Misc",
		["color"] = ColorSequence.new(Color3.fromRGB(181, 157, 255), Color3.fromRGB(101, 147, 255)),
		["rotation"] = 90,
		["icon"] = "rbxassetid://97747191000323"
	},
	{
		["text"] = "Right Gear",
		["color"] = ColorSequence.new(Color3.new(1, 1, 1)),
		["rotation"] = 0,
		["icon"] = "rbxassetid://81278609788503",
		["iconScale"] = 0.9
	},
	{
		["text"] = "Left Gear",
		["color"] = ColorSequence.new(Color3.new(1, 1, 1)),
		["rotation"] = 0,
		["icon"] = "rbxassetid://113128610331978",
		["iconScale"] = 0.9
	},
	{
		["text"] = "Halloween",
		["color"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 119, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 81, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 119, 0)) }),
		["rotation"] = 45,
		["icon"] = "rbxassetid://112086661804688"
	},
	{
		["text"] = "Event",
		["color"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(187, 255, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 21)), ColorSequenceKeypoint.new(1, Color3.fromRGB(187, 255, 0)) }),
		["rotation"] = 45,
		["icon"] = "rbxassetid://136188900049790"
	},
	{
		["text"] = "Developer",
		["color"] = ColorSequence.new(Color3.new(1, 1, 1)),
		["rotation"] = 45,
		["icon"] = "http://www.roblox.com/asset/?id=6034744057",
		["iconScale"] = 0.75
	}
}
local v_u_148 = v_u_57
local v_u_149 = v_u_46
local v_u_150 = v_u_58
local v_u_151 = v_u_59
local v_u_152 = v_u_47
local v_u_153 = v_u_56
local v_u_154 = v_u_48
local v_u_155 = v_u_55
local v_u_156 = {}
local v_u_157 = {}
local v_u_158 = {}
local v_u_159 = {}
local v_u_160 = {}
for v161, v162 in ipairs(v_u_147) do
	v_u_156[v162.text] = v161
	v_u_157[v162.text] = 0
	v_u_158[v162.text] = {}
end
local v_u_163 = #v_u_147 + 1
local function v_u_166(p164)
	-- upvalues: (copy) v_u_147
	for _, v165 in v_u_147 do
		if v165.text == p164 then
			return v165
		end
	end
	return {
		["text"] = "etc",
		["color"] = ColorSequence.new(Color3.new(1, 1, 1)),
		["rotation"] = 0
	}
end
function v_u_5.UpdateItemFrame(p167, p168)
	-- upvalues: (copy) v_u_16, (copy) v_u_5, (copy) v_u_156, (ref) v_u_163, (copy) v_u_157, (copy) v_u_158, (copy) v_u_159, (copy) v_u_166, (copy) v_u_40, (copy) v_u_25, (copy) v_u_24, (copy) v_u_23, (copy) v_u_160, (copy) v_u_39, (ref) v_u_154, (copy) v_u_45, (copy) v_u_42, (ref) v_u_50, (ref) v_u_49, (ref) v_u_149, (copy) v_u_63
	local v169 = v_u_16:GetValue(p167)
	if v169 ~= "None" then
		local v170 = v_u_5.FindItemFrame(p167)
		local v_u_171 = v169.ItemType
		if not v_u_156[v_u_171] then
			v_u_156[v_u_171] = v_u_163
			v_u_157[v_u_171] = 0
			v_u_158[v_u_171] = {}
			v_u_163 = v_u_163 + 1
		end
		if not v_u_159[v_u_171] then
			local v172 = v_u_166(v_u_171)
			local v_u_173 = v_u_40({
				["name"] = v_u_171,
				["color"] = v172.color,
				["rotation"] = v172.rotation,
				["icon"] = v172.icon,
				["iconScale"] = v172.iconScale,
				["order"] = v_u_156[v_u_171] * 10000 + 1
			})
			local v_u_174 = v_u_25({
				["Size"] = UDim2.fromScale(1, 0.1),
				["BackgroundTransparency"] = 1,
				["LayoutOrder"] = (v_u_156[v_u_171] + 1) * 10000
			})
			v_u_173.__object:GetPropertyChangedSignal("Visible"):Connect(function()
				-- upvalues: (copy) v_u_174, (copy) v_u_173
				v_u_174.Visible = v_u_173.visible
			end)
			local v175 = v_u_24.GetObject("ItemGridScrollingFrame")
			v_u_159[v_u_171] = v_u_173
			v_u_23(v175, v_u_173)
			v_u_23(v175, v_u_174)
		end
		local v176 = v_u_156[v_u_171]
		if not v170 and p168 > 0 then
			v_u_160[v_u_171] = v_u_160[v_u_171] or 0
			local v177 = v_u_160
			v177[v_u_171] = v177[v_u_171] + 1
			local v178 = v_u_39
			local v179 = {
				["Name"] = ("Item\n%*"):format(p167),
				["ItemName"] = v169.ItemName,
				["ItemNameColor3"] = v169.ItemNameColor3,
				["Amount"] = p168,
				["GearType"] = v169.GearConfig and (v169.GearConfig.GearType or " ") or " ",
				["ItemTier"] = v169.ItemTier or "None",
				["LayoutOrder"] = v176 * 10000 + 2
			}
			local v180
			if v_u_154 == "Gears" then
				v180 = v_u_16:IsGear(p167)
			elseif v_u_154 == "Items" then
				v180 = not v_u_16:IsGear(p167)
			else
				v180 = false
			end
			v179.Visible = v180
			v170 = v178(v179).__object
			local v181 = v_u_158[v_u_171]
			table.insert(v181, v170)
			v170:GetPropertyChangedSignal("Visible"):Connect(function()
				-- upvalues: (copy) v_u_171, (ref) v_u_159, (ref) v_u_160, (ref) v_u_158
				local v182 = v_u_171
				local v183 = v_u_159[v182]
				if v183 then
					if v_u_160[v182] and v_u_160[v182] > 0 then
						for _, v184 in v_u_158[v182] do
							if v184.Visible then
								v183.visible = true
								return
							end
						end
					end
					v183.visible = false
				end
			end)
			v_u_45[p167] = v170
		end
		if p168 <= 0 then
			v_u_160[v_u_171] = v_u_160[v_u_171] or 0
			local v185 = v_u_160
			v185[v_u_171] = v185[v_u_171] - 1
			local v186 = v_u_42[("Item\n%*"):format(p167)]
			if v186 then
				v186:Unmount()
				v_u_42[("Item\n%*"):format(p167)] = nil
				v_u_45[p167]:Destroy()
				v_u_45[p167] = nil
				local v187 = table.find(v_u_158[v_u_171], v170)
				if v187 then
					table.remove(v_u_158[v_u_171], v187)
				end
				if v_u_50 == p167 then
					local v188 = v_u_24.GetObject("RightGearButtonViewport")
					if v188:FindFirstChild("Model") then
						v188:FindFirstChild("Model"):Destroy()
					end
				elseif v_u_49 == p167 then
					local v189 = v_u_24.GetObject("LeftGearButtonViewport")
					if v189:FindFirstChild("Model") then
						v189:FindFirstChild("Model"):Destroy()
					end
				end
			end
			if v_u_149 == p167 then
				v_u_63()
			end
		else
			v170:WaitForChild("Button"):FindFirstChild("ItemAmount").Text = ("x%*"):format(p168)
		end
		local v190 = v_u_159[v_u_171]
		if v190 then
			if v_u_160[v_u_171] and v_u_160[v_u_171] > 0 then
				for _, v191 in v_u_158[v_u_171] do
					if v191.Visible then
						v190.visible = true
						return
					end
				end
			end
			v190.visible = false
		end
	end
end
function v_u_5.SendItemUseRequest(p192, p193)
	-- upvalues: (copy) v_u_53, (copy) v_u_54, (copy) v_u_19
	if v_u_53.UseItem then
		v_u_53.UseItem = false
		v_u_54.UseItem = coroutine.running()
		v_u_19.UseItem.send({
			["amount"] = p193,
			["itemName"] = p192
		})
		local v194, _ = coroutine.yield()
		if not v194 then
			return false
		end
		v_u_53.UseItem = true
		return true
	end
end
function v_u_5.SendGearEquipRequest(p195, p196)
	-- upvalues: (copy) v_u_53, (copy) v_u_54, (copy) v_u_19, (copy) v_u_44
	if p196 == "Eclipse Device" then
		print(p196, p195, debug.traceback())
	end
	if not v_u_53[p195 .. "Gear"] then
		return false
	end
	v_u_53[p195 .. "Gear"] = false
	v_u_54[p195 .. "Gear"] = coroutine.running()
	v_u_19.EquipItem.send({
		["gearType"] = p195,
		["gearName"] = p196
	})
	local v197 = coroutine.yield()
	repeat
		task.wait()
	until v_u_44.Data[p195 .. "Gear"] == p196
	v_u_53[p195 .. "Gear"] = true
	return v197
end
function v_u_5.SendGearUnequipRequest(p198)
	-- upvalues: (copy) v_u_53, (copy) v_u_54, (copy) v_u_19, (copy) v_u_44
	if not v_u_53[p198 .. "Gear"] then
		return false
	end
	v_u_53[p198 .. "Gear"] = false
	v_u_54[p198 .. "Gear"] = coroutine.running()
	v_u_19.UnequipItem.send(p198)
	local v199 = coroutine.yield()
	repeat
		task.wait()
	until v_u_44.Data[p198 .. "Gear"] == ""
	v_u_53[p198 .. "Gear"] = true
	return v199
end
function v_u_5.SendInvisibleGearRequest(p200)
	-- upvalues: (copy) v_u_53, (copy) v_u_54, (copy) v_u_19, (copy) v_u_44
	if not v_u_53[p200 .. "Gear"] then
		return false
	end
	v_u_53[p200 .. "Gear"] = false
	v_u_54[p200 .. "Gear"] = coroutine.running()
	v_u_19.InvisibleGear.send(p200)
	local v201 = coroutine.yield()
	repeat
		task.wait()
	until (v_u_44.Data[p200 .. "GearVisible"] and true or false) == v201
	v_u_53[p200 .. "Gear"] = true
	return v201
end
v_u_5.Frame = v_u_145
function v43.MouseButton1ClickBind(p202)
	-- upvalues: (copy) v_u_10, (copy) v_u_24, (ref) v_u_149, (ref) v_u_152, (copy) v_u_16, (ref) v_u_151, (ref) v_u_150, (copy) v_u_4, (copy) v_u_52, (ref) v_u_155, (copy) v_u_17, (copy) v_u_3
	v_u_10.PlaySFX("Click", "UISounds")
	v_u_24.GetObject("DescriptionHolder")
	local v203 = v_u_24.GetObject("DescriptionScrollingFrame")
	local v204 = v_u_24.GetObject("DescriptionTextLabel")
	v_u_149 = p202.Name:match("^Item\n([%s%w%p]+)")
	v_u_152 = v_u_16:GetValue(v_u_149)
	if v_u_152.CanUse then
		local v205 = v_u_24.GetObject("UseAmountDisabled")
		local v206 = v_u_24.GetObject("UseButtonDisabled")
		v205.Visible = false
		v206.Visible = false
		v_u_151.Interactable = true
	else
		v_u_150.Text = 1
		local v207 = v_u_24.GetObject("UseAmountDisabled")
		local v208 = v_u_24.GetObject("UseButtonDisabled")
		v207.Visible = true
		v208.Visible = true
		v_u_151.Interactable = false
	end
	v204.Text = v_u_152.Description
	local v209 = v_u_4:GetTextSize(v_u_152.Description, 16, Enum.Font.GothamBold, Vector2.new(v203.AbsoluteSize.X, (1 / 0)))
	v204.Size = UDim2.new(1, 0, 0, v209.Y)
	if v_u_52.Item and (v_u_52.Item ~= v_u_149 and v_u_52.Connection) then
		if v_u_155:FindFirstChild("Model") then
			v_u_155:FindFirstChild("Model"):Destroy()
		end
		v_u_52.Connection:Disconnect()
		v_u_52.Connection = nil
		v_u_52.Item = nil
	end
	if not v_u_16:IsGear(v_u_149) then
		if v_u_152.CanUse then
			local v210 = v_u_24.GetObject("UseAmountDisabled")
			local v211 = v_u_24.GetObject("UseButtonDisabled")
			v210.Visible = false
			v211.Visible = false
			v_u_151.Interactable = true
		end
		if v_u_52.Item ~= v_u_149 then
			local v_u_212 = v_u_17:GetValue(v_u_152.ModelName):Clone()
			local v213 = v_u_155:FindFirstChild("Camera")
			local v214
			if v_u_212:IsA("Model") then
				v214 = v_u_212:GetExtentsSize()
			else
				v214 = v_u_212.Size
			end
			local v215 = v214.X
			local v216 = v214.Y
			local v217 = v214.Z
			local v218 = math.max(v215, v216, v217)
			if v_u_152.ViewportConfig then
				local _ = v_u_152.ViewportConfig.Angle
			end
			local v219 = v_u_152.ViewportConfig
			if v219 then
				v219 = v_u_152.ViewportConfig.LookFromFront
			end
			local v220 = CFrame.new
			local v221 = v219 and 0 or math.ceil(v218) / 3 * 2
			local v222 = math.ceil(v218)
			v213.CFrame = v220(Vector3.new(0, v221, v222), (Vector3.new()))
			v_u_212.Name = "Model"
			v_u_212.Parent = v_u_155
			v_u_212:PivotTo(CFrame.new())
			v_u_52.Item = v_u_149
			v_u_52.Connection = v_u_3.RenderStepped:Connect(function(p223)
				-- upvalues: (copy) v_u_212
				local v224 = v_u_212
				local v225 = v_u_212:GetPivot()
				local v226 = CFrame.Angles
				local v227 = p223 * 90
				v224:PivotTo(v225 * v226(0, math.rad(v227), 0))
			end)
		end
	end
end
v_u_19.UseItem.listen(function(p228)
	-- upvalues: (copy) v_u_54
	if v_u_54.UseItem then
		local v229 = p228.amount ~= -1
		task.defer(v_u_54.UseItem, v229, p228.amount)
		v_u_54.UseItem = nil
	end
end)
v_u_19.EquipItem.listen(function(p230)
	-- upvalues: (copy) v_u_54, (ref) v_u_50, (ref) v_u_49
	if v_u_54[p230.gearType .. "Gear"] then
		if p230.gearType == "Right" then
			v_u_50 = p230.gearName
		elseif p230.gearType == "Left" then
			v_u_49 = p230.gearName
		end
		task.defer(v_u_54[p230.gearType .. "Gear"], true)
		v_u_54[p230.gearType .. "Gear"] = nil
	end
end)
v_u_19.UnequipItem.listen(function(p231)
	-- upvalues: (copy) v_u_54, (ref) v_u_50, (ref) v_u_49
	if v_u_54[p231 .. "Gear"] then
		if p231 == "Right" then
			v_u_50 = nil
		elseif p231 == "Left" then
			v_u_49 = nil
		end
		task.defer(v_u_54[p231 .. "Gear"], true)
		v_u_54[p231 .. "Gear"] = nil
	end
end)
v_u_19.InvisibleGearResult.listen(function(p232)
	-- upvalues: (copy) v_u_54
	if v_u_54[p232.gearType .. "Gear"] then
		task.defer(v_u_54[p232.gearType .. "Gear"], p232.invisible)
		v_u_54[p232.gearType .. "Gear"] = nil
	end
end)
v41.MouseButton1Click:Connect(function()
	-- upvalues: (copy) v_u_145, (copy) v_u_20
	if v_u_145.Visible then
		v_u_145.Visible = false
	else
		v_u_20.CloseAllWindows()
		v_u_145.Visible = true
	end
end)
v_u_6:GetAttributeChangedSignal("HasInvisible_Gear"):Once(function()
	-- upvalues: (ref) v_u_153, (ref) v_u_148
	if not v_u_153 then
		repeat
			task.wait()
		until v_u_153
	end
	v_u_153.Visible = true
	if not v_u_148 then
		repeat
			task.wait()
		until v_u_148
	end
	v_u_148.Visible = true
end)
repeat
	task.wait()
until v_u_6.Character
if v_u_44.Data.LeftGear ~= "" and v_u_5.SendGearEquipRequest("Left", v_u_44.Data.LeftGear) then
	local v233 = v_u_24.GetObject("LeftGearButtonViewport")
	local v234 = v_u_17:GetValue(v_u_16:GetValue(v_u_44.Data.LeftGear).ModelName):Clone()
	local v235 = v233.CurrentCamera
	v234.Name = "Model"
	v234.Parent = v233
	v234:PivotTo(CFrame.new())
	v235.CFrame = (v234:GetPivot() + v234:GetPivot().LookVector * 3) * CFrame.Angles(0, 3.141592653589793, 1.5707963267948966)
	v234:PivotTo(CFrame.Angles(3.141592653589793, -3.141592653589793, 1.5707963267948966))
end
if v_u_44.Data.RightGear ~= "" and v_u_5.SendGearEquipRequest("Right", v_u_44.Data.RightGear) then
	local v236 = v_u_24.GetObject("RightGearButtonViewport")
	local v237 = v_u_17:GetValue(v_u_16:GetValue(v_u_44.Data.RightGear).ModelName):Clone()
	local v238 = v236.CurrentCamera
	v237.Name = "Model"
	v237.Parent = v236
	v237:PivotTo(CFrame.new())
	v238.CFrame = (v237:GetPivot() + v237:GetPivot().LookVector * 3) * CFrame.Angles(0, 3.141592653589793, 1.5707963267948966)
	v237:PivotTo(CFrame.Angles(-3.141592653589793, 3.141592653589793, 1.5707963267948966))
end
v_u_24.AddObject("Window", v_u_145)
return v_u_5
