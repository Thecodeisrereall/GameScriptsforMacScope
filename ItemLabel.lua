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
local v_u_8 = require(v4:WaitForChild("Utility")).Replica.WaitForReplica(v3)
local v9 = v2:WaitForChild("Storage")
local v_u_10 = require(v9:WaitForChild("ItemDB"))
local v11 = require(v6)
local v12 = v11.Class
local v_u_13 = v11.Event
local _ = v11.Tween
local v_u_14 = v11.Mount
local _ = v11.Store
local _ = v11.Style
local v_u_15 = v12("Frame")
local v_u_16 = v12("TextLabel")
v12("TextButton")
v12("TextBox")
v12("ImageLabel")
v12("ImageButton")
v12("UIAspectRatioConstraint")
v12("UIListLayout")
v12("UIGradient")
v12("UIStroke")
v12(v7:WaitForChild("Corner"))
v12(v7:WaitForChild("Shadow"))
local v17 = v12.Extend()
function v17.Init(_, p18)
	p18:Default("AnchorPoint", Vector2.new(0.5, 0.5))
	p18:Default("Size", UDim2.fromOffset(100, 100))
	p18:Default("Position", UDim2.fromScale(0.5, 0.5))
	p18:Default("Item", "")
	p18:Default("TextSize", 14)
	p18:Default("UseScaledText", false)
	p18:Default("FontFace", Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold))
	p18:Default("Visible", true)
	p18:Default("ZIndex", 1)
	p18:Default("Transparency", 0)
	p18:Default("TextXAlignment", Enum.TextXAlignment.Center)
	p18:Default("TextYAlignment", Enum.TextYAlignment.Center)
end
function v17.Render(_, p_u_19)
	-- upvalues: (copy) v_u_15, (copy) v_u_13, (copy) v_u_16, (copy) v_u_8, (copy) v_u_10, (copy) v_u_14
	return v_u_15({
		["AnchorPoint"] = p_u_19("AnchorPoint"),
		["Position"] = p_u_19("Position"),
		["Size"] = p_u_19("Size"),
		["BackgroundTransparency"] = 1,
		["Visible"] = p_u_19("Visible"),
		["ZIndex"] = p_u_19("ZIndex"),
		[v_u_13.Created] = function(p_u_20)
			-- upvalues: (ref) v_u_16, (copy) p_u_19, (ref) v_u_8, (ref) v_u_10, (ref) v_u_14
			local v_u_21 = nil
			local v_u_22 = nil
			local function v25(p23)
				-- upvalues: (ref) v_u_21, (ref) v_u_22, (ref) v_u_16, (ref) p_u_19, (ref) v_u_8, (ref) v_u_10, (ref) v_u_14, (copy) p_u_20
				if v_u_21 then
					v_u_21.stop(v_u_22)
				end
				if v_u_22 then
					v_u_22:Destroy()
				end
				v_u_22 = v_u_16({
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["Position"] = UDim2.fromScale(0.5, 0.5),
					["Size"] = UDim2.fromScale(1, 1),
					["BackgroundTransparency"] = 1,
					["TextSize"] = p_u_19("TextSize"),
					["TextScaled"] = p_u_19("UseScaledText"),
					["TextWrapped"] = p_u_19("UseScaledText"),
					["FontFace"] = p_u_19("FontFace"),
					["TextTransparency"] = p_u_19("Transparency"),
					["TextXAlignment"] = p_u_19("TextXAlignment"),
					["TextYAlignment"] = p_u_19("TextYAlignment")
				})
				local v24
				if v_u_8.Data.Inventory[p23] then
					v24 = v_u_10:GetValue(p23)
				else
					v24 = v_u_10:GetValueUnsafe(p23)
				end
				v_u_22.Text = v24.DisplayName or v24.ItemName
				v_u_22.TextColor3 = v24.ItemNameColor3
				if v24.TextLabelEffect or v24.TextLabelEffectModule then
					v_u_21 = require(v24.TextLabelEffect or v24.TextLabelEffectModule)
					v_u_21.run(v_u_22)
				end
				v_u_14(p_u_20, v_u_22)
			end
			v25(p_u_19.Item)
			p_u_19("Item"):Observe(v25)
		end
	})
end
return v17
