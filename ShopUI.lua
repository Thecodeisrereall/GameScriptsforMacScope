-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
game:GetService("Players")
local v_u_1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
local v3 = v2:WaitForChild("Storage")
local v_u_4 = require(v3:WaitForChild("ItemDB"))
local v_u_5 = require(v3:WaitForChild("PreviewModels"))
local v6 = v2:WaitForChild("Modules")
local v_u_7 = require(v6:WaitForChild("t"))
local v_u_8 = require(v6:WaitForChild("Utility"))
local v9 = v6:WaitForChild("UI")
local v10 = require(v9:WaitForChild("Quad"))
local v11 = v9:WaitForChild("Components")
local v12 = require(v11:WaitForChild("Shadow"))
local v13 = require(v11:WaitForChild("Corner"))
local v14 = require(v11:WaitForChild("TextButton"))
local v15 = require(v11:WaitForChild("ItemLabel"))
local v16 = require(v11:WaitForChild("AuraLabel"))
local v17 = v10.Store
local v18 = v10.Class
local v19 = v10.Event
local v_u_20 = v10.Mount
local v_u_21 = v10.Tween
local v_u_22 = math.lerp
local v_u_23 = CFrame.Angles
local v_u_24 = v17.GetStore("HalloweenEventShop2025")
local v25 = v18("ViewportFrame")
local v26 = v18("TextLabel")
local v27 = v18("TextBox")
local v_u_28 = v18("ImageLabel")
local v29 = v18("ImageButton")
local v30 = v18("Frame")
local v31 = v18("UIScale")
local v_u_32 = v18("UIGradient")
local v33 = v18("UIStroke")
local v34 = v18("ScrollingFrame")
local v35 = v18("UIPadding")
local v36 = v18("UIListLayout")
local v37 = v18("UIAspectRatioConstraint")
local v38 = v18("UIFlexItem")
local v39 = v18(v12)
local v40 = v18(v13)
local v41 = v18(v14)
local v42 = v18(v16)
local v43 = v18(v15)
local v_u_44 = v18(script:WaitForChild("Item"))
local v_u_45 = false
local v_u_46 = false
local v_u_47 = tick()
local v_u_48 = {}
v_u_24.isPurchasing = false
v_u_24.currency = 100
v_u_24.rareClams = 100
v_u_24.sellingItems = {}
v_u_24.shopName = "Jack\'s Medal Shop"
v_u_24.currencyImage = "rbxassetid://90899137732456"
v_u_24.currencyColor = Color3.fromRGB(255, 183, 0)
v_u_24.purchaseButtonColor = ColorSequence.new(Color3.fromRGB(255, 135, 55), Color3.fromRGB(255, 102, 0))
v_u_24.purchaseTransparency = 1
v_u_24.purchaseScale = 1
v_u_24.purchaseAmount = 1
v_u_24.disableButtons = false
v_u_24.textSize = 15
v_u_24.watchingIndex = 0
v26.TextColor3 = Color3.new(1, 1, 1)
v26.FontFace = v10.FontBold
v26.BorderSizePixel = 0
v26.BackgroundColor3 = Color3.new()
v27.TextColor3 = Color3.new(1, 1, 1)
v27.FontFace = v10.FontBold
v27.BorderSizePixel = 0
v27.BackgroundColor3 = Color3.new()
v29.BackgroundColor3 = Color3.new()
v29.BorderSizePixel = 0
v_u_28.BackgroundColor3 = Color3.new()
v_u_28.BorderSizePixel = 0
v30.BackgroundColor3 = Color3.new()
v30.BorderSizePixel = 0
v33.Color = Color3.new(1, 1, 1)
v33.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v33.Thickness = 1.5
v33.Transparency = 0.5
v34.BorderSizePixel = 0
local function v50(_, p49)
	return not p49
end
local function v_u_51()
	-- upvalues: (ref) v_u_45, (ref) v_u_46, (copy) v_u_24, (copy) v_u_21
	if not (v_u_45 or v_u_46) then
		v_u_45 = true
		v_u_46 = true
		v_u_24.purchaseAmount = 1
		v_u_24.purchaseScale = 1
		v_u_24.disableButtons = true
		v_u_21.RunTween(v_u_24, {
			["Time"] = 0.3,
			["Easing"] = "Quart"
		}, {
			["purchaseTransparency"] = 0
		}, function()
			-- upvalues: (ref) v_u_45
			v_u_45 = false
		end)
	end
