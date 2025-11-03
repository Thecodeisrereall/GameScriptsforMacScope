-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v3 = game:GetService("ReplicatedStorage"):WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Utility"))
local v5 = v3:WaitForChild("UI")
local v6 = v5:WaitForChild("Components")
local v7 = require(v5:WaitForChild("Quad"))
local v8 = require(v6:WaitForChild("TextButton"))
local v9 = require(v6:WaitForChild("WarningFrame"))
local v_u_10 = v_u_4.Replica.WaitForReplica(v1.LocalPlayer)
local v11 = {}
local v_u_12 = {}
local _ = v7.Lang
local _ = v7.Round
local v13 = v7.Class
local v_u_14 = v7.Mount
local v15 = v7.Store
local v16 = v7.Event
local _ = v7.Tween
local _ = v7.Signal
local v17 = v13("TextLabel")
local v18 = v13("CanvasGroup")
local v19 = v13("ImageLabel")
local v20 = v13(v8)
local v21 = v13("UIStroke")
local v22 = v13("UIAspectRatioConstraint")
local v23 = v13("Frame")
local v24 = v13("ViewportFrame")
local v25 = v13("UIGradient")
local v26 = v13("UITextSizeConstraint")
local v27 = v13("TextBox")
local v28 = v13("ImageButton")
local v29 = v13("UIListLayout")
local v30 = v13("ScrollingFrame")
local v31 = v13(v6:WaitForChild("Corner"))
local v32 = v13(v6:WaitForChild("Shadow"))
local v_u_33 = v13(script:WaitForChild("Item"))
local v34 = v13(v9)
local v_u_35 = v15.GetStore("Exchange")
v_u_35.ProductName = "None"
v_u_35.DisplayName = "None"
v_u_35.ProductDescription = "You don\'t have any products to exchange."
v_u_35.PurchaseAmount = 0
v_u_35.ProductPrice = 0
v_u_35.WarningFrameVisible = false
v17.TextColor3 = Color3.new(1, 1, 1)
v17.FontFace = v7.FontBold
v17.BorderSizePixel = 0
v17.BackgroundColor3 = Color3.new()
v18.BackgroundColor3 = Color3.new()
v18.BorderSizePixel = 0
v19.BackgroundColor3 = Color3.new()
v19.BorderSizePixel = 0
v21.Color = Color3.new(1, 1, 1)
v21.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v21.Thickness = 1.5
v21.Transparency = 0.5
v29.SortOrder = Enum.SortOrder.LayoutOrder
v23.BackgroundColor3 = Color3.new()
v23.BorderSizePixel = 0
v30.BorderSizePixel = 0
v30.BackgroundTransparency = 1
v30.AutomaticCanvasSize = Enum.AutomaticSize.X
v30.CanvasSize = UDim2.new()
v30.ScrollBarThickness = 0
local v36 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.2, 0.1),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
local v_u_37 = nil
local v38 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.5)
}
local v39 = {
	["TextColor3"] = Color3.new(1, 1, 1),
	["Text"] = "Item Exchanger",
	["Size"] = UDim2.fromScale(1, 0.08),
	["TextScaled"] = true,
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65
}
local v40 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.95, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v19({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1
	}),
	[v16("MouseButton1Down")] = function()
		-- upvalues: (copy) v_u_4, (ref) v_u_37
		v_u_4.PlaySFX("Click", "UISounds")
		v_u_37:SetAttribute("ForceOpen", nil)
		v_u_37.Visible = false
	end
}
__set_list(v39, 1, {v28(v40), v31({})})
local v41 = v17(v39)
local v42 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.5, 0.1),
	["Size"] = UDim2.fromScale(0.99, 0.71)
}
local v52 = {
	["Ambient"] = Color3.new(1, 1, 1),
	["LightColor"] = Color3.new(1, 1, 1),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.01, 0.028),
	["Size"] = UDim2.fromScale(0.231, 0.644),
	v23({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 2,
		v23({
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromOffset(0, 1),
			["Size"] = UDim2.new(1, 0, 0, 1),
			v25({
				["Transparency"] = v36
			})
		}),
		v23({
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["AnchorPoint"] = Vector2.new(0, 1),
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = UDim2.new(1, 0, 0, 1),
			v25({
				["Transparency"] = v36
			})
		})
	}),
	[v16.CreatedAsync] = function(p_u_43)
		-- upvalues: (copy) v_u_35, (copy) v_u_2
		local v_u_44 = Instance.new("Camera", p_u_43)
		p_u_43.CurrentCamera = v_u_44
		local v_u_45 = nil
		v_u_35("ProductModel"):Observe(function(p46)
			-- upvalues: (copy) p_u_43, (ref) v_u_45, (copy) v_u_44, (ref) v_u_2
			local v47 = p_u_43:FindFirstChildWhichIsA("Model", true)
			if v47 then
				v47:Destroy()
			end
			if v_u_45 then
				v_u_45:Disconnect()
			end
			if p46 then
				local v_u_48 = p46:Clone()
				local v_u_49 = 0
				v_u_44.CFrame = CFrame.lookAt((Vector3.new(0, 0.5, 1)).Unit * (p46:GetExtentsSize().Magnitude + 0.5), Vector3.new(0, 0, 0))
				v_u_48.Parent = p_u_43
				v_u_45 = v_u_2.RenderStepped:Connect(function(p50)
					-- upvalues: (ref) v_u_49, (copy) v_u_48
					v_u_49 = v_u_49 + p50 * 100
					if v_u_49 > 360 then
						v_u_49 = 0
					end
					local v51 = v_u_49
					v_u_48:PivotTo(CFrame.Angles(0, math.rad(v51), 0))
				end)
			end
		end)
	end
}
__set_list(v42, 1, {v24(v52), v23({
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.25, 0.029),
	["Size"] = UDim2.fromScale(0.74, 0.644),
	v17({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.02),
		["Size"] = UDim2.fromScale(0.97, 0.12),
		["TextScaled"] = true,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["Text"] = v_u_35("DisplayName")
	}),
	v17({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.57),
		["Size"] = UDim2.fromScale(0.97, 0.8),
		["FontFace"] = v7.FontDefault,
		["RichText"] = true,
		["Text"] = v_u_35("ProductDescription"),
		["TextScaled"] = true,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextYAlignment"] = Enum.TextYAlignment.Top,
		v26({
			["MaxTextSize"] = 15,
			["MinTextSize"] = 1
		})
	}),
	v23({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 2,
		v23({
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromOffset(0, 1),
			["Size"] = UDim2.new(1, 0, 0, 1),
			v25({
				["Transparency"] = v36
			})
		}),
		v23({
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["AnchorPoint"] = Vector2.new(0, 1),
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = UDim2.new(1, 0, 0, 1),
			v25({
				["Transparency"] = v36
			})
		})
	})
}), v20({
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.6,
	["Position"] = UDim2.fromScale(0.01, 0.82),
	["Size"] = UDim2.fromScale(0.5, 0.15),
	["Text"] = "Exchange",
	["HoverScale"] = 1,
	["GlobalColor3"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHex("8f63ff")), ColorSequenceKeypoint.new(0.4, Color3.fromHex("876cd6")), ColorSequenceKeypoint.new(1, Color3.fromHex("5e19a3")) }),
	[v16.Created] = function(p53)
		-- upvalues: (copy) v_u_35
		v_u_35.PurchaseButton = p53
	end
}), v27({
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.01, 0.705),
	["Size"] = UDim2.fromScale(0.4, 0.08),
	["FontFace"] = v7.FontDefault,
	["PlaceholderText"] = "Exchange Amount",
	["Text"] = "",
	["TextScaled"] = true,
	["TextColor3"] = Color3.new(1, 1, 1),
	[v16("Changed")] = function(p54, p55)
		-- upvalues: (copy) v_u_10, (copy) v_u_35, (copy) v_u_4
		if p55 == "Text" and p54.Text ~= "" then
			local v56 = v_u_10.Data.Inventory[v_u_35.ProductName]
			if not v56 then
				v56 = {
					["Amount"] = 0
				}
			end
			local v57 = v56.Amount
			local v58, v59 = v_u_4.VaildateNumber(p54.Text, v57)
			if v58 then
				v_u_35.PurchaseAmount = v59
				return
			end
			p54.Text = v_u_35.PurchaseAmount
		end
	end,
	[v16.CreatedAsync] = function(p_u_60)
		-- upvalues: (copy) v_u_35
		v_u_35("ProductName"):Observe(function()
			-- upvalues: (copy) p_u_60
			p_u_60.Text = "1"
		end)
	end,
	v32({}),
	v31({}),
	v21({})
}), v17({
	["BackgroundColor3"] = Color3.fromRGB(58, 58, 58),
	["BackgroundTransparency"] = 0.8,
	["Position"] = UDim2.fromScale(0.42, 0.705),
	["Size"] = UDim2.fromScale(0.3, 0.08),
	["FontFace"] = v7.FontDefault,
	["TextScaled"] = true,
	["Text"] = v_u_35("PurchaseAmount,ProductPrice,PurchaseName"):With(function()
		-- upvalues: (copy) v_u_35
		return ("x%* Point(s) In Total"):format(v_u_35.ProductPrice * v_u_35.PurchaseAmount)
	end),
	v21({ v25({
			["Rotation"] = 90,
			["Color"] = ColorSequence.new(Color3.fromHex("d3a7ff"), Color3.fromHex("ac4eff"))
		}) }),
	v25({
		["Rotation"] = 90,
		["Color"] = ColorSequence.new(Color3.fromHex("d3a7ff"), Color3.fromHex("ac4eff"))
	}),
	v31({ v25({
			["Rotation"] = 90,
			["Color"] = ColorSequence.new(Color3.fromHex("d3a7ff"), Color3.fromHex("ac4eff"))
		}) }),
	v32({})
}), v19({
	["Position"] = UDim2.fromScale(0.895, 0.705),
	["Size"] = UDim2.fromScale(0.095, 0.265),
	["Image"] = "http://www.roblox.com/asset/?id=6023565901",
	["BackgroundTransparency"] = 1
}), v31({
	["Size"] = 0.023
}), v32({}), v21({})})
local v61 = v23(v42)
local v62 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.5, 0.83),
	["Size"] = UDim2.fromScale(0.99, 0.16)
}
local v64 = {
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1,
	v29({
		["FillDirection"] = Enum.FillDirection.Horizontal
	}),
	[v16.Created] = function(p63)
		-- upvalues: (copy) v_u_35
		v_u_35.ProductItemList = p63
	end
}
__set_list(v62, 1, {v30(v64), v21({}), v32({}), v31({
	["Size"] = 0.1
})})
__set_list(v38, 1, {v41, v61, v23(v62), v28({
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.3,
	["Visible"] = v_u_35("WarningFrameVisible"),
	["ZIndex"] = 99,
	["AutoButtonColor"] = false,
	v34({
		["Size"] = UDim2.fromScale(0.4, 0.4),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["YesButtonText"] = "Exchange",
		["YesButtonColor3"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHex("8f63ff")), ColorSequenceKeypoint.new(0.4, Color3.fromHex("876cd6")), ColorSequenceKeypoint.new(1, Color3.fromHex("5e19a3")) }),
		[v16.Created] = function(p65)
			-- upvalues: (copy) v_u_35
			v_u_35.WarningFrame = p65
		end
	})
}), v32({}), v21({}), v22({
	["AspectRatio"] = 2.2
})})
v_u_37 = v23(v38)
v15.AddObject("Window", v_u_37)
v_u_14(v7.MainInterface, v_u_37)
function v11.ClearProducts(_)
	-- upvalues: (copy) v_u_35
	for _, v66 in ipairs(v_u_35.ProductItemList:GetChildren()) do
		if v66:IsA("Frame") then
			v66:Destroy()
		end
	end
end
function v11.AddProduct(_, p67, p68, p69, p70)
	-- upvalues: (copy) v_u_12, (copy) v_u_33, (copy) v_u_14, (copy) v_u_35
	if not v_u_12[p67] then
		local v71 = v_u_33({
			["Name"] = p67,
			["Color"] = p68,
			["Index"] = p69,
			["Visible"] = true,
			["Callback"] = p70
		})
		v_u_14(v_u_35.ProductItemList, v71)
		v_u_12[p67] = v71
	end
	return v_u_12[p67]
end
v11.Window = v_u_37
v11.Store = v_u_35
return v11
