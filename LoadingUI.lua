-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v_u_1 = game:GetService("Debris")
local v2 = game:GetService("Players")
game:GetService("Lighting")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("StarterGui")
game:GetService("GuiService")
local v_u_5 = game:GetService("SoundService")
local v_u_6 = game:GetService("TweenService")
local v_u_7 = game:GetService("ContentProvider")
local v_u_8 = game:GetService("TeleportService")
local v_u_9 = game:GetService("ReplicatedStorage")
local v10 = v_u_9:WaitForChild("Modules")
local v_u_11 = require(v10:WaitForChild("Queue"))
local v_u_12 = v10:WaitForChild("UI")
local v_u_13 = require(v_u_12:WaitForChild("Quad"))
local v14 = v_u_9:WaitForChild("Packets")
local v_u_15 = require(v14:WaitForChild("Global"))
local v_u_16 = v2.LocalPlayer
local v_u_17 = script:WaitForChild("LoadingSound")
local v_u_18 = workspace.CurrentCamera
local v_u_19 = v_u_9:WaitForChild("Assets"):WaitForChild("Sounds")
local v_u_20 = TweenInfo.new(1, Enum.EasingStyle.Quart)
local v_u_21 = TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
local v_u_22 = script:WaitForChild("DepthOfField"):Clone()
v_u_22.Parent = game.Lighting
local v_u_23 = nil
local v_u_24 = 0
local v_u_25 = true
local v_u_26 = nil
local v27 = {}
local v_u_28 = require(script:WaitForChild("LatestLog"))
local v29 = v_u_13.Class
local v_u_30 = v_u_13.Mount
local v31 = v_u_13.Event
local v32 = v_u_13.Store
local v_u_33 = v_u_13.Tween
local v_u_34 = v29("Frame")
local v_u_35 = v29("UIGradient")
local v36 = v29("ImageLabel")
local v37 = v29("TextLabel")
local v38 = v29("TextButton")
local v39 = v29("ScreenGui")
local v40 = v29("CanvasGroup")
local v41 = v29("UIStroke")
v29("ScrollingFrame")
local v42 = v29("UIListLayout")
local v43 = v29("UIAspectRatioConstraint")
local v44 = v29(v_u_12:WaitForChild("Components"):WaitForChild("Corner"))
local v45 = v29(v_u_12.Components:WaitForChild("TextButton"))
local v_u_46 = v32.GetStore("Global")
v_u_46.ObjectsToLoad = 1
v_u_46.ObjectsLoaded = 0
v_u_46.GradientLocation = 0
v_u_46.ShowMainMenu = false
v_u_46.ShowLogs = false
v_u_46.LoadSent = false
v_u_46.ForceLoading = false
v_u_46.LogoLocation = UDim2.fromScale(0.05, 1)
v_u_34.BackgroundColor3 = Color3.new(1, 1, 1)
v_u_34.BorderSizePixel = 0
v40.BackgroundColor3 = Color3.new(1, 1, 1)
v40.BorderSizePixel = 0
v36.BackgroundColor3 = Color3.new()
v36.BorderSizePixel = 0
v37.TextColor3 = Color3.new(1, 1, 1)
v37.FontFace = v_u_13.FontBold
v37.BorderSizePixel = 0
v37.BackgroundColor3 = Color3.new()
v38.TextColor3 = Color3.new(1, 1, 1)
v38.FontFace = v_u_13.FontBold
v38.BorderSizePixel = 0
v38.BackgroundColor3 = Color3.new()
v42.SortOrder = Enum.SortOrder.LayoutOrder
local function v_u_54(p47, p_u_48)
	local v_u_49 = nil
	local v_u_50 = coroutine.running()
	local v51 = p47:Connect(function(...)
		-- upvalues: (ref) v_u_49, (copy) v_u_50
		v_u_49 = { ... }
		task.defer(v_u_50)
	end)
	local v52 = task.defer(function()
		-- upvalues: (copy) p_u_48, (ref) v_u_49, (copy) v_u_50
		task.wait(p_u_48)
		if not v_u_49 then
			task.defer(v_u_50)
		end
	end)
	coroutine.yield()
	v51:Disconnect()
	if v52 ~= coroutine.running() then
		task.cancel(v52)
	end
	if not v_u_49 then
		return false
	end
	local v53 = v_u_49
	return true, table.unpack(v53)
end
local function v_u_59(p55, p56, p57, _)
	-- upvalues: (copy) v_u_19, (copy) v_u_5
	local v_u_58 = v_u_19:WaitForChild(p55):Clone()
	v_u_58.PlaybackSpeed = p57 or v_u_58.PlaybackSpeed
	v_u_58:AddTag(p56 or "UISounds")
	v_u_58.Name = math.random()
	v_u_58.Parent = v_u_5
	v_u_58:Play()
	v_u_58.Ended:Once(function()
		-- upvalues: (ref) v_u_58
		v_u_58:Destroy()
		v_u_58 = nil
	end)
end
local function v_u_60()
	-- upvalues: (copy) v_u_46, (copy) v_u_18, (copy) v_u_15, (copy) v_u_13, (copy) v_u_4
	if not v_u_46.LoadSent then
		v_u_46.LoadSent = true
		v_u_18.CameraType = Enum.CameraType.Custom
		v_u_15.PlayBegin.send()
		v_u_13.MainInterface.Enabled = true
		v_u_4:SetCoreGuiEnabled(Enum.CoreGuiType.All, true)
		v_u_4:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
	end
end
local function v62(_, p61)
	return not p61
end
local function v_u_64(p63, ...)
	return ({ ... })[p63]