end
local function v52()
	-- upvalues: (ref) v_u_45, (ref) v_u_46, (copy) v_u_24, (copy) v_u_8, (copy) v_u_21
	if not v_u_45 and (v_u_46 and not v_u_24.isPurchasing) then
		v_u_45 = true
		v_u_46 = false
		v_u_8.PlaySFXv2("Click")
		v_u_21.RunTween(v_u_24, {
			["Time"] = 0.15,
			["Easing"] = "Quad",
			["Direction"] = "In"
		}, {
			["purchaseTransparency"] = 1,
			["purchaseScale"] = 0.8
		}, function()
			-- upvalues: (ref) v_u_24, (ref) v_u_45
			v_u_24.disableButtons = false
			v_u_45 = false
		end)
	end
end
function v_u_24.addProduct(p53, p54)
	-- upvalues: (copy) v_u_24, (copy) v_u_44, (ref) v_u_47, (copy) v_u_51, (copy) v_u_20, (copy) v_u_48
	local v_u_55 = #v_u_24.sellingItems + 1
	local v58 = v_u_44({
		["shopItem"] = p53,
		["quantity"] = p54 or p53.quantity,
		["callback"] = function()
			-- upvalues: (copy) v_u_55, (ref) v_u_24, (ref) v_u_47, (ref) v_u_51
			local v56 = v_u_55
			if v_u_24.sellingItems[v56] and not v_u_24.isPurchasing then
				local v57 = tick()
				if v_u_24.watchingIndex ~= v56 then
					v_u_47 = v57
					v_u_24.watchingIndex = v56
					return
				end
				if v57 - v_u_47 > 0.1 then
					v_u_51()
				end
			end
		end
	})
	v_u_20(v_u_24.itemList, v58)
	v_u_48[v_u_55] = v58
	v_u_24.sellingItems[v_u_55] = p53
	return v_u_55
end
function v_u_24.updateQuantity(p59, p60)
	-- upvalues: (copy) v_u_24, (copy) v_u_48
	v_u_24.sellingItems[p59].quantity = p60
	v_u_48[p59].quantity = p60
