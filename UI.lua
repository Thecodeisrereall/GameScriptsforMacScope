-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v3 = game:GetService("ReplicatedStorage"):WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Utility"))
local v_u_5 = v_u_4.Replica.GetMerchantReplica()
local v6 = v3:WaitForChild("UI")
local v7 = v6:WaitForChild("Components")
local v_u_8 = require(v6:WaitForChild("Quad"))
require(v7:WaitForChild("TextButton"))
local v_u_9 = v1.LocalPlayer
local v_u_10 = {}
script.Name = math.random()
local _ = v_u_8.Lang
local _ = v_u_8.Round
local v11 = v_u_8.Class
local v_u_12 = v_u_8.Mount
local v_u_13 = v_u_8.Store
local v_u_14 = v_u_8.Event
local _ = v_u_8.Tween
local _ = v_u_8.Signal
local v_u_15 = v11("TextLabel")
local v16 = v11("ImageButton")
local v17 = v11("ImageLabel")
local v18 = v11("UIStroke")
local v_u_19 = v11("Frame")
local v20 = v11("TextBox")
local v21 = v11("UIGradient")
local v22 = v11("ScrollingFrame")
local v23 = v11("UIListLayout")
local v24 = v11("UIPadding")
local v25 = v11("UIAspectRatioConstraint")
local v_u_26 = v11((require(v7:WaitForChild("TextButton"))))
local v27 = v11(v7:WaitForChild("Corner"))
local v28 = v11(v7:WaitForChild("Shadow"))
local v_u_29 = v_u_13.GetStore("PrivateServer")
local v_u_30 = {}
v_u_29.Region = "JP"
v_u_29.Uptime = 0
v_u_29.SelectedPlayer = v_u_9
v_u_29.AnnouncementString = ""
v_u_29.ServerLocked = false
v_u_29.IsPlayerMuted = false
v_u_29.IsPlayerBanned = false
v_u_29.Bold = false
v_u_15.TextColor3 = Color3.new(1, 1, 1)
v_u_15.FontFace = v_u_8.FontBold
v_u_15.BorderSizePixel = 0
v_u_15.BackgroundColor3 = Color3.new()
v17.BackgroundColor3 = Color3.new()
v17.BorderSizePixel = 0
v_u_26.TextColor3 = Color3.new(1, 1, 1)
v_u_26.FontFace = v_u_8.FontBold
v_u_26.BorderSizePixel = 0
v_u_26.BackgroundColor3 = Color3.new()
v18.Color = Color3.new(1, 1, 1)
v18.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v18.Thickness = 1.5
v18.Transparency = 0.5
v_u_19.BackgroundColor3 = Color3.new()
v_u_19.BorderSizePixel = 0
v20.ClearTextOnFocus = false
v23.SortOrder = Enum.SortOrder.LayoutOrder
local v_u_31 = nil
local function v40(p_u_32)
	-- upvalues: (copy) v_u_12, (ref) v_u_31, (copy) v_u_19, (copy) v_u_26, (copy) v_u_4, (copy) v_u_29, (copy) v_u_14, (copy) v_u_30
	local v33 = v_u_12
	local v34 = v_u_31
	local v35 = v_u_19
	local v39 = {
		["Size"] = UDim2.fromScale(1, 0.4),
		["BackgroundTransparency"] = 1,
		v_u_26({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.new(1, -3, 1, -3),
			["BackgroundTransparency"] = 0.7,
			["Text"] = v_u_4.GetSmartName(p_u_32),
			["TextScaled"] = true,
			["HoverScale"] = 1,
			["Callback"] = function()
				-- upvalues: (ref) v_u_29, (copy) p_u_32
				v_u_29.SelectedPlayer = p_u_32
				v_u_29.SelectedName = p_u_32.Name
				v_u_29.Bold = true
			end
		}),
		[v_u_14.CreatedAsync] = function(p_u_36)
			-- upvalues: (ref) v_u_30, (copy) p_u_32
			local v37 = v_u_30
			table.insert(v37, p_u_36)
			p_u_32.AncestryChanged:Once(function()
				-- upvalues: (ref) v_u_30, (copy) p_u_36
				local v38 = table.find(v_u_30, p_u_36)
				if v38 then
					table.remove(v_u_30, v38)
				end
				p_u_36:Destroy()
			end)
		end
	}
	v33(v34, v35(v39))
