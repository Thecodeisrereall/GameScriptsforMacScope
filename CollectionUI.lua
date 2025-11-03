-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("Lighting")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("GuiService")
local v5 = game:GetService("ReplicatedStorage")
local v6 = v5:WaitForChild("Storage")
local v_u_7 = require(v6:WaitForChild("RarityDB"))
local v8 = v5:WaitForChild("Modules")
local v_u_9 = require(v8:WaitForChild("Utility"))
local v10 = require(v8:WaitForChild("Queue"))
local v11 = v8:WaitForChild("UI")
local v_u_12 = require(v11:WaitForChild("SceneUI"))
local v13 = v11:WaitForChild("Components")
local v_u_14 = require(v11:WaitForChild("Quad"))
local v15 = v5:WaitForChild("Assets"):WaitForChild("GroundModels")
local v_u_16 = workspace:WaitForChild("Map"):WaitForChild("Miscs"):WaitForChild("Wiki")
local v_u_17 = {
	["Island"] = v15:WaitForChild("Ground"),
	["Cave"] = v15:WaitForChild("Cave"),
	["Default"] = v_u_16:WaitForChild("WikiGround")
}
local v18 = v5:WaitForChild("Packets")
local v_u_19 = require(v18:WaitForChild("Aura"))
local v_u_20 = workspace.CurrentCamera
local v_u_21 = v1.LocalPlayer
v_u_9.Replica.WaitForReplica(v_u_21)
local v_u_22 = v10.new("CollectionUI")
local v_u_23 = v_u_16.Parent:WaitForChild(v_u_21.Name)
script:WaitForChild("Test", 1)
local _ = nil
local v24 = v_u_14.Class
local v_u_25 = v_u_14.Mount
local v26 = v_u_14.Event
local v27 = v_u_14.Store
local v28 = v24("Frame")
local v29 = v24("TextLabel")
local v30 = v24("CanvasGroup")
local v31 = v24("ImageLabel")
local v32 = v24("TextButton")
local v33 = v24("UIStroke")
local v34 = v24("ScrollingFrame")
local v35 = v24("UIListLayout")
local v36 = v24("ImageButton")
local v37 = v24("UIGradient")
local v38 = v24("ScreenGui")
local v_u_39 = v24(script:WaitForChild("Item"))
local v40 = v24(v13:WaitForChild("Shadow"))
local v41 = v24(v13:WaitForChild("Corner"))
local v42 = v24(v13:WaitForChild("AuraLabel"))
local v43 = v24(v13:WaitForChild("TextButton"))
local v_u_44 = v27.GetStore("Wiki")
local v_u_45 = v_u_14.Store.GetStore("MasterVolumes")
v_u_44.MusicInfo = false
v_u_44.MusicName = "Music Name"
v_u_44.MusicCreator = "Music Creator"
v_u_44.MusicPlaying = true
v_u_44.AudioSource = nil
v_u_44.IsLoadingWiki = false
v_u_44.PlayCutsceneVisible = false
v_u_44.WatchingAura = ""
v_u_44.AuraRequirement = ""
v_u_44.Description = ""
v_u_44.HideUIs = false
v_u_44.BackgroundType = "Default"
v_u_44.AuraTier = "Basic"
v_u_44.HasSkills = false
v_u_44.UsingSkill = false
v_u_44.Rarity = 0
v_u_44.LoadingText = "Loading Assets..."
v28.BackgroundColor3 = Color3.new()
v28.BorderSizePixel = 0
v29.TextColor3 = Color3.new(1, 1, 1)
v29.FontFace = v_u_14.FontBold
v29.BorderSizePixel = 0
v29.BackgroundColor3 = Color3.new()
v30.BackgroundColor3 = Color3.new()
v30.BorderSizePixel = 0
v31.BackgroundColor3 = Color3.new()
v31.BorderSizePixel = 0
v32.TextColor3 = Color3.new(1, 1, 1)
v32.FontFace = v_u_14.FontBold
v32.BorderSizePixel = 0
v32.BackgroundColor3 = Color3.new()
v33.Color = Color3.new(1, 1, 1)
v33.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v33.Thickness = 1.5
v33.Transparency = 0.5
v35.SortOrder = Enum.SortOrder.LayoutOrder
v36.BackgroundColor3 = Color3.new()
v36.BorderSizePixel = 0
v38.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
v38.ResetOnSpawn = false
local v46 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.2, 0.1),
	NumberSequenceKeypoint.new(0.5, 0),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
