-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
game:GetService("Players")
local v_u_1 = game:GetService("GuiService")
local v_u_2 = game:GetService("TextService")
local v3 = game:GetService("ReplicatedStorage")
workspace:WaitForChild("Map"):WaitForChild("Miscs"):WaitForChild("Bookcase")
local v4 = v3:WaitForChild("Modules")
local v5 = v4:WaitForChild("UI")
local v_u_6 = require(v5:WaitForChild("Quad"))
local v_u_7 = require(v4:WaitForChild("Utility"))
local v8 = v3:WaitForChild("Storage")
local v_u_9 = require(v8:WaitForChild("LoreBooks"))
local v_u_10 = {}
local v_u_11 = {}
local v12 = v_u_6.Store
local v13 = v_u_6.Class
local v_u_14 = v_u_6.Mount
local v_u_15 = v_u_6.Event
local v16 = v5:WaitForChild("Components")
local v17 = require(v16:WaitForChild("TextButton"))
local v18 = require(v16:WaitForChild("Corner"))
local v19 = require(v16:WaitForChild("Shadow"))
local v_u_20 = v12.GetStore("LoreBookStore")
v_u_20.bookVisible = false
v_u_20.bookName = "TestBook"
v_u_20.totalPages = 1
v_u_20.currentPage = 1
v_u_20.bookcaseWatch = false
v_u_20.watchingBookId = "TestBook"
v_u_20.indexUIPosition = UDim2.fromScale(0.5, 0.5)
v_u_20.indexRootPosition = UDim2.fromScale(0.5, 0.5)
local v_u_21 = v13("Frame")
local v_u_22 = v13("TextLabel")
local v_u_23 = v13("ImageLabel")
local v24 = v13("ImageButton")
local v25 = v13("UIListLayout")
local v26 = v13("UIPadding")
local v27 = v13("UIStroke")
local v28 = v13("UIAspectRatioConstraint")
local v29 = v13(v17)
local v30 = v13(v18)
local v31 = v13(v19)
v_u_22.Font = Enum.Font.SourceSansBold
v_u_22.TextColor3 = Color3.fromRGB(61, 57, 52)
v_u_22.TextScaled = true
v_u_22.BackgroundTransparency = 1
v_u_22.TextXAlignment = Enum.TextXAlignment.Left
v_u_22.TextYAlignment = Enum.TextYAlignment.Top
v24.BackgroundTransparency = 1
v_u_23.BackgroundTransparency = 1
v_u_21.BackgroundTransparency = 1
local v_u_36 = v_u_23({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.6, 0.6),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Image"] = "rbxassetid://127238940130832",
	["Visible"] = v_u_20("bookVisible"),
	v_u_21({
		["BackgroundTransparency"] = 1,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 1),
		["Size"] = UDim2.fromScale(1, 0.075),
		v25({
			["Padding"] = UDim.new(0, 10),
			["HorizontalAlignment"] = Enum.HorizontalAlignment.Center,
			["VerticalAlignment"] = Enum.VerticalAlignment.Center,
			["SortOrder"] = Enum.SortOrder.LayoutOrder,
			["FillDirection"] = Enum.FillDirection.Horizontal
		}),
		v29({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 1),
			["Text"] = "<",
			["AutoLocalize"] = false,
			["Callback"] = function()
				-- upvalues: (copy) v_u_20
				if v_u_20.currentPage > 1 then
					local v32 = v_u_20
					v32.currentPage = v32.currentPage - 1
				end
			end,
			[v_u_15.Created] = function(p33)
				p33.__object.SizeConstraint = Enum.SizeConstraint.RelativeYY
				p33.__object.LayoutOrder = 0
			end
		}),
		v_u_22({
			["AutomaticSize"] = Enum.AutomaticSize.X,
			["BackgroundTransparency"] = 0.7,
			["BackgroundColor3"] = Color3.new(),
			["Size"] = UDim2.new(0, 0, 0.7, 10),
			["FontFace"] = v_u_6.FontBold,
			["TextScaled"] = true,
			["TextColor3"] = Color3.new(1, 1, 1),
			["BorderColor3"] = Color3.new(1, 1, 1),
			["TextXAlignment"] = Enum.TextXAlignment.Center,
			["TextYAlignment"] = Enum.TextYAlignment.Center,
			["Text"] = v_u_20("currentPage,totalPages"):With(function()
				-- upvalues: (copy) v_u_20
				return ("Page %* of %*"):format(v_u_20.currentPage, v_u_20.totalPages)
			end),
			v26({
				["PaddingBottom"] = UDim.new(0, 5),
				["PaddingTop"] = UDim.new(0, 5),
				["PaddingRight"] = UDim.new(0, 10),
				["PaddingLeft"] = UDim.new(0, 10)
			})
		}),
		v29({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 1),
			["Text"] = ">",
			["AutoLocalize"] = false,
			["Callback"] = function()
				-- upvalues: (copy) v_u_20
				if v_u_20.currentPage < v_u_20.totalPages then
					local v34 = v_u_20
					v34.currentPage = v34.currentPage + 1
				end
			end,
			[v_u_15.Created] = function(p35)
				p35.__object.SizeConstraint = Enum.SizeConstraint.RelativeYY
				p35.__object.LayoutOrder = 2
			end
		})
	}),
	v24({
		["AnchorPoint"] = Vector2.new(1, 0),
		["Position"] = UDim2.fromScale(1, 0),
		["Size"] = UDim2.fromScale(0.075, 0.075),
		["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
		["Image"] = "http://www.roblox.com/asset/?id=6031094678",
		[v_u_15("MouseButton1Click")] = function()
			-- upvalues: (copy) v_u_7, (copy) v_u_20
			v_u_7.PlaySFXv2("Click", "UISounds")
			v_u_20.bookVisible = false
		end
	})
})
local v37 = {
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1,
	["Visible"] = v_u_20("bookcaseWatch")
}
local v43 = {
	["AnchorPoint"] = Vector2.new(0.5, 1),
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.new(0.17, 350, 0.14, 200),
	v28({
		["AspectRatio"] = 15
	}),
	v_u_21({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.7, 1),
		v25({
			["Padding"] = UDim.new(0.05, 0),
			["HorizontalAlignment"] = Enum.HorizontalAlignment.Center,
			["VerticalAlignment"] = Enum.VerticalAlignment.Center,
			["SortOrder"] = Enum.SortOrder.LayoutOrder,
			["FillDirection"] = Enum.FillDirection.Horizontal
		}),
		v29({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 1),
			["Text"] = "<",
			["AutoLocalize"] = false,
			[v_u_15.Created] = function(p38)
				-- upvalues: (copy) v_u_20
				p38.__object.SizeConstraint = Enum.SizeConstraint.RelativeYY
				p38.__object.LayoutOrder = 0
				v_u_20.prevIndex = p38
			end
		}),
		v29({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.6, 1),
			["Text"] = "Exit",
			["GlobalColor3"] = ColorSequence.new(Color3.new(1, 1, 1)),
			["Callback"] = function(_)
				-- upvalues: (copy) v_u_20
				v_u_20.bookcaseWatch = false
			end,
			[v_u_15.Created] = function(p39)
				p39.__object.LayoutOrder = 1
			end
		}),
		v29({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 1),
			["Text"] = ">",
			["AutoLocalize"] = false,
			[v_u_15.Created] = function(p40)
				-- upvalues: (copy) v_u_20
				p40.__object.SizeConstraint = Enum.SizeConstraint.RelativeYY
				p40.__object.LayoutOrder = 2
				v_u_20.nextIndex = p40
			end
		})
	}),
	[v_u_15.CreatedAsync] = function(p41)
		-- upvalues: (copy) v_u_6, (copy) v_u_1
		local v42 = v_u_6.MainInterface:WaitForChild("BottomFrame")
		while task.wait(0.5) do
			p41.Position = UDim2.new(0.5, 0, 0, v42.AbsolutePosition.Y + v_u_1.TopbarInset.Height - 5)
		end
	end
}
local v44 = v_u_21(v43)
local v45 = {
	["AnchorPoint"] = Vector2.new(0, 1),
	["Position"] = v_u_20("indexUIPosition"),
	["Size"] = UDim2.fromOffset(0, 35),
	["AutomaticSize"] = Enum.AutomaticSize.X,
	["BackgroundTransparency"] = 0.4,
	["BackgroundColor3"] = Color3.new(),
	["BorderSizePixel"] = 0
}
local v46 = v27({
	["Color"] = Color3.new(1, 1, 1),
	["Thickness"] = 1.5,
	["Transparency"] = 0.5
})
local v55 = {
	["Size"] = UDim2.fromScale(0, 1),
	["TextWrapped"] = true,
	["TextScaled"] = true,
	["FontFace"] = v_u_6.FontDefault,
	["TextColor3"] = Color3.new(1, 1, 1),
	["BackgroundTransparency"] = 1,
	["TextXAlignment"] = Enum.TextXAlignment.Center,
	["TextYAlignment"] = Enum.TextYAlignment.Center,
	["Text"] = v_u_20("watchingBookId"):With(function(_, p47)
		-- upvalues: (copy) v_u_9
		local v48 = v_u_9.getBook(p47)
		if v48 then
			p47 = v48.DisplayName or p47
		end
		return p47
	end),
	v31({}),
	v30({}),
	v29({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.new(0.5, 0, 1, 23.125),
		["Size"] = UDim2.new(0, 100, 0.75),
		["Text"] = "Read",
		["GlobalColor3"] = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 255, 157)), ColorSequenceKeypoint.new(1, Color3.fromRGB(170, 255, 96)) }),
		["Callback"] = function()
			-- upvalues: (copy) v_u_20, (copy) v_u_10
			v_u_20.bookcaseWatch = false
			v_u_10.renderBook(v_u_20.watchingBookId)
		end
	}),
	[v_u_15.CreatedAsync] = function(p_u_49)
		-- upvalues: (copy) v_u_2
		local function v52()
			-- upvalues: (copy) p_u_49, (ref) v_u_2
			local v50 = Instance.new("GetTextBoundsParams")
			v50.Text = p_u_49.LocalizedText
			v50.Size = 35
			v50.Font = p_u_49.FontFace
			local v51 = v_u_2:GetTextBoundsAsync(v50)
			p_u_49.Size = UDim2.new(0, v51.X + 20, 1)
		end
		local v53 = Instance.new("GetTextBoundsParams")
		v53.Text = p_u_49.LocalizedText
		v53.Size = 35
		v53.Font = p_u_49.FontFace
		local v54 = v_u_2:GetTextBoundsAsync(v53)
		p_u_49.Size = UDim2.new(0, v54.X + 20, 1)
		p_u_49:GetPropertyChangedSignal("LocalizedText"):Connect(v52)
	end
}
__set_list(v45, 1, {v46, v_u_22(v55), v25({
	["VerticalAlignment"] = Enum.VerticalAlignment.Center
})})
__set_list(v37, 1, {v44, v_u_21(v45), v_u_21({
	["BackgroundTransparency"] = 0,
	["BackgroundColor3"] = Color3.new(1, 1, 1),
	["BorderSizePixel"] = 0,
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	[v_u_15.CreatedAsync] = function(p_u_56)
		-- upvalues: (copy) v_u_20
		local function v65()
			-- upvalues: (ref) v_u_20, (copy) p_u_56
			local v57 = Vector2.new(v_u_20.indexRootPosition.X.Offset, v_u_20.indexRootPosition.Y.Offset)
			local v58 = Vector2.new(v_u_20.indexUIPosition.X.Offset, v_u_20.indexUIPosition.Y.Offset)
			local v59 = v57 - v58
			local v60 = v57:Lerp(v58, 0.5)
			local v61 = v59.Y
			local v62 = v59.X
			local v63 = math.atan2(v61, v62)
			local v64 = math.deg(v63)
			p_u_56.Size = UDim2.fromOffset(v59.Magnitude, 2)
			p_u_56.Position = UDim2.fromOffset(v60.X, v60.Y)
			p_u_56.Rotation = v64
		end
		v65()
		v_u_20("indexUIPosition"):Observe(v65)
	end
}), v_u_23({
	["Image"] = "http://www.roblox.com/asset/?id=4668069300",
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromOffset(6, 6),
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = v_u_20("indexRootPosition")
}), v_u_23({
	["Image"] = "http://www.roblox.com/asset/?id=4668069300",
	["BackgroundTransparency"] = 1,
	["Size"] = UDim2.fromOffset(6, 6),
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = v_u_20("indexUIPosition")
})})
local v66 = v_u_21(v37)
v_u_10.store = v_u_20
function v_u_10.cleanUp()
	-- upvalues: (copy) v_u_11
	local v67, v68 = next(v_u_11)
	while v67 do
		v68:Destroy()
		v_u_11[v67] = nil
		v67, v68 = next(v_u_11)
	end