end
local v_u_65 = nil
local v_u_66 = nil
local v_u_67 = nil
local v_u_68 = nil
local v_u_69 = nil
local v_u_70 = nil
local v_u_71 = nil
local v_u_72 = nil
local v_u_73 = nil
local v74 = {
	["Enabled"] = true,
	["ResetOnSpawn"] = false,
	["IgnoreGuiInset"] = true,
	["DisplayOrder"] = 100,
	["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling
}
local v76 = {
	["Size"] = UDim2.fromScale(1, 1),
	v_u_35({
		["Rotation"] = 90,
		["Color"] = ColorSequence.new(Color3.fromHex("101112"), Color3.fromHex("2c3035"))
	}),
	v_u_34({
		["AnchorPoint"] = Vector2.new(0, 1),
		["BackgroundTransparency"] = 0.7,
		["Position"] = UDim2.fromScale(0, 1),
		["Size"] = UDim2.fromScale(1, 0.2),
		["BackgroundColor3"] = Color3.new(),
		v_u_35({
			["Rotation"] = 90,
			["Transparency"] = NumberSequence.new(1, 0)
		})
	}),
	[v31.Created] = function(p75)
		-- upvalues: (ref) v_u_70
		v_u_70 = p75
	end
}
local v77 = v_u_34(v76)
local v78 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundColor3"] = Color3.fromRGB(57, 57, 57),
	["BackgroundTransparency"] = 0.2,
	["Size"] = UDim2.fromScale(1, 0.07),
	["ZIndex"] = 9999,
	["Position"] = v_u_46("ForceLoading"):With(function()
		-- upvalues: (copy) v_u_46
		if v_u_46.ForceLoading then
			return UDim2.fromScale(0.5, 0.02)
		end
		task.wait(1)
		return UDim2.fromScale(0.5, -0.1)
	end):Tween({
		["Time"] = 1,
		["Easing"] = "Quint"
	})
}
local v79 = v_u_35({
	["Rotation"] = 90,
	["Color"] = ColorSequence.new(Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 0, 0))
})
local v80 = {
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(3.93, 0.25),
	["FontFace"] = v_u_13.FontDefault,
	["Text"] = "It may take around 1~4 minutes",
	["TextScaled"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextColor3"] = Color3.new(1, 1, 1),
	v_u_35({
		["Rotation"] = 90,
		["Color"] = ColorSequence.new(Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 0, 0))
	}),
	["Position"] = v_u_46("ForceLoading"):With(function()
		-- upvalues: (copy) v_u_46
		if not v_u_46.ForceLoading then
			return UDim2.fromScale(-0.3, 0.6)
		end
		task.wait(1)
		return UDim2.fromScale(0.2, 0.6)
	end):Tween({
		["Time"] = 0.2,
		["Easing"] = "Exp4"
	}),
	["TextTransparency"] = v_u_46("ForceLoading"):With(function()
		-- upvalues: (copy) v_u_46
		if not v_u_46.ForceLoading then
			return 1
		end
		task.wait(1)
		return 0.3
	end):Tween({
		["Time"] = 0.2,
		["Easing"] = "Quint"
	})
}
local v81 = v37(v80)
local v82 = {
	["AnchorPoint"] = Vector2.new(0, 1),
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(3.93, 0.45),
	["FontFace"] = v_u_13.FontBold,
	["Text"] = "Closing latest session...",
	["TextScaled"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextColor3"] = Color3.new(1, 1, 1),
	v_u_35({
		["Rotation"] = 90,
		["Color"] = ColorSequence.new(Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 0, 0))
	}),
	["Position"] = v_u_46("ForceLoading"):With(function()
		-- upvalues: (copy) v_u_46
		if not v_u_46.ForceLoading then
			return UDim2.fromScale(-0.3, 0.6)
		end
		task.wait(1)
		return UDim2.fromScale(0.2, 0.6)
	end):Tween({
		["Time"] = 0.2,
		["Easing"] = "Exp4"
	}),
	["TextTransparency"] = v_u_46("ForceLoading"):With(function()
		-- upvalues: (copy) v_u_46
		if not v_u_46.ForceLoading then
			return 1
		end
		task.wait(1)
		return 0
	end):Tween({
		["Time"] = 0.2,
		["Easing"] = "Quint"
	})
}
local v83 = v37(v82)
local v85 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Size"] = UDim2.fromScale(0.8, 0.8),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Position"] = v_u_46("ForceLoading"):With(function(_, p84)
		if not p84 then
			return UDim2.fromScale(0.5, 0.5)
		end
		task.wait(1)
		return UDim2.fromScale(0.1, 0.5)
	end):Tween({
		["Time"] = 1,
		["Easing"] = "Exp2"
	}),
	v36({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.9, 0.9),
		["Image"] = "rbxassetid://80078149518908",
		v_u_35({
			["Rotation"] = 90,
			["Color"] = ColorSequence.new(Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 0, 0))
		})
	}),
	v41({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Thickness"] = 1.5,
		["Transparency"] = 0.5,
		v_u_35({
			["Rotation"] = 90,
			["Color"] = ColorSequence.new(Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 0, 0))
		})
	}),
	v44({
		["Size"] = 0.1,
		v_u_35({
			["Rotation"] = 90,
			["Color"] = ColorSequence.new(Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 0, 0))
		})
	})
}
local v86 = v_u_34(v85)
local v87 = v41({
	["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	["Color"] = Color3.new(1, 1, 1),
	["Thickness"] = 1.5,
	["Transparency"] = 0.5,
	v_u_35({
		["Rotation"] = 90,
		["Color"] = ColorSequence.new(Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 0, 0))
	})
})
local v88 = v44({
	["Size"] = 0.1,
	v_u_35({
		["Rotation"] = 90,
		["Color"] = ColorSequence.new(Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 0, 0))
	})
})
local v90 = {
	["AspectRatio"] = v_u_46("ForceLoading"):With(function(_, p89)
		if not p89 then
			return 1
		end
		task.wait(1)
		return 5
	end):Tween({
		["Time"] = 1,
		["Easing"] = "Quart"
	})
}
__set_list(v78, 1, {v79, v81, v83, v86, v87, v88, v43(v90)})
local v91 = v_u_34(v78)
local v102 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.25, 0.25),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["GroupTransparency"] = 1,
	v36({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["Image"] = "rbxassetid://128962941464090",
		["ImageColor3"] = Color3.fromRGB(20, 20, 20),
		["BackgroundTransparency"] = 1,
		v36({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 1),
			["Image"] = "rbxassetid://128962941464090",
			["BackgroundTransparency"] = 1,
			v_u_35({
				["Rotation"] = -90,
				["Transparency"] = v_u_46("ObjectsLoaded,ObjectsToLoad"):With(function()
					-- upvalues: (copy) v_u_46
					local v92 = v_u_46.ObjectsLoaded / v_u_46.ObjectsToLoad
					local v93 = v_u_46.ObjectsToLoad == 0 and 1 or v92
					if v93 >= 1 then
						return NumberSequence.new(0)
					end
					if v93 <= 0 then
						return NumberSequence.new(1)
					end
					local v94 = NumberSequence.new
					local v95 = {}
					local v96 = NumberSequenceKeypoint.new(0, 0)
					local v97 = NumberSequenceKeypoint.new(v93, 0)
					local v98 = NumberSequenceKeypoint.new
					local v99 = v93 + 0.001
					__set_list(v95, 1, {v96, v97, v98(math.min(v99, 0.999), 1), NumberSequenceKeypoint.new(1, 1)})
					return v94(v95)
				end)
			}),
			v36({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(1, 1),
				["Image"] = "rbxassetid://102233159811015",
				["BackgroundTransparency"] = 1,
				["ImageTransparency"] = 1,
				[v31.Created] = function(p100)
					-- upvalues: (ref) v_u_67
					v_u_67 = p100
				end
			})
		})
	}),
	[v31.Created] = function(p101)
		-- upvalues: (ref) v_u_66
		v_u_66 = p101
	end
}
local v103 = v40(v102)
local v105 = v36({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(1.2, 1.4),
	["BackgroundTransparency"] = 1,
	["ImageTransparency"] = 1,
	["Image"] = "rbxassetid://124218619097464",
	["ImageColor3"] = Color3.new(),
	[v31.Created] = function(p104)
		-- upvalues: (ref) v_u_68
		v_u_68 = p104
	end
})
local v107 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(0.98, 0.95),
	["Visible"] = false,
	v_u_34({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(0.05, 1),
		v_u_34({
			["Size"] = UDim2.fromScale(1, 0.003),
			v_u_35({
				["Transparency"] = NumberSequence.new(0, 1)
			})
		}),
		v_u_34({
			["AnchorPoint"] = Vector2.new(0, 1),
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = UDim2.fromScale(1, 0.003),
			v_u_35({
				["Transparency"] = NumberSequence.new(0, 1)
			})
		}),
		v_u_34({
			["Size"] = UDim2.fromScale(0.03, 1)
		})
	}),
	v_u_34({
		["AnchorPoint"] = Vector2.new(1, 0),
		["Position"] = UDim2.fromScale(1, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(0.05, 1),
		v_u_34({
			["Size"] = UDim2.fromScale(1, 0.003),
			v_u_35({
				["Transparency"] = NumberSequence.new(1, 0)
			})
		}),
		v_u_34({
			["AnchorPoint"] = Vector2.new(0, 1),
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = UDim2.fromScale(1, 0.003),
			v_u_35({
				["Transparency"] = NumberSequence.new(1, 0)
			})
		}),
		v_u_34({
			["AnchorPoint"] = Vector2.new(1, 0),
			["Position"] = UDim2.fromScale(1, 0),
			["Size"] = UDim2.fromScale(0.03, 1)
		})
	}),
	[v31.Created] = function(p106)
		-- upvalues: (ref) v_u_69
		v_u_69 = p106
	end
}
local v108 = v40(v107)
local v110 = v37({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.63),
	["Size"] = UDim2.fromScale(0.8, 0.03),
	["ZIndex"] = 2,
	["FontFace"] = v_u_13.FontDefault,
	["Text"] = "Preparing...",
	["TextScaled"] = true,
	["MaxVisibleGraphemes"] = 0,
	[v31.Created] = function(p109)
		-- upvalues: (ref) v_u_65
		v_u_65 = p109
	end
})
local v114 = v45({
	["AnchorPoint"] = Vector2.one * 0.5,
	["Position"] = UDim2.fromScale(0.5, 0.8),
	["Size"] = UDim2.fromScale(0.2, 0.05),
	["BackgroundTransparency"] = 0.5,
	["Visible"] = false,
	["Text"] = "[ SKIP ]",
	[v31.CreatedAsync] = function(p_u_111)
		-- upvalues: (copy) v_u_46, (ref) v_u_26
		v_u_46("ShowMainMenu"):Observe(function(p112)
			-- upvalues: (copy) p_u_111
			if p112 then
				p_u_111.Visible = false
			end
		end)
		repeat
			task.wait()
		until v_u_26
		p_u_111.Visible = true
	end,
	["Callback"] = function(p113)
		-- upvalues: (ref) v_u_26
		if v_u_26 and coroutine.status(v_u_26) == "suspended" then
			task.spawn(v_u_26)
			p113.Visible = false
		end
	end
})
local v119 = v_u_34({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.98, 0.96),
	["ZIndex"] = 2,
	v_u_34({
		["Visible"] = v_u_46("LoadSent"):With(v62),
		["AnchorPoint"] = Vector2.new(0, 1),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 0.03),
		["Position"] = v_u_46("GradientLocation"):With(function(_, p115)
			local v116 = (0.15 - p115) / 0.15
			return UDim2.fromScale(0, v116 * 0.3 + 1)
		end),
		v_u_34({
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(1, 1),
			["ZIndex"] = 2,
			v_u_34({
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Size"] = UDim2.fromScale(0.002, 1)
			}),
			v_u_34({
				["AnchorPoint"] = Vector2.new(0, 1),
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Position"] = UDim2.fromScale(0, 1),
				["Size"] = UDim2.fromScale(1, 0.15)
			}),
			v_u_34({
				["AnchorPoint"] = Vector2.new(1, 0),
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Position"] = UDim2.fromScale(1, 0),
				["Size"] = UDim2.fromScale(0.002, 1)
			})
		}),
		v_u_34({
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(1, 1),
			v_u_34({
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Size"] = UDim2.fromScale(0.002, 1),
				["BorderColor3"] = Color3.fromRGB(47, 50, 63),
				["BorderSizePixel"] = 4
			}),
			v_u_34({
				["AnchorPoint"] = Vector2.new(0, 1),
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Position"] = UDim2.fromScale(0, 1),
				["Size"] = UDim2.fromScale(1, 0.15),
				["BorderColor3"] = Color3.fromRGB(47, 50, 63),
				["BorderSizePixel"] = 4
			}),
			v_u_34({
				["AnchorPoint"] = Vector2.new(1, 0),
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Position"] = UDim2.fromScale(1, 0),
				["Size"] = UDim2.fromScale(0.002, 1),
				["BorderColor3"] = Color3.fromRGB(47, 50, 63),
				["BorderSizePixel"] = 4
			})
		})
	}),
	v_u_34({
		["Visible"] = v_u_46("LoadSent"):With(v62),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 0.03),
		["Position"] = v_u_46("GradientLocation"):With(function(_, p117)
			local v118 = (0.15 - p117) / 0.15
			return UDim2.fromScale(0, -v118 * 0.3)
		end),
		v_u_34({
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(1, 1),
			["ZIndex"] = 2,
			v_u_34({
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Size"] = UDim2.fromScale(0.002, 1)
			}),
			v_u_34({
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Size"] = UDim2.fromScale(1, 0.15)
			}),
			v_u_34({
				["AnchorPoint"] = Vector2.new(1, 0),
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Position"] = UDim2.fromScale(1, 0),
				["Size"] = UDim2.fromScale(0.002, 1)
			})
		}),
		v_u_34({
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(1, 1),
			v_u_34({
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Size"] = UDim2.fromScale(0.002, 1),
				["BorderColor3"] = Color3.fromRGB(47, 50, 63),
				["BorderSizePixel"] = 4
			}),
			v_u_34({
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Size"] = UDim2.fromScale(1, 0.15),
				["BorderColor3"] = Color3.fromRGB(47, 50, 63),
				["BorderSizePixel"] = 4
			}),
			v_u_34({
				["AnchorPoint"] = Vector2.new(1, 0),
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["Position"] = UDim2.fromScale(1, 0),
				["Size"] = UDim2.fromScale(0.002, 1),
				["BorderColor3"] = Color3.fromRGB(47, 50, 63),
				["BorderSizePixel"] = 4
			})
		})
	})
})
local v123 = {
	["BackgroundTransparency"] = 1,
	["Position"] = v_u_46("LogoLocation"),
	["Size"] = UDim2.fromScale(0.4, 0.2),
	["Visible"] = v_u_46("ShowMainMenu,LoadSent"):With(function()
		-- upvalues: (copy) v_u_46
		local v120 = v_u_46.ShowMainMenu
		if v120 then
			v120 = not v_u_46.LoadSent
		end
		return v120
	end),
	["ZIndex"] = 3,
	v36({
		["BackgroundTransparency"] = 1,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.1, 0.5),
		["Rotation"] = -15,
		["Size"] = UDim2.fromScale(2, 2),
		["Image"] = "rbxassetid://71303562623605",
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		[v31.Created] = function(p121)
			-- upvalues: (ref) v_u_73
			v_u_73 = p121
		end
	}),
	v37({
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.1, 0.1),
		["Size"] = UDim2.fromScale(0.8, 0.8),
		["ZIndex"] = 2,
		["RichText"] = true,
		["Text"] = "<stroke color=\"#2f323f\" joins=\"miter\" thickness=\"5\" transparency=\"0\">Sol\'s RNG</stroke>",
		["TextScaled"] = true,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		v37({
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.03, 0.7),
			["Size"] = UDim2.fromScale(0.5, 0.3),
			["ZIndex"] = 2,
			["RichText"] = true,
			["Text"] = "<stroke color=\"#2f323f\" joins=\"miter\" thickness=\"5\" transparency=\"0\"><font color=\"#ffffff\">EON 1 - HALLOWEEN EVENT</font></stroke>",
			["TextScaled"] = true,
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			v_u_35({
				["Color"] = script.UIGradient.Color,
				["Rotation"] = 80
			})
		})
	}),
	[v31.Created] = function(p122)
		-- upvalues: (ref) v_u_72
		v_u_72 = p122
	end
}
local v124 = v_u_34(v123)
local v126 = v_u_34({
	["Size"] = UDim2.fromScale(1, 1),
	["ZIndex"] = 6,
	["Visible"] = v_u_46("LoadSent"),
	["BackgroundColor3"] = Color3.new(),
	[v31.CreatedAsync] = function(p125)
		-- upvalues: (copy) v_u_16, (copy) v_u_33, (ref) v_u_71, (ref) v_u_23, (copy) v_u_18, (copy) v_u_17, (copy) v_u_59, (copy) v_u_22
		if not v_u_16:GetAttribute("PlayBegin") then
			v_u_16:GetAttributeChangedSignal("PlayBegin"):Wait()
		end
		v_u_33.RunTween(p125, {
			["Time"] = 2,
			["Easing"] = "Linear"
		}, {
			["BackgroundTransparency"] = 1
		}, function()
			-- upvalues: (ref) v_u_71
			v_u_71.Enabled = false
		end)
		if v_u_23 then
			v_u_23:Disconnect()
			v_u_23 = nil
		end
		v_u_18.FieldOfView = 70
		v_u_17:Stop()
		v_u_59("Shine", "UISounds")
		v_u_33.RunTween(v_u_22, {
			["Time"] = 1,
			["Easing"] = "Linear"
		}, {
			["FarIntensity"] = 0
		}, function()
			-- upvalues: (ref) v_u_22
			v_u_22:Destroy()
		end)
	end
})
local v132 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = v_u_46("ShowMainMenu"):With(function(_, p127)
		if p127 then
			task.wait(0.5)
		end
		return UDim2.fromScale(0.5, p127 and 0.8 or 1)
	end):Tween({
		["Time"] = 1,
		["Easing"] = "Quint",
		["Direction"] = "Out"
	}),
	["Size"] = UDim2.fromScale(0.15, 0.08),
	["Visible"] = v_u_46("LoadSent"):With(v62),
	["Text"] = "",
	v_u_34({
		["Size"] = UDim2.fromScale(1.3, 1),
		["BackgroundTransparency"] = 0.8,
		["Position"] = UDim2.fromScale(-0.1, 0),
		v_u_35({
			["Transparency"] = NumberSequence.new(0, 1)
		})
	}),
	v37({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = 2,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextScaled"] = true,
		["Text"] = "Start",
		v41({
			["Color"] = Color3.fromRGB(47, 50, 63),
			["LineJoinMode"] = Enum.LineJoinMode.Miter,
			["Thickness"] = 4
		})
	}),
	[v31("MouseButton1Down")] = v_u_60,
	[v31("MouseEnter")] = function(p128)
		-- upvalues: (copy) v_u_59, (copy) v_u_33
		v_u_59("MouseHover", "UISounds")
		local v129 = p128:WaitForChild("Frame")
		v_u_33.RunTween(v129, {
			["Easing"] = "Quint",
			["Direction"] = "Out",
			["Time"] = 0.2
		}, {
			["BackgroundTransparency"] = 0.5
		})
	end,
	[v31("MouseLeave")] = function(p130)
		-- upvalues: (copy) v_u_33
		local v131 = p130:WaitForChild("Frame")
		v_u_33.RunTween(v131, {
			["Easing"] = "Quint",
			["Direction"] = "Out",
			["Time"] = 0.2
		}, {
			["BackgroundTransparency"] = 0.8
		})
	end
}
local v133 = v38(v132)
local v143 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = v_u_46("ShowMainMenu"):With(function(_, p134)
		if p134 then
			task.wait(0.75)
		end
		return UDim2.fromScale(0.5, p134 and 0.89 or 1)
	end):Tween({
		["Time"] = 1,
		["Easing"] = "Quint",
		["Direction"] = "Out"
	}),
	["Size"] = UDim2.fromScale(0.15, 0.05),
	["Visible"] = v_u_46("LoadSent"):With(v62),
	["Text"] = "",
	v_u_34({
		["Size"] = UDim2.fromScale(1.3, 1),
		["BackgroundTransparency"] = 0.8,
		["Position"] = UDim2.fromScale(-0.1, 0),
		v_u_35({
			["Transparency"] = NumberSequence.new(0, 1)
		})
	}),
	v37({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = 2,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextScaled"] = true,
		["Text"] = "UPDATE LOGS",
		v41({
			["Color"] = Color3.fromRGB(47, 50, 63),
			["LineJoinMode"] = Enum.LineJoinMode.Miter,
			["Thickness"] = 4
		})
	}),
	[v31("MouseEnter")] = function(p135)
		-- upvalues: (copy) v_u_59, (copy) v_u_33
		v_u_59("MouseHover", "UISounds")
		local v136 = p135:WaitForChild("Frame")
		v136:SetAttribute("Hover", true)
		v_u_33.RunTween(v136, {
			["Easing"] = "Quint",
			["Direction"] = "Out",
			["Time"] = 0.2
		}, {
			["BackgroundTransparency"] = 0.5
		})
	end,
	[v31("MouseLeave")] = function(p137)
		-- upvalues: (copy) v_u_33
		local v138 = p137:WaitForChild("Frame")
		v138:SetAttribute("Hover", false)
		v_u_33.RunTween(v138, {
			["Easing"] = "Quint",
			["Direction"] = "Out",
			["Time"] = 0.2
		}, {
			["BackgroundTransparency"] = 0.8
		})
	end,
	[v31("MouseButton1Down")] = function(p139)
		-- upvalues: (copy) v_u_46, (copy) v_u_33
		local v140 = p139:WaitForChild("Frame")
		v_u_46.ShowLogs = not v_u_46.ShowLogs
		v_u_33.RunTween(v140, {
			["Easing"] = "Quint",
			["Direction"] = "Out",
			["Time"] = 0.2
		}, {
			["BackgroundTransparency"] = 0.1
		})
	end,
	[v31("MouseButton1Up")] = function(p141)
		-- upvalues: (copy) v_u_33
		local v142 = p141:WaitForChild("Frame")
		v_u_33.RunTween(v142, {
			["Easing"] = "Quint",
			["Direction"] = "Out",
			["Time"] = 0.2
		}, {
			["BackgroundTransparency"] = v142:GetAttribute("Hover") and 0.5 or 0.8
		})
	end
}
local v144 = v38(v143)
local v146 = v_u_34({
	["BackgroundTransparency"] = 0,
	["BackgroundColor3"] = Color3.new(1, 1, 1),
	["Size"] = UDim2.fromScale(1, 1),
	["Visible"] = v_u_46("LoadSent"):With(v62),
	v_u_35({
		["Rotation"] = 90,
		["Transparency"] = v_u_46("GradientLocation"):With(function(_, p145)
			if p145 <= 0 then
				return NumberSequence.new(1)
			else
				return NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.7),
					NumberSequenceKeypoint.new(p145, 1),
					NumberSequenceKeypoint.new(1 - p145, 1),
					NumberSequenceKeypoint.new(1, 0.7)
				})
			end
		end)
	})
})
local v154 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = v_u_46("ShowLogs"):With(function(_, p147)
		return UDim2.fromScale(p147 and 0.85 or 1.225, 0.5)
	end):Tween({
		["Time"] = 0.2,
		["Easing"] = "Quint"
	}),
	["Size"] = UDim2.fromScale(0.25, 0.9),
	["Visible"] = v_u_46("LoadSent"):With(v62),
	v41({
		["Color"] = Color3.fromRGB(47, 50, 63),
		["Thickness"] = 6,
		["LineJoinMode"] = Enum.LineJoinMode.Miter,
		[v31.Created] = function(p148)
			while task.wait(3) and p148.Parent do
				local v149 = workspace.CurrentCamera.ViewportSize
				local v150 = v149.X
				local v151 = v149.Y
				p148.Thickness = 6 * (math.min(v150, v151) / 1154)
			end
		end
	}),
	[v31.Created] = function(p152)
		-- upvalues: (copy) v_u_12, (copy) v_u_30, (copy) v_u_28
		local v153 = require(v_u_12:WaitForChild("ChangeLogUI"))
		v_u_30(p152, v153.mainWindow)
		v153.renderItems(v_u_28)
	end
}
local v155 = v_u_34(v154)
local v158 = {
	["Visible"] = false,
	["Position"] = v_u_46("ShowMainMenu"):With(function()
		-- upvalues: (copy) v_u_46
		return UDim2.fromScale(0.05, v_u_46.ShowMainMenu and 0.1 or 1)
	end):Tween({
		["Time"] = 1,
		["Easing"] = "Quint",
		["Direction"] = "Out"
	}),
	[v31("Changed")] = function(p156, p157)
		-- upvalues: (copy) v_u_46
		if p157 == "Position" then
			v_u_46.LogoLocation = p156[p157]
		end
	end
}
__set_list(v74, 1, {v77, v91, v103, v105, v108, v110, v114, v119, v124, v126, v133, v144, v146, v155, v_u_34(v158)})
v_u_71 = v39(v74)
local function v_u_161(p159)
	-- upvalues: (ref) v_u_25, (ref) v_u_65
	if v_u_25 then
		v_u_65.MaxVisibleGraphemes = 0
		v_u_65.Text = p159
		task.wait()
		local v160 = 0
		for _, _ in utf8.graphemes(v_u_65.LocalizedText) do
			v160 = v160 + 1
			v_u_65.MaxVisibleGraphemes = v160
			task.wait(0.02)
		end
		v_u_65.MaxVisibleGraphemes = -1
	end
