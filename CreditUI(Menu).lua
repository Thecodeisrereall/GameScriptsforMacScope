-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
game:GetService("Players")
local v1 = game:GetService("ReplicatedStorage"):WaitForChild("Modules")
local v_u_2 = require(v1:WaitForChild("Utility"))
local v3 = v1:WaitForChild("UI")
local v4 = v3:WaitForChild("Components")
local v_u_5 = require(v3:WaitForChild("Quad"))
local _ = v_u_5.Lang
local _ = v_u_5.Round
local v6 = v_u_5.Class
local v7 = v_u_5.Mount
local v8 = v_u_5.Store
local v9 = v_u_5.Event
local _ = v_u_5.Tween
local _ = v_u_5.Signal
local v10 = v6("ImageLabel")
local v11 = v6("TextLabel")
local v12 = v6("CanvasGroup")
local v13 = v6("TextButton")
local v14 = v6("UIStroke")
local v15 = v6("Frame")
local v16 = v6("ScrollingFrame")
local v17 = v6("UIListLayout")
local v18 = v6("UIGradient")
local v19 = v6("UIAspectRatioConstraint")
local v20 = v6(v4:WaitForChild("Corner"))
local v21 = v6(v4:WaitForChild("Shadow"))
local v22 = v6(script:WaitForChild("Item"))
v10.BackgroundColor3 = Color3.new()
v10.BorderSizePixel = 0
v11.TextColor3 = Color3.new(1, 1, 1)
v11.FontFace = v_u_5.FontBold
v11.BorderSizePixel = 0
v11.BackgroundColor3 = Color3.new()
v12.BackgroundColor3 = Color3.new()
v12.BorderSizePixel = 0
v13.TextColor3 = Color3.new(1, 1, 1)
v13.FontFace = v_u_5.FontBold
v13.BorderSizePixel = 0
v13.BackgroundColor3 = Color3.new()
v14.Color = Color3.new(1, 1, 1)
v14.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v14.Thickness = 1.5
v14.Transparency = 0.5
v15.BackgroundColor3 = Color3.new()
v15.BorderSizePixel = 0
v17.SortOrder = Enum.SortOrder.LayoutOrder
local v_u_23 = nil
local v24 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.4, 0.4),
	["Visible"] = false
}
local v25 = v19({
	["AspectRatio"] = 1.823
})
local v33 = v15({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.09),
	["Size"] = UDim2.fromScale(0.99, 0.9),
	["BackgroundTransparency"] = 1,
	v16({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.98, 0.97),
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["CanvasSize"] = UDim2.new(),
		["BackgroundTransparency"] = 1,
		["PaddingAllOffset"] = 2,
		["ScrollBarThickness"] = 0,
		[v9.CreatedAsync] = function(p_u_26)
			-- upvalues: (copy) v_u_5
			local v_u_27 = nil
			local function v_u_31()
				-- upvalues: (copy) p_u_26
				local v28 = 0
				local v29 = 0
				for _, v30 in ipairs(p_u_26:GetChildren()) do
					if v30:IsA("CanvasGroup") or v30:IsA("Frame") then
						v28 = v28 + 1
						v29 = v29 + v30.AbsoluteSize.Y
					end
				end
				p_u_26.CanvasSize = UDim2.fromOffset(0, v29 + 4 + p_u_26.AbsoluteSize.Y * 0.02 * (v28 - 1))
			end
			local function v32()
				-- upvalues: (ref) v_u_27, (copy) v_u_31
				if v_u_27 and v_u_27 ~= coroutine.running() then
					task.cancel(v_u_27)
				end
				v_u_27 = task.defer(v_u_31)
			end
			task.delay(3, v32)
			v_u_5.ScreenUpdated:Connect(v32)
			p_u_26.ChildAdded:Connect(v32)
		end,
		v22({
			["RobloxId"] = 420685792,
			["Role"] = "Owner",
			["Color"] = ColorSequence.new(Color3.fromRGB(158, 189, 255), Color3.fromRGB(62, 120, 255)),
			["Order"] = 0,
			["IsHead"] = true
		}),
		v22({
			["RobloxId"] = 419860256,
			["Role"] = "Co-Owner",
			["Color"] = ColorSequence.new(Color3.fromRGB(157, 255, 252), Color3.fromRGB(0, 255, 149)),
			["Order"] = 1,
			["IsHead"] = true
		}),
		v15({
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Size"] = UDim2.new(0.95, 0, 0, 1),
			v18({
				["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
			})
		}),
		v22({
			["RobloxId"] = 2912484262,
			["Role"] = "Scripter",
			["Color"] = ColorSequence.new(Color3.fromRGB(255, 191, 63), Color3.fromRGB(255, 127, 0)),
			["Order"] = 3
		}),
		v22({
			["RobloxId"] = 361208413,
			["Role"] = "Scripter",
			["Color"] = ColorSequence.new(Color3.fromRGB(255, 156, 156), Color3.fromRGB(255, 0, 0)),
			["Order"] = 4
		}),
		v22({
			["RobloxId"] = 525498778,
			["Role"] = "UGC Creator, Modeler",
			["Color"] = ColorSequence.new(Color3.fromRGB(250, 255, 149), Color3.fromRGB(255, 255, 0)),
			["Order"] = 9
		}),
		v22({
			["RobloxId"] = 3620970055,
			["Role"] = "Programmer, Game Designer",
			["Color"] = ColorSequence.new(Color3.fromRGB(255, 127, 255), Color3.fromRGB(255, 0, 255)),
			["Order"] = 11
		}),
		v22({
			["RobloxId"] = 934375856,
			["Role"] = "Scripter",
			["Color"] = ColorSequence.new(Color3.fromRGB(127, 127, 255), Color3.fromRGB(0, 0, 255)),
			["Order"] = 12
		}),
		v22({
			["RobloxId"] = 31657102,
			["Role"] = "Scripter",
			["Color"] = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(127, 127, 127)),
			["Order"] = 13
		}),
		v22({
			["RobloxId"] = 2036136520,
			["Role"] = "Modeler",
			["Color"] = ColorSequence.new(Color3.fromRGB(127, 255, 0), Color3.fromRGB(63, 127, 0)),
			["Order"] = 14
		}),
		v17({
			["Padding"] = UDim.new(0.02, 0),
			["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
		})
	}),
	v20({
		["Size"] = 0.026
	})
})
local v34 = {
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(1, 0.08),
	["Text"] = "Credit [ Follow us on Roblox! ]",
	["TextScaled"] = true
}
local v35 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(1, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Text"] = "",
	["TextTransparency"] = 1,
	v10({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1
	}),
	[v9("MouseButton1Down")] = function()
		-- upvalues: (copy) v_u_2, (ref) v_u_23
		v_u_2.PlaySFX("Click", "UISounds")
		v_u_23.Visible = false
	end
}
__set_list(v34, 1, {v13(v35), v14({}), v20({})})
__set_list(v24, 1, {v25, v33, v11(v34), v14({}), v21({})})
v_u_23 = v15(v24)
v7(v_u_5.MainInterface, v_u_23)
v8.AddObject("Window", v_u_23)
return v_u_23