local v_u_47 = nil
local v_u_48 = nil
local v_u_49 = nil
local function v51(_, p50)
	return not p50
end
local v52 = {
	["Enabled"] = false,
	["DisplayOrder"] = 4
}
local v54 = v28({
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.02, 0.5),
	["Size"] = UDim2.fromScale(0.2, 0.9),
	["Visible"] = v_u_44("HideUIs"):With(v51),
	v29({
		["Size"] = UDim2.fromScale(1, 0.04),
		["BackgroundTransparency"] = 0.65,
		["Text"] = "Aura Collections",
		["TextScaled"] = true,
		v32({
			["AnchorPoint"] = Vector2.new(1, 0),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(1, 0),
			["Size"] = UDim2.fromScale(0.2, 1),
			["Text"] = "[Exit]",
			["TextScaled"] = true,
			[v26("MouseButton1Down")] = function()
				-- upvalues: (copy) v_u_9, (ref) v_u_47, (copy) v_u_2, (copy) v_u_14, (copy) v_u_45, (copy) v_u_20, (copy) v_u_21
				v_u_9.PlaySFX("Click", "UISounds")
				v_u_47.Enabled = false
				if not v_u_2:GetAttribute("AtmosphereEnabled") then
					v_u_2:SetAttribute("AtmosphereEnabled", true)
				end
				v_u_14.Tween.RunTween(v_u_45, {
					["Easing"] = "Linear",
					["Time"] = 3
				}, {
					["BackgroundMusic"] = 100
				})
				v_u_20.CameraSubject = (v_u_21.Character or v_u_21.CharacterAdded:Wait()):WaitForChild("Humanoid")
				v_u_14.MainInterface.Enabled = true
			end
		}),
		v33({}),
		v41({})
	}),
	v34({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.05),
		["Size"] = UDim2.fromScale(1, 0.94),
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["ScrollBarThickness"] = 0,
		v35({}),
		[v26.Created] = function(p53)
			-- upvalues: (ref) v_u_48
			v_u_48 = p53
		end
	}),
	v40({}),
	v33({})
})
local v56 = {
	["Visible"] = v_u_44("HideUIs"):With(v51),
	["AnchorPoint"] = Vector2.new(0, 1),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.225, 0.95),
	["Size"] = UDim2.fromScale(0.2, 0.1),
	["GroupTransparency"] = v_u_44("MusicInfo"):With(function(_, p55)
		return p55 and 0 or 1
	end):Tween({
		["Time"] = 0.2,
		["Easing"] = "Quint"
	})
}
local v58 = v29({
	["Position"] = UDim2.fromScale(0.04, 0.07),
	["Size"] = UDim2.fromScale(0.6, 0.4),
	["BackgroundTransparency"] = 1,
	["Text"] = v_u_44("MusicName"):With(function(_, p57)
		return "\226\153\171 " .. p57
	end),
	["TextScaled"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left
})
local v60 = v29({
	["Position"] = UDim2.fromScale(0.04, 0.4),
	["Size"] = UDim2.fromScale(0.95, 0.3),
	["BackgroundTransparency"] = 1,
	["Text"] = v_u_44("MusicCreator"):With(function(_, p59)
		return "by " .. p59
	end),
	["TextScaled"] = true,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	["TextTransparency"] = 0.5
})
local v62 = v36({
	["AnchorPoint"] = Vector2.new(1, 0),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.95, 0.2),
	["Size"] = UDim2.fromScale(0.4, 0.4),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Image"] = v_u_44("MusicPlaying"):With(function(_, p61)
		return p61 and "http://www.roblox.com/asset/?id=6026663719" or "http://www.roblox.com/asset/?id=6026663699"
	end),
	[v26("MouseButton1Down")] = function()
		-- upvalues: (copy) v_u_9, (copy) v_u_44
		v_u_9.PlaySFX("Click", "UISounds")
		v_u_44.MusicPlaying = not v_u_44.MusicPlaying
	end
})
local v63 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["BackgroundTransparency"] = 0.6,
	["Position"] = UDim2.fromScale(0.5, 0.8),
	["Size"] = UDim2.fromScale(0.95, 0.04)
}
local v72 = {
	["BackgroundColor3"] = Color3.new(1, 1, 1),
	["Size"] = UDim2.fromScale(0, 1),
	v31({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(1, 0.5),
		["Image"] = "http://www.roblox.com/asset/?id=6031625146",
		["Size"] = UDim2.fromScale(3.5, 3.5),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY
	}),
	[v26.CreatedAsync] = function(p_u_64)
		-- upvalues: (copy) v_u_44, (copy) v_u_3, (ref) v_u_47
		local v_u_65 = v_u_44.AudioSource
		v_u_3.RenderStepped:Connect(function()
			-- upvalues: (ref) v_u_47, (ref) v_u_44, (ref) v_u_65, (copy) p_u_64
			if v_u_47 and (v_u_47.Enabled and (v_u_44.MusicInfo and v_u_44.AudioSource)) then
				v_u_44.AudioSource.Playing = v_u_44.MusicPlaying
				if v_u_44.MusicPlaying then
					v_u_65 = v_u_44.AudioSource
					local v66 = v_u_44.AudioSource
					local v67 = p_u_64
					local v68 = UDim2.fromScale
					local v69 = v66.TimePosition
					local v70 = v66.TimeLength
					local v71 = v69 / math.max(v70, 0.0001)
					v67.Size = v68(math.clamp(v71, 0, 1), 1)
					return
				end
				if v_u_65 ~= v_u_44.AudioSource then
					v_u_65 = v_u_44.AudioSource
					p_u_64.Size = UDim2.fromScale(0, 1)
				end
			end
		end)
	end
}
__set_list(v63, 1, {v28(v72), v28({
	["AnchorPoint"] = Vector2.new(0, 0.5),
	["Size"] = UDim2.fromScale(1, 3),
	["Position"] = UDim2.fromScale(0, 0.5),
	["BackgroundTransparency"] = 1,
	v28({
		["AnchorPoint"] = Vector2.new(1, 0),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["Position"] = UDim2.fromScale(1, 0),
		["Size"] = UDim2.new(0, 1, 1, 0)
	}),
	v28({
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["Size"] = UDim2.new(0, 1, 1, 0)
	})
})})
local v73 = v28(v63)
local v74 = v40({})
local v75 = v41({
	["Size"] = 0.1
})
local v77 = {
	["Transparency"] = v_u_44("MusicInfo"):With(function(_, p76)
		return p76 and 0.5 or 1
	end):Tween({
		["Time"] = 0.2,
		["Easing"] = "Quint"
	})
}
__set_list(v56, 1, {v58, v60, v62, v73, v74, v75, v33(v77)})
local v78 = v30(v56)
local v81 = {
	["AnchorPoint"] = Vector2.new(0, 1),
	["BackgroundTransparency"] = 0.4,
	["Position"] = v_u_44("MusicInfo"):With(function(_, p79)
		return UDim2.fromScale(0.225, p79 and 0.84 or 0.95)
	end):Tween({
		["Time"] = 0.3,
		["Easing"] = "Quint"
	}),
	["Size"] = UDim2.fromScale(0.15, 0.04),
	["Text"] = "Replay Cutscene",
	["Visible"] = v_u_44("PlayCutsceneVisible,HideUIs"):With(function()
		-- upvalues: (copy) v_u_44
		if v_u_44.HideUIs then
			return false
		else
			return v_u_44.PlayCutsceneVisible
		end
	end),
	["HoverScale"] = 1,
	["Callback"] = function()
		-- upvalues: (copy) v_u_12, (copy) v_u_44
		v_u_12.PlayRollEffect(v_u_44.WatchingAura, v_u_44.Rarity, true)
	end,
	[v26.Created] = function(p80)
		-- upvalues: (ref) v_u_49
		v_u_49 = p80
	end
}
local v82 = v43(v81)
local v116 = {
	["AnchorPoint"] = Vector2.new(1, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = v_u_44("HasSkills"):With(function(_, p83)
		return UDim2.fromScale(0.98, p83 and 0.45 or 0.5)
	end):Tween({
		["Time"] = 0.2
	}),
	["Size"] = UDim2.fromScale(0.2, 0.6),
	["Visible"] = v_u_44("HideUIs"):With(v51),
	v28({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 0.65,
		["Position"] = UDim2.fromScale(0.5, 0.11),
		["Size"] = UDim2.fromScale(0.9, 0.15),
		v31({
			["AnchorPoint"] = Vector2.new(0.5, 1),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.5, 0),
			["Rotation"] = 0,
			["Size"] = UDim2.fromScale(0.3, 0.15),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = "rbxassetid://139156179732082"
		}),
		v37({
			["Rotation"] = 0,
			["Transparency"] = v46
		}),
		v28({
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundTransparency"] = 1,
			["ZIndex"] = 2,
			v28({
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["AnchorPoint"] = Vector2.new(0, 1),
				["BackgroundTransparency"] = 0,
				["Position"] = UDim2.fromScale(0, 1),
				["Size"] = UDim2.new(1, 0, 0, 1),
				v37({
					["Rotation"] = 0,
					["Transparency"] = v46
				})
			}),
			v28({
				["BackgroundColor3"] = Color3.new(1, 1, 1),
				["BackgroundTransparency"] = 0,
				["Size"] = UDim2.new(1, 0, 0, 1),
				v37({
					["Rotation"] = 0,
					["Transparency"] = v46
				})
			})
		}),
		v28({
			["BackgroundTransparency"] = 1,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.4),
			["Size"] = UDim2.fromScale(1, 0.6),
			v42({
				["BackgroundTransparency"] = 1,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(1, 1),
				["Aura"] = v_u_44("WatchingAura"):With(function(_, p84)
					return #p84 > 0 and p84 and p84 or "Common"
				end)
			}),
			v42({
				["BackgroundTransparency"] = 1,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 1.1),
				["Size"] = UDim2.fromScale(1, 0.5),
				["Aura"] = v_u_44("WatchingAura"):With(function(_, p85)
					return #p85 > 0 and p85 and p85 or "Common"
				end),
				["UseCustomText"] = true,
				["Text"] = v_u_44("WatchingAura"):With(function(_, p86)
					-- upvalues: (copy) v_u_7
					if #p86 <= 0 then
						return ""
					end
					local v87 = v_u_7:GetValue(p86)
					return v87.LimitedTimestamp and DateTime.now().UnixTimestamp > v87.LimitedTimestamp and "Unobtainable" or v87.RarityString
				end)
			})
		})
	}),
	v28({
		["BackgroundTransparency"] = 0.5,
		["Position"] = UDim2.fromScale(0.5, 0.195),
		["Size"] = UDim2.fromScale(0.9, 0.045),
		["AnchorPoint"] = Vector2.new(0.5, 0),
		v37({
			["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
		}),
		v29({
			["Position"] = UDim2.fromScale(0, -0.1),
			["Size"] = UDim2.fromScale(1, 1.1),
			["BackgroundTransparency"] = 1,
			["TextScaled"] = true,
			["Text"] = v_u_44("AuraTier"):With(function(_, p88)
				return p88:upper()
			end),
			v37({
				[v26.CreatedAsync] = function(p_u_89)
					-- upvalues: (copy) v_u_44
					p_u_89:SetAttribute("Follow", v_u_44.AuraTier)
					v_u_44("AuraTier"):Observe(function()
						-- upvalues: (copy) p_u_89, (ref) v_u_44
						p_u_89:SetAttribute("Follow", v_u_44.AuraTier)
					end)
				end,
				[v26("Changed")] = function(p90, p91)
					if p91 == "Rotation" and p90.Rotation ~= 0 then
						p90.Rotation = 0
					end
				end
			}),
			v33({
				["Color"] = Color3.new(),
				["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual
			})
		})
	}),
	v28({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromScale(0.5, 0.25),
		["Size"] = UDim2.fromScale(0.9, 0.2),
		v28({
			["BackgroundTransparency"] = 1,
			["Size"] = UDim2.fromScale(1, 1),
			v29({
				["BackgroundTransparency"] = 1,
				["LayoutOrder"] = 0,
				["Size"] = UDim2.fromScale(1, 0.238),
				["TextScaled"] = true,
				["Text"] = v_u_44("AuraRequirement"):With(function(_, p92)
					return #p92 > 0 and (p92:split("\n")[1] or "") or ""
				end),
				v28({
					["BackgroundColor3"] = Color3.new(1, 1, 1),
					["AnchorPoint"] = Vector2.new(0.5, 0),
					["Position"] = UDim2.fromScale(0.5, 1),
					["Size"] = UDim2.new(0.9, 0, 0, 1),
					v37({
						["Rotation"] = 0,
						["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
					})
				})
			}),
			v29({
				["BackgroundTransparency"] = 1,
				["LayoutOrder"] = 1,
				["Size"] = UDim2.fromScale(1, 0.238),
				["TextScaled"] = true,
				["RichText"] = true,
				[v26.CreatedAsync] = function(p_u_93)
					-- upvalues: (copy) v_u_44
					local function v98(p94)
						-- upvalues: (copy) p_u_93
						local v95 = #p94 > 0 and (p94:split("\n")[p_u_93.LayoutOrder + 1] or "") or ""
						local v96 = 0
						for _, v97 in p94:split("\n") do
							if #v97 <= 0 then
								v96 = v96 + 1
							end
						end
						p_u_93.Visible = #v95 > 0 and true or v96 >= 3
						p_u_93.Text = #v95 > 0 and v95 and v95 or "None"
					end
					v98(v_u_44.AuraRequirement)
					v_u_44("AuraRequirement"):Observe(v98)
				end
			}),
			v29({
				["BackgroundTransparency"] = 1,
				["LayoutOrder"] = 2,
				["Size"] = UDim2.fromScale(1, 0.238),
				["TextScaled"] = true,
				["RichText"] = true,
				[v26.CreatedAsync] = function(p_u_99)
					-- upvalues: (copy) v_u_44
					local v100 = v_u_44.AuraRequirement
					local v101 = #v100 > 0 and (v100:split("\n")[p_u_99.LayoutOrder + 1] or "") or ""
					p_u_99.Visible = #v101 > 0
					p_u_99.Text = v101
					v_u_44("AuraRequirement"):Observe(function(p102)
						-- upvalues: (copy) p_u_99
						local v103 = #p102 > 0 and (p102:split("\n")[p_u_99.LayoutOrder + 1] or "") or ""
						p_u_99.Visible = #v103 > 0
						p_u_99.Text = v103
					end)
				end
			}),
			v29({
				["BackgroundTransparency"] = 1,
				["LayoutOrder"] = 3,
				["Size"] = UDim2.fromScale(1, 0.238),
				["TextScaled"] = true,
				["RichText"] = true,
				[v26.CreatedAsync] = function(p_u_104)
					-- upvalues: (copy) v_u_44
					local v105 = v_u_44.AuraRequirement
					local v106 = #v105 > 0 and (v105:split("\n")[p_u_104.LayoutOrder + 1] or "") or ""
					p_u_104.Visible = #v106 > 0
					p_u_104.Text = v106
					v_u_44("AuraRequirement"):Observe(function(p107)
						-- upvalues: (copy) p_u_104
						local v108 = #p107 > 0 and (p107:split("\n")[p_u_104.LayoutOrder + 1] or "") or ""
						p_u_104.Visible = #v108 > 0
						p_u_104.Text = v108
					end)
				end
			}),
			v35({})
		}),
		v37({
			["Rotation"] = 90,
			["Transparency"] = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.4),
				NumberSequenceKeypoint.new(0.3, 0.6),
				NumberSequenceKeypoint.new(0.5, 0.8),
				NumberSequenceKeypoint.new(1, 0.8)
			})
		}),
		v33({}),
		v41({
			["Size"] = 0.1
		}),
		v40({})
	}),
	v28({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["BackgroundTransparency"] = 0.8,
		["Position"] = UDim2.fromScale(0.5, 0.48),
		["Size"] = UDim2.fromScale(0.9, 0.5),
		["Visible"] = v_u_44("HideUIs"):With(v51),
		v34({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.95, 0.94),
			["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
			["ScrollBarThickness"] = 0,
			["CanvasSize"] = UDim2.new(),
			v29({
				["BackgroundTransparency"] = 1,
				["TextWrapped"] = true,
				["AutomaticSize"] = Enum.AutomaticSize.Y,
				["Size"] = UDim2.new(1),
				["RichText"] = true,
				["Text"] = v_u_44("Description"),
				["TextXAlignment"] = Enum.TextXAlignment.Left,
				[v26.CreatedAsync] = function(p_u_109)
					-- upvalues: (copy) v_u_14
					local function v113()
						-- upvalues: (copy) p_u_109, (ref) v_u_14
						local v110 = p_u_109
						local v111 = v_u_14.MainInterface.AbsoluteSize.Y * 0.0225
						local v112 = math.floor(v111)
						v110.TextSize = math.max(v112, 1)
					end
					local v114 = v_u_14.MainInterface.AbsoluteSize.Y * 0.0225
					local v115 = math.floor(v114)
					p_u_109.TextSize = math.max(v115, 1)
					v_u_14.ScreenUpdated:Connect(v113)
				end
			})
		}),
		v37({
			["Transparency"] = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.4, 0.8), NumberSequenceKeypoint.new(1, 0.8) })
		}),
		v33({}),
		v41({
			["Size"] = 0.04
		})
	}),
	v40({}),
	v41({
		["Size"] = 0.02
	}),
	v33({})
}
local v117 = v28(v116)
local v124 = {
	["BackgroundTransparency"] = 0.8,
	["BackgroundColor3"] = Color3.new(),
	["Size"] = UDim2.fromScale(1, 1),
	["AnchorPoint"] = Vector2.new(0, 1),
	["Position"] = UDim2.fromScale(0, 1),
	["ZIndex"] = 10,
	["Visible"] = v_u_44("IsLoadingWiki"),
	["AutoButtonColor"] = false,
	v31({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(0.15, 0.15),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Image"] = "rbxassetid://4463059046",
		["ImageTransparency"] = 0.4,
		[v26.CreatedAsync] = function(p_u_118)
			-- upvalues: (copy) v_u_3
			local v_u_119 = 0
			v_u_3.RenderStepped:Connect(function(p120)
				-- upvalues: (ref) v_u_119, (copy) p_u_118
				v_u_119 = v_u_119 + p120 * 150
				p_u_118.Rotation = v_u_119
			end)
		end
	}),
	v29({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.6),
		["Size"] = UDim2.fromScale(0.3, 0.06),
		["Text"] = v_u_44("LoadingText"),
		["TextTransparency"] = 0.4,
		["TextScaled"] = true
	}),
	[v26.CreatedAsync] = function(p_u_121)
		-- upvalues: (copy) v_u_14, (copy) v_u_4
		local v_u_122 = v_u_14.MainInterface
		local function v123()
			-- upvalues: (copy) p_u_121, (copy) v_u_122, (ref) v_u_4
			p_u_121.Size = UDim2.fromOffset(v_u_122.AbsoluteSize.X, v_u_122.AbsoluteSize.Y + v_u_4.TopbarInset.Height)
		end
		p_u_121.Size = UDim2.fromOffset(v_u_122.AbsoluteSize.X, v_u_122.AbsoluteSize.Y + v_u_4.TopbarInset.Height)
		v_u_14.ScreenUpdated:Connect(v123)
	end
}
local v125 = v36(v124)
local v126 = {
	["AnchorPoint"] = Vector2.new(1, 0.5),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.98, 0.831),
	["Size"] = UDim2.fromScale(0.2, 0.137),
	["Visible"] = v_u_44("HasSkills")
}
local v127 = v29({
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromScale(1, 0.2),
	["Text"] = "Skill Preview",
	["TextScaled"] = true
})
local v129 = {
	["BackgroundTransparency"] = 1,
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.2),
	["Size"] = UDim2.fromScale(0.95, 0.75),
	["CanvasSize"] = UDim2.new(),
	["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
	["ScrollBarThickness"] = 0,
	v35({
		["Padding"] = UDim.new(0.02, 0)
	}),
	[v26.Created] = function(p128)
		-- upvalues: (copy) v_u_44
		v_u_44.SkillList = p128
	end
}
__set_list(v126, 1, {v127, v34(v129), v33({}), v41({
	["Size"] = 0.09
}), v40({})})
__set_list(v52, 1, {v54, v78, v82, v117, v125, v28(v126), v43({
	["AnchorPoint"] = Vector2.new(0, 1),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.93, 0.99),
	["Size"] = UDim2.fromScale(0.06, 0.03),
	["Text"] = v_u_44("HideUIs"):With(function(_, p130)
		return ("%* UI"):format(p130 and "Show" or "Hide")
	end),
	["CornerSize"] = 0.25,
	["HoverScale"] = 1,
	["Callback"] = function()
		-- upvalues: (copy) v_u_44
		v_u_44.HideUIs = not v_u_44.HideUIs
	end
}), v43({
	["AnchorPoint"] = Vector2.new(0, 1),
	["BackgroundColor3"] = Color3.new(),
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.843, 0.99),
	["Size"] = UDim2.fromScale(0.078, 0.03),
	["Text"] = v_u_44("BackgroundType"),
	["CornerSize"] = 0.25,
	["HoverScale"] = 1,
	["Visible"] = v_u_44("HideUIs"):With(v51),
	["GlobalColor3"] = v_u_44("BackgroundType"):With(function(_, p131)
		if p131 == "Default" then
			return Color3.new(1, 1, 1)
		elseif p131 == "Island" then
			return ColorSequence.new(Color3.fromRGB(170, 255, 165), Color3.fromRGB(75, 151, 75))
		else
			return ColorSequence.new(Color3.fromRGB(158, 158, 158), Color3.fromRGB(75, 75, 75))
		end
	end),
	["Callback"] = function()
		-- upvalues: (copy) v_u_44
		if v_u_44.BackgroundType == "Default" then
			v_u_44.BackgroundType = "Island"
			return
		elseif v_u_44.BackgroundType == "Island" then
			v_u_44.BackgroundType = "Cave"
		else
			v_u_44.BackgroundType = "Default"
		end
	end
})})
v_u_47 = v38(v52)
local function v_u_140(p132)
	-- upvalues: (copy) v_u_44, (copy) v_u_7, (copy) v_u_19, (ref) v_u_23, (copy) v_u_9
	if v_u_44.UsingSkill or v_u_44.IsLoadingWiki then
		return
	end
	v_u_44.IsLoadingWiki = true
	v_u_44.LoadingText = "Loading Assets..."
	local v133 = v_u_7:GetValue(p132)
	v_u_19.LoadPreview.send(p132)
	local v134 = os.clock()
	while true do
		task.wait(0.5)
		if os.clock() - v134 > 5 then
			v134 = os.clock() + 2
			v_u_19.ReloadModel.send()
		end
		local v135 = v_u_23
		if typeof(v135:GetAttribute("Loaded")) == "number" then
			v_u_44.WatchingAura = p132
			v_u_44.AuraRequirement = v133.Requirement
			v_u_44.PlayCutsceneVisible = (v133.ShowOnFilter or (v133.ShowCutsceneButton or not v133.Craftable and (v133.Rarity ~= nil and v133.Rarity > 0))) and true or false
			v_u_44.AuraTier = v133.TierOverride or (v133.Unobtainable and "Unobtainable" or (v133.Requirement:find("Required") ~= nil and "Challenged" or (v133.LimitedTimestamp and "Event" or v_u_9.GetTierByRarity(v133.GeneralRarity))))
			v_u_44.LoadingText = "Loading Credits..."
			v_u_44.Description = (v_u_7:getDescription(p132) or "Empty"):gsub("\\n", "\n")
			for _, v136 in v_u_44.SkillList:GetChildren() do
				if v136:IsA("TextButton") then
					v136:Destroy()
				end
			end
			local _ = v133.AuraSkills
			if not v133.AudioInfo then
				v_u_44.AudioSource = nil
				v_u_44.MusicInfo = false
				goto l36
			end
			v_u_44.MusicName = v133.AudioInfo.Name or "[None]"
			v_u_44.MusicCreator = v133.AudioInfo.Author or "[Unknown]"
			local v137 = v_u_44
			for _, v139 in v_u_23:GetDescendants() do
				if v139:HasTag("AuraBGM") then
					::l34::
					v137.AudioSource = v139
					v_u_44.MusicInfo = true
					::l36::
					v_u_44.Rarity = v133.GeneralRarity
					v_u_44.IsLoadingWiki = false
					return
				end
			end
			local v139 = nil
			goto l34
		end
	end