end
local v_u_41 = nil
local v_u_42 = nil
local v_u_43 = nil
local v44 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.5),
	["Visible"] = false
}
local v45 = {
	["TextColor3"] = Color3.new(1, 1, 1),
	["Text"] = "Private Server",
	["Size"] = UDim2.fromScale(1, 0.08),
	["TextScaled"] = true,
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65
}
local v46 = {
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.95, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v17({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1
	}),
	[v_u_14("MouseButton1Down")] = function()
		-- upvalues: (ref) v_u_41
		v_u_41.Visible = false
	end
}
__set_list(v45, 1, {v16(v46), v27({})})
local v47 = v_u_15(v45)
local v48 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.08),
	["Size"] = UDim2.fromScale(1, 0.92),
	["ZIndex"] = 2
}
local v49 = {
	["ImageTransparency"] = 1,
	["BackgroundTransparency"] = 0.3,
	["BackgroundColor3"] = Color3.new(),
	["Size"] = UDim2.fromScale(1, 1),
	["ZIndex"] = 2,
	["Visible"] = false,
	["AutoButtonColor"] = false
}
local v50 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.5,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.4, 0.4)
}
local v51 = {
	["TextColor3"] = Color3.new(1, 1, 1),
	["Text"] = "[ Announcement Create ]",
	["Size"] = UDim2.fromScale(1, 0.15),
	["TextScaled"] = true,
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65
}
local v52 = {
	["BackgroundTransparency"] = 1,
	["AnchorPoint"] = Vector2.new(1, 0),
	["Position"] = UDim2.fromScale(1, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	v17({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["BackgroundTransparency"] = 1
	}),
	[v_u_14("MouseButton1Down")] = function()
		-- upvalues: (ref) v_u_43
		v_u_43.Visible = false
	end
}
__set_list(v51, 1, {v16(v52), v18({}), v27({
	["Size"] = 0.25
})})
local v53 = v_u_15(v51)
local v56 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.7,
	["Position"] = UDim2.fromScale(0.5, 0.22),
	["Size"] = UDim2.fromScale(0.95, 0.44),
	["PlaceholderText"] = "Say something...",
	["Text"] = v_u_29("AnnouncementString"),
	["FontFace"] = v_u_8.FontDefault,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextYAlignment"] = Enum.TextYAlignment.Top,
	["TextSize"] = 14,
	["TextColor3"] = Color3.new(1, 1, 1),
	[v_u_14("Changed")] = function(p54)
		-- upvalues: (copy) v_u_29
		v_u_29.AnnouncementString = p54.Text
	end,
	v24({
		["PaddingBottom"] = UDim.new(0.03, 0),
		["PaddingTop"] = UDim.new(0.03, 0),
		["PaddingLeft"] = UDim.new(0.01, 0),
		["PaddingRight"] = UDim.new(0.01, 0)
	}),
	v18({}),
	[v_u_14.CreatedAsync] = function(p55)
		p55.TextScaled = true
		Instance.new("UITextSizeConstraint", p55).MaxTextSize = 14
	end
}
__set_list(v50, 1, {v53, v20(v56), v_u_26({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 0.7,
	["Position"] = UDim2.fromScale(0.5, 0.835),
	["Size"] = UDim2.fromScale(0.95, 0.23),
	["Text"] = "Create",
	["HoverScale"] = 1.015,
	["Disabled"] = v_u_29("AnnouncementString"):With(function(_, p57)
		return #p57 <= 0
	end),
	[v_u_14.Created] = function(p58)
		-- upvalues: (copy) v_u_29
		v_u_29.MakeAnnouncement = p58
	end
}), v18({}), v28({})})
__set_list(v49, 1, {(v_u_19(v50))})
v49[v_u_14.Created] = function(p59)
	-- upvalues: (ref) v_u_43
	v_u_43 = p59
