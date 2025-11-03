-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = v2:WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Utility"))
local v_u_5 = require(v3:WaitForChild("Queue")).new("FilterCreate")
local v6 = v2:WaitForChild("Packets")
local v_u_7 = require(v6:WaitForChild("Global"))
local v8 = v2:WaitForChild("Storage")
local v_u_9 = require(v8:WaitForChild("RarityDB"))
local v10 = v3:WaitForChild("UI")
local v11 = v10:WaitForChild("Components")
local v_u_12 = require(v10:WaitForChild("Quad"))
local v_u_13 = v1.LocalPlayer
local v_u_14 = v_u_4.Replica.WaitForReplica(v_u_13)
local v_u_15 = {}
local function v_u_17(p16)
	-- upvalues: (copy) v_u_15, (copy) v_u_7
	if not v_u_15[p16] then
		v_u_15[p16] = true
		v_u_7.SetFilter.send(p16)
	end
end
local _ = v_u_12.Lang
local _ = v_u_12.Round
local v18 = v_u_12.Class
local v_u_19 = v_u_12.Mount
local v_u_20 = v_u_12.Store
local v21 = v_u_12.Event
local _ = v_u_12.Tween
local _ = v_u_12.Signal
local v22 = v18("ImageLabel")
local v23 = v18("TextLabel")
local v24 = v18("ImageButton")
local v25 = v18("CanvasGroup")
v18("TextButton")
local v26 = v18("UIStroke")
local v27 = v18("Frame")
local v28 = v18("ScrollingFrame")
local v29 = v18("UIListLayout")
local v30 = v18("UIAspectRatioConstraint")
local v31 = v18(v11:WaitForChild("Corner"))
local v32 = v18(v11:WaitForChild("Shadow"))
local v_u_33 = v18(script:WaitForChild("Item"))
v29.SortOrder = Enum.SortOrder.LayoutOrder
v27.BackgroundColor3 = Color3.new()
v27.BorderSizePixel = 0
v25.BorderSizePixel = 0
v26.Color = Color3.new(1, 1, 1)
v26.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v26.Thickness = 1.5
v26.Transparency = 0.5
local v_u_34 = nil
local v_u_35 = nil
local v_u_36 = nil
local v37 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.4, 0.4),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false
}
local v38 = {
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(1, 0.08),
	["Text"] = "Filter Settings",
	["FontFace"] = v_u_12.FontBold,
	["TextColor3"] = Color3.new(1, 1, 1),
	["TextScaled"] = true
}
local v39 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.95, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v22({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1
	}),
	[v21("MouseButton1Down")] = function()
		-- upvalues: (copy) v_u_4, (ref) v_u_35
		v_u_4.PlaySFX("Click", "UISounds")
		v_u_35.Visible = false
	end
}
__set_list(v38, 1, {v24(v39), v26({}), v31({})})
local v40 = v23(v38)
local v41 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.09),
	["Size"] = UDim2.fromScale(0.99, 0.9)
}
local v42 = {
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(1, 1)
}
local v52 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(0.98, 0.97),
	["CanvasSize"] = UDim2.new(),
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	["ScrollBarThickness"] = 0,
	["PaddingAllOffset"] = 2,
	v29({
		["Padding"] = UDim.new(0.02, 0)
	}),
	[v21.CreatedAsync] = function(p_u_43)
		-- upvalues: (ref) v_u_34, (ref) v_u_36, (copy) v_u_12
		v_u_34 = p_u_43
		local v_u_44 = nil
		local function v_u_48()
			-- upvalues: (copy) p_u_43
			local v45 = 0
			local v46 = 0
			for _, v47 in ipairs(p_u_43:GetChildren()) do
				if v47:IsA("Frame") and v47.Visible then
					v45 = v45 + 1
					v46 = v46 + p_u_43.AbsoluteSize.Y * 0.11
				end
			end
			p_u_43.CanvasSize = UDim2.fromOffset(0, v46 + 4 + p_u_43.AbsoluteSize.Y * 0.02 * (v45 - 1))
		end
		local function v49()
			-- upvalues: (ref) v_u_44, (copy) v_u_48
			if v_u_44 and v_u_44 ~= coroutine.running() then
				task.cancel(v_u_44)
			end
			v_u_44 = task.defer(v_u_48)
		end
		v_u_36 = v49
		v_u_12.ScreenUpdated:Connect(v49)
		p_u_43.ChildAdded:Connect(v49)
	end,
	[v21("ChildAdded")] = function(_, p50)
		-- upvalues: (ref) v_u_36
		if p50:IsA("ImageButton") then
			local v_u_51 = p50:GetPropertyChangedSignal("Visible"):Connect(v_u_36)
			p50.Destroying:Once(function()
				-- upvalues: (copy) v_u_51
				v_u_51:Disconnect()
			end)
		end
	end
}
__set_list(v42, 1, {v28(v52), v26({}), v31({
	["Size"] = 0.026
}), v32({})})
__set_list(v41, 1, {v27(v42)})
__set_list(v37, 1, {v40, v27(v41), v32({}), v26({}), v30({
	["AspectRatio"] = 1.823
})})
v_u_35 = v27(v37)
v_u_19(v_u_12.MainInterface, v_u_35)
task.defer(function()
	-- upvalues: (copy) v_u_20, (copy) v_u_9, (copy) v_u_5, (copy) v_u_33, (copy) v_u_19, (ref) v_u_34, (copy) v_u_14, (copy) v_u_17, (copy) v_u_13, (copy) v_u_15
	local v_u_53 = v_u_20.GetStore("FilterUIs")
	local v_u_54 = v_u_9:GetList()
	local v55 = 0
	for v_u_56, v_u_57 in pairs(v_u_54) do
		if not v_u_57.CannotRoll then
			v55 = v55 + 1
			if v_u_57.Locked then
				v_u_5:insert(v_u_33, {
					["Index"] = v_u_56,
					["Locked"] = true,
					["Order"] = v55,
					["Visible"] = not v_u_57.Hidden
				}):andThen(v_u_19, v_u_34)
			else
				v_u_5:insert(v_u_33, {
					["Index"] = v_u_56,
					["Locked"] = false,
					["Order"] = v55,
					["AuraName"] = v_u_57.Value,
					["Mode"] = v_u_14.Data.SmartFilter[v_u_57.Value],
					["Callback"] = v_u_17
				}):andThen(v_u_19, v_u_34)
				v_u_14:ListenToChange({ "SmartFilter", v_u_57.Value }, function(p58)
					-- upvalues: (copy) v_u_53, (copy) v_u_56, (ref) v_u_13, (ref) v_u_15, (copy) v_u_57
					v_u_53[v_u_56].Mode = p58
					task.wait(0.1 + v_u_13:GetNetworkPing())
					v_u_15[v_u_57.Value] = nil
				end)
			end
			if v_u_57.Skins then
				for v_u_59, v_u_60 in pairs(v_u_57.Skins) do
					if not v_u_60.CannotRoll then
						v55 = v55 + 1
						if v_u_60.Locked then
							v_u_5:insert(v_u_33, {
								["Index"] = v_u_59,
								["Locked"] = true,
								["Order"] = v55,
								["Visible"] = not v_u_60.Hidden
							}):andThen(v_u_19, v_u_34)
						else
							v_u_5:insert(v_u_33, {
								["Index"] = v_u_59,
								["Locked"] = false,
								["AuraName"] = v_u_60.Value,
								["Order"] = v55,
								["Mode"] = v_u_14.Data.SmartFilter[v_u_60.Value],
								["Callback"] = v_u_17
							}):andThen(v_u_19, v_u_34)
							v_u_14:ListenToChange({ "SmartFilter", v_u_60.Value }, function(p61)
								-- upvalues: (copy) v_u_53, (copy) v_u_59, (ref) v_u_13, (ref) v_u_15, (copy) v_u_60
								v_u_53[v_u_59].Mode = p61
								task.wait(0.1 + v_u_13:GetNetworkPing())
								v_u_15[v_u_60.Value] = nil
							end)
						end
						task.wait()
					end
				end
			end
			task.wait()
		end
	end
	v_u_9.ListUpdated:Connect(function(p62, p63)
		-- upvalues: (copy) v_u_53, (copy) v_u_54, (ref) v_u_9, (ref) v_u_14, (ref) v_u_17, (ref) v_u_13, (ref) v_u_15
		local v_u_64 = v_u_53[p62]
		if v_u_64 then
			if typeof(p62) == "number" then
				v_u_64.AuraName = v_u_54[p62].Value
			else
				v_u_64.AuraName = v_u_54[v_u_9:GetValue(p63).Index].Skins[p62].Value
			end
			v_u_64.Visible = true
			v_u_64.Mode = v_u_14.Data.SmartFilter[v_u_64.AuraName]
			v_u_64.Callback = v_u_17
			v_u_64.Locked = false
			v_u_14:ListenToChange({ "SmartFilter", v_u_64.AuraName }, function(p65)
				-- upvalues: (copy) v_u_64, (ref) v_u_13, (ref) v_u_15
				v_u_64.Mode = p65
				task.wait(0.1 + v_u_13:GetNetworkPing())
				v_u_15[v_u_64.AuraName] = nil
			end)
		end
	end)
end)
v_u_20.AddObject("Window", v_u_35)
return v_u_35