end
local function v_u_164()
	-- upvalues: (copy) v_u_34, (copy) v_u_35, (copy) v_u_30, (ref) v_u_71, (copy) v_u_6, (copy) v_u_21, (copy) v_u_1
	local v162 = v_u_34({
		["ZIndex"] = 4,
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["AnchorPoint"] = Vector2.new(1, 0),
		["Position"] = UDim2.fromScale(0, 0.02),
		["Size"] = UDim2.fromScale(1, 0.003),
		v_u_35({
			["Transparency"] = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.1, 0),
				NumberSequenceKeypoint.new(0.9, 0),
				NumberSequenceKeypoint.new(1, 1)
			})
		})
	})
	v_u_30(v_u_71, v162)
	v_u_6:Create(v162, v_u_21, {
		["Position"] = UDim2.fromScale(2, 0.02)
	}):Play()
	v_u_1:AddItem(v162, 1)
	local v163 = v_u_34({
		["ZIndex"] = 4,
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["AnchorPoint"] = Vector2.new(0, 1),
		["Position"] = UDim2.fromScale(1, 0.98),
		["Size"] = UDim2.fromScale(1, 0.003),
		v_u_35({
			["Transparency"] = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.1, 0),
				NumberSequenceKeypoint.new(0.9, 0),
				NumberSequenceKeypoint.new(1, 1)
			})
		})
	})
	v_u_30(v_u_71, v163)
	v_u_6:Create(v163, v_u_21, {
		["Position"] = UDim2.fromScale(-1, 0.98)
	}):Play()
	v_u_1:AddItem(v163, 1)