end
local v60 = v16(v49)
local v61 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.98, 0.95)
}
local v62 = {
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 1)
}
local v68 = v_u_19({
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.41, 0.13),
	["Size"] = UDim2.fromScale(0.255, 0.2),
	v_u_15({
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.03, 0),
		["Size"] = UDim2.fromScale(0.95, 0.4),
		["Text"] = "Server Information",
		["TextScaled"] = true
	}),
	v_u_15({
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.03, 0.4),
		["Size"] = UDim2.fromScale(0.9, 0.25),
		["TextScaled"] = true,
		["FontFace"] = v_u_8.FontDefault,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		[v_u_14.CreatedAsync] = function(p_u_63)
			-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_29
			v_u_2.RenderStepped:Connect(function()
				-- upvalues: (copy) p_u_63, (ref) v_u_4, (ref) v_u_29
				local v64 = p_u_63
				local v65 = v_u_4.ToTimeString2
				local v66 = workspace:GetServerTimeNow() - v_u_29.Uptime
				v64.Text = ("Uptime: %*"):format((v65(math.floor(v66), 4)))
			end)
		end
	}),
	v_u_15({
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.03, 0.67),
		["Size"] = UDim2.fromScale(0.9, 0.25),
		["TextScaled"] = true,
		["FontFace"] = v_u_8.FontDefault,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["Text"] = v_u_29("Region"):With(function(_, p67)
			return "Region: " .. p67
		end)
	}),
	v28({}),
	v27({
		["Size"] = 0.1
	}),
	v18({})
})
local v70 = v_u_19({
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.675, 0.68),
	["Size"] = UDim2.fromScale(0.325, 0.32),
	v_u_15({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 0.19),
		["Text"] = "Player List",
		["TextScaled"] = true,
		v_u_19({
			["AnchorPoint"] = Vector2.new(0.5, 1),
			["BackgroundColor3"] = Color3.new(1, 1, 1),
			["Position"] = UDim2.fromScale(0.5, 1),
			["Size"] = UDim2.new(0.8, 0, 0, 1),
			v21({
				["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.5), NumberSequenceKeypoint.new(1, 1) })
			})
		})
	}),
	v22({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.22),
		["Size"] = UDim2.fromScale(0.95, 0.74),
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["ScrollBarThickness"] = 0,
		["CanvasSize"] = UDim2.new(),
		v23({}),
		[v_u_14.Created] = function(p69)
			-- upvalues: (ref) v_u_31
			v_u_31 = p69
		end
	}),
	v28({}),
	v27({
		["Size"] = 0.06
	}),
	v18({})
})
local v71 = {
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0, 0.35),
	["Size"] = UDim2.fromScale(0.665, 0.31),
	["ZIndex"] = 2
}
local v72 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.96, 1)
}
local v73 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.29, 0.805),
	["Size"] = UDim2.fromScale(0.58, 0.25),
	["CornerSize"] = 0.25,
	["HoverScale"] = 1.015,
	["Text"] = "",
	["BackgroundTransparency"] = 0.65,
	v_u_19({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.fromScale(0, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		v_u_15({
			["BackgroundTransparency"] = 1,
			["Text"] = "Announcement",
			["Size"] = UDim2.fromScale(0, 1),
			["AutomaticSize"] = Enum.AutomaticSize.X,
			["TextScaled"] = true
		}),
		v17({
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(0.8, 0.8),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = "http://www.roblox.com/asset/?id=6022668946"
		}),
		v23({
			["Padding"] = UDim.new(0.025, 0),
			["FillDirection"] = Enum.FillDirection.Horizontal,
			["VerticalAlignment"] = Enum.VerticalAlignment.Center,
			["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
		})
	}),
	["Callback"] = function()
		-- upvalues: (ref) v_u_43
		v_u_43.Visible = true
	end
}
local v74 = v_u_26(v73)
local v78 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.755, 0.475),
	["Size"] = UDim2.fromScale(0.49, 0.25),
	["CornerSize"] = 0.25,
	["HoverScale"] = 1.015,
	["Text"] = "",
	["BackgroundTransparency"] = 0.65,
	v_u_19({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.fromScale(0, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		v_u_15({
			["BackgroundTransparency"] = 1,
			["Text"] = v_u_29("ServerLocked"):With(function(_, p75)
				return p75 and "Unlock Server" or "Lock Server"
			end),
			["Size"] = UDim2.fromScale(0, 1),
			["AutomaticSize"] = Enum.AutomaticSize.X,
			["TextScaled"] = true
		}),
		v17({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(0.8, 0.8),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = v_u_29("ServerLocked"):With(function(_, p76)
				return p76 and "http://www.roblox.com/asset/?id=6026568220" or "http://www.roblox.com/asset/?id=6031082533"
			end)
		}),
		v23({
			["Padding"] = UDim.new(0.025, 0),
			["FillDirection"] = Enum.FillDirection.Horizontal,
			["VerticalAlignment"] = Enum.VerticalAlignment.Center,
			["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
		})
	}),
	[v_u_14.Created] = function(p77)
		-- upvalues: (copy) v_u_29
		v_u_29.LockServer = p77
	end
}
local v79 = v_u_26(v78)
local v81 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.245, 0.475),
	["Size"] = UDim2.fromScale(0.49, 0.25),
	["CornerSize"] = 0.25,
	["HoverScale"] = 1.015,
	["Text"] = "",
	["BackgroundTransparency"] = 0.65,
	v_u_19({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.fromScale(0, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		v_u_15({
			["BackgroundTransparency"] = 1,
			["Text"] = "Refresh",
			["Size"] = UDim2.fromScale(0, 1),
			["AutomaticSize"] = Enum.AutomaticSize.X,
			["TextScaled"] = true
		}),
		v17({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(0.8, 0.8),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = "http://www.roblox.com/asset/?id=6023565901"
		}),
		v23({
			["Padding"] = UDim.new(0.025, 0),
			["FillDirection"] = Enum.FillDirection.Horizontal,
			["VerticalAlignment"] = Enum.VerticalAlignment.Center,
			["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
		})
	}),
	[v_u_14.Created] = function(p80)
		-- upvalues: (copy) v_u_29
		v_u_29.RefreshServer = p80
	end
}
local v82 = v_u_26(v81)
local v84 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.8, 0.805),
	["Size"] = UDim2.fromScale(0.4, 0.25),
	["CornerSize"] = 0.25,
	["HoverScale"] = 1.015,
	["Text"] = "",
	["BackgroundTransparency"] = 0.65,
	v_u_19({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.fromScale(0, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		v_u_15({
			["BackgroundTransparency"] = 1,
			["Text"] = "Shutdown",
			["Size"] = UDim2.fromScale(0, 1),
			["AutomaticSize"] = Enum.AutomaticSize.X,
			["TextScaled"] = true
		}),
		v17({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(0.8, 0.8),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = "http://www.roblox.com/asset/?id=6031082527"
		}),
		v23({
			["Padding"] = UDim.new(0.025, 0),
			["FillDirection"] = Enum.FillDirection.Horizontal,
			["VerticalAlignment"] = Enum.VerticalAlignment.Center,
			["HorizontalAlignment"] = Enum.HorizontalAlignment.Center
		})
	}),
	[v_u_14.Created] = function(p83)
		-- upvalues: (copy) v_u_29
		v_u_29.ShutdownServer = p83
	end
}
__set_list(v72, 1, {v74, v79, v82, v_u_26(v84), v_u_15({
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(0.37, 0.3),
	["Text"] = "Server Control",
	["TextScaled"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	v17({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["BackgroundTransparency"] = 1,
		["Image"] = "http://www.roblox.com/asset/?id=6034457070",
		["Position"] = UDim2.fromScale(1.025, 0.5),
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY
	})
})})
__set_list(v71, 1, {v_u_19(v72), v28({}), v27({
	["Size"] = 0.06
}), v18({})})
local v85 = v_u_19(v71)
local v86 = {
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0, 0.68),
	["Size"] = UDim2.fromScale(0.665, 0.32)
}
local v87 = v_u_15({
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.02, 0.05),
	["Size"] = UDim2.fromScale(0.29, 0.25),
	["Text"] = "Player Control",
	["TextScaled"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	v17({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["BackgroundTransparency"] = 1,
		["Image"] = "http://www.roblox.com/asset/?id=6034287594",
		["Position"] = UDim2.fromScale(1.025, 0.5),
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY
	})
})
local v88 = v_u_15({
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.02, 0.54),
	["Size"] = UDim2.fromScale(0.29, 0.2),
	["Text"] = "Actions",
	["TextScaled"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left
})
local v89 = v_u_15({
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.02, 0.35),
	["Size"] = UDim2.fromScale(0.2, 0.15),
	["Text"] = "Target Player",
	["TextScaled"] = true,
	v27({
		["Size"] = 0.3
	}),
	v28({}),
	v18({})
})
local v98 = v_u_19({
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.02, 0.78),
	["Size"] = UDim2.fromScale(0.96, 0.15),
	v_u_26({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.32, 1),
		["BackgroundTransparency"] = 0.6,
		["Text"] = v_u_29("IsPlayerBanned"):With(function(_, p90)
			return p90 and "Unban" or "Server Ban"
		end),
		["HoverScale"] = 1.015,
		["CornerSize"] = 0.3,
		["Disabled"] = v_u_29("SelectedPlayer"):With(function(_, p91)
			return p91 == nil
		end),
		[v_u_14.Created] = function(p92)
			-- upvalues: (copy) v_u_29
			v_u_29.BanPlayer = p92
		end
	}),
	v_u_26({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.16, 0.5),
		["Size"] = UDim2.fromScale(0.32, 1),
		["BackgroundTransparency"] = 0.6,
		["Text"] = "Kick",
		["HoverScale"] = 1.015,
		["CornerSize"] = 0.3,
		["Disabled"] = v_u_29("SelectedPlayer"):With(function(_, p93)
			return p93 == nil
		end),
		[v_u_14.Created] = function(p94)
			-- upvalues: (copy) v_u_29
			v_u_29.KickPlayer = p94
		end
	}),
	v_u_26({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.84, 0.5),
		["Size"] = UDim2.fromScale(0.32, 1),
		["BackgroundTransparency"] = 0.6,
		["Text"] = v_u_29("IsPlayerMuted"):With(function(_, p95)
			return p95 and "Unmute" or "Mute"
		end),
		["HoverScale"] = 1.015,
		["CornerSize"] = 0.3,
		["Disabled"] = v_u_29("SelectedPlayer"):With(function(_, p96)
			return p96 == nil
		end),
		[v_u_14.Created] = function(p97)
			-- upvalues: (copy) v_u_29
			v_u_29.MutePlayer = p97
		end
	})
})
local v103 = {
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.6,
	["Position"] = UDim2.fromScale(0.24, 0.35),
	["Size"] = UDim2.fromScale(0.4, 0.15),
	["TextScaled"] = true,
	["Text"] = v_u_29("SelectedPlayer"):With(function(_, p99, _, p100)
		return p99 and p99.Name or p100.Text
	end),
	["PlaceholderText"] = "Target Player",
	["TextColor3"] = Color3.new(1, 1, 1),
	["FontFace"] = v_u_29("Bold"):With(function(_, p101)
		-- upvalues: (copy) v_u_8
		return p101 and v_u_8.FontBold or v_u_8.FontDefault
	end),
	v18({}),
	v27({
		["Size"] = 0.3
	}),
	v28({}),
	[v_u_14.Created] = function(p102)
		-- upvalues: (copy) v_u_29
		v_u_29.PlayerText = p102
	end,
	[v_u_14("Focused")] = function()
		-- upvalues: (copy) v_u_29
		v_u_29.Bold = false
	end
}
__set_list(v86, 1, {v87, v88, v89, v98, v20(v103), v18({}), v27({
	["Size"] = 0.06
}), v28({})})
local v104 = v_u_19(v86)
local v105 = {
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0.675, 0),
	["Size"] = UDim2.fromScale(0.325, 0.66)
}
local v106 = v_u_15({
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 0.1),
	["TextScaled"] = true,
	["Text"] = "Server Logs",
	v_u_19({
		["AnchorPoint"] = Vector2.new(0.5, 1),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["Position"] = UDim2.fromScale(0.5, 1),
		["Size"] = UDim2.new(0.8, 0, 0, 1),
		v21({
			["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.5), NumberSequenceKeypoint.new(1, 1) })
		})
	})
})
local v108 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.11),
	["Size"] = UDim2.fromScale(0.95, 0.86),
	["CanvasSize"] = UDim2.new(),
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	["BottomImage"] = "rbxassetid://2070896802",
	["MidImage"] = "rbxassetid://2070896802",
	["TopImage"] = "rbxassetid://2070896802",
	["ScrollBarImageColor3"] = Color3.new(1, 1, 1),
	["ScrollBarThickness"] = 1,
	v24({
		["PaddingRight"] = UDim.new(0, 2)
	}),
	v23({}),
	[v_u_14.Created] = function(p107)
		-- upvalues: (ref) v_u_42
		v_u_42 = p107
	end
}
__set_list(v105, 1, {v106, v22(v108), v18({}), v27({
	["Size"] = 0.03
}), v28({})})
__set_list(v62, 1, {v68, v70, v85, v104, v_u_19(v105), v_u_19({
	["BackgroundTransparency"] = 0.65,
	["Position"] = UDim2.fromScale(0, 0.13),
	["Size"] = UDim2.fromScale(0.4, 0.2),
	v17({
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.02, 0.5),
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Image"] = ("rbxthumb://type=AvatarHeadShot&id=%*&w=420&h=420"):format(v_u_9.UserId)
	}),
	v_u_15({
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.25, 0.4),
		["Size"] = UDim2.fromScale(0.6, 0.5),
		["Text"] = v_u_9.DisplayName,
		["TextScaled"] = true,
		["AutoLocalize"] = false,
		["TextXAlignment"] = Enum.TextXAlignment.Left
	}),
	v_u_15({
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.25, 0.125),
		["Size"] = UDim2.fromScale(0.6, 0.35),
		["Text"] = "Welcome,",
		["TextScaled"] = true,
		["TextTransparency"] = 0.5,
		["TextXAlignment"] = Enum.TextXAlignment.Left
	}),
	v18({}),
	v28({}),
	v27({
		["Size"] = 0.1
	})
})})
__set_list(v61, 1, {v_u_19(v62), v_u_15({
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.65,
	["Size"] = UDim2.fromScale(0.665, 0.1),
	["TextScaled"] = true,
	["Text"] = " Private Server Management",
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	v28({}),
	v27({}),
	v18({})
})})
__set_list(v48, 1, {v60, v_u_19(v61)})
__set_list(v44, 1, {v47, v_u_19(v48), v17({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.54),
	["Size"] = UDim2.fromScale(0.9, 0.9),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Image"] = "rbxassetid://112884177384496",
	["ImageTransparency"] = 0.95
}), v28({}), v18({}), v25({
	["AspectRatio"] = 2
})})
v_u_41 = v_u_19(v44)
function v_u_10.AddLog(_, p109, p110, p111)
	-- upvalues: (copy) v_u_12, (ref) v_u_42, (copy) v_u_15, (copy) v_u_9, (copy) v_u_8
	v_u_12(v_u_42, v_u_15({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 0.07),
		["Text"] = ("[%*] %*"):format((p111 and DateTime.fromUnixTimestamp(p111) or DateTime.now()):FormatLocalTime("HH:mm", v_u_9.LocaleId), p109),
		["TextColor3"] = p110 or Color3.new(1, 1, 1),
		["FontFace"] = v_u_8.FontDefault,
		["TextScaled"] = true,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["LayoutOrder"] = p111 or DateTime.now().UnixTimestamp
	}))
