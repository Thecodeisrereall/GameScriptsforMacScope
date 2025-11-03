-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v3 = game:GetService("ReplicatedStorage")
local v4 = {}
local v5 = v1.LocalPlayer
local v6 = v3:WaitForChild("Modules")
local v7 = v6:WaitForChild("UI")
local v8 = v7:WaitForChild("Components")
local v9 = v3:WaitForChild("Storage")
local v_u_10 = require(v9:WaitForChild("FishStore"))
local v_u_11 = v3:WaitForChild("Assets"):WaitForChild("FishermanShopModels")
local v_u_12 = require(v6:WaitForChild("t"))
local v_u_13 = require(v6:WaitForChild("Translator"))
local v_u_14 = require(v6:WaitForChild("Utility"))
local v_u_15 = v_u_14.Replica.WaitForReplica(v5)
local v16 = require(v6:WaitForChild("GoodSignal"))
local v_u_17 = require(v6:WaitForChild("Queue"))
local v_u_18 = require(v7:WaitForChild("Quad"))
local v19 = require(v8:WaitForChild("SidebarButton"))
local v20 = require(v8:WaitForChild("Corner"))
local v21 = require(v8:WaitForChild("Shadow"))
local v22 = require(v8:WaitForChild("TextButton"))
local v23 = require(script:WaitForChild("Item"))
local v24 = require(script:WaitForChild("FishFrame"))
local v25 = require(script:WaitForChild("ShopItem"))
local v26 = require(v8:WaitForChild("WarningFrame"))
local v27 = v_u_18.Class
local v28 = v_u_18.Store
local v29 = v_u_18.Event
local v_u_30 = v_u_18.Mount
local _ = v_u_18.Style
local v_u_31 = v_u_18.Tween
local v32 = v27("UIScale")
local v33 = v27("ViewportFrame")
local v34 = v27("ImageLabel")
local v35 = v27("TextLabel")
local v36 = v27("TextButton")
local v37 = v27("TextBox")
local v38 = v27("UIStroke")
local v39 = v27("ImageButton")
local v40 = v27("UIAspectRatioConstraint")
local v41 = v27("Frame")
local v42 = v27("UIGradient")
local v43 = v27("ScrollingFrame")
local v44 = v27("UIListLayout")
v27("UIGridLayout")
local v45 = v27("CanvasGroup")
local v46 = v27("UIFlexItem")
local v47 = v27("UIPadding")
local v48 = v27("UITextSizeConstraint")
local v49 = v27(v26)
local v50 = v27(v20)
local v51 = v27(v21)
local v52 = v27(v22)
v27(v19)
local v_u_53 = v27(v23)
local v_u_54 = v27(v24)
local v_u_55 = v27(v25)
local v56 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local v_u_57 = false
local v_u_58 = false
local v_u_59 = false
local v_u_60 = nil
local v_u_61 = nil
local v_u_62 = nil
local v_u_63 = nil
local v_u_64 = {}
local v_u_65 = v16.new()
local v_u_66 = {
	["common"] = 1,
	["uncommon"] = 2,
	["rare"] = 3
}
local v_u_67 = v28.GetStore("FishingShopUI")
v_u_67.IsBuyPage = false
v_u_67.SelectedFishUID = ""
v_u_67.fishItems = {}
v_u_67.FishName = "..."
v_u_67.FishDescription = "Empty."
v_u_67.SellsFor = 0
v_u_67.ProductName = "..."
v_u_67.ProductDescription = "Empty."
v_u_67.FishPoints = 10000
v_u_67.purchaseTransparency = 1
v_u_67.disableButtons = false
v_u_67.textSize = 20
v_u_67.watchingIndex = 0
v_u_67.sellingItems = {}
v_u_67.isPurchasing = false
v_u_67.purchaseAmount = 1
v_u_67.purchaseScale = 1
v_u_67.sellConfirmTransparency = 1
v_u_67.sellConfirmScale = 1
v_u_67.fishRemoved = v_u_65
v34.BackgroundColor3 = Color3.new()
v34.BorderSizePixel = 0
v35.TextColor3 = Color3.new(1, 1, 1)
v35.FontFace = v_u_18.FontBold
v35.BorderSizePixel = 0
v35.BackgroundColor3 = Color3.new()
v37.TextColor3 = Color3.new(1, 1, 1)
v37.FontFace = v_u_18.FontDefault
v37.BorderSizePixel = 0
v37.BackgroundColor3 = Color3.new()
v45.BackgroundColor3 = Color3.new()
v45.BorderSizePixel = 0
v36.TextColor3 = Color3.new(1, 1, 1)
v36.FontFace = v_u_18.FontBold
v36.BorderSizePixel = 0
v36.BackgroundColor3 = Color3.new()
v38.Color = Color3.new(1, 1, 1)
v38.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v38.Thickness = 1.5
v38.Transparency = 0.5
v41.BackgroundColor3 = Color3.new()
v41.BorderSizePixel = 0
v44.SortOrder = Enum.SortOrder.LayoutOrder
v39.BackgroundColor3 = Color3.new()
v39.BorderSizePixel = 0
local function v_u_72(p68, p69)
	-- upvalues: (copy) v_u_66
	local v70 = v_u_66[p68._fishInfo.tier] or 0
	local v71 = v_u_66[p69._fishInfo.tier] or 0
	if v70 == v71 then
		return p68.index > p69.index
	else
		return v71 < v70
	end
end
local function v_u_77()
	-- upvalues: (copy) v_u_67, (copy) v_u_72
	local v73 = {}
	for v74, _ in v_u_67.fishItems do
		table.insert(v73, v74)
	end
	table.sort(v73, v_u_72)
	for v75, v76 in v73 do
		v76.sortIndex = v75
	end