end
function v27.Start(_)
	-- upvalues: (copy) v_u_46, (copy) v_u_16, (copy) v_u_13, (copy) v_u_18, (copy) v_u_9, (ref) v_u_23, (copy) v_u_3, (ref) v_u_24, (ref) v_u_72, (ref) v_u_73, (copy) v_u_17, (copy) v_u_11, (ref) v_u_26, (ref) v_u_69, (copy) v_u_161, (copy) v_u_64, (copy) v_u_6, (copy) v_u_20, (ref) v_u_68, (ref) v_u_66, (copy) v_u_164, (copy) v_u_7, (copy) v_u_30, (ref) v_u_71, (copy) v_u_54, (ref) v_u_65, (ref) v_u_25, (ref) v_u_67, (ref) v_u_70, (copy) v_u_33, (copy) v_u_8, (copy) v_u_60
	v_u_46.ForceLoading = v_u_16:GetAttribute("ForceLoading")
	v_u_13.MainInterface.Enabled = false
	repeat
		task.wait()
	until game:IsLoaded()
	v_u_18.CameraType = Enum.CameraType.Scriptable
	v_u_18.CFrame = v_u_9:WaitForChild("Assets"):WaitForChild("StartCamera").Value
	v_u_23 = v_u_3.RenderStepped:Connect(function(p165)
		-- upvalues: (ref) v_u_24, (ref) v_u_72, (ref) v_u_46, (ref) v_u_73, (ref) v_u_18, (ref) v_u_17
		v_u_24 = v_u_24 + p165 * 60
		local v166 = v_u_72
		local v167 = v_u_46.LogoLocation
		local v168 = UDim2.new
		local v169 = v_u_24 / 50
		local v170 = 0.01 * math.sin(v169)
		local v171 = v_u_24 / 60
		v166.Position = v167 + v168(v170, 0.02 * math.sin(v171))
		local v172 = v_u_72
		local v173 = v_u_24 / 57
		v172.Rotation = 2 * math.sin(v173)
		local v174 = v_u_73
		local v175 = UDim2.fromScale(0.1, 0.5)
		local v176 = UDim2.new
		local v177 = v_u_24 / 47
		local v178 = 0.02 * math.sin(v177)
		local v179 = v_u_24 / 54
		v174.Position = v175 + v176(v178, 0.07 * math.sin(v179))
		local v180 = v_u_73
		local v181 = v180.Rotation
		local v182 = v_u_24 / 45
		v180.Rotation = v181 + (10 + 6 * math.sin(v182)) * p165
		local v183 = v_u_18
		local v184 = v_u_18.FieldOfView
		local v185 = 70 - v_u_17.PlaybackLoudness / 200
		local v186 = p165 * 30
		v183.FieldOfView = v184 + (v185 - v184) * v186
	end)
	local v_u_187 = {
		["Images"] = {
			93078324614894,
			124218619097464,
			80655809326808,
			6026663699,
			80078149518908,
			98990746335411,
			13903581452,
			81701304768834,
			88215744975941,
			118518202755893,
			109249412887109,
			89385280537407,
			84343333124251,
			87072085141165,
			114511367411774,
			133837799298627,
			117463837924009,
			121885328523247,
			133330322830100,
			117179469135052,
			139684764065055,
			70834917748722,
			130990989790970
		},
		["Sounds"] = {}
	}
	v_u_17:Play()
	local v_u_188 = v_u_11.Waitter.new("LoadingScreen")
	task.wait(3)
	v_u_26 = coroutine.running()
	local v_u_189 = true
	task.spawn(function()
		-- upvalues: (ref) v_u_69, (ref) v_u_161, (ref) v_u_13, (ref) v_u_64, (copy) v_u_187, (ref) v_u_9, (ref) v_u_46, (ref) v_u_6, (ref) v_u_20, (ref) v_u_68, (ref) v_u_66, (ref) v_u_189, (ref) v_u_164, (ref) v_u_7, (copy) v_u_188, (ref) v_u_11, (ref) v_u_30, (ref) v_u_71, (ref) v_u_54, (ref) v_u_26, (ref) v_u_65
		task.defer(function()
			-- upvalues: (ref) v_u_69
			for _ = 1, 3 do
				v_u_69.Visible = true
				task.wait(0.05)
				v_u_69.Visible = false
				task.wait(0.05)
			end
			v_u_69.Visible = true
		end)
		v_u_161("Preparing...")
		for _, v190 in ipairs(v_u_13.MainInterface.Parent:GetDescendants()) do
			if (v190:IsA("ImageLabel") or v190:IsA("ImageButton")) and v190.Image ~= "" then
				local v191 = v190.Image
				if typeof(v191) ~= "number" then
					v191 = v_u_64(1, v191:gsub("%D", ""))
				end
				if v191 and not table.find(v_u_187.Images, v191) then
					local v192 = v_u_187.Images
					table.insert(v192, v191)
				end
			elseif v190:IsA("Sound") then
				local v193 = v190.SoundId
				if typeof(v193) ~= "number" then
					v193 = v_u_64(1, v193:gsub("%D", ""))
				end
				if v193 and not table.find(v_u_187.Sounds, v193) then
					local v194 = v_u_187.Sounds
					table.insert(v194, v193)
				end
			end
		end
		for _, v195 in ipairs(v_u_9:GetDescendants()) do
			if (v195:IsA("ImageLabel") or v195:IsA("ImageButton")) and v195.Image ~= "" then
				local v196 = v195.Image
				if typeof(v196) ~= "number" then
					v196 = v_u_64(1, v196:gsub("%D", ""))
				end
				if v196 and not table.find(v_u_187.Images, v196) then
					local v197 = v_u_187.Images
					table.insert(v197, v196)
				end
			elseif v195:IsA("Sound") then
				local v198 = v195.SoundId
				if typeof(v198) ~= "number" then
					v198 = v_u_64(1, v198:gsub("%D", ""))
				end
				if v198 and not table.find(v_u_187.Sounds, v198) then
					local v199 = v_u_187.Sounds
					table.insert(v199, v198)
				end
			end
		end
		v_u_46.ObjectsToLoad = #v_u_187.Images + #v_u_187.Sounds
		v_u_6:Create(v_u_69, v_u_20, {
			["Size"] = UDim2.fromScale(0.95, 0.9)
		}):Play()
		v_u_6:Create(v_u_68, v_u_20, {
			["Size"] = UDim2.fromScale(1, 1),
			["ImageTransparency"] = 0.95
		}):Play()
		task.wait(1)
		v_u_6:Create(v_u_66, v_u_20, {
			["GroupTransparency"] = 0
		}):Play()
		task.wait(0.5)
		task.defer(function()
			-- upvalues: (ref) v_u_189, (ref) v_u_164
			while v_u_189 do
				v_u_164()
				task.wait(1)
				v_u_164()
				task.wait(2)
			end
		end)
		task.wait(2)
		v_u_161((("Loading Assets... [0/%*]"):format(v_u_46.ObjectsToLoad)))
		local v200 = v_u_9:WaitForChild("Assets"):WaitForChild("PreloadAnimations")
		local v201 = nil
		local v202 = 0
		local v203 = nil
		while true do
			v201 = v201 or v200:GetAttribute("Assets")
			if v201 then
				v203 = v200:GetChildren()
				v202 = #v203
			end
			if v202 and (v201 and v201 <= v202) then
				v_u_7:PreloadAsync(v203)
				for _, v_u_204 in ipairs(v_u_187.Images) do
					v_u_188:insert(v_u_11.Process.new(function()
						-- upvalues: (copy) v_u_204, (ref) v_u_30, (ref) v_u_71, (ref) v_u_54
						local v205 = Instance.new("ImageLabel")
						v205.Image = ("rbxassetid://%*"):format(v_u_204)
						v205.Size = UDim2.fromOffset(10, 10)
						v205.ZIndex = -10
						v205.BackgroundTransparency = 1
						v_u_30(v_u_71, v205)
						if not v205.IsLoaded then
							v_u_54(v205:GetPropertyChangedSignal("IsLoaded"), 3)
						end
						v205:Destroy()
					end):execute()):finally(function()
						-- upvalues: (ref) v_u_46, (ref) v_u_26, (ref) v_u_65
						local v206 = v_u_46
						v206.ObjectsLoaded = v206.ObjectsLoaded + 1
						if v_u_26 then
							v_u_65.Text = ("Loading Assets... [%*/%*]"):format(v_u_46.ObjectsLoaded, v_u_46.ObjectsToLoad)
						end
					end)
					task.wait()
				end
				for _, v_u_207 in ipairs(v_u_187.Sounds) do
					v_u_188:insert(v_u_11.Process.new(function()
						-- upvalues: (copy) v_u_207, (ref) v_u_54
						local v208 = Instance.new("Sound")
						v208.SoundId = ("rbxassetid://%*"):format(v_u_207)
						v208.Parent = script
						v208.Volume = 0
						v208:Play()
						if not v208.IsLoaded then
							v_u_54(v208:GetPropertyChangedSignal("IsLoaded"), 3)
						end
						v208:Destroy()
					end):execute()):finally(function()
						-- upvalues: (ref) v_u_46, (ref) v_u_26, (ref) v_u_65
						local v209 = v_u_46
						v209.ObjectsLoaded = v209.ObjectsLoaded + 1
						if v_u_26 then
							v_u_65.Text = ("Loading Assets... [%*/%*]"):format(v_u_46.ObjectsLoaded, v_u_46.ObjectsToLoad)
						end
					end)
					task.wait()
				end
				v_u_188:await():destroy()
				if v_u_26 and coroutine.status(v_u_26) == "suspended" then
					task.spawn(v_u_26)
				end
				return
			end
		end
	end)
	coroutine.yield()
	v_u_26 = nil
	task.wait(1)
	v_u_189 = false
	v_u_161("Loading Data...")
	v_u_25 = false
	v_u_6:Create(v_u_67, TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
		["ImageTransparency"] = 0
	}):Play()
	v_u_6:Create(v_u_66, TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
		["Size"] = UDim2.fromScale(0.3, 0.3)
	}):Play()
	task.wait(1.5)
	if not v_u_16:GetAttribute("Loaded") then
		v_u_16:GetAttributeChangedSignal("Loaded"):Wait()
	end
	v_u_6:Create(v_u_66, TweenInfo.new(1, Enum.EasingStyle.Linear), {
		["GroupTransparency"] = 1
	}):Play()
	v_u_6:Create(v_u_69, TweenInfo.new(1, Enum.EasingStyle.Linear), {
		["GroupTransparency"] = 1
	}):Play()
	v_u_6:Create(v_u_68, TweenInfo.new(1, Enum.EasingStyle.Linear), {
		["ImageTransparency"] = 1
	}):Play()
	v_u_6:Create(v_u_70, TweenInfo.new(1, Enum.EasingStyle.Linear), {
		["BackgroundTransparency"] = 1
	}):Play()
	v_u_6:Create(v_u_65, TweenInfo.new(1, Enum.EasingStyle.Linear), {
		["TextTransparency"] = 1
	}):Play()
	task.wait(1)
	v_u_33.RunTween(v_u_46, {
		["Easing"] = "Quart",
		["Direction"] = "Out",
		["Time"] = 0.5
	}, {
		["GradientLocation"] = 0.15
	})
	task.wait(0.5)
	v_u_46.ForceLoading = false
	v_u_46.ShowMainMenu = true
	v_u_46.LoadConnection:Disconnect()
	v_u_46.LoadConnection = nil
	local v210 = v_u_8:GetLocalPlayerTeleportData()
	if v210 and (v210.IsRejoin or v210.IsShutdown) then
		task.delay(2, v_u_60)
	end
end
v_u_46.LoadConnection = v_u_16:GetAttributeChangedSignal("ForceLoading"):Once(function()
	-- upvalues: (copy) v_u_46
	if not v_u_46.ShowMainMenu then
		v_u_46.ForceLoading = true
	end
end)
v_u_4:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
v_u_30(v_u_13.MainInterface.Parent, v_u_71)
return v27