end
local v61 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.55),
	["Visible"] = false
}
local v62 = v37({
	["AspectRatio"] = 1.823
})
local v63 = v33({})
local v64 = {
	["Size"] = UDim2.fromScale(1, 0.075),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65
}
local v65 = v26({
	["Position"] = UDim2.fromScale(0.025, 0),
	["Size"] = UDim2.fromScale(0.7, 1),
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	["Text"] = v_u_24("shopName"),
	["BackgroundTransparency"] = 1,
	["TextXAlignment"] = Enum.TextXAlignment.Left
})
local v66 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.95, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v_u_28({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		["Size"] = UDim2.fromScale(0.65, 0.65),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1
	}),
	[v19("MouseButton1Down")] = function()
		-- upvalues: (copy) v_u_24, (copy) v_u_8
		if not v_u_24.isPurchasing then
			v_u_8.PlaySFX("Click", "UISounds")
			v_u_24.mainWindow.Visible = false
		end
	end
}
__set_list(v64, 1, {v65, v29(v66), v30({
	["AnchorPoint"] = Vector2.new(1, 0.5),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.7,
	["Position"] = UDim2.fromScale(0.945, 0.5),
	["Size"] = UDim2.fromScale(0.15, 0.75),
	v33({
		["Transparency"] = 0,
		["Color"] = v_u_24("currencyColor"),
		["Thickness"] = 1
	}),
	v30({
		["BackgroundTransparency"] = 1,
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Size"] = UDim2.fromScale(1, 1),
		v_u_28({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.85, 0.85),
			["Image"] = v_u_24("currencyImage"),
			["ImageColor3"] = v_u_24("currencyColor"),
			["BackgroundTransparency"] = 1
		})
	}),
	v26({
		["BackgroundTransparency"] = 1,
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.fromScale(0.233, 0.5),
		["Size"] = UDim2.fromScale(0.767, 0.9),
		["TextColor3"] = v_u_24("currencyColor"),
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextScaled"] = true,
		["Text"] = v_u_24("currency"):With(function(_, p67)
			-- upvalues: (copy) v_u_8
			return v_u_8.FormatNumber(p67)
		end)
	})
}), v40({}), v33({})})
local v68 = v30(v64)
local v69 = {
	["BackgroundTransparency"] = 0.6,
	["Position"] = UDim2.fromScale(0.005, 0.09),
	["Size"] = UDim2.fromScale(0.29, 0.9)
}
local v71 = v41({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.93),
	["Size"] = UDim2.fromScale(0.9, 0.09),
	["HoverScale"] = 1,
	["TextSize"] = UDim2.fromScale(0.95, 0.95),
	["Text"] = "Purchase",
	["GlobalColor3"] = v_u_24("purchaseButtonColor"),
	["IsActive"] = v_u_24("disableButtons"):With(v50),
	["Disabled"] = v_u_24("watchingIndex"):With(function(_, p70)
		-- upvalues: (copy) v_u_24
		return v_u_24.sellingItems[p70] == nil
	end),
	["Callback"] = v_u_51
})
local v85 = v25({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.7,
	["Position"] = UDim2.fromScale(0.5, 0.3),
	["Size"] = UDim2.fromScale(0.8, 0.8),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeXX,
	["BackgroundColor3"] = Color3.new(),
	[v19.Created] = function(p_u_72)
		-- upvalues: (copy) v_u_28, (copy) v_u_24, (copy) v_u_4, (copy) v_u_5, (copy) v_u_1, (copy) v_u_23
		local v_u_73 = Instance.new("Camera", p_u_72)
		p_u_72.CurrentCamera = v_u_73
		local v_u_74 = v_u_28({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.8, 0.8),
			["Visible"] = false,
			["BackgroundTransparency"] = 1,
			["Parent"] = p_u_72
		})
		local v_u_75 = nil
		local function v84()
			-- upvalues: (ref) v_u_75, (ref) v_u_24, (copy) p_u_72, (copy) v_u_74, (ref) v_u_4, (ref) v_u_5, (ref) v_u_1, (ref) v_u_23, (copy) v_u_73
			if v_u_75 and coroutine.status(v_u_75) == "suspended" then
				task.cancel(v_u_75)
			end
			v_u_75 = coroutine.running()
			local v76 = v_u_24.sellingItems[v_u_24.watchingIndex]
			local v_u_77 = 0
			for _, v78 in p_u_72:GetChildren() do
				if v78:IsA("BasePart") or v78:IsA("Model") then
					v78:Destroy()
				end
			end
			if v_u_24.itemSpinConnection then
				v_u_24.itemSpinConnection:Disconnect()
			end
			v_u_74.Visible = false
			if v76 then
				if v76.type == "aura" or v76.type == "title" then
					local v79 = v76.imageScale or 0.8
					v_u_74.ScaleType = Enum.ScaleType.Fit
					v_u_74.Image = v76.imageId or "rbxassetid://129436052476239"
					v_u_74.Size = UDim2.fromScale(v79, v79)
					v_u_74.Visible = true
				else
					local v80 = v_u_5:GetValue(v_u_4:GetValue(v76.id).ModelName)
					if v80 then
						local v_u_81 = v80:Clone()
						local v82
						if v_u_81:IsA("BasePart") then
							v82 = v_u_81.Size
						else
							v82 = v80:GetExtentsSize()
						end
						v_u_81.Parent = p_u_72
						v_u_24.itemSpinConnection = v_u_1.RenderStepped:Connect(function(p83)
							-- upvalues: (ref) v_u_77, (copy) v_u_81, (ref) v_u_23
							v_u_77 = (v_u_77 + p83 * 1.7453292519943295) % 6.283185307179586
							v_u_81:PivotTo(v_u_23(0, v_u_77, 0))
						end)
						v_u_73.CFrame = CFrame.lookAt((Vector3.new(0, 0.5, 1)).Unit * (v82.Magnitude + 0.1), Vector3.new(0, 0, 0))
					end
				end
			end
		end
		v84()
		v_u_24("watchingIndex"):Observe(v84)
	end,
	v39({}),
	v40({
		["Size"] = 0.04
	}),
	v33({})
})
local v99 = v30({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.55),
	["Size"] = UDim2.fromScale(0.9, 0.075),
	v43({
		["Size"] = UDim2.fromScale(1, 1),
		["UseScaledText"] = true,
		["Visible"] = false,
		["Item"] = "Gear Basing",
		[v19.Created] = function(p_u_86)
			-- upvalues: (copy) v_u_24
			local function v88()
				-- upvalues: (ref) v_u_24, (copy) p_u_86
				local v87 = v_u_24.sellingItems[v_u_24.watchingIndex]
				if v87 and v87.type == "item" then
					p_u_86.Item = v87.id
					p_u_86.Visible = true
				else
					p_u_86.Visible = false
				end
			end
			local v89 = v_u_24.sellingItems[v_u_24.watchingIndex]
			if v89 and v89.type == "item" then
				p_u_86.Item = v89.id
				p_u_86.Visible = true
			else
				p_u_86.Visible = false
			end
			v_u_24("watchingIndex"):Observe(v88)
		end
	}),
	v42({
		["Size"] = UDim2.fromScale(1, 1),
		["UseScaledText"] = true,
		["Visible"] = false,
		["Aura"] = "Common",
		[v19.Created] = function(p_u_90)
			-- upvalues: (copy) v_u_24
			local function v92()
				-- upvalues: (ref) v_u_24, (copy) p_u_90
				local v91 = v_u_24.sellingItems[v_u_24.watchingIndex]
				if v91 and v91.type == "aura" then
					p_u_90.Aura = v91.id
					p_u_90.Visible = true
				else
					p_u_90.Visible = false
				end
			end
			local v93 = v_u_24.sellingItems[v_u_24.watchingIndex]
			if v93 and v93.type == "aura" then
				p_u_90.Aura = v93.id
				p_u_90.Visible = true
			else
				p_u_90.Visible = false
			end
			v_u_24("watchingIndex"):Observe(v92)
		end
	}),
	v26({
		["Size"] = UDim2.fromScale(1, 1),
		["TextScaled"] = true,
		["Visible"] = false,
		["BackgroundTransparency"] = 0.5,
		["Text"] = "",
		[v19.Created] = function(p_u_94)
			-- upvalues: (copy) v_u_32, (copy) v_u_24
			local v_u_95 = v_u_32({
				["Parent"] = p_u_94
			})
			local function v97()
				-- upvalues: (ref) v_u_24, (copy) v_u_95, (copy) p_u_94
				local v96 = v_u_24.sellingItems[v_u_24.watchingIndex]
				if v96 and v96.type == "title" then
					v_u_95:SetAttribute("Follow", v96.gradientName)
					p_u_94.Text = v96.displayName or v96.id
					p_u_94.Visible = true
				else
					p_u_94.Visible = false
				end
			end
			local v98 = v_u_24.sellingItems[v_u_24.watchingIndex]
			if v98 and v98.type == "title" then
				v_u_95:SetAttribute("Follow", v98.gradientName)
				p_u_94.Text = v98.displayName or v98.id
				p_u_94.Visible = true
			else
				p_u_94.Visible = false
			end
			v_u_24("watchingIndex"):Observe(v97)
		end
	}),
	v30({
		["Size"] = UDim2.new(1, 0, 0, 1),
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.fromScale(0, 1),
		["BackgroundColor3"] = Color3.new(1, 1, 1)
	})
})
local v106 = {
	["BackgroundTransparency"] = 1,
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.635),
	["Size"] = UDim2.fromScale(0.9, 0.22),
	["ScrollBarImageColor3"] = Color3.new(1, 1, 1),
	["ScrollBarThickness"] = 3,
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	["CanvasSize"] = UDim2.new(),
	["BorderSizePixel"] = 0,
	v26({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(1, -5),
		["AutomaticSize"] = Enum.AutomaticSize.Y,
		["RichText"] = true,
		["TextWrapped"] = true,
		["TextSize"] = v_u_24("textSize"),
		["TextColor3"] = Color3.new(1, 1, 1),
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextYAlignment"] = Enum.TextYAlignment.Top,
		[v19.Created] = function(p_u_100)
			-- upvalues: (copy) v_u_24
			local function v102()
				-- upvalues: (ref) v_u_24, (copy) p_u_100
				local v101 = v_u_24.sellingItems[v_u_24.watchingIndex]
				if v101 then
					p_u_100.Text = v101.description or "Empty"
					p_u_100.Visible = true
				else
					p_u_100.Visible = false
				end
			end
			local v103 = v_u_24.sellingItems[v_u_24.watchingIndex]
			if v103 then
				p_u_100.Text = v103.description or "Empty"
				p_u_100.Visible = true
			else
				p_u_100.Visible = false
			end
			v_u_24("watchingIndex"):Observe(v102)
		end
	}),
	v35({
		["PaddingRight"] = UDim.new(0, 3)
	}),
	[v19.Created] = function(p_u_104)
		-- upvalues: (copy) v_u_24
		local function v105()
			-- upvalues: (ref) v_u_24, (copy) p_u_104
			v_u_24.textSize = p_u_104.AbsoluteSize.Y * 0.2
		end
		v_u_24.textSize = p_u_104.AbsoluteSize.Y * 0.2
		p_u_104:GetPropertyChangedSignal("AbsoluteSize"):Connect(v105)
	end
}
__set_list(v69, 1, {v71, v85, v99, v34(v106), v39({}), v33({}), v40({
	["Size"] = 0.02
})})
local v107 = v30(v69)
local v108 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 0.6,
	["Position"] = UDim2.fromScale(0.995, 0.09),
	["Size"] = UDim2.fromScale(0.69, 0.9)
}
local v111 = {
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	["ScrollBarThickness"] = 3,
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.96, 0.94),
	["BackgroundTransparency"] = 1,
	["CanvasSize"] = UDim2.fromScale(0, 4),
	v35({
		["PaddingLeft"] = UDim.new(0, 2),
		["PaddingRight"] = UDim.new(0, 4),
		["PaddingTop"] = UDim.new(0, 2),
		["PaddingBottom"] = UDim.new(0, 2)
	}),
	v36({
		["Wraps"] = true,
		["FillDirection"] = Enum.FillDirection.Horizontal,
		["Padding"] = v_u_24("textSize"):With(function(_, p109)
			return UDim.new(0, p109 / 3)
		end)
	}),
	[v19.Created] = function(p110)
		-- upvalues: (copy) v_u_24
		v_u_24.itemList = p110
	end
}
__set_list(v108, 1, {v34(v111), v39({}), v33({}), v40({
	["Size"] = 0.02
})})
local v112 = v30(v108)
local v113 = {
	["Selectable"] = false,
	["AutoButtonColor"] = false,
	["Size"] = UDim2.fromScale(1, 1)
}
local v_u_114 = "purchaseTransparency"
local v_u_115 = 0.6
v113.BackgroundTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_114, (copy) v_u_115, (copy) v_u_22
	local v116 = v_u_24[v_u_114]
	if v_u_115 then
		v116 = v_u_22(v_u_115, 1, v116)
	end
	return v116