end
local function v_u_85(p78)
	-- upvalues: (copy) v_u_67, (copy) v_u_10, (copy) v_u_13, (ref) v_u_63, (copy) v_u_54, (copy) v_u_30
	if not v_u_67.disableButtons then
		local v79 = p78._fish
		local v80 = p78._fishInfo
		v_u_67.SelectedFishUID = v79.uid
		if v79.biome then
			local v81 = v_u_10.getTagInfo(v79.biome)
			local v82 = p78.displayName or (p78.name or v79.id)
			v_u_67.FishName = ("<font color=\"#%*\">%*</font> %*"):format(v81.color:ToHex(), v_u_13.translate(v81.text) or v81.text, v_u_13.translate(v82) or v82)
		else
			v_u_67.FishName = ("%*"):format(p78.displayName or (p78.name or v79.id))
		end
		v_u_67.SellsFor = v_u_10.getWorth(v79)
		local v83 = v_u_67
		local v84 = v79.scale * v80.weight * 100
		v83.FishDescription = ("Weight: %*"):format(math.floor(v84) / 100)
		if v_u_63 then
			v_u_63:Destroy()
			v_u_63 = nil
		end
		v_u_63 = v_u_54({
			["fishId"] = v79.id,
			["biomeId"] = v79.biome,
			["isMutant"] = v79.isMutant,
			["modelSpin"] = true,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 1)
		})
		v_u_30(v_u_67.FishModelInSellFrame, v_u_63)
	end
end
local function v_u_93(p_u_86, p_u_87, p88)
	-- upvalues: (copy) v_u_10, (copy) v_u_53, (copy) v_u_85, (copy) v_u_65, (copy) v_u_67, (ref) v_u_63, (copy) v_u_77, (copy) v_u_18
	local v89 = v_u_10.getFishInfo(p_u_86.id)
	local v_u_90 = v_u_53({
		["fishId"] = p_u_86.id,
		["biome"] = p_u_86.biome,
		["name"] = p_u_86.id,
		["index"] = p_u_87,
		["tier"] = v89.tier,
		["callback"] = v_u_85,
		["_fish"] = p_u_86,
		["_fishInfo"] = v89
	})
	v_u_90._fish = p_u_86
	v_u_90._fishInfo = v89
	local v_u_92 = v_u_65:Connect(function(p91)
		-- upvalues: (ref) p_u_87, (copy) v_u_90, (copy) p_u_86, (ref) v_u_67, (ref) v_u_63
		if p91 == p_u_87 then
			v_u_90:Destroy()
			if p_u_86.uid == v_u_67.SelectedFishUID then
				v_u_63:Destroy()
				v_u_63 = nil
				v_u_67.FishName = "..."
				v_u_67.FishDescription = "Empty."
				v_u_67.SelectedFishUID = ""
			end
		elseif p91 < p_u_87 then
			p_u_87 = p_u_87 - 1
			v_u_90.index = p_u_87
		end
	end)
	v_u_90.__object.Destroying:Once(function()
		-- upvalues: (copy) v_u_92, (ref) v_u_67, (copy) v_u_90
		v_u_92:Disconnect()
		v_u_67.fishItems[v_u_90] = nil
	end)
	v_u_67.fishItems[v_u_90] = p_u_86
	if p88 then
		v_u_77()
	end
	v_u_18.Mount(v_u_67.SellGrid, v_u_90)
end
local function v_u_98(p94)
	-- upvalues: (copy) v_u_15, (copy) v_u_17, (copy) v_u_93, (copy) v_u_77
	local v95 = p94 or v_u_15.Data.FishInventory
	local v96 = v_u_17.Waitter.new()
	for _, v97 in v95 do
		v96:insert(v_u_17.Process.new(v_u_93, v97, 1):execute())
	end
	v96:await():destroy()
	v_u_77()
end
local function v99()
	-- upvalues: (ref) v_u_58, (ref) v_u_59, (copy) v_u_64, (copy) v_u_67, (copy) v_u_14, (copy) v_u_31
	if not (v_u_58 or v_u_59) then
		v_u_58 = true
		v_u_59 = true
		if v_u_64[v_u_67.watchingIndex].quantity <= 0 then
			v_u_58 = false
			v_u_59 = false
			v_u_14.Notify("Sold Out", "All items have been sold.", 5, "Warn")
			return
		end
		v_u_67.purchaseAmount = 1
		v_u_67.purchaseScale = 1
		v_u_67.disableButtons = true
		v_u_31.RunTween(v_u_67, {
			["Time"] = 0.3,
			["Easing"] = "Quart"
		}, {
			["purchaseTransparency"] = 0
		}, function()
			-- upvalues: (ref) v_u_58
			v_u_58 = false
		end)
	end
end
local function v_u_101(p100)
	-- upvalues: (ref) v_u_58, (ref) v_u_59, (copy) v_u_67, (copy) v_u_14, (copy) v_u_31
	if not v_u_58 and (v_u_59 and (p100 or not v_u_67.isPurchasing)) then
		v_u_58 = true
		v_u_59 = false
		v_u_14.PlaySFXv2("Click")
		v_u_31.RunTween(v_u_67, {
			["Time"] = 0.15,
			["Easing"] = "Quad",
			["Direction"] = "In"
		}, {
			["purchaseTransparency"] = 1,
			["purchaseScale"] = 0.8
		}, function()
			-- upvalues: (ref) v_u_67, (ref) v_u_58
			v_u_67.disableButtons = false
			v_u_58 = false
		end)
	end
end
local function v_u_111(p102)
	-- upvalues: (ref) v_u_61, (ref) v_u_62, (copy) v_u_11, (copy) v_u_67, (ref) v_u_60, (copy) v_u_2
	if v_u_61 then
		v_u_61:Disconnect()
		v_u_61 = nil
	end
	if v_u_62 then
		v_u_62:Destroy()
		v_u_62 = nil
	end
	v_u_62 = v_u_11:WaitForChild(p102):Clone()
	v_u_62:PivotTo(CFrame.new())
	v_u_62.Parent = v_u_67.ProductModelFrame
	local v103 = v_u_60
	local v104 = CFrame.lookAt
	local v105 = 0
	local v106 = 0
	local v107
	if v_u_62:IsA("Model") then
		v107 = v_u_62:GetExtentsSize().Magnitude
	else
		v107 = v_u_62.Size.Magnitude
	end
	local v108 = v107 + 1
	v103.CFrame = v104(Vector3.new(v105, v106, v108), Vector3.new(0, 0, 0))
	local v_u_109 = 0
	v_u_61 = v_u_2.RenderStepped:Connect(function(p110)
		-- upvalues: (ref) v_u_109, (ref) v_u_62
		v_u_109 = v_u_109 + p110 * 3.141592653589793 * 0.5
		v_u_62:PivotTo(CFrame.Angles(0, v_u_109, 0))
	end)
