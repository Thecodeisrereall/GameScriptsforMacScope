-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v_u_1 = game:GetService("GuiService")
local v2 = game:GetService("RunService")
local v_u_3 = game:GetService("UserInputService")
local v4 = game:GetService("ReplicatedStorage"):WaitForChild("Modules")
local v5 = v4:WaitForChild("UI")
local v6 = v5:WaitForChild("Components")
local v7 = require(v6:WaitForChild("Shadow"))
local v8 = require(v6:WaitForChild("Corner"))
local v9 = require(script:WaitForChild("Item"))
local v_u_10 = require(v5:WaitForChild("Quad"))
local v11 = require(v4:WaitForChild("GoodSignal"))
local v_u_12 = v_u_1.TopbarInset
local v_u_13 = {}
local v_u_14 = {}
local v_u_15 = {}
local v_u_16 = v11.new()
local v_u_17 = v_u_10.Mount
local _ = v_u_10.Store
local v_u_18 = v_u_10.Event
local v19 = v_u_10.Class
local v20 = v19(v7)
local v21 = v19(v8)
local v_u_22 = v19(v9)
local v23 = v19("Frame")
local v24 = v19("TextLabel")
local v25 = v19("UIAspectRatioConstraint")
local v26 = v19("UIStroke")
local v27 = v19("UIListLayout")
local v28 = v19("UIGradient")
local v29 = v19("UITextSizeConstraint")
local v_u_30 = nil
local v_u_31 = nil
local v_u_32 = nil
local v_u_33 = nil
local v_u_34 = "None"
local v_u_35 = nil
local v_u_36 = nil
local v_u_37 = v_u_10.Store.GetStore("BuffUIBetaGlobalState")
v_u_37.buffEnabled = false
local v45 = {
	["BackgroundTransparency"] = 1,
	["AnchorPoint"] = Vector2.new(1, 1),
	["Position"] = UDim2.new(1, -5, 1, -5),
	["Size"] = UDim2.fromScale(0, 0.05),
	v27({
		["Padding"] = UDim.new(0, 3),
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Right,
		["VerticalAlignment"] = Enum.VerticalAlignment.Bottom,
		["FillDirection"] = Enum.FillDirection.Horizontal
	}),
	[v_u_18.Created] = function(p_u_38)
		-- upvalues: (ref) v_u_30, (ref) v_u_33
		local function v44()
			-- upvalues: (ref) v_u_30, (ref) v_u_33, (copy) p_u_38
			local v39 = #v_u_30:GetChildren() - 2
			local v40 = v_u_33
			local v41 = UDim2.new
			local v42 = v39 * p_u_38.AbsoluteSize.Y
			local v43 = v39 - 1
			v40.Size = v41(0, v42 + math.max(0, v43) * 3, 0.05, 0)
			v_u_33.Visible = v39 > 0
		end
		p_u_38.ChildAdded:Connect(v44)
		p_u_38.ChildRemoved:Connect(v44)
	end
}
v_u_30 = v23(v45)
v_u_33 = v23({
	["BackgroundTransparency"] = 1,
	["AnchorPoint"] = Vector2.new(1, 1),
	["Position"] = UDim2.new(1, -5, 1, -5),
	["Size"] = UDim2.fromScale(0, 0.05),
	["Visible"] = false,
	v20({})
})
local v46 = {
	["Size"] = UDim2.fromScale(0.2, 0.07),
	["AnchorPoint"] = Vector2.new(1, 1),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false
}
local v47 = v20({})
local v48 = v21({
	["Size"] = 0.1
})
local v49 = v26({
	["Color"] = Color3.new(1, 1, 1),
	["Transparency"] = 0.5,
	["Thickness"] = 1.5
})
local v51 = v24({
	["Size"] = UDim2.fromScale(1, 0.35),
	["TextScaled"] = true,
	["RichText"] = true,
	["Text"] = "",
	["BackgroundTransparency"] = 1,
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = v_u_10.FontBold,
	[v_u_18.Created] = function(p50)
		-- upvalues: (ref) v_u_31
		v_u_31 = p50
	end
})
local v52 = v23({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.375),
	["Size"] = UDim2.new(0.95, 0, 0, 1),
	["BorderSizePixel"] = 0,
	["BackgroundColor3"] = Color3.new(1, 1, 1),
	v28({
		["Transparency"] = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.2, 0.3),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(0.8, 0.3),
			NumberSequenceKeypoint.new(1, 1)
		})
	})
})
local v54 = {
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
	["FontFace"] = v_u_10.FontBold,
	v29({
		["MaxTextSize"] = 14,
		["MinTextSize"] = 1
	}),
	[v_u_18.Created] = function(p53)
		-- upvalues: (ref) v_u_32
		v_u_32 = p53
	end
}
__set_list(v46, 1, {v47, v48, v49, v51, v52, v24(v54), (v25({
	["AspectRatio"] = 3.427
}))})
v46.ZIndex = 200
local v_u_55 = v23(v46)
local function v_u_60(p56)
	-- upvalues: (copy) v_u_60
	if typeof(p56) ~= "table" then
		return p56
	end
	local v57 = {}
	for v58, v59 in p56 do
		v57[v58] = v_u_60(v59)
	end
	return v57
end
local function v_u_62(_, p61)
	-- upvalues: (ref) v_u_35, (ref) v_u_32
	if v_u_35 and (p61 and v_u_35.name == p61.name) then
		v_u_32.Text = v_u_35.description
	end
