-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = v2:WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Utility"))
local v5 = v3:WaitForChild("UI")
local v6 = v5:WaitForChild("Components")
local v_u_7 = require(v5:WaitForChild("Quad"))
local _ = v1.LocalPlayer
local _ = v_u_7.Lang
local _ = v_u_7.Round
local v8 = v_u_7.Class
local v_u_9 = v_u_7.Mount
local v10 = v_u_7.Store
local v11 = v_u_7.Event
local _ = v_u_7.Tween
local _ = v_u_7.Signal
local v12 = v8("UIStroke")
local v13 = v8("TextLabel")
local v14 = v8("CanvasGroup")
local v15 = v8("ImageLabel")
local v16 = v8("TextButton")
local v17 = v8("Frame")
local v18 = v8("UIListLayout")
local v19 = v8("UIPadding")
local v20 = v8("UIAspectRatioConstraint")
local v21 = v8(v6:WaitForChild("Shadow"))
local v22 = v8(v6:WaitForChild("Corner"))
local v_u_23 = v8(script:WaitForChild("Item"))
v12.Color = Color3.new(1, 1, 1)
v12.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v12.Thickness = 1.5
v12.Transparency = 0.5
v13.TextColor3 = Color3.new(1, 1, 1)
v13.FontFace = v_u_7.FontBold
v13.BorderSizePixel = 0
v13.BackgroundColor3 = Color3.new()
v14.BackgroundColor3 = Color3.new()
v14.BorderSizePixel = 0
v15.BackgroundColor3 = Color3.new()
v15.BorderSizePixel = 0
v16.TextColor3 = Color3.new(1, 1, 1)
v16.FontFace = v_u_7.FontBold
v16.BorderSizePixel = 0
v16.BackgroundColor3 = Color3.new()
v17.BackgroundColor3 = Color3.new()
v17.BorderSizePixel = 0
v18.SortOrder = Enum.SortOrder.LayoutOrder
local v_u_29 = {
	{
		["id"] = "MenuSeasonPassOpen",
		["name"] = "Season Pass",
		["bigSize"] = true,
		["imageId"] = 94507743532103,
		["color"] = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 235, 162)),
			ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 243, 201)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 228, 166)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 226, 110))
		}),
		["callback"] = function(_)
			-- upvalues: (copy) v_u_7
			v_u_7.CloseAllWindows()
		end
	},
	{
		["name"] = "Achievements",
		["bigSize"] = false,
		["color"] = ColorSequence.new(Color3.new(1, 1, 1)),
		["imageId"] = 79207555601598,
		["ui"] = script:WaitForChild("AchievementUI"),
		["callback"] = function(p24)
			-- upvalues: (copy) v_u_7
			v_u_7.CloseAllWindows()
			p24.Frame.Visible = true
		end
	},
	{
		["name"] = "Fishing",
		["bigSize"] = false,
		["imageId"] = 515816713,
		["ui"] = v2:WaitForChild("Modules"):WaitForChild("UI"):WaitForChild("FishingInventoryUI"),
		["callback"] = function(p25)
			-- upvalues: (copy) v_u_7
			v_u_7.CloseAllWindows()
			p25.Window.Visible = true
		end
	},
	{
		["id"] = "MenuSettingBody",
		["name"] = "Settings",
		["bigSize"] = false,
		["color"] = ColorSequence.new(Color3.new(1, 1, 1)),
		["imageId"] = 124851753332110,
		["ui"] = script:WaitForChild("SettingsUI"),
		["callback"] = function(p26)
			-- upvalues: (copy) v_u_7
			v_u_7.CloseAllWindows()
			p26.Visible = true
		end
	},
	{
		["name"] = "Robux Shop",
		["bigSize"] = false,
		["color"] = ColorSequence.new(Color3.new(1, 1, 1)),
		["imageId"] = 105343913058883,
		["ui"] = script:WaitForChild("GamepassesUI"),
		["callback"] = function(p27)
			-- upvalues: (copy) v_u_7
			v_u_7.CloseAllWindows()
			p27.Frame.Visible = true
		end
	},
	{
		["name"] = "Developers",
		["bigSize"] = false,
		["color"] = ColorSequence.new(Color3.new(1, 1, 1)),
		["imageId"] = nil,
		["ui"] = script:WaitForChild("CreditUI"),
		["callback"] = function(p28)
			-- upvalues: (copy) v_u_7
			v_u_7.CloseAllWindows()
			p28.Visible = true
		end
	}
}
local v_u_30 = nil
local v31 = v_u_7.IsMobile and 2 or 1
local v44 = v17({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.191 * v31, 0.312 * v31),
	["Visible"] = false,
	v20({
		["AspectRatio"] = 1.072
	}),
	v17("Options")({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromScale(0.5, 0.105),
		["Size"] = UDim2.fromScale(0.95, 0.891),
		["BackgroundTransparency"] = 1,
		v19({
			["PaddingTop"] = UDim.new(0.03, 0)
		}),
		v18({
			["Padding"] = UDim.new(0.039, 0)
		}),
		[v11.CreatedAsync] = function(p_u_32)
			-- upvalues: (copy) v_u_23, (copy) v_u_9, (copy) v_u_29
			local function v38(p33, p_u_34)
				-- upvalues: (ref) v_u_23, (ref) v_u_9, (copy) p_u_32
				local v35 = p_u_34.ui
				local v_u_36
				if typeof(v35) == "Instance" then
					v_u_36 = require(p_u_34.ui)
				else
					v_u_36 = nil
				end
				local v37
				if p_u_34.id then
					v37 = v_u_23(p_u_34.id)({
						["Text"] = p_u_34.name,
						["ImageId"] = p_u_34.imageId,
						["Order"] = p33,
						["Color"] = p_u_34.color,
						["BigSize"] = p_u_34.bigSize,
						["Callback"] = function()
							-- upvalues: (copy) p_u_34, (copy) v_u_36
							if p_u_34.callback then
								p_u_34.callback(v_u_36)
							end
						end
					})
				else
					v37 = v_u_23({
						["Text"] = p_u_34.name,
						["ImageId"] = p_u_34.imageId,
						["Order"] = p33,
						["Color"] = p_u_34.color,
						["BigSize"] = p_u_34.bigSize,
						["Callback"] = function()
							-- upvalues: (copy) p_u_34, (copy) v_u_36
							if p_u_34.callback then
								p_u_34.callback(v_u_36)
							end
						end
					})
				end
				v_u_9(p_u_32, v37)
			end
			for v39, v40 in v_u_29 do
				task.spawn(v38, v39, v40)
			end
		end
	}),
	v13({
		["BackgroundColor3"] = Color3.new(),
		["BackgroundTransparency"] = 0.65,
		["Size"] = UDim2.fromScale(1, 0.097),
		["Text"] = "Menu",
		["TextScaled"] = true,
		v16({
			["AnchorPoint"] = Vector2.new(1, 0),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(1, 0),
			["Size"] = UDim2.fromScale(1, 1),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Text"] = "",
			["TextTransparency"] = 1,
			v15({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Image"] = "http://www.roblox.com/asset/?id=6031094678",
				["Size"] = UDim2.fromScale(0.8, 0.8),
				["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
				["BackgroundTransparency"] = 1
			}),
			[v11("MouseButton1Down")] = function()
				-- upvalues: (copy) v_u_4, (ref) v_u_30
				v_u_4.PlaySFX("Click", "UISounds")
				v_u_30.Visible = false
			end
		}),
		v12({}),
		v22({})
	}),
	v12({}),
	v21({}),
	[v11.Created] = function(p41)
		-- upvalues: (copy) v_u_23, (copy) v_u_29, (copy) v_u_9
		local v42 = v_u_23("PrivateServerMenuButton")({
			["Text"] = "Private Server Commands",
			["ImageId"] = 131919731369960,
			["Order"] = #v_u_29 + 1
		})
		local v43 = v42.__object
		v43.Visible = false
		v43.Size = UDim2.fromScale(0.8, 0.1)
		v43.Position = UDim2.fromScale(0.5, 1.028)
		v43.AnchorPoint = Vector2.new(0.5, 0)
		v_u_9(p41, v42)
	end
})
v10.AddObject("Window", v44)
v_u_9(v_u_7.MainInterface, v44)
return v44