end
function v4.closePurchase(p112)
	-- upvalues: (copy) v_u_101
	return v_u_101(p112)
end
function v4.addShopItem(p_u_113)
	-- upvalues: (copy) v_u_67, (copy) v_u_55, (copy) v_u_13, (copy) v_u_111, (copy) v_u_64, (copy) v_u_15, (copy) v_u_30
	local v_u_114 = #v_u_67.sellingItems + 1
	v_u_67.sellingItems[v_u_114] = p_u_113
	local v_u_116 = v_u_55({
		["shopItem"] = p_u_113,
		["quantity"] = p_u_113.quantity or (1 / 0),
		["callback"] = function()
			-- upvalues: (ref) v_u_67, (copy) v_u_114, (copy) p_u_113, (ref) v_u_13, (ref) v_u_111
			if v_u_67.watchingIndex ~= v_u_114 then
				local v115 = p_u_113
				v_u_67.ProductName = v115.displayName or v115.id
				v_u_67.ProductDescription = v_u_13.translate(v115.description)
				v_u_111(v115.modelName)
				v_u_67.watchingIndex = v_u_114
			end
		end
	})
	v_u_64[v_u_114] = v_u_116
	if v_u_15.Data.FishShopPurchaseCount[p_u_113.id] then
		v_u_116.quantity = v_u_116.quantity - v_u_15.Data.FishShopPurchaseCount[p_u_113.id]
	end
	if p_u_113.quantity then
		v_u_15:ListenToChange({ "FishShopPurchaseCount", p_u_113.id }, function(p117)
			-- upvalues: (copy) v_u_116, (copy) p_u_113
			v_u_116.quantity = p_u_113.quantity - p117
		end)
	end
	v_u_30(v_u_67.BuyGrid, v_u_116)
end
function v4.initFishItems(p118)
	-- upvalues: (copy) v_u_98, (copy) v_u_15
	v_u_98(p118 or v_u_15.Data.FishInventory)
end
function v4.addFishItem(p119)
	-- upvalues: (copy) v_u_93
	v_u_93(p119, 1)
end
function v4.removeFishItemByFishUID(p120)
	-- upvalues: (copy) v_u_67
	local v121 = nil
	for v122, v123 in v_u_67.fishItems do
		if v123.uid == p120 then
			v121 = v122
		end
	end
	if v121 then
		v_u_67.fishItems[v121] = nil
		v121:Destroy()
	end
end
function v4.sortFishItems()
	-- upvalues: (copy) v_u_77
	v_u_77()
end
function v4.clearFishModel()
	-- upvalues: (ref) v_u_63
	if v_u_63 then
		v_u_63:Destroy()
		v_u_63 = nil
	end