end)
v113.ZIndex = 5
v113.Visible = v_u_24("purchaseTransparency"):With(function(_, p117)
	return p117 < 1
end)
local v118 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.2,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.6, 0.56)
}
local v119 = v31({
	["Scale"] = v_u_24("purchaseScale")
})
local v120 = {}
local v_u_121 = "purchaseTransparency"
local v_u_122 = nil
v120.Transparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_121, (copy) v_u_122, (copy) v_u_22
	local v123 = v_u_24[v_u_121]
	if v_u_122 then
		v123 = v_u_22(v_u_122, 1, v123)
	end
	return v123
end)
local v124 = v33(v120)
local v125 = {
	["Size"] = 0.055
}
local v_u_126 = "purchaseTransparency"
local v_u_127 = nil
v125.Transparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_126, (copy) v_u_127, (copy) v_u_22
	local v128 = v_u_24[v_u_126]
	if v_u_127 then
		v128 = v_u_22(v_u_127, 1, v128)
	end
	return v128
end)
local v129 = v40(v125)
local v130 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0),
	["Size"] = UDim2.fromScale(0.8, 0.115),
	["Text"] = "Confirm Purchase",
	["TextScaled"] = true
}
local v_u_131 = "purchaseTransparency"
local v_u_132 = nil
v130.TextTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_131, (copy) v_u_132, (copy) v_u_22
	local v133 = v_u_24[v_u_131]
	if v_u_132 then
		v133 = v_u_22(v_u_132, 1, v133)
	end
	return v133
