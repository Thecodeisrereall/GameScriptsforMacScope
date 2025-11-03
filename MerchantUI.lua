-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
game:GetService("Players")
local v_u_1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Modules")
local v_u_3 = require(v2:WaitForChild("Utility"))
local v4 = v2:WaitForChild("UI")
local v5 = v4:WaitForChild("Components")
local v6 = require(v4:WaitForChild("Quad"))
local v7 = require(v5:WaitForChild("TextButton"))
local v8 = {}
local _ = v6.Lang
local _ = v6.Round
local v9 = v6.Class
local v_u_10 = v6.Mount
local v_u_11 = v6.Store
local v12 = v6.Event
local _ = v6.Tween
local _ = v6.Signal
local v13 = v9("TextLabel")
local v14 = v9("CanvasGroup")
local v15 = v9("ImageLabel")
local v16 = v9(v7)
local v17 = v9("UIStroke")
local v18 = v9("UIAspectRatioConstraint")
local v19 = v9("Frame")
local v20 = v9("ViewportFrame")
local v21 = v9("UIGradient")
local v22 = v9("UITextSizeConstraint")
local v23 = v9("TextBox")
local v24 = v9("ImageButton")
local v25 = v9("UIListLayout")
local v26 = v9(v5:WaitForChild("Corner"))
local v27 = v9(v5:WaitForChild("Shadow"))
local v_u_28 = v9(script:WaitForChild("Item"))
local v_u_29 = v_u_11.GetStore("Merchant")
local v_u_30 = {
	["Coin"] = ColorSequence.new(Color3.fromHex("ffffb3"), Color3.fromHex("ffbd54")),
	["Point"] = ColorSequence.new(Color3.fromHex("d3a7ff"), Color3.fromHex("ac4eff"))
}
local v_u_31 = ColorSequence.new(Color3.fromRGB(170, 255, 157), Color3.fromRGB(107, 255, 96))
local v_u_32 = ColorSequence.new(Color3.fromRGB(255, 172, 223), Color3.fromRGB(255, 83, 86))
v_u_29.ProductName = "Gaejook"
v_u_29.ProductRarity = "Epic"
v_u_29.ProductRarityColor = Color3.new(1, 1, 1)
v_u_29.ProductDescription = ("Gaejook "):rep(10)
v_u_29.PurchaseAmount = 0
v_u_29.ProductPrice = 100
v_u_29.PurchaseName = "Coin"
v_u_29.ShopName = "Travelling Merchant"
v_u_29.PurchaseColor = v_u_30.Coin
v_u_29.MaxStock = 25
v_u_29.StockLeft = 0
v_u_29.MaxPurchaseLimit = (1 / 0)
v_u_29.ProductType = "Item"
v13.TextColor3 = Color3.new(1, 1, 1)
v13.FontFace = v6.FontBold
v13.BorderSizePixel = 0
v13.BackgroundColor3 = Color3.new()
v14.BackgroundColor3 = Color3.new()
v14.BorderSizePixel = 0
v15.BackgroundColor3 = Color3.new()
v15.BorderSizePixel = 0
v17.Color = Color3.new(1, 1, 1)
v17.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v17.Thickness = 1.5
v17.Transparency = 0.5
v25.SortOrder = Enum.SortOrder.LayoutOrder
v19.BackgroundColor3 = Color3.new()
v19.BorderSizePixel = 0
local v33 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.2, 0.1),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
local v_u_34 = nil
local v35 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.5),
	["Visible"] = false
}
local v36 = {
	["TextColor3"] = Color3.new(1, 1, 1),
	["Text"] = v_u_29("ShopName"),
	["Size"] = UDim2.fromScale(1, 0.08),
	["TextScaled"] = true,
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65
}
local v37 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.95, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v15({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1
	}),
	[v12("MouseButton1Down")] = function()
		-- upvalues: (copy) v_u_3, (ref) v_u_34
		v_u_3.PlaySFX("Click", "UISounds")
		v_u_34:SetAttribute("ForceOpen", nil)
		v_u_34.Visible = false
	end
}
__set_list(v36, 1, {v24(v37), v26({})})
local v38 = v13(v36)
local v39 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.5, 0.1),
	["Size"] = UDim2.fromScale(0.99, 0.71)
}
local v53 = {
	["Ambient"] = Color3.new(1, 1, 1),
	["LightColor"] = Color3.new(1, 1, 1),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.01, 0.028),
	["Size"] = UDim2.fromScale(0.231, 0.644),
	v13("MerchantViewportAsset")({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.9),
		["BackgroundColor3"] = Color3.fromRGB(58, 58, 58),
		["BackgroundTransparency"] = 0.8,
		["Size"] = UDim2.fromScale(0.8, 0.1),
		["FontFace"] = v6.FontDefault,
		["TextScaled"] = true,
		["Text"] = v_u_29("MaxStock,StockLeft"):With(function()
			-- upvalues: (copy) v_u_29
			return ("[ Stock : %*/%* ]"):format(v_u_29.StockLeft, v_u_29.MaxStock)
		end),
		v17({ v21({
				["Rotation"] = 90,
				["Color"] = v_u_29("StockLeft"):With(function(_, p40)
					-- upvalues: (copy) v_u_32, (copy) v_u_31
					if p40 <= 0 then
						return v_u_32
					else
						return v_u_31
					end
				end)
			}) }),
		v21({
			["Rotation"] = 90,
			["Color"] = v_u_29("StockLeft"):With(function(_, p41)
				-- upvalues: (copy) v_u_32, (copy) v_u_31
				if p41 <= 0 then
					return v_u_32
				else
					return v_u_31
				end
			end)
		}),
		v26({ v21({
				["Rotation"] = 90,
				["Color"] = v_u_29("StockLeft"):With(function(_, p42)
					-- upvalues: (copy) v_u_32, (copy) v_u_31
					if p42 <= 0 then
						return v_u_32
					else
						return v_u_31
					end
				end)
			}) }),
		v27({})
	}),
	v19("MerchantViewportAsset")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 2,
		v19({
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromOffset(0, 1),
			["Size"] = UDim2.new(1, 0, 0, 1),
			v21({
				["Transparency"] = v33
			})
		}),
		v19({
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["AnchorPoint"] = Vector2.new(0, 1),
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = UDim2.new(1, 0, 0, 1),
			v21({
				["Transparency"] = v33
			})
		})
	}),
	[v12.CreatedAsync] = function(p_u_43)
		-- upvalues: (copy) v_u_29, (copy) v_u_11, (copy) v_u_1
		local v_u_44 = Instance.new("Camera", p_u_43)
		p_u_43.CurrentCamera = v_u_44
		local v_u_45 = nil
		v_u_29("ProductModel"):Observe(function(p46)
			-- upvalues: (ref) v_u_11, (copy) p_u_43, (copy) v_u_44, (ref) v_u_45, (ref) v_u_1
			local v47 = v_u_11.GetObjects("MerchantViewportAsset")
			for _, v48 in p_u_43:GetChildren() do
				if v48 ~= v_u_44 and not table.find(v47, v48) then
					v48:Destroy()
				end
			end
			if v_u_45 then
				v_u_45:Disconnect()
			end
			if p46 then
				local v_u_49 = p46:Clone()
				local v_u_50 = 0
				v_u_49.Parent = p_u_43
				if p46:IsA("Model") then
					v_u_44.CFrame = CFrame.lookAt((Vector3.new(0, 0.5, 1)).Unit * (p46:GetExtentsSize().Magnitude + 0.5), Vector3.new(0, 0, 0))
					v_u_45 = v_u_1.RenderStepped:Connect(function(p51)
						-- upvalues: (ref) v_u_50, (copy) v_u_49
						v_u_50 = v_u_50 + p51 * 100
						if v_u_50 > 360 then
							v_u_50 = 0
						end
						local v52 = v_u_50
						v_u_49:PivotTo(CFrame.Angles(0, math.rad(v52), 0))
					end)
				end
			end
		end)
	end
}
__set_list(v39, 1, {v20(v53), v19({
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.25, 0.029),
	["Size"] = UDim2.fromScale(0.74, 0.644),
	v13({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.02),
		["Size"] = UDim2.fromScale(0.97, 0.12),
		["TextScaled"] = true,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["Text"] = v_u_29("ProductName,ProductRarity"):With(function()
			-- upvalues: (copy) v_u_29
			return ("%* | %*"):format(v_u_29.ProductName, v_u_29.ProductRarity)
		end)
	}),
	v13({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.57),
		["Size"] = UDim2.fromScale(0.97, 0.8),
		["FontFace"] = v6.FontDefault,
		["RichText"] = true,
		["Text"] = v_u_29("ProductDescription"),
		["TextScaled"] = true,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextYAlignment"] = Enum.TextYAlignment.Top,
		v22({
			["MaxTextSize"] = 15,
			["MinTextSize"] = 1
		})
	}),
	v19({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 2,
		v19({
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromOffset(0, 1),
			["Size"] = UDim2.new(1, 0, 0, 1),
			v21({
				["Transparency"] = v33
			})
		}),
		v19({
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["AnchorPoint"] = Vector2.new(0, 1),
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = UDim2.new(1, 0, 0, 1),
			v21({
				["Transparency"] = v33
			})
		})
	})
}), v16({
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.6,
	["Position"] = UDim2.fromScale(0.01, 0.82),
	["Size"] = UDim2.fromScale(0.5, 0.15),
	["Text"] = "Purchase",
	["HoverScale"] = 1,
	[v12.Created] = function(p54)
		-- upvalues: (copy) v_u_29
		v_u_29.PurchaseButton = p54
	end
}), v23({
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.01, 0.705),
	["Size"] = UDim2.fromScale(0.4, 0.08),
	["FontFace"] = v6.FontDefault,
	["PlaceholderText"] = "Purchase Amount",
	["Text"] = "",
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	[v12("Changed")] = function(p55, p56)
		-- upvalues: (copy) v_u_3, (copy) v_u_29
		if p56 == "Text" and p55.Text ~= "" then
			local v57 = v_u_3.VaildateNumber
			local v58 = #p55.Text > 0 and (p55.Text or "0") or "0"
			local v59 = v_u_29.StockLeft
			local v60 = v_u_29.MaxPurchaseLimit or (1 / 0)
			local v61, v62 = v57(v58, (math.min(v59, v60)))
			if v61 then
				v_u_29.PurchaseAmount = v62
				return
			end
			p55.Text = v_u_29.PurchaseAmount
		end
	end,
	[v12.CreatedAsync] = function(p_u_63)
		-- upvalues: (copy) v_u_29
		v_u_29("ProductName"):Observe(function()
			-- upvalues: (copy) p_u_63
			p_u_63.Text = "1"
		end)
	end,
	v27({}),
	v26({}),
	v17({})
}), v13({
	["BackgroundColor3"] = Color3.fromRGB(58, 58, 58),
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.42, 0.705),
	["Size"] = UDim2.fromScale(0.3, 0.08),
	["FontFace"] = v6.FontDefault,
	["TextScaled"] = true,
	["Text"] = v_u_29("PurchaseAmount,ProductPrice,PurchaseName"):With(function()
		-- upvalues: (copy) v_u_29
		return ("x%* %*(s) In Total"):format(v_u_29.ProductPrice * v_u_29.PurchaseAmount, v_u_29.PurchaseName)
	end),
	v17({ v21({
			["Rotation"] = 90,
			["Color"] = v_u_29("PurchaseColor,PurchaseName"):With(function()
				-- upvalues: (copy) v_u_30, (copy) v_u_29
				if v_u_30[v_u_29.PurchaseName] then
					return v_u_30[v_u_29.PurchaseName]
				else
					return v_u_29.PurchaseColor
				end
			end)
		}) }),
	v21({
		["Rotation"] = 90,
		["Color"] = v_u_29("PurchaseColor,PurchaseName"):With(function()
			-- upvalues: (copy) v_u_30, (copy) v_u_29
			if v_u_30[v_u_29.PurchaseName] then
				return v_u_30[v_u_29.PurchaseName]
			else
				return v_u_29.PurchaseColor
			end
		end)
	}),
	v26({ v21({
			["Rotation"] = 90,
			["Color"] = v_u_29("PurchaseColor,PurchaseName"):With(function()
				-- upvalues: (copy) v_u_30, (copy) v_u_29
				if v_u_30[v_u_29.PurchaseName] then
					return v_u_30[v_u_29.PurchaseName]
				else
					return v_u_29.PurchaseColor
				end
			end)
		}) }),
	v27({})
}), v15({
	["Position"] = UDim2.fromScale(0.895, 0.705),
	["Size"] = UDim2.fromScale(0.095, 0.265),
	["Image"] = "http://www.roblox.com/asset/?id=6022668911",
	["BackgroundTransparency"] = 1
}), v26({
	["Size"] = 0.023
}), v27({}), v17({})})
local v64 = v19(v39)
local v65 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.5, 0.83),
	["Size"] = UDim2.fromScale(0.99, 0.16)
}
local v67 = {
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1,
	v25({
		["FillDirection"] = Enum.FillDirection.Horizontal
	}),
	[v12.Created] = function(p66)
		-- upvalues: (copy) v_u_29
		v_u_29.ProductItemList = p66
	end
}
__set_list(v65, 1, {v19(v67), v17({}), v27({}), v26({
	["Size"] = 0.1
})})
__set_list(v35, 1, {v38, v64, v19(v65), v27({}), v17({}), v18({
	["AspectRatio"] = 2.2
})})
v_u_34 = v19(v35)
v_u_11.AddObject("Window", v_u_34)
v_u_10(v6.MainInterface, v_u_34)
function v8.ClearProducts(_)
	-- upvalues: (copy) v_u_29
	for _, v68 in ipairs(v_u_29.ProductItemList:GetChildren()) do
		if v68:IsA("Frame") then
			v68:Destroy()
		end
	end
end
function v8.AddProduct(_, p69, p70, p71, p72)
	-- upvalues: (copy) v_u_28, (copy) v_u_10, (copy) v_u_29
	local v73 = v_u_28({
		["Name"] = p69,
		["Tier"] = p70,
		["Index"] = p71,
		["Callback"] = p72
	})
	v_u_10(v_u_29.ProductItemList, v73)
	return v73
end
v8.Window = v_u_34
v8.Store = v_u_29
return v8