end
local _ = v_u_18.IsMobile
local v_u_124 = nil
local v125 = {
	["Visible"] = false,
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.55, 0.55)
}
local v126 = v38({})
local v127 = v51({})
local v132 = v35({
	["TextColor3"] = Color3.new(1, 1, 1),
	["Text"] = " Fishing Shop",
	["Size"] = UDim2.fromScale(1, 0.08),
	["TextScaled"] = true,
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	v41({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["BackgroundColor3"] = Color3.fromRGB(66, 66, 66),
		["BackgroundTransparency"] = 0.65,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.2, 0.75),
		v34({
			["AnchorPoint"] = Vector2.new(0, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.03, 0.5),
			["Size"] = UDim2.fromScale(0.155, 0.155),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeXX,
			["Image"] = "http://www.roblox.com/asset/?id=6023565901"
		}),
		v38({
			["Color"] = Color3.fromRGB(255, 255, 255),
			["LineJoinMode"] = Enum.LineJoinMode.Round
		}),
		v35({
			["AnchorPoint"] = Vector2.new(0, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.233, 0.5),
			["Size"] = UDim2.fromScale(0.767, 0.95),
			["TextColor3"] = Color3.fromRGB(255, 255, 255),
			["TextScaled"] = true,
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["AutoLocalize"] = true,
			[v29.CreatedAsync] = function(p128)
				-- upvalues: (copy) v_u_15, (copy) v_u_14
				while task.wait(0.5) do
					local v129 = v_u_15.Data.FishShopRefreshTimestamp - os.time()
					if v129 > 0 then
						local v130 = v_u_14.ToTimeString2(v129, 3):split(" ")
						v130[3] = nil
						p128.Text = table.concat(v130, " ")
					else
						p128.Text = "..."
					end
				end
			end
		})
	}),
	v41({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["BackgroundColor3"] = Color3.fromRGB(66, 66, 66),
		["BackgroundTransparency"] = 0.65,
		["Position"] = UDim2.fromScale(0.725, 0.5),
		["Size"] = UDim2.fromScale(0.2, 0.75),
		v42({
			["Color"] = ColorSequence.new(Color3.fromHex("fff"), Color3.fromHex("c8c8c8")),
			["Rotation"] = 90
		}),
		v38({
			["Color"] = Color3.fromRGB(80, 218, 255),
			["LineJoinMode"] = Enum.LineJoinMode.Round
		}),
		v34({
			["AnchorPoint"] = Vector2.new(0, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.03, 0.5),
			["Size"] = UDim2.fromScale(0.155, 0.155),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeXX,
			["Image"] = "rbxassetid://127856391402369"
		}),
		v35({
			["AnchorPoint"] = Vector2.new(0, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.233, 0.5),
			["Size"] = UDim2.fromScale(0.767, 0.95),
			["TextColor3"] = Color3.fromRGB(80, 218, 255),
			["TextScaled"] = true,
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["Text"] = v_u_67("FishPoints"):With(function(_, p131)
				-- upvalues: (copy) v_u_14
				return v_u_14.FormatNumber(p131)
			end)
		})
	}),
	v39({
		["AnchorPoint"] = Vector2.new(1, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.995, 0),
		["Size"] = UDim2.fromScale(1, 1),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		v34({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Image"] = "http://www.roblox.com/asset/?id=6031094678",
			["Size"] = UDim2.fromScale(0.8, 0.8),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["BackgroundTransparency"] = 1
		}),
		[v29("MouseButton1Down")] = function()
			-- upvalues: (copy) v_u_14, (ref) v_u_124
			v_u_14.PlaySFX("Click", "UISounds")
			v_u_124.Visible = false
		end
	}),
	v50({})
})
local v137 = v41({
	["Visible"] = v_u_67("IsBuyPage"),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.005, 0.09),
	["Size"] = UDim2.fromScale(0.29, 0.9),
	v38({}),
	v51({}),
	v50({
		["Size"] = 0.02
	}),
	v41({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 0.58),
		v33({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.95, 0.95),
			v38({}),
			v51({}),
			v40({
				["AspectType"] = Enum.AspectType.ScaleWithParentSize
			}),
			v50({
				["Size"] = 0.04
			}),
			[v29.Created] = function(p133)
				-- upvalues: (copy) v_u_67, (ref) v_u_60
				v_u_67.ProductModelFrame = p133
				v_u_60 = Instance.new("Camera")
				p133.CurrentCamera = v_u_60
			end
		})
	}),
	v35({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.605),
		["Size"] = UDim2.fromScale(0.95, 0.1),
		["Text"] = v_u_67("ProductName"),
		["RichText"] = true,
		["TextScaled"] = true,
		["AutoLocalize"] = false,
		v38({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual,
			["Color"] = Color3.new(),
			["Thickness"] = 1.5,
			["Transparency"] = 0.5
		})
	}),
	v41({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["Position"] = UDim2.fromScale(0.5, 0.705),
		["Size"] = UDim2.new(0.9, 0, 0, 1)
	}),
	v43({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.73),
		["Size"] = UDim2.fromScale(0.95, 0.17),
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["CanvasSize"] = UDim2.new(),
		["ScrollBarThickness"] = 2,
		["ScrollBarImageTransparency"] = 0.5,
		v35({
			["BackgroundTransparency"] = 1,
			["AutomaticSize"] = Enum.AutomaticSize.XY,
			["Text"] = v_u_67("ProductDescription"),
			["RichText"] = true,
			["AutoLocalize"] = false,
			["FontFace"] = v56,
			["TextScaled"] = true,
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["TextYAlignment"] = Enum.TextYAlignment.Top,
			v48({
				["MaxTextSize"] = 13,
				["MinTextSize"] = 13
			})
		}),
		[v29.Created] = function(p_u_134)
			-- upvalues: (copy) v_u_67
			local function v135()
				-- upvalues: (ref) v_u_67, (copy) p_u_134
				v_u_67.textSize = p_u_134.AbsoluteSize.Y * 0.2
			end
			v_u_67.textSize = p_u_134.AbsoluteSize.Y * 0.2
			p_u_134:GetPropertyChangedSignal("AbsoluteSize"):Connect(v135)
		end
	}),
	v52({
		["AnchorPoint"] = Vector2.new(0.5, 1),
		["Position"] = UDim2.fromScale(0.5, 0.9875),
		["Size"] = UDim2.fromScale(0.95, 0.1),
		["HoverScale"] = 1.02,
		["BackgroundColor3"] = Color3.fromRGB(20, 20, 20),
		["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(80, 218, 255)),
		["GradientRotation"] = 90,
		["Text"] = "Purchase",
		["Callback"] = v99,
		[v29.Created] = function(_, p136)
			-- upvalues: (copy) v_u_67
			v_u_67.PurchaseButton = p136
		end
	})
})
local v143 = v41({
	["Visible"] = v_u_67("IsBuyPage"):With(function(_, p138)
		return not p138
	end),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.005, 0.09),
	["Size"] = UDim2.fromScale(0.29, 0.9),
	v38({}),
	v51({}),
	v50({
		["Size"] = 0.02
	}),
	v41({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 0.58),
		v41({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.95, 0.95),
			v38({}),
			v51({}),
			v40({
				["AspectType"] = Enum.AspectType.ScaleWithParentSize
			}),
			v50({
				["Size"] = 0.04
			}),
			[v29.Created] = function(p139)
				-- upvalues: (copy) v_u_67
				v_u_67.FishModelInSellFrame = p139
			end
		})
	}),
	v35({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.605),
		["Size"] = UDim2.fromScale(0.95, 0.1),
		["Text"] = v_u_67("FishName"),
		["RichText"] = true,
		["TextScaled"] = true,
		["AutoLocalize"] = false,
		v38({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual,
			["Color"] = Color3.new(),
			["Thickness"] = 1.5,
			["Transparency"] = 0.5
		})
	}),
	v41({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["Position"] = UDim2.fromScale(0.5, 0.705),
		["Size"] = UDim2.new(0.9, 0, 0, 1)
	}),
	v43({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.73),
		["Size"] = UDim2.fromScale(0.9, 0.17),
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["CanvasSize"] = UDim2.new(),
		["ScrollBarThickness"] = 2,
		["ScrollBarImageTransparency"] = 0.5,
		v35({
			["BackgroundTransparency"] = 1,
			["AutomaticSize"] = Enum.AutomaticSize.XY,
			["Text"] = v_u_67("FishDescription"),
			["RichText"] = true,
			["AutoLocalize"] = false,
			["FontFace"] = v56,
			["TextScaled"] = true,
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["TextYAlignment"] = Enum.TextYAlignment.Top,
			v48({
				["MaxTextSize"] = 13,
				["MinTextSize"] = 13
			})
		})
	}),
	v52({
		["AnchorPoint"] = Vector2.new(0.5, 1),
		["Position"] = UDim2.fromScale(0.25, 0.9875),
		["Size"] = UDim2.fromScale(0.44999999999999996, 0.075),
		["HoverScale"] = 1.02,
		["GlobalColor3"] = ColorSequence.new(Color3.fromHex("aaff9d"), Color3.fromHex("6bff60")),
		["GradientRotation"] = 90,
		["Text"] = "Sell",
		v41({
			["AnchorPoint"] = Vector2.new(0, 1),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0, -0.1),
			["Size"] = UDim2.fromScale(2, 0.4),
			v44({
				["Padding"] = UDim.new(0.02, 0),
				["FillDirection"] = Enum.FillDirection.Horizontal
			}),
			v35({
				["BackgroundTransparency"] = 1,
				["Size"] = UDim2.fromScale(0.2, 1),
				["Text"] = "Sells for",
				["TextScaled"] = true,
				v38({
					["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual,
					["Color"] = Color3.new(),
					["Thickness"] = 1.5,
					["Transparency"] = 0.5
				})
			}),
			v34({
				["BackgroundTransparency"] = 1,
				["Size"] = UDim2.fromScale(1, 1),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["Image"] = "rbxassetid://127856391402369"
			}),
			v35({
				["AnchorPoint"] = Vector2.new(0.5, 1),
				["BackgroundTransparency"] = 1,
				["AutomaticSize"] = Enum.AutomaticSize.X,
				["Size"] = UDim2.fromScale(0, 1),
				["Text"] = v_u_67("SellsFor"):With(function(_, p140)
					-- upvalues: (copy) v_u_14
					return v_u_14.FormatNumber(p140)
				end),
				["TextScaled"] = true,
				["TextXAlignment"] = Enum.TextXAlignment.Left,
				v38({
					["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual,
					["Color"] = Color3.new(),
					["Thickness"] = 1.5,
					["Transparency"] = 0.5
				})
			})
		}),
		[v29.Created] = function(p141)
			-- upvalues: (copy) v_u_67
			v_u_67.SellButton = p141
		end
	}),
	v52({
		["AnchorPoint"] = Vector2.new(0.5, 1),
		["Position"] = UDim2.fromScale(0.75, 0.9875),
		["Size"] = UDim2.fromScale(0.44999999999999996, 0.075),
		["HoverScale"] = 1.02,
		["GlobalColor3"] = ColorSequence.new(Color3.fromHex("a9ecff"), Color3.fromHex("3e5bff")),
		["GradientRotation"] = 90,
		["Text"] = "Sell All",
		[v29.Created] = function(p142)
			-- upvalues: (copy) v_u_67
			v_u_67.SellAllButton = p142
		end
	})
})
local v150 = v41({
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.995, 0.09),
	["Size"] = UDim2.fromScale(0.69, 0.9),
	v52({
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Size"] = UDim2.fromScale(0.495, 0.05),
		["Text"] = "Buy",
		["GlobalColor3"] = v_u_67("IsBuyPage"):With(function(_, p144)
			if p144 then
				return ColorSequence.new(Color3.fromHex("aaffff"), Color3.fromHex("50daff"))
			else
				return Color3.new(1, 1, 1)
			end
		end),
		["HoverScale"] = 1,
		["Callback"] = function()
			-- upvalues: (copy) v_u_67
			v_u_67.IsBuyPage = true
		end
	}),
	v52({
		["AnchorPoint"] = Vector2.new(1, 0),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Position"] = UDim2.fromScale(1, 0),
		["Size"] = UDim2.fromScale(0.495, 0.05),
		["Text"] = "Sell",
		["GlobalColor3"] = v_u_67("IsBuyPage"):With(function(_, p145)
			if p145 then
				return Color3.new(1, 1, 1)
			else
				return ColorSequence.new(Color3.fromHex("aaffff"), Color3.fromHex("50daff"))
			end
		end),
		["HoverScale"] = 1,
		["Callback"] = function()
			-- upvalues: (copy) v_u_67
			v_u_67.IsBuyPage = false
		end
	}),
	v41({
		["Visible"] = v_u_67("IsBuyPage"):With(function(_, p146)
			return p146
		end),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Position"] = UDim2.fromScale(0, 0.065),
		["Size"] = UDim2.fromScale(1, 0.935),
		v38({}),
		v51({}),
		v41({
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.8,
			["Size"] = UDim2.fromScale(1, 1),
			v42({
				["Color"] = ColorSequence.new(Color3.fromHex("fff")),
				["Transparency"] = NumberSequence.new(1, 0)
			})
		}),
		v43({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.99, 0.98),
			["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
			["CanvasSize"] = UDim2.new(),
			["ScrollBarThickness"] = 0,
			["PaddingAllOffset"] = 2,
			v44({
				["Padding"] = UDim.new(0.015, 0),
				["FillDirection"] = Enum.FillDirection.Horizontal,
				["Wraps"] = true,
				["SortOrder"] = Enum.SortOrder.LayoutOrder
			}),
			v35({
				["BackgroundTransparency"] = 1,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(1, 0.2),
				["TextScaled"] = true,
				["LayoutOrder"] = 9999,
				["Text"] = "[ Coming Soon ]"
			}),
			[v29.Created] = function(p147)
				-- upvalues: (copy) v_u_67
				v_u_67.BuyGrid = p147
			end
		}),
		v50({
			["Size"] = 0.02
		})
	}),
	v41({
		["Visible"] = v_u_67("IsBuyPage"):With(function(_, p148)
			return not p148
		end),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Position"] = UDim2.fromScale(0, 0.065),
		["Size"] = UDim2.fromScale(1, 0.935),
		v38({}),
		v51({}),
		v41({
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.8,
			["Size"] = UDim2.fromScale(1, 1),
			v42({
				["Color"] = ColorSequence.new(Color3.fromHex("fff")),
				["Transparency"] = NumberSequence.new(1, 0)
			})
		}),
		v43({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.99, 0.98),
			["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
			["CanvasSize"] = UDim2.new(),
			["ScrollBarThickness"] = 0,
			v44({
				["FillDirection"] = Enum.FillDirection.Horizontal,
				["Wraps"] = true,
				["SortOrder"] = Enum.SortOrder.LayoutOrder
			}),
			[v29.Created] = function(p149)
				-- upvalues: (copy) v_u_67
				v_u_67.SellGrid = p149
			end
		}),
		v50({
			["Size"] = 0.02
		})
	})
})
local v151 = {
	["Selectable"] = false,
	["AutoButtonColor"] = false,
	["Size"] = UDim2.fromScale(1, 1)
}
local v_u_152 = "sellConfirmTransparency"
local v_u_153 = 0.6
v151.BackgroundTransparency = v_u_67("sellConfirmTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_152, (copy) v_u_153
	local v154 = v_u_67[v_u_152]
	if v_u_153 then
		local v155 = v_u_153
		v154 = math.lerp(v155, 1, v154)
	end
	return v154
end)
v151.ZIndex = 5
v151.Visible = v_u_67("sellConfirmTransparency"):With(function(_, p156)
	return p156 < 1
end)
__set_list(v151, 1, {v45({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Size"] = UDim2.fromScale(1, 1),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["GroupTransparency"] = v_u_67("sellConfirmTransparency"),
	v32({
		["Scale"] = v_u_67("purchaseScale")
	}),
	v49({
		["Size"] = UDim2.fromScale(0.6, 0.56),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["HeaderText"] = "Sell Confirm",
		["YesButtonText"] = "Sell",
		["NoButtonText"] = "Cancel",
		[v29.Created] = function(p157)
			-- upvalues: (copy) v_u_67
			v_u_67.sellConfirmFrame = p157
		end
	})
})})
local v158 = v39(v151)
local v159 = {
	["Selectable"] = false,
	["AutoButtonColor"] = false,
	["Size"] = UDim2.fromScale(1, 1)
}
local v_u_160 = "purchaseTransparency"
local v_u_161 = 0.6
v159.BackgroundTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_160, (copy) v_u_161
	local v162 = v_u_67[v_u_160]
	if v_u_161 then
		local v163 = v_u_161
		v162 = math.lerp(v163, 1, v162)
	end
	return v162