end)
local v134 = v26(v130)
local v135 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["Position"] = UDim2.fromScale(1, 0),
	["Size"] = UDim2.fromScale(0.12, 0.12),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["ImageTransparency"] = 1,
	["BackgroundTransparency"] = 1
}
local v136 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.7, 0.7),
	["Image"] = "rbxassetid://6031094678"
}
local v_u_137 = "purchaseTransparency"
local v_u_138 = nil
v136.ImageTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_137, (copy) v_u_138, (copy) v_u_22
	local v139 = v_u_24[v_u_137]
	if v_u_138 then
		v139 = v_u_22(v_u_138, 1, v139)
	end
	return v139
end)
__set_list(v135, 1, {(v_u_28(v136))})
v135[v19("MouseButton1Click")] = v52
local v140 = v29(v135)
local v141 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5)
}
local v_u_142 = "purchaseTransparency"
local v_u_143 = nil
v141.BackgroundTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_142, (copy) v_u_143, (copy) v_u_22
	local v144 = v_u_24[v_u_142]
	if v_u_143 then
		v144 = v_u_22(v_u_143, 1, v144)
	end
	return v144
end)
v141.BackgroundColor3 = Color3.new(1, 1, 1)
v141.Position = UDim2.fromScale(0.5, 0.12)
v141.Size = UDim2.new(0.95, 0, 0, 1)
__set_list(v141, 1, {v_u_32({
	["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
})})
local v145 = v30(v141)
local v146 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.03, 0.15),
	["Size"] = UDim2.fromScale(0.445, 0.81)
}
local v147 = {
	["AnchorPoint"] = Vector2.new(0, 0.5)
}
local v_u_148 = "purchaseTransparency"
local v_u_149 = 0.7
v147.BackgroundTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_148, (copy) v_u_149, (copy) v_u_22
	local v150 = v_u_24[v_u_148]
	if v_u_149 then
		v150 = v_u_22(v_u_149, 1, v150)
	end
	return v150
end)
v147.Position = UDim2.fromScale(0.05, 0.5)
v147.Size = UDim2.fromScale(1, 1)
v147.SizeConstraint = Enum.SizeConstraint.RelativeYY
local v_u_151 = "purchaseTransparency"
local v_u_152 = nil
v147.ImageTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_151, (copy) v_u_152, (copy) v_u_22
	local v153 = v_u_24[v_u_151]
	if v_u_152 then
		v153 = v_u_22(v_u_152, 1, v153)
	end
	return v153
