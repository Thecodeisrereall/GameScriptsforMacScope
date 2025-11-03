-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
game:GetService("RunService")
game:GetService("TextService")
game:GetService("HttpService")
game:GetService("GuiService")
local v_u_3 = {}
local v4 = v1.LocalPlayer:WaitForChild("PlayerGui")
local v_u_5 = Instance.new("ScreenGui", v4)
local v6 = v2:WaitForChild("Modules")
local v7 = v6:WaitForChild("Utility")
local v_u_8 = require(v7)
require(v6:WaitForChild("Serializer"))
local v9 = v6:WaitForChild("UI")
local v10 = v9:WaitForChild("Quad")
local v11 = v9:WaitForChild("Components")
local v12 = v2:WaitForChild("Storage")
require(v12:WaitForChild("ItemDB"))
require(v12:WaitForChild("PreviewModels"))
v2:WaitForChild("Packets")
local v13 = require(v10)
local v14 = v13.Class
local v15 = v13.Event
local _ = v13.Tween
local v16 = v13.Mount
local v17 = v13.Store
local _ = v13.Style
local v18 = v14("Frame")
v14("ScrollingFrame")
v14("ViewportFrame")
local v19 = v14("TextLabel")
local v20 = v14("TextButton")
v14("TextBox")
v14("ImageLabel")
local v21 = v14("ImageButton")
local v22 = v14("UIAspectRatioConstraint")
v14("UIListLayout")
v14("UIGradient")
v14("UIGridLayout")
local v23 = v14("UIStroke")
local v24 = v14(v11:WaitForChild("Corner"))
local v25 = v14(v11:WaitForChild("Shadow"))
local v_u_26 = nil
local v_u_27 = nil
local v_u_28 = v17.GetStore("Announcement")
v_u_28.Text = ""
v_u_28.Title = ""
v_u_5.IgnoreGuiInset = true
v_u_5.ResetOnSpawn = false
v_u_5.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
v_u_5.DisplayOrder = 10000
function v_u_3.ShowNotice(p29, p30)
	-- upvalues: (copy) v_u_28, (copy) v_u_5
	v_u_28.Text = p29
	v_u_28.Title = p30
	v_u_5.Enabled = true
	print(p29, p30)
end
function v_u_3.Hide()
	-- upvalues: (copy) v_u_5
	v_u_5.Enabled = false
end
v_u_26 = v18({
	["AnchorPoint"] = Vector2.new(0, 0),
	["Position"] = UDim2.fromScale(0, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["ZIndex"] = 99,
	["Visible"] = true,
	["Active"] = false,
	["BackgroundTransparency"] = 1,
	[v15.CreatedAsync] = function(p31)
		-- upvalues: (ref) v_u_26
		v_u_26 = p31
	end,
	v21({
		["AnchorPoint"] = Vector2.new(0, 0),
		["Position"] = UDim2.fromScale(0, 0),
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 0.75,
		["ImageTransparency"] = 1,
		["Visible"] = true,
		["AutoButtonColor"] = false,
		["ZIndex"] = 1,
		[v15.CreatedAsync] = function(p32)
			-- upvalues: (ref) v_u_27
			v_u_27 = p32
		end
	}),
	v18("Inventory")({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.5, 0.55),
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.4,
		["Visible"] = true,
		["ZIndex"] = 2,
		v19({
			["Size"] = UDim2.fromScale(1, 0.08),
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = 0.65,
			["Text"] = v_u_28("Title"),
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
			v20("Close")({
				["Position"] = UDim2.fromScale(0.95, 0),
				["Size"] = UDim2.fromScale(1, 1),
				["BackgroundTransparency"] = 1,
				["Text"] = "X",
				["TextScaled"] = true,
				["TextColor3"] = Color3.new(1, 1, 1),
				["FontFace"] = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Bold),
				["AutoLocalize"] = false,
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				[v15("MouseButton1Click")] = function(_)
					-- upvalues: (copy) v_u_8, (copy) v_u_3
					v_u_8.PlaySFX("Click", "UISounds")
					v_u_3.Hide()
				end
			}),
			v23({
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
				["Color"] = Color3.new(1, 1, 1),
				["Transparency"] = 0.5,
				["Thickness"] = 1.5
			}),
			v24({
				["Size"] = 0.3
			}),
			v25({})
		}),
		v19({
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["Text"] = v_u_28("Text"),
			["BackgroundTransparency"] = 1,
			["FontFace"] = v13.FontDefault,
			["Position"] = UDim2.fromScale(0.5, 0.17),
			["Size"] = UDim2.fromScale(0.96, 0.78),
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["TextYAlignment"] = Enum.TextYAlignment.Top,
			v14("UITextSizeConstraint")({
				["MaxTextSize"] = 18,
				["MinTextSize"] = 1
			})
		}),
		v22("Aspect")({
			["AspectRatio"] = 1.823,
			["DominantAxis"] = Enum.DominantAxis.Width
		}),
		v23({
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
			["Color"] = Color3.new(1, 1, 1),
			["Transparency"] = 0.5,
			["Thickness"] = 1.5
		})
	})
})
v16(v_u_5, v_u_26)
v_u_3.Hide()
return v_u_3
