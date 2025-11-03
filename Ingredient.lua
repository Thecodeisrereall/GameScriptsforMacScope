-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
game:GetService("RunService")
local v3 = v1.LocalPlayer
v3:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v4 = v2:WaitForChild("Modules")
local v5 = v4:WaitForChild("UI")
local v6 = v5:WaitForChild("Quad")
local v7 = v5:WaitForChild("Components")
require(v4:WaitForChild("Utility")).Replica.WaitForReplica(v3)
local v8 = v2:WaitForChild("Storage")
local v_u_9 = require(v8:WaitForChild("ItemDB"))
local v10 = v2:WaitForChild("Assets")
local v_u_11 = v10:WaitForChild("TiersUI")
local v_u_12 = v10:WaitForChild("TierSkinUIs")
local v13 = require(v6)
local v14 = v13.Class
local v_u_15 = v13.Event
local _ = v13.Tween
local _ = v13.Mount
local _ = v13.Store
local _ = v13.Style
local v_u_16 = v14("Frame")
local v_u_17 = v14("TextLabel")
local v_u_18 = v14("TextButton")
local v_u_19 = v14("TextBox")
local v_u_20 = v14("ImageLabel")
v14("ImageButton")
v14("UIAspectRatioConstraint")
v14("UIListLayout")
v14("UIGradient")
local v_u_21 = v14("UIStroke")
local v_u_22 = v14(v7:WaitForChild("Corner"))
local v_u_23 = v14(v7:WaitForChild("Shadow"))
local v_u_24 = v14(v7:WaitForChild("AuraLabel"))
local v_u_25 = v14(v7:WaitForChild("ItemLabel"))
local v26 = v14.Extend()
local function v_u_31(p27)
	local _, _, v28, v29, v30 = tostring(p27):find("([-]?)(%d+)([.]?%d*)")
	return v28 .. v29:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. v30
end
local function v_u_35(p32)
	-- upvalues: (copy) v_u_11, (copy) v_u_12
	local v33, v34 = p32:match("([%p%w%s]+)_([%p%w%s]+)")
	if v33 then
		return v_u_11:FindFirstChild(v33) and true or (v_u_12:FindFirstChild(v33) and v_u_12:FindFirstChild(v34) and true or false)
	else
		return v_u_11:FindFirstChild(p32)
	end
end
function v26.Init(_, p36)
	p36:Default("Name", "Ingredient\nUnknown\nUnknown")
	p36:Default("IngredientName", "Unknown")
	p36:Default("IngredientNameColor3", Color3.new(1, 1, 1))
	p36:Default("MaxProgress", 0)
	p36:Default("CurrentProgress", 0)
	p36:Default("Visible", true)