end)
v159.ZIndex = 5
v159.Visible = v_u_67("purchaseTransparency"):With(function(_, p164)
	return p164 < 1
end)
local v165 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.2,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.6, 0.56)
}
local v166 = v32({
	["Scale"] = v_u_67("purchaseScale")
})
local v167 = {}
local v_u_168 = "purchaseTransparency"
local v_u_169 = nil
v167.Transparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_168, (copy) v_u_169
	local v170 = v_u_67[v_u_168]
	if v_u_169 then
		local v171 = v_u_169
		v170 = math.lerp(v171, 1, v170)
	end
	return v170
end)
local v172 = v38(v167)
local v173 = {
	["Size"] = 0.055
}
local v_u_174 = "purchaseTransparency"
local v_u_175 = nil
v173.Transparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_174, (copy) v_u_175
	local v176 = v_u_67[v_u_174]
	if v_u_175 then
		local v177 = v_u_175
		v176 = math.lerp(v177, 1, v176)
	end
	return v176
end)
local v178 = v50(v173)
local v179 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0),
	["Size"] = UDim2.fromScale(0.8, 0.115),
	["Text"] = "Confirm Purchase",
	["TextScaled"] = true
}
local v_u_180 = "purchaseTransparency"
local v_u_181 = nil
v179.TextTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_180, (copy) v_u_181
	local v182 = v_u_67[v_u_180]
	if v_u_181 then
		local v183 = v_u_181
		v182 = math.lerp(v183, 1, v182)
	end
	return v182
