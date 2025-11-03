-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Modules")
local v_u_3 = require(v2:WaitForChild("Utility"))
local v4 = v2:WaitForChild("UI")
local v5 = require(v4:WaitForChild("Quad"))
local v6 = v1.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v7 = script.Parent
local v8 = require(v7:WaitForChild("Shadow"))
local v9 = require(v7:WaitForChild("Corner"))
local _ = v5.Lang
local _ = v5.Round
local v10 = v5.Class
local v_u_11 = v5.Mount
local v_u_12 = v5.Store
local v_u_13 = v5.Event
local _ = v5.Tween
local _ = v5.Signal
local v_u_14 = v10("Frame")
local v_u_15 = v10("TextLabel")
local v_u_16 = v10("TextButton")
v10("TextBox")
local v_u_17 = v10("ImageLabel")
v10("ImageButton")
local v_u_18 = v10(v8)
local v_u_19 = v10(v9)
local v_u_20 = v10("UIStroke")
local v_u_21 = v10("UIScale")
local v_u_22 = v10("UIGradient")
v10("UIAspectRatioConstraint")
local v23 = v10("UIListLayout")
local v_u_24 = v10("UISizeConstraint")
local v25 = v10.Extend()
local v_u_26 = v_u_12.GetStore("Global")
v_u_26.sideBarVisible = true
local v_u_27 = {}
v_u_24.MaxSize = Vector2.one * (1 / 0)
v_u_24.MinSize = Vector2.one * 35
local v28 = v_u_14("SideButtons")({
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["Position"] = UDim2.new(0, 10, 0.5, 0),
	["Size"] = UDim2.new(0.025, 0, 0.527, 0),
	["BackgroundTransparency"] = 1,
	v23("ListLayout")({
		["Padding"] = UDim.new(0.01, 0),
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Center,
		["SortOrder"] = Enum.SortOrder.LayoutOrder,
		["VerticalAlignment"] = Enum.VerticalAlignment.Center
	}),
	v_u_24({})
})
local v_u_29 = v_u_14({
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["Position"] = UDim2.new(0, 10, 0.5, 0),
	["Size"] = UDim2.new(0.025, 0, 0.527, 0),
	["ZIndex"] = -1,
	["BackgroundTransparency"] = 1,
	v23({
		["Padding"] = UDim.new(0.01, 0),
		["HorizontalAlignment"] = Enum.HorizontalAlignment.Center,
		["SortOrder"] = Enum.SortOrder.LayoutOrder,
		["VerticalAlignment"] = Enum.VerticalAlignment.Center
	}),
	v_u_24({})
})
function v25.Init(_, p30)
	-- upvalues: (copy) v_u_26
	p30:Default("UsageText", "")
	p30:Default("Icon", "Description")
	p30:Default("IconScale", 1)
	p30:Default("LayoutOrder", 1)
	p30:Default("Hover", false)
	p30:Default("HoverScale", 1.05)
	p30:Default("Notify", false)
	p30:Default("NotifyCount", 0)
	p30:Default("Visible", v_u_26.sideBarVisible)
	p30:Default("Callback", function() end)
	p30:Default("GlobalStyle", "None")
