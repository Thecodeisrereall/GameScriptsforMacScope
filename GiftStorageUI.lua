-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
debug.setmemorycategory("LeakTest-GiftStorageUI")
local v1 = game:GetService("Players")
game:GetService("HttpService")
local v2 = game:GetService("ReplicatedStorage")
local v3 = v2:WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Utility"))
local v5 = v1.LocalPlayer
local v6 = v_u_4.Replica.WaitForReplica(v5)
local v7 = v3:WaitForChild("UI")
local v8 = v7:WaitForChild("Components")
local v9 = require(v7:WaitForChild("Quad"))
local v10 = v2:WaitForChild("Storage")
local v11 = require(v10:WaitForChild("Gamepasses"))
local v12 = v2:WaitForChild("Packets")
local v13 = require(v12:WaitForChild("Gamepasses"))
local v14 = require(v8:WaitForChild("Shadow"))
local v15 = require(v8:WaitForChild("Corner"))
local v16 = require(script:WaitForChild("Item"))
local v17 = v9.Class
local v_u_18 = v9.Mount
local v19 = v9.Event
local v20 = v17("ImageLabel")
local v21 = v17("TextLabel")
local v22 = v17("UIStroke")
local v23 = v17("ImageButton")
local v24 = v17("Frame")
local v25 = v17("ScrollingFrame")
local v26 = v17("UIPadding")
local v27 = v17("UIListLayout")
local v28 = v17("UIAspectRatioConstraint")
local v29 = v17(v14)
local v30 = v17(v15)
local v_u_31 = v17(v16)
v20.BackgroundColor3 = Color3.new()
v20.BorderSizePixel = 0
v21.TextColor3 = Color3.new(1, 1, 1)
v21.FontFace = v9.FontBold
v21.BorderSizePixel = 0
v21.BackgroundColor3 = Color3.new()
v22.Color = Color3.new(1, 1, 1)
v22.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v22.Thickness = 1.5
v22.Transparency = 0.5
v23.BackgroundColor3 = Color3.new()
v23.BorderSizePixel = 0
v24.BackgroundColor3 = Color3.new()
v24.BorderSizePixel = 0
v27.SortOrder = Enum.SortOrder.LayoutOrder
local v_u_32 = nil
local v_u_33 = nil
v_u_32 = v24({
	["AnchorPoint"] = Vector2.one * 0.5,
	["BackgroundTransparency"] = 0.4,
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.256, 0.628),
	["Visible"] = false,
	v21({
		["BackgroundTransparency"] = 0.65,
		["Size"] = UDim2.fromScale(1, 0.06),
		["Text"] = "Gift Codes",
		["TextScaled"] = true,
		v23({
			["AnchorPoint"] = Vector2.new(1, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.new(1, -5, 0.5, 0),
			["Size"] = UDim2.fromScale(0.8, 0.8),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = "http://www.roblox.com/asset/?id=6031094678",
			[v19("MouseButton1Click")] = function()
				-- upvalues: (ref) v_u_32, (copy) v_u_4
				v_u_32.Visible = false
				v_u_4.PlaySFX("Click", "UISounds")
			end
		}),
		v22({}),
		v30({
			["Size"] = 0.25
		})
	}),
	v24({
		["AnchorPoint"] = Vector2.one * 0.5,
		["BackgroundTransparency"] = 1,
		["Position"] = UDim2.fromScale(0.5, 0.53),
		["Size"] = UDim2.fromScale(0.975, 0.915),
		v25({
			["AnchorPoint"] = Vector2.new(0, 0.5),
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromScale(0.013, 0.5),
			["Size"] = UDim2.fromScale(0.982, 0.978),
			["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
			["ScrollBarImageColor3"] = Color3.new(1, 1, 1),
			["ScrollBarThickness"] = 3,
			["CanvasSize"] = UDim2.fromScale(0, 1.2),
			["BorderSizePixel"] = 0,
			v27({
				["Padding"] = UDim.new(0.025, 0)
			}),
			v26({
				["PaddingBottom"] = UDim.new(0.005),
				["PaddingTop"] = UDim.new(0.005),
				["PaddingRight"] = UDim.new(0.013),
				["PaddingLeft"] = UDim.new(0.004)
			}),
			[v19.Created] = function(p34)
				-- upvalues: (ref) v_u_33
				v_u_33 = p34
			end
		}),
		v22({}),
		v30({
			["Size"] = 0.015
		})
	}),
	v28({
		["AspectRatio"] = 0.774
	}),
	v29({})
})
v9.Store.AddObject("GiftWindow", v_u_32)
v9.Store.AddObject("Window", v_u_32)
v_u_18(v9.MainInterface, v_u_32)
v13.CodeAdded.listen(function(p35)
	-- upvalues: (copy) v_u_18, (ref) v_u_33, (copy) v_u_31
	local v36 = p35.ExpireAt
	local v37 = tonumber(v36)
	local v38 = v_u_18
	local v39 = v_u_33
	local v40 = v_u_31
	local v41 = {
		["PassId"] = p35.PassId,
		["IsExpired"] = v37 < os.time(),
		["ExpireTimestamp"] = v37
	}
	local v42
	if p35.RedeemedUserId then
		local v43 = p35.RedeemedUserId
		v42 = tostring(v43) or nil
	else
		v42 = nil
	end
	v41.UsedId = v42
	v41.Code = p35.Code
	v41.Hidden = p35.IsHidden
	v38(v39, v40(v41))
end)
local v44 = v_u_32
local v45 = v_u_33
for _, v46 in ipairs(v6.Data.GeneratedGiftCodes) do
	if v11.Container[v46.PassId] then
		local v47 = v46.ExpireAt
		if typeof(v47) == "number" then
			v_u_18(v45, v_u_31({
				["PassId"] = v46.PassId,
				["IsExpired"] = os.time() > v46.ExpireAt,
				["ExpireTimestamp"] = v46.ExpireAt,
				["UsedId"] = v46.RedeemedUserId,
				["Code"] = v46.Code,
				["Hidden"] = v46.IsHidden
			}))
		end
	else
		warn("[PassIdNotExists]:", v46.PassId)
	end
end
return v44