end)
local v184 = v35(v179)
local v185 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["Position"] = UDim2.fromScale(1, 0),
	["Size"] = UDim2.fromScale(0.12, 0.12),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["ImageTransparency"] = 1,
	["BackgroundTransparency"] = 1
}
local v186 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.7, 0.7),
	["Image"] = "rbxassetid://6031094678"
}
local v_u_187 = "purchaseTransparency"
local v_u_188 = nil
v186.ImageTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_187, (copy) v_u_188
	local v189 = v_u_67[v_u_187]
	if v_u_188 then
		local v190 = v_u_188
		v189 = math.lerp(v190, 1, v189)
	end
	return v189
end)
__set_list(v185, 1, {(v34(v186))})
v185[v29("MouseButton1Click")] = v_u_101
local v191 = v39(v185)
local v192 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5)
}
local v_u_193 = "purchaseTransparency"
local v_u_194 = nil
v192.BackgroundTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_193, (copy) v_u_194
	local v195 = v_u_67[v_u_193]
	if v_u_194 then
		local v196 = v_u_194
		v195 = math.lerp(v196, 1, v195)
	end
	return v195
end)
v192.BackgroundColor3 = Color3.new(1, 1, 1)
v192.Position = UDim2.fromScale(0.5, 0.12)
v192.Size = UDim2.new(0.95, 0, 0, 1)
__set_list(v192, 1, {v42({
	["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
})})
local v197 = v41(v192)
local v198 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.03, 0.15),
	["Size"] = UDim2.fromScale(0.445, 0.81)
}
local v199 = {
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["BackgroundColor3"] = Color3.new()
}
local v_u_200 = "purchaseTransparency"
local v_u_201 = 0.7
v199.BackgroundTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_200, (copy) v_u_201
	local v202 = v_u_67[v_u_200]
	if v_u_201 then
		local v203 = v_u_201
		v202 = math.lerp(v203, 1, v202)
	end
	return v202
end)
v199.Position = UDim2.fromScale(0.05, 0.5)
v199.Size = UDim2.fromScale(1, 1)
v199.SizeConstraint = Enum.SizeConstraint.RelativeYY
local v_u_204 = "purchaseTransparency"
local v_u_205 = nil
v199.ImageTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_204, (copy) v_u_205
	local v206 = v_u_67[v_u_204]
	if v_u_205 then
		local v207 = v_u_205
		v206 = math.lerp(v207, 1, v206)
	end
	return v206