end
function v_u_10.ClearLogs(_)
	-- upvalues: (ref) v_u_42
	for _, v112 in ipairs(v_u_42:GetChildren()) do
		if v112:IsA("TextLabel") then
			v112:Destroy()
		end
	end
end
local v_u_113 = v_u_41
for _, v114 in ipairs(v1:GetPlayers()) do
	task.defer(v40, v114)
end
v1.PlayerAdded:Connect(v40)
v_u_13.AddObject("Window", v_u_113)
v_u_10.Store = v_u_29
v_u_12(v_u_8.MainInterface, v_u_113)
task.defer(function()
	-- upvalues: (copy) v_u_13, (copy) v_u_8, (ref) v_u_113
	repeat
		task.wait()
		local v115 = v_u_13.GetObject("PrivateServerMenuButton")
	until v115
	task.wait(3)
	v115.__object.Visible = true
	function v115.Callback()
		-- upvalues: (ref) v_u_8, (ref) v_u_113
		v_u_8.CloseAllWindows()
		v_u_113.Visible = true
	end
end)
v_u_5:ListenToChange("MerchantLoaded", function(p116)
	-- upvalues: (copy) v_u_5, (copy) v_u_10
	if p116 == true then
		local v117 = v_u_5.Data.MarketerName
		v_u_10:AddLog(("\'%*\' has arrived."):format(v117), v117 == "Jester" and Color3.new(0.639216, 0.321569, 1) or Color3.new(1, 1, 1))
	else
		v_u_10:AddLog("Merchant left.")
	end
end)
return v_u_10