end
function v_u_10.renderBook(p69)
	-- upvalues: (copy) v_u_10, (copy) v_u_9, (copy) v_u_20, (copy) v_u_21, (copy) v_u_22, (copy) v_u_15, (copy) v_u_14, (copy) v_u_23, (copy) v_u_11, (copy) v_u_36
	v_u_10.cleanUp()
	if v_u_9.getBook(p69) and v_u_9.hasBook(p69) then
		local v70 = v_u_9.getBook(p69)
		v_u_20.totalPages = #v70.Pages
		local v71 = v_u_20
		local v72 = v_u_20.totalPages
		v71.currentPage = math.min(1, v72)
		v_u_20.bookName = p69
		for v_u_73, v_u_74 in v70.Pages do
			local v80 = v_u_21({
				["Size"] = UDim2.fromScale(1, 1),
				["BackgroundTransparency"] = 1,
				["Visible"] = v_u_20("currentPage"):With(function(_, p75)
					-- upvalues: (copy) v_u_73
					return p75 == v_u_73
				end),
				v_u_22({
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["Position"] = UDim2.fromScale(0.5, 0.12),
					["Size"] = UDim2.fromScale(0.55, 0.07),
					["Text"] = v_u_74.Title,
					["TextXAlignment"] = Enum.TextXAlignment.Center,
					["TextYAlignment"] = Enum.TextYAlignment.Center
				}),
				v_u_21({
					["AnchorPoint"] = Vector2.new(0.5, 0),
					["Position"] = UDim2.fromScale(0.5, 0.175),
					["Size"] = UDim2.fromScale(0.55, 0.725),
					[v_u_15.Created] = function(p76)
						-- upvalues: (copy) v_u_74, (ref) v_u_14, (ref) v_u_23, (ref) v_u_22
						for _, v77 in v_u_74.Images do
							v_u_14(p76, v_u_23(v77))
						end
						for _, v78 in v_u_74.Texts do
							local v79 = v78.Font
							if typeof(v79) == "Font" then
								v78.FontFace = v78.Font
								v78.Font = nil
							end
							v_u_14(p76, v_u_22(v78))
						end
					end
				})
			})
			v_u_11[v_u_73] = v80
			v_u_14(v_u_36, v80)
		end
		v_u_20.bookVisible = true
	end
end
v_u_14(v_u_6.MainInterface, v_u_36)
v_u_14(v_u_6.MainInterface, v66)
return v_u_10