end)
v147.Image = v_u_24("watchingIndex"):With(function(_, p154)
	-- upvalues: (copy) v_u_24
	local v155 = v_u_24.sellingItems[p154]
	return v155 and v155.imageId or "rbxassetid://129436052476239"
end)
local v156 = {
	["AnchorPoint"] = Vector2.new(0, 1),
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 0.15),
	["Position"] = UDim2.fromScale(0, 1)
}
local v157 = {
	["Size"] = UDim2.fromScale(1, 1),
	["UseScaledText"] = true,
	["Visible"] = false,
	["Item"] = "Gear Basing"
}
local v_u_158 = "purchaseTransparency"
local v_u_159 = nil
v157.Transparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_158, (copy) v_u_159, (copy) v_u_22
	local v160 = v_u_24[v_u_158]
	if v_u_159 then
		v160 = v_u_22(v_u_159, 1, v160)
	end
	return v160
end)
v157[v19.Created] = function(p_u_161)
	-- upvalues: (copy) v_u_24
	local function v163()
		-- upvalues: (ref) v_u_24, (copy) p_u_161
		local v162 = v_u_24.sellingItems[v_u_24.watchingIndex]
		if v162 and v162.type == "item" then
			p_u_161.Item = v162.id
			p_u_161.Visible = true
		else
			p_u_161.Visible = false
		end
	end
	local v164 = v_u_24.sellingItems[v_u_24.watchingIndex]
	if v164 and v164.type == "item" then
		p_u_161.Item = v164.id
		p_u_161.Visible = true
	else
		p_u_161.Visible = false
	end
	v_u_24("watchingIndex"):Observe(v163)
end
local v165 = v43(v157)
local v166 = {
	["Size"] = UDim2.fromScale(1, 1),
	["UseScaledText"] = true,
	["Visible"] = false,
	["Aura"] = "Common"
}
local v_u_167 = "purchaseTransparency"
local v_u_168 = nil
v166.Transparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_167, (copy) v_u_168, (copy) v_u_22
	local v169 = v_u_24[v_u_167]
	if v_u_168 then
		v169 = v_u_22(v_u_168, 1, v169)
	end
	return v169
end)
v166[v19.Created] = function(p_u_170)
	-- upvalues: (copy) v_u_24
	local function v172()
		-- upvalues: (ref) v_u_24, (copy) p_u_170
		local v171 = v_u_24.sellingItems[v_u_24.watchingIndex]
		if v171 and v171.type == "aura" then
			p_u_170.Aura = v171.id
			p_u_170.Visible = true
		else
			p_u_170.Visible = false
		end
	end
	local v173 = v_u_24.sellingItems[v_u_24.watchingIndex]
	if v173 and v173.type == "aura" then
		p_u_170.Aura = v173.id
		p_u_170.Visible = true
	else
		p_u_170.Visible = false
	end
	v_u_24("watchingIndex"):Observe(v172)
end
__set_list(v156, 1, {v165, v42(v166), v26({
	["Size"] = UDim2.fromScale(1, 1),
	["TextScaled"] = true,
	["Visible"] = false,
	["BackgroundTransparency"] = 1,
	["Text"] = "",
	[v19.Created] = function(p_u_174)
		-- upvalues: (copy) v_u_32, (copy) v_u_24
		local v_u_175 = v_u_32({
			["Parent"] = p_u_174
		})
		local function v177()
			-- upvalues: (ref) v_u_24, (copy) v_u_175, (copy) p_u_174
			local v176 = v_u_24.sellingItems[v_u_24.watchingIndex]
			if v176 and v176.type == "title" then
				v_u_175:SetAttribute("Follow", v176.gradientName)
				p_u_174.Text = v176.displayName or v176.id
				p_u_174.Visible = true
			else
				p_u_174.Visible = false
			end
		end
		local v178 = v_u_24.sellingItems[v_u_24.watchingIndex]
		if v178 and v178.type == "title" then
			v_u_175:SetAttribute("Follow", v178.gradientName)
			p_u_174.Text = v178.displayName or v178.id
			p_u_174.Visible = true
		else
			p_u_174.Visible = false
		end
		v_u_24("watchingIndex"):Observe(v177)
	end
})})
local v179 = v30(v156)
local v180 = {
	["Size"] = 0.055
}
local v_u_181 = "purchaseTransparency"
local v_u_182 = nil
v180.Transparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_181, (copy) v_u_182, (copy) v_u_22
	local v183 = v_u_24[v_u_181]
	if v_u_182 then
		v183 = v_u_22(v_u_182, 1, v183)
	end
	return v183