end
function v26.Render(_, p_u_37)
	-- upvalues: (copy) v_u_16, (copy) v_u_35, (copy) v_u_24, (copy) v_u_9, (copy) v_u_25, (copy) v_u_20, (copy) v_u_19, (copy) v_u_21, (copy) v_u_22, (copy) v_u_15, (copy) v_u_18, (copy) v_u_17, (copy) v_u_31, (copy) v_u_23
	local v38 = v_u_16("Ingredient\n_\n_")
	local v39 = {
		["Size"] = UDim2.fromScale(1, 0.25),
		["BackgroundTransparency"] = 1,
		["Name"] = p_u_37("Name"),
		["Visible"] = p_u_37("Visible")
	}
	local v40 = v_u_16("IngredientFrame")
	local v41 = {
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.95, 0.95),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65
	}
	local v42 = (function()
		-- upvalues: (ref) v_u_35, (copy) p_u_37, (ref) v_u_24, (ref) v_u_9, (ref) v_u_25
		if v_u_35(p_u_37.__self.IngredientName) then
			return v_u_24({
				["AnchorPoint"] = Vector2.new(0, 0),
				["Position"] = UDim2.fromScale(0.05, 0.1),
				["Size"] = UDim2.fromScale(0.47, 0.5),
				["Aura"] = p_u_37("IngredientName")
			})
		end
		if v_u_9:GetValueUnsafe(p_u_37.__self.IngredientName) then
			return v_u_25({
				["AnchorPoint"] = Vector2.new(0, 0),
				["Position"] = UDim2.fromScale(0.05, 0.1),
				["Size"] = UDim2.fromScale(0.47, 0.5),
				["Item"] = p_u_37("IngredientName"),
				["UseScaledText"] = true,
				["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold)
			})
		end
	end)()
	local v44 = v_u_16("Finished")({
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = Color3.fromRGB(39, 255, 64),
		["BackgroundTransparency"] = 0.5,
		["Visible"] = p_u_37("CurrentProgress"):With(function(_, p43)
			-- upvalues: (copy) p_u_37
			return p43 == (p_u_37.__self.MaxProgress > 0 and p_u_37.__self.MaxProgress or 1)
		end),
		["ZIndex"] = 200,
		v_u_20("FinishedImage")({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.9, 0.9),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["BackgroundTransparency"] = 1,
			["Image"] = "rbxassetid://6031094667",
			["ImageColor3"] = Color3.new()
		})
	})
	local v45 = v_u_19("AddAmount")
	local v48 = {
		["Position"] = UDim2.fromScale(0.53, 0.1),
		["Size"] = UDim2.fromScale(0.206, 0.5),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.6,
		["Text"] = "1",
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		["ClearTextOnFocus"] = false,
		["Visible"] = p_u_37("CurrentProgress"):With(function(_, p46)
			-- upvalues: (copy) p_u_37
			return p46 ~= (p_u_37.__self.MaxProgress > 0 and p_u_37.__self.MaxProgress or 1)
		end),
		v_u_21({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5
		}),
		v_u_22({
			["Size"] = 0.3
		}),
		[v_u_15("FocusLost")] = function(p47)
			p47.Text = p47.Text:gsub("%D", "")
		end
	}
	local v49 = v45(v48)
	local v50 = v_u_18("Add")
	local v52 = {
		["Position"] = UDim2.fromScale(0.76, 0.1),
		["Size"] = UDim2.fromScale(0.206, 0.5),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.6,
		["Text"] = "Add",
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		["Visible"] = p_u_37("CurrentProgress"):With(function(_, p51)
			-- upvalues: (copy) p_u_37
			return p51 ~= (p_u_37.__self.MaxProgress > 0 and p_u_37.__self.MaxProgress or 1)
		end),
		v_u_21({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5
		}),
		v_u_22({
			["Size"] = 0.3
		}),
		[v_u_15("MouseButton1Click")] = p_u_37.__self.Click
	}
	__set_list(v41, 1, {v42, v44, v49, v50(v52), v_u_16("Progress")({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.73),
	["Size"] = UDim2.fromScale(0.95, 0.1),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.5,
	v_u_16("ProgressBar")({
		["Size"] = p_u_37("CurrentProgress"):With(function(_, p53)
			-- upvalues: (copy) p_u_37
			local v54 = p_u_37.__self.MaxProgress > 0 and p_u_37.__self.MaxProgress or 1
			if v54 > 0 then
				return UDim2.fromScale(math.min(p53, v54) / v54, 1)
			else
				return UDim2.fromScale(1, 1)
			end
		end),
		["BackgroundColor3"] = p_u_37("CurrentProgress"):With(function(_, p55)
			-- upvalues: (copy) p_u_37
			if p55 == (p_u_37.__self.MaxProgress > 0 and p_u_37.__self.MaxProgress or 1) then
				return Color3.fromRGB(80, 255, 0)
			else
				return Color3.new(1, 1, 1)
			end
		end)
	}),
	v_u_17("ProgressTextLabel")({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 3.5),
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 2,
		["Text"] = p_u_37("CurrentProgress"):With(function(_, p56)
			-- upvalues: (copy) p_u_37, (ref) v_u_31
			local v57 = p_u_37.__self.MaxProgress > 0 and p_u_37.__self.MaxProgress or 1
			return ("%* / %*"):format(v_u_31(p56), (v_u_31(v57)))
		end),
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
		["TextStrokeColor3"] = Color3.new(),
		["TextStrokeTransparency"] = 0.2
	}),
	v_u_21({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	})
}), v_u_21({
	["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	["Color"] = Color3.new(1, 1, 1),
	["Transparency"] = 0.5,
	["Thickness"] = 1.5
}), v_u_22({
	["Size"] = 0.1
}), v_u_23({})})
	__set_list(v39, 1, {v40(v41)})
	return v38(v39)
end
return v26