end)
local v210 = v41({
	["AnchorPoint"] = Vector2.new(0, 1),
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 0.15),
	["Position"] = UDim2.fromScale(0, 1),
	v35({
		["Size"] = UDim2.fromScale(1, 1),
		["TextScaled"] = true,
		["Visible"] = false,
		["BackgroundTransparency"] = 1,
		["Text"] = v_u_67("watchingIndex"):With(function(_, p208)
			-- upvalues: (copy) v_u_67
			local v209 = v_u_67.sellingItems[p208]
			return not v209 and "[INVALID_PRODUCT]" or (v209.displayName or v209.id)
		end)
	})
})
local v211 = {
	["Size"] = 0.055
}
local v_u_212 = "purchaseTransparency"
local v_u_213 = nil
v211.Transparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_212, (copy) v_u_213
	local v214 = v_u_67[v_u_212]
	if v_u_213 then
		local v215 = v_u_213
		v214 = math.lerp(v215, 1, v214)
	end
	return v214
end)
local v216 = v50(v211)
local v217 = {}
local v_u_218 = "purchaseTransparency"
local v_u_219 = nil
v217.Transparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_218, (copy) v_u_219
	local v220 = v_u_67[v_u_218]
	if v_u_219 then
		local v221 = v_u_219
		v220 = math.lerp(v221, 1, v220)
	end
	return v220
end)
local v222 = v51(v217)
local v223 = {}
local v_u_224 = "purchaseTransparency"
local v_u_225 = nil
v223.Transparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_224, (copy) v_u_225
	local v226 = v_u_67[v_u_224]
	if v_u_225 then
		local v227 = v_u_225
		v226 = math.lerp(v227, 1, v226)
	end
	return v226
end)
__set_list(v199, 1, {v210, v216, v222, (v38(v223))})
v199[v29.CreatedAsync] = function(p_u_228)
	-- upvalues: (copy) v_u_67, (copy) v_u_11
	local v_u_229 = nil
	local v_u_230 = Instance.new("Camera", p_u_228)
	p_u_228.CurrentCamera = v_u_230
	local function v237()
		-- upvalues: (ref) v_u_229, (ref) v_u_67, (ref) v_u_11, (copy) p_u_228, (copy) v_u_230
		if v_u_229 then
			v_u_229:Destroy()
			v_u_229 = nil
		end
		local v231 = v_u_67.sellingItems[v_u_67.watchingIndex]
		if v231 then
			local v232 = v_u_11:WaitForChild(v231.modelName):Clone()
			local v233
			if v232:IsA("Model") then
				v233 = v232:GetExtentsSize()
			else
				v233 = v232.Size
			end
			v232:PivotTo(CFrame.new())
			v232.Parent = p_u_228
			v_u_229 = v232
			local v234 = v_u_230
			local v235 = CFrame.lookAt
			local v236 = v233.Magnitude + 1
			v234.CFrame = v235(Vector3.new(0, 0, v236), Vector3.new(0, 0, 0))
		end
	end
	v237()
	v_u_67("watchingIndex"):Observe(v237)
end
__set_list(v198, 1, {v33(v199)})
local v238 = v41(v198)
local v239 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.97, 0.15),
	["Size"] = UDim2.fromScale(0.445, 0.81)
}
local v240 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5)
}
local v_u_241 = "purchaseTransparency"
local v_u_242 = 0.7
v240.BackgroundTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_241, (copy) v_u_242
	local v243 = v_u_67[v_u_241]
	if v_u_242 then
		local v244 = v_u_242
		v243 = math.lerp(v244, 1, v243)
	end
	return v243
end)
v240.Position = UDim2.fromScale(0.5, 0.3)
v240.Size = UDim2.fromScale(0.5, 0.2)
local v245 = {
	["Size"] = UDim2.fromScale(1, 1),
	["PlaceholderText"] = "Amount",
	["Text"] = v_u_67("purchaseAmount"),
	["TextScaled"] = true
}
local v_u_246 = "purchaseTransparency"
local v_u_247 = nil
v245.TextTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_246, (copy) v_u_247
	local v248 = v_u_67[v_u_246]
	if v_u_247 then
		local v249 = v_u_247
		v248 = math.lerp(v249, 1, v248)
	end
	return v248
end)
v245.AutoLocalize = false
v245.TextEditable = v_u_67("isPurchasing"):With(function(_, p250)
	return not p250
end)
__set_list(v245, 1, {(v47({
	["PaddingLeft"] = UDim.new(0.1, 0),
	["PaddingRight"] = UDim.new(0.1, 0),
	["PaddingTop"] = UDim.new(0.1, 0),
	["PaddingBottom"] = UDim.new(0.1, 0)
}))})
v245[v29("FocusLost")] = function(p251)
	-- upvalues: (copy) v_u_67, (copy) v_u_64, (copy) v_u_12, (copy) v_u_14
	if v_u_67.isPurchasing then
		v_u_67.purchaseAmount = v_u_67.purchaseAmount
	else
		local v252 = v_u_67.sellingItems[v_u_67.watchingIndex]
		local v253 = v_u_64[v_u_67.watchingIndex]
		if v252 and v253 then
			if p251.Text == "" then
				v_u_67.purchaseAmount = 1
				return
			end
			local v254 = p251.Text
			local v255 = tonumber(v254)
			if v_u_12.integer(v255) then
				local v256 = v_u_67
				local v257 = v253.quantity
				local v258 = math.min(v257, 1000)
				v256.purchaseAmount = math.clamp(v255, 1, v258)
				return
			end
			v_u_67.purchaseAmount = v_u_67.purchaseAmount
			v_u_14.Notify("Incorrect Amount", "Please enter the correct number.", 5, "Warn")
		end
	end
end
local v259 = v37(v245)
local v260 = v39({
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 0.4,
	["ZIndex"] = 10,
	["AutoButtonColor"] = false,
	["Visible"] = v_u_67("isPurchasing")
})
local v261 = {}
local v_u_262 = "purchaseTransparency"
local v_u_263 = 0.5
v261.Transparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_262, (copy) v_u_263
	local v264 = v_u_67[v_u_262]
	if v_u_263 then
		local v265 = v_u_263
		v264 = math.lerp(v265, 1, v264)
	end
	return v264
end)
local v266 = v38(v261)
local v267 = {}
local v_u_268 = "purchaseTransparency"
local v_u_269 = nil
v267.Transparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_268, (copy) v_u_269
	local v270 = v_u_67[v_u_268]
	if v_u_269 then
		local v271 = v_u_269
		v270 = math.lerp(v271, 1, v270)
	end
	return v270