end)
local v184 = v40(v180)
local v185 = {}
local v_u_186 = "purchaseTransparency"
local v_u_187 = nil
v185.Transparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_186, (copy) v_u_187, (copy) v_u_22
	local v188 = v_u_24[v_u_186]
	if v_u_187 then
		v188 = v_u_22(v_u_187, 1, v188)
	end
	return v188
end)
local v189 = v39(v185)
local v190 = {}
local v_u_191 = "purchaseTransparency"
local v_u_192 = nil
v190.Transparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_191, (copy) v_u_192, (copy) v_u_22
	local v193 = v_u_24[v_u_191]
	if v_u_192 then
		v193 = v_u_22(v_u_192, 1, v193)
	end
	return v193
end)
__set_list(v147, 1, {v179, v184, v189, v33(v190)})
__set_list(v146, 1, {v_u_28(v147)})
local v194 = v30(v146)
local v195 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.97, 0.15),
	["Size"] = UDim2.fromScale(0.445, 0.81)
}
local v196 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5)
}
local v_u_197 = "purchaseTransparency"
local v_u_198 = 0.7
v196.BackgroundTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_197, (copy) v_u_198, (copy) v_u_22
	local v199 = v_u_24[v_u_197]
	if v_u_198 then
		v199 = v_u_22(v_u_198, 1, v199)
	end
	return v199
end)
v196.Position = UDim2.fromScale(0.5, 0.3)
v196.Size = UDim2.fromScale(0.5, 0.2)
local v200 = {
	["Size"] = UDim2.fromScale(1, 1),
	["PlaceholderText"] = "Amount",
	["Text"] = v_u_24("purchaseAmount"),
	["TextScaled"] = true
}
local v_u_201 = "purchaseTransparency"
local v_u_202 = nil
v200.TextTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_201, (copy) v_u_202, (copy) v_u_22
	local v203 = v_u_24[v_u_201]
	if v_u_202 then
		v203 = v_u_22(v_u_202, 1, v203)
	end
	return v203
end)
v200.AutoLocalize = false
v200.TextEditable = v_u_24("isPurchasing"):With(v50)
__set_list(v200, 1, {(v35({
	["PaddingLeft"] = UDim.new(0.1, 0),
	["PaddingRight"] = UDim.new(0.1, 0),
	["PaddingTop"] = UDim.new(0.1, 0),
	["PaddingBottom"] = UDim.new(0.1, 0)
}))})
v200[v19("FocusLost")] = function(p204)
	-- upvalues: (copy) v_u_24, (copy) v_u_7, (copy) v_u_8
	if v_u_24.isPurchasing then
		v_u_24.purchaseAmount = v_u_24.purchaseAmount
	else
		local v205 = v_u_24.sellingItems[v_u_24.watchingIndex]
		if v205 and v205.quantity > 0 then
			if p204.Text == "" then
				v_u_24.purchaseAmount = 1
				return
			end
			local v206 = p204.Text
			local v207 = tonumber(v206)
			if v_u_7.integer(v207) then
				local v208 = v_u_24
				local v209 = v205.quantity
				local v210 = math.min(v209, 1000)
				v208.purchaseAmount = math.clamp(v207, 1, v210)
				return
			end
			v_u_24.purchaseAmount = v_u_24.purchaseAmount
			v_u_8.Notify("Incorrect Amount", "Please enter the correct number.", 5, "Warn")
		end
	end
end
local v211 = v27(v200)
local v212 = v29({
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 0.4,
	["ZIndex"] = 10,
	["AutoButtonColor"] = false,
	["Visible"] = v_u_24("isPurchasing")
})
local v213 = {}
local v_u_214 = "purchaseTransparency"
local v_u_215 = 0.5
v213.Transparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_214, (copy) v_u_215, (copy) v_u_22
	local v216 = v_u_24[v_u_214]
	if v_u_215 then
		v216 = v_u_22(v_u_215, 1, v216)
	end
	return v216
end)
local v217 = v33(v213)
local v218 = {}
local v_u_219 = "purchaseTransparency"
local v_u_220 = nil
v218.Transparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_219, (copy) v_u_220, (copy) v_u_22
	local v221 = v_u_24[v_u_219]
	if v_u_220 then
		v221 = v_u_22(v_u_220, 1, v221)
	end
	return v221
end)
local v222 = v40(v218)
local v223 = {}
local v_u_224 = "purchaseTransparency"
local v_u_225 = nil
v223.Transparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_224, (copy) v_u_225, (copy) v_u_22
	local v226 = v_u_24[v_u_224]
	if v_u_225 then
		v226 = v_u_22(v_u_225, 1, v226)
	end
	return v226