end
function v25.Render(p_u_31, p_u_32)
	-- upvalues: (copy) v_u_16, (copy) v_u_21, (copy) v_u_20, (copy) v_u_22, (copy) v_u_13, (copy) v_u_17, (copy) v_u_15, (copy) v_u_18, (copy) v_u_19, (copy) v_u_24, (copy) v_u_3, (copy) v_u_11, (copy) v_u_12, (copy) v_u_14, (copy) v_u_29
	local v33 = v_u_16
	local v34 = {
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["LayoutOrder"] = p_u_32("LayoutOrder"),
		["BorderSizePixel"] = 0,
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 0.45,
		["Text"] = "",
		["SizeConstraint"] = Enum.SizeConstraint.RelativeXX,
		["ZIndex"] = -1
	}
	local v35 = v_u_21
	local v37 = {
		["Scale"] = p_u_32("Hover"):With(function(_, p36)
			-- upvalues: (copy) p_u_32
			return not p36 and 1 or p_u_32.HoverScale
		end):Tween({
			["Easing"] = "Quart",
			["Time"] = 0.2
		})
	}
	__set_list(v34, 1, {v35(v37), v_u_20({
	["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	["Color"] = Color3.new(1, 1, 1),
	["Transparency"] = 0.5,
	["Thickness"] = 1.5,
	v_u_22({
		[v_u_13.Created] = function(p_u_38)
			-- upvalues: (copy) p_u_32
			local function v39()
				-- upvalues: (copy) p_u_38, (ref) p_u_32
				p_u_38:SetAttribute("Follow", p_u_32.GlobalStyle)
			end
			p_u_38:SetAttribute("Follow", p_u_32.GlobalStyle)
			p_u_32("GlobalStyle"):Observe(v39)
		end
	})
}), v_u_17("Icon")({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = p_u_32("IconScale"):With(function(_, p40)
		return UDim2.fromScale(p40 * 0.8, p40 * 0.8)
	end),
	["BackgroundTransparency"] = 1,
	["Image"] = p_u_32("Icon"),
	["ImageColor3"] = Color3.new(1, 1, 1),
	v_u_22({
		[v_u_13.Created] = function(p_u_41)
			-- upvalues: (copy) p_u_32
			local function v42()
				-- upvalues: (copy) p_u_41, (ref) p_u_32
				p_u_41:SetAttribute("Follow", p_u_32.GlobalStyle)
			end
			p_u_41:SetAttribute("Follow", p_u_32.GlobalStyle)
			p_u_32("GlobalStyle"):Observe(v42)
		end
	})
}), v_u_15("Usage")({
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["Position"] = UDim2.fromScale(1.25, 0.5),
	["Size"] = UDim2.fromScale(2, 0.5),
	["BackgroundColor3"] = Color3.new(0, 0, 0),
	["BackgroundTransparency"] = 0.65,
	["BorderSizePixel"] = 0,
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
	["Visible"] = p_u_32("Hover"),
	["Text"] = p_u_32("UsageText"),
	["TextScaled"] = true,
	v_u_22({
		[v_u_13.Created] = function(p_u_43)
			-- upvalues: (copy) p_u_32
			local function v44()
				-- upvalues: (copy) p_u_43, (ref) p_u_32
				p_u_43:SetAttribute("Follow", p_u_32.GlobalStyle)
			end
			p_u_43:SetAttribute("Follow", p_u_32.GlobalStyle)
			p_u_32("GlobalStyle"):Observe(v44)
		end
	}),
	v_u_18({}),
	v_u_19({
		["Size"] = 0.25,
		v_u_22({
			[v_u_13.Created] = function(p_u_45)
				-- upvalues: (copy) p_u_32
				local function v46()
					-- upvalues: (copy) p_u_45, (ref) p_u_32
					p_u_45:SetAttribute("Follow", p_u_32.GlobalStyle)
				end
				p_u_45:SetAttribute("Follow", p_u_32.GlobalStyle)
				p_u_32("GlobalStyle"):Observe(v46)
			end
		})
	})
}), v_u_17({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.new(1, -2, 0, 2),
	["Size"] = UDim2.fromOffset(12, 12),
	["BackgroundTransparency"] = 1,
	["RoundSize"] = 6,
	["ZIndex"] = 5,
	["ImageColor3"] = Color3.fromRGB(255, 85, 102),
	["Visible"] = p_u_32("Notify"),
	v_u_15({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["TextColor3"] = Color3.new(1, 1, 1),
		["TextSize"] = 8,
		["Text"] = p_u_32("NotifyCount"),
		["Visible"] = p_u_32("NotifyCount"):With(function(_, p47)
			return p47 > 0
		end)
	})
}), v_u_19({ v_u_22({
		[v_u_13.Created] = function(p_u_48)
			-- upvalues: (copy) p_u_32
			local function v49()
				-- upvalues: (copy) p_u_48, (ref) p_u_32
				p_u_48:SetAttribute("Follow", p_u_32.GlobalStyle)
			end
			p_u_48:SetAttribute("Follow", p_u_32.GlobalStyle)
			p_u_32("GlobalStyle"):Observe(v49)
		end
	}) }), (v_u_24({}))})
	v34[v_u_13("MouseEnter")] = function()
		-- upvalues: (ref) v_u_3, (copy) p_u_31
		v_u_3.PlaySFX("MouseHover", "UISounds")
		p_u_31.Hover = true
	end
	v34[v_u_13("MouseLeave")] = function()
		-- upvalues: (copy) p_u_31
		p_u_31.Hover = false
	end
	v34[v_u_13("MouseButton1Down")] = function(...)
		-- upvalues: (copy) p_u_32, (ref) v_u_3
		if p_u_32.Callback then
			v_u_3.PlaySFX("Click", "UISounds")
			p_u_32.Callback(...)
		end
	end
	v34[v_u_13.Created] = function(p50)
		-- upvalues: (ref) v_u_11, (ref) v_u_12, (ref) v_u_14, (copy) p_u_32, (ref) v_u_18, (ref) v_u_21, (ref) v_u_24, (ref) v_u_29
		v_u_11(v_u_12.GetObject("SideButtons"), p50)
		local v51 = v_u_14
		local v52 = {
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(1, 1),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeXX,
			["Visible"] = p_u_32("Visible")
		}
		local v53 = v_u_18({})
		local v54 = v_u_21
		local v56 = {
			["Scale"] = p_u_32("Hover"):With(function(_, p55)
				-- upvalues: (ref) p_u_32
				return not p55 and 1 or p_u_32.HoverScale
			end):Tween({
				["Easing"] = "Quart",
				["Time"] = 0.2
			})
		}
		__set_list(v52, 1, {v53, v54(v56), v_u_24({})})
		v_u_11(v_u_29, (v51(v52)))
	end
	return v33(v34)
end
function v25.AfterRender(p57, p58)
	-- upvalues: (copy) v_u_12, (copy) v_u_27
	v_u_12.AddObject(p57.UsageText, p57)
	v_u_27[p57.__prop.UsageText] = p58
end
function v25.notify(p59, p60)
	p59.Notify = true
	p59.NotifyCount = p60
end
function v25.addNotify(p61, p62)
	p61.Notify = true
	p61.NotifyCount = p61.NotifyCount + p62
end
function v25.clear(p63)
	p63.Notify = false
	p63.NotifyCount = 0
end
function v25.GetButton(_, p64)
	-- upvalues: (copy) v_u_27
	return v_u_27[p64]
end
v_u_11(v6, v28)
v_u_11(v6, v_u_29)
return v25