end)
local v272 = v50(v267)
local v273 = {}
local v_u_274 = "purchaseTransparency"
local v_u_275 = nil
v273.Transparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_274, (copy) v_u_275
	local v276 = v_u_67[v_u_274]
	if v_u_275 then
		local v277 = v_u_275
		v276 = math.lerp(v277, 1, v276)
	end
	return v276
end)
__set_list(v240, 1, {v259, v260, v266, v272, v51(v273)})
local v278 = v41(v240)
local v279 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(1, 0.125),
	["FontFace"] = Font.new(v_u_18.FontDefault.Family, Enum.FontWeight.Regular)
}
local v_u_280 = "purchaseTransparency"
local v_u_281 = nil
v279.TextTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_280, (copy) v_u_281
	local v282 = v_u_67[v_u_280]
	if v_u_281 then
		local v283 = v_u_281
		v282 = math.lerp(v283, 1, v282)
	end
	return v282
end)
v279.AutoLocalize = false
v279.TextScaled = true
v279.Text = v_u_67("purchaseAmount,watchingIndex"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_64, (copy) v_u_14
	local v284 = v_u_67.sellingItems[v_u_67.watchingIndex]
	local v285 = v_u_64[v_u_67.watchingIndex]
	return not (v284 and v285) and "[Invalid_Amount]" or (v284.quantity and v284.quantity <= 0 and "[ Sold Out ]" or ("%* / %*"):format(v_u_14.FormatNumber(v_u_67.purchaseAmount), v284.quantity and v_u_14.FormatNumber(v285.quantity) or "1,000"))
end)
local v286 = v35(v279)
local v288 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.65,
	["BackgroundColor3"] = Color3.fromRGB(76, 76, 76),
	["Position"] = UDim2.fromScale(0.5, 0.7),
	["Size"] = UDim2.fromScale(0.9, 0.175),
	["Text"] = "",
	["AutoLocalize"] = false,
	["Processing"] = v_u_67("isPurchasing"),
	["GlobalColor3"] = ColorSequence.new(Color3.fromRGB(80, 218, 255)),
	["Callback"] = function()
		-- upvalues: (ref) v_u_57, (copy) v_u_67
		if not v_u_57 then
			v_u_57 = true
			local v287 = v_u_67.sellingItems[v_u_67.watchingIndex]
			if v287 and v_u_67.FishPoints >= v287.price * v_u_67.purchaseAmount then
				v_u_67.isPurchasing = true
				v_u_67.processPurchase({
					["id"] = v287.id,
					["amount"] = v_u_67.purchaseAmount
				})
			end
		end
	end
}
local v289 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.9, 0.8),
	["BackgroundTransparency"] = 1
}
local v292 = v44({
	["FillDirection"] = Enum.FillDirection.Horizontal,
	["HorizontalAlignment"] = Enum.HorizontalAlignment.Center,
	["VerticalAlignment"] = Enum.VerticalAlignment.Center,
	[v29.CreatedAsync] = function(p_u_290)
		local function v291()
			-- upvalues: (copy) p_u_290
			p_u_290.Padding = UDim.new(0, p_u_290.Parent.AbsoluteSize.Y * 0.2)
		end
		repeat
			task.wait()
		until p_u_290.Parent
		if p_u_290.Parent then
			p_u_290.Padding = UDim.new(0, p_u_290.Parent.AbsoluteSize.Y * 0.2)
			p_u_290.Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(v291)
		end
	end
})
local v293 = {
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(0.7, 0.7),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY
}
local v_u_294 = "purchaseTransparency"
local v_u_295 = nil
v293.ImageTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_294, (copy) v_u_295
	local v296 = v_u_67[v_u_294]
	if v_u_295 then
		local v297 = v_u_295
		v296 = math.lerp(v297, 1, v296)
	end
	return v296
end)
v293.Image = "rbxassetid://127856391402369"
local v298 = v34(v293)
local v299 = {
	["AutomaticSize"] = Enum.AutomaticSize.X,
	["Position"] = UDim2.fromScale(0.25, 0),
	["Size"] = UDim2.fromScale(0, 1),
	["TextScaled"] = true,
	["BackgroundTransparency"] = 1,
	["AutoLocalize"] = false
}
local v_u_300 = "purchaseTransparency"
local v_u_301 = nil
v299.TextTransparency = v_u_67("purchaseTransparency"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_300, (copy) v_u_301
	local v302 = v_u_67[v_u_300]
	if v_u_301 then
		local v303 = v_u_301
		v302 = math.lerp(v303, 1, v302)
	end
	return v302
end)
v299.TextColor3 = Color3.fromRGB(80, 218, 255)
v299.Text = v_u_67("watchingIndex,purchaseAmount"):With(function()
	-- upvalues: (copy) v_u_67, (copy) v_u_14
	local v304 = v_u_67.sellingItems[v_u_67.watchingIndex]
	return not v304 and "[Invalid_Amount]" or v_u_14.FormatNumber(v_u_67.purchaseAmount * v304.price)
end)
__set_list(v299, 1, {v46({
	["FlexMode"] = Enum.UIFlexMode.Shrink
})})
__set_list(v289, 1, {v292, v298, v35(v299)})
__set_list(v288, 1, {v41(v289)})
__set_list(v239, 1, {v278, v286, v52(v288)})
__set_list(v165, 1, {v166, v172, v178, v184, v191, v197, v238, v41(v239)})
__set_list(v159, 1, {v41(v165)})
__set_list(v125, 1, {v126, v127, v132, v137, v143, v150, v158, v39(v159)})
v_u_124 = v41(v125)
v_u_30(v_u_18.MainInterface, v_u_124)
v28.AddObject("Window", v_u_124)
v4.Window = v_u_124
v4.Store = v_u_67
v4.Item = v_u_53
v4.FishFrame = v_u_54
v_u_67("isPurchasing"):Observe(function()
	-- upvalues: (copy) v_u_67, (ref) v_u_57
	if not v_u_67.isPurchasing then
		v_u_57 = false
	end
end)
return v4