end)
__set_list(v196, 1, {v211, v212, v217, v222, v39(v223)})
local v227 = v30(v196)
local v228 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(1, 0.125),
	["FontFace"] = Font.new(v10.FontDefault.Family, Enum.FontWeight.Regular)
}
local v_u_229 = "purchaseTransparency"
local v_u_230 = nil
v228.TextTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_229, (copy) v_u_230, (copy) v_u_22
	local v231 = v_u_24[v_u_229]
	if v_u_230 then
		v231 = v_u_22(v_u_230, 1, v231)
	end
	return v231
end)
v228.AutoLocalize = false
v228.TextScaled = true
v228.Text = v_u_24("purchaseAmount,watchingIndex"):With(function()
	-- upvalues: (copy) v_u_24
	local v232 = v_u_24.sellingItems[v_u_24.watchingIndex]
	return not v232 and "[Invalid_Amount]" or (v232.quantity <= 0 and "[ Sold Out ]" or ("%* / %*"):format(v_u_24.purchaseAmount, v232.quantity))
end)
local v233 = v26(v228)
local v235 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.65,
	["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
	["Position"] = UDim2.fromScale(0.5, 0.7),
	["Size"] = UDim2.fromScale(0.9, 0.175),
	["Text"] = "",
	["AutoLocalize"] = false,
	["Processing"] = v_u_24("isPurchasing"),
	["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(148, 255, 124), Color3.fromRGB(108, 255, 17)),
	["Callback"] = function()
		-- upvalues: (copy) v_u_24
		local v234 = v_u_24.sellingItems[v_u_24.watchingIndex]
		if v234 and (v234.quantity > 0 and v_u_24.currency >= v234.price * v_u_24.purchaseAmount) then
			v_u_24.isPurchasing = true
			v_u_24.processPurchase(v234, v_u_24.purchaseAmount)
		end
	end
}
local v236 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.9, 0.8),
	["BackgroundTransparency"] = 1
}
local v239 = v36({
	["FillDirection"] = Enum.FillDirection.Horizontal,
	["HorizontalAlignment"] = Enum.HorizontalAlignment.Center,
	["VerticalAlignment"] = Enum.VerticalAlignment.Center,
	[v19.CreatedAsync] = function(p_u_237)
		local function v238()
			-- upvalues: (copy) p_u_237
			p_u_237.Padding = UDim.new(0, p_u_237.Parent.AbsoluteSize.Y * 0.2)
		end
		repeat
			task.wait()
		until p_u_237.Parent
		if p_u_237.Parent then
			p_u_237.Padding = UDim.new(0, p_u_237.Parent.AbsoluteSize.Y * 0.2)
			p_u_237.Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(v238)
		end
	end
})
local v240 = {
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(0.85, 0.85),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY
}
local v_u_241 = "purchaseTransparency"
local v_u_242 = nil
v240.ImageTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_241, (copy) v_u_242, (copy) v_u_22
	local v243 = v_u_24[v_u_241]
	if v_u_242 then
		v243 = v_u_22(v_u_242, 1, v243)
	end
	return v243
end)
v240.Image = v_u_24("currencyImage")
local v244 = v_u_28(v240)
local v245 = {
	["AutomaticSize"] = Enum.AutomaticSize.X,
	["Position"] = UDim2.fromScale(0.25, 0),
	["Size"] = UDim2.fromScale(0, 1),
	["TextScaled"] = true,
	["BackgroundTransparency"] = 1,
	["AutoLocalize"] = false
}
local v_u_246 = "purchaseTransparency"
local v_u_247 = nil
v245.TextTransparency = v_u_24("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_246, (copy) v_u_247, (copy) v_u_22
	local v248 = v_u_24[v_u_246]
	if v_u_247 then
		v248 = v_u_22(v_u_247, 1, v248)
	end
	return v248
end)
v245.Text = v_u_24("watchingIndex,purchaseAmount"):With(function()
	-- upvalues: (copy) v_u_24, (copy) v_u_8
	local v249 = v_u_24.sellingItems[v_u_24.watchingIndex]
	return not v249 and "[Invalid_Amount]" or v_u_8.FormatNumber(v_u_24.purchaseAmount * v249.price)
end)
__set_list(v245, 1, {v38({
	["FlexMode"] = Enum.UIFlexMode.Shrink
})})
__set_list(v236, 1, {v239, v244, v26(v245)})
__set_list(v235, 1, {v30(v236)})
__set_list(v195, 1, {v227, v233, v41(v235)})
__set_list(v118, 1, {v119, v124, v129, v134, v140, v145, v194, v30(v195)})
__set_list(v113, 1, {v30(v118)})
__set_list(v61, 1, {v62, v63, v68, v107, v112, (v29(v113))})
v61[v19.Created] = function(p250)
	-- upvalues: (copy) v_u_24
	v_u_24.mainWindow = p250
end
v30(v61)
v_u_20(v10.MainInterface, v_u_24.mainWindow)
v17.AddObject("Window", v_u_24.mainWindow)
return v_u_24