end
local function v_u_65(_, p63)
	-- upvalues: (ref) v_u_34, (ref) v_u_36, (copy) v_u_62, (ref) v_u_35, (ref) v_u_31, (ref) v_u_32, (ref) v_u_55
	local v64 = p63.BuffName
	if v64 ~= v_u_34 then
		v_u_34 = v64
		if v_u_36 then
			v_u_36:Disconnect()
		end
		v_u_36 = p63.infoUpdated:Connect(v_u_62)
		v_u_35 = p63:getHoverInfo()
		if v_u_35 then
			v_u_31.Text = v_u_35.name
			v_u_32.Text = v_u_35.description
		end
		v_u_55.Visible = true
	end
end
local function v_u_67(_, p66)
	-- upvalues: (ref) v_u_34, (ref) v_u_55
	if p66.BuffName == v_u_34 then
		v_u_34 = "None"
		v_u_55.Visible = false
	end
end
local function v76()
	-- upvalues: (ref) v_u_55, (copy) v_u_3, (copy) v_u_10, (ref) v_u_30, (ref) v_u_12
	if v_u_55.Visible then
		local v68 = v_u_3:GetMouseLocation()
		local v69 = v_u_55
		local v70 = UDim2.fromOffset
		local v71 = v68.X - 10
		local v72 = v_u_10.MainInterface.AbsoluteSize.X
		local v73 = math.clamp(v71, 0, v72)
		local v74 = v68.Y - 10
		local v75 = v_u_30.AbsolutePosition.Y + v_u_12.Height - 10
		v69.Position = v70(v73, (math.clamp(v74, 0, v75)))
	end
end
function v_u_13.append(p_u_77, p78, p79, p80)
	-- upvalues: (copy) v_u_13, (copy) v_u_22, (copy) v_u_18, (copy) v_u_65, (copy) v_u_67, (copy) v_u_37, (copy) v_u_15, (copy) v_u_16, (copy) v_u_14, (copy) v_u_17, (ref) v_u_30
	if v_u_13.exists(p_u_77) then
		v_u_13.update(p_u_77, p78, p79, p80)
	else
		local v86 = v_u_22({
			["BuffName"] = p_u_77,
			["BuffEnd"] = p78,
			["BuffStack"] = p79 or 1,
			["Metadata"] = p80,
			[v_u_18("hover")] = v_u_65,
			[v_u_18("hoverEnded")] = v_u_67,
			[v_u_18.Created] = function(p_u_81)
				-- upvalues: (ref) v_u_37, (ref) v_u_15, (copy) p_u_77, (ref) v_u_16
				local function v84()
					-- upvalues: (copy) p_u_81, (ref) v_u_37, (ref) v_u_15, (ref) p_u_77
					local v82 = p_u_81
					local v83 = v_u_37.buffEnabled
					if v83 then
						v83 = not v_u_15[p_u_77]
					end
					v82:setEnabled(v83)
				end
				local v_u_85 = v_u_16:Connect(v84)
				v_u_37("buffEnabled"):Observe(v84)
				p_u_81.__object.Destroying:Once(function()
					-- upvalues: (ref) v_u_85
					v_u_85:Disconnect()
					v_u_85 = nil
				end)
			end
		})
		v_u_14[p_u_77] = v86
		v_u_17(v_u_30, v86)
	end
end
function v_u_13.update(p87, p88, p89, p90)
	-- upvalues: (copy) v_u_14
	local v91 = v_u_14[p87]
	if v91 then
		if p88 then
			v91.BuffEnd = p88
		end
		if p89 then
			v91.BuffStack = p89
		end
		if p90 then
			v91.Metadata = p90
		end
	end
end
function v_u_13.setDisabled(p92, p93)
	-- upvalues: (copy) v_u_15, (copy) v_u_16
	if p93 then
		v_u_15[p92] = true
	else
		v_u_15[p92] = nil
	end
	v_u_16:Fire()
end
function v_u_13.remove(p94)
	-- upvalues: (copy) v_u_14
	local v95 = v_u_14[p94]
	if v95 then
		v95:Destroy()
		v_u_14[p94] = nil
	end
end
function v_u_13.exists(p96)
	-- upvalues: (copy) v_u_14
	local v97
	if v_u_14[p96] == nil then
		v97 = false
	else
		v97 = v_u_14[p96].__object:IsDescendantOf(game)
	end
	return v97
end
function v_u_13.read(p98)
	-- upvalues: (copy) v_u_14, (copy) v_u_60
	local v99 = {}
	for _, v100 in v_u_14 do
		if p98 or v100.BuffEnabled then
			local v101 = v100.BuffName
			local v102 = {}
			local v103 = v100.BuffStack
			local v104 = v100.Duration
			local v105
			if next(v100.Metadata) then
				v105 = v_u_60(v100.Metadata)
			else
				v105 = nil
			end
			__set_list(v102, 1, {v103, v104, v105})
			v99[v101] = v102
		end
	end
	return v99
end
function v_u_13.setEnabled(p106)
	-- upvalues: (copy) v_u_37
	v_u_37.buffEnabled = p106
end
v_u_17(v_u_10.MainInterface, v_u_33)
v_u_17(v_u_10.MainInterface, v_u_30)
v_u_17(v_u_10.MainInterface, v_u_55)
v_u_13.holder = v_u_30
v_u_13.shadow = v_u_33
v2.RenderStepped:Connect(v76)
v_u_1:GetPropertyChangedSignal("TopbarInset"):Connect(function()
	-- upvalues: (ref) v_u_12, (copy) v_u_1
	v_u_12 = v_u_1.TopbarInset
end)
return v_u_13