end
v_u_25(v_u_14.MainInterface.Parent, v_u_47)
task.defer(function()
	-- upvalues: (copy) v_u_7, (copy) v_u_22, (copy) v_u_39, (copy) v_u_25, (ref) v_u_48, (copy) v_u_140
	local v_u_141 = v_u_7:GetList()
	local v142 = 0
	local v_u_143 = {}
	for v144, v_u_145 in pairs(v_u_141) do
		v142 = v142 + 1
		if v_u_145.Locked then
			v_u_22:insert(v_u_39, {
				["Index"] = v144,
				["Locked"] = true,
				["Order"] = v142,
				["Visible"] = not v_u_145.Hidden
			}):andThen(function(p146)
				-- upvalues: (copy) v_u_143
				v_u_143[p146.Index] = p146
				return p146
			end):andThen(v_u_25, v_u_48)
		else
			v_u_22:insert(v_u_39, {
				["Index"] = v144,
				["Locked"] = false,
				["Order"] = v142,
				["AuraName"] = v_u_145.Value,
				["Callback"] = function()
					-- upvalues: (ref) v_u_140, (copy) v_u_145
					v_u_140(v_u_145.Value)
				end
			}):andThen(function(p147)
				-- upvalues: (copy) v_u_143
				v_u_143[p147.Index] = p147
				return p147
			end):andThen(v_u_25, v_u_48)
		end
		if v_u_145.Skins then
			for v148, v_u_149 in pairs(v_u_145.Skins) do
				v142 = v142 + 1
				local v150
				if v_u_145.Locked then
					v150 = nil
				else
					v150 = v_u_145.Value or nil
				end
				if v_u_149.Locked then
					v_u_22:insert(v_u_39, {
						["Index"] = v148,
						["Locked"] = true,
						["Order"] = v142,
						["IsSkin"] = true,
						["RootIndex"] = v144,
						["RootAura"] = v150,
						["Visible"] = not v_u_149.Hidden
					}):andThen(function(p151)
						-- upvalues: (copy) v_u_143
						v_u_143[p151.Index] = p151
						return p151
					end):andThen(v_u_25, v_u_48)
				else
					v_u_22:insert(v_u_39, {
						["Index"] = v148,
						["Locked"] = false,
						["IsSkin"] = true,
						["RootIndex"] = v144,
						["RootAura"] = v150,
						["AuraName"] = v_u_149.Value,
						["Order"] = v142,
						["Callback"] = function()
							-- upvalues: (ref) v_u_140, (copy) v_u_149
							v_u_140(v_u_149.Value)
						end
					}):andThen(function(p152)
						-- upvalues: (copy) v_u_143
						v_u_143[p152.Index] = p152
						return p152
					end):andThen(v_u_25, v_u_48)
				end
				task.wait()
			end
		end
		task.wait()
	end
	v_u_7.ListUpdated:Connect(function(p153, p154)
		-- upvalues: (copy) v_u_143, (copy) v_u_141, (ref) v_u_7, (ref) v_u_140
		local v_u_155 = v_u_143[p153]
		if typeof(p153) == "number" then
			v_u_155.AuraName = v_u_141[p153].Value
			if v_u_141[p153].Skins then
				for v156, _ in v_u_141[p153].Skins do
					local v157 = v_u_143[v156]
					if v157 then
						v157.RootAura = v_u_155.AuraName
					end
				end
			end
		else
			v_u_155.AuraName = v_u_141[v_u_7:GetValue(p154).Index].Skins[p153].Value
		end
		v_u_155.Visible = true
		v_u_155.Locked = false
		function v_u_155.Callback()
			-- upvalues: (ref) v_u_140, (copy) v_u_155
			v_u_140(v_u_155.AuraName)
		end
	end)
end)
v_u_44("WikiDummy"):Observe(function(p158)
	-- upvalues: (ref) v_u_23
	v_u_23:Destroy()
	v_u_23 = p158
end)
v_u_44("AudioSource"):Observe(function(p159)
	-- upvalues: (copy) v_u_44
	if p159 then
		p159.Playing = v_u_44.MusicPlaying
	end
end)
v_u_44("MusicPlaying"):Observe(function(p160)
	-- upvalues: (copy) v_u_44
	if v_u_44.AudioSource then
		v_u_44.AudioSource.Playing = p160
	end
end)
v_u_44("BackgroundType"):Observe(function(p161)
	-- upvalues: (copy) v_u_17, (copy) v_u_16
	for v162, v163 in v_u_17 do
		v163.Parent = v162 == p161 and v_u_16 or nil
	end
end)
v_u_47:GetPropertyChangedSignal("Enabled"):Connect(function()
	-- upvalues: (copy) v_u_2, (ref) v_u_47
	v_u_2:SetAttribute("WeatherEnabled", not v_u_47.Enabled)
end)
v_u_2:GetAttributeChangedSignal("DisableUI"):Connect(function()
	-- upvalues: (copy) v_u_2, (ref) v_u_47, (copy) v_u_21
	if v_u_2:GetAttribute("DisableUI") then
		v_u_47.Parent = v_u_21.PlayerScripts
	else
		v_u_47.Parent = v_u_21.PlayerGui
	end
end)
local v164 = v_u_47
for v165, v166 in v_u_17 do
	if v165 ~= "Default" then
		v166:PivotTo(v_u_17.Default.CFrame)
	end
end
v_u_140("Common")
return v164
