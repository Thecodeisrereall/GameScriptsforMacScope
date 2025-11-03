-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("RunService")
game:GetService("StarterGui")
local v_u_3 = game:GetService("TweenService")
local v4 = game:GetService("ReplicatedStorage")
local v_u_5 = game:GetService("CollectionService")
local v_u_6 = {}
local v_u_7 = workspace:GetServerTimeNow()
local v_u_8 = 1
local v9 = v4:WaitForChild("Modules")
local v_u_10 = require(v9:WaitForChild("Utility"))
local v11 = v9:WaitForChild("Rolling")
local v_u_12 = require(v11:WaitForChild("RollData"))
local v_u_13 = require(v11:WaitForChild("RollModule"))
local v14 = v9:WaitForChild("UI")
local v15 = v14:WaitForChild("Components")
local v16 = require(v14:WaitForChild("Quad"))
local v17 = v4:WaitForChild("Storage")
require(v17:WaitForChild("RarityDB"))
local v18 = require(v15:WaitForChild("TextButton"))
local v19 = require(v15:WaitForChild("WarningFrame"))
local v20 = v4:WaitForChild("Assets")
local v_u_21 = v20:WaitForChild("TiersUI")
local v_u_22 = v20:WaitForChild("TierSkinUIs")
local v_u_23 = v1.LocalPlayer
local v24 = v_u_23:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v25 = v24:WaitForChild("BottomFrame")
local v26 = v25:WaitForChild("AutoRoll")
local v_u_27 = v25:WaitForChild("QuickRoll")
local v_u_28 = v25:WaitForChild("RollButton")
local v_u_29 = v25:WaitForChild("QuickRollI")
local v_u_30 = v25:WaitForChild("RollButtonI")
local v_u_31 = Instance.new("NumberValue")
local _ = v16.Lang
local _ = v16.Round
local v32 = v16.Class
local v_u_33 = v16.Mount
local v_u_34 = v16.Store
local _ = v16.Event
local v_u_35 = v16.Tween
local _ = v16.Signal
local v36 = v32("Frame")
local v37 = v32(v18)
local v38 = v32(v15:WaitForChild("NotifyFrame"))
local v39 = v32(v19)
local v_u_40 = v32(v15:WaitForChild("Shadow"))
local v_u_41 = v32(v15:WaitForChild("Corner"))
local v_u_42 = v36("Background")({
	["Size"] = UDim2.fromScale(1, 1),
	["BackgroundTransparency"] = 1,
	["BackgroundColor3"] = Color3.new(),
	["ZIndex"] = 1
})
local v_u_43 = v37("EquipButton")({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.4, 0.85),
	["Size"] = UDim2.fromScale(0.15, 0.05),
	["CornerColor3"] = Color3.fromRGB(106, 173, 255),
	["TextColor3"] = Color3.fromRGB(106, 173, 255),
	["StrokeColor3"] = Color3.fromRGB(106, 173, 255),
	["BackgroundColor3"] = Color3.fromRGB(106, 173, 255):Lerp(Color3.new(), 0.9),
	["CornerSize"] = 0.25,
	["Text"] = "Equip",
	["ZIndex"] = 3,
	["Visible"] = false
})
local v_u_44 = v37("SkipButton")({
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.6, 0.85),
	["Size"] = UDim2.fromScale(0.15, 0.05),
	["CornerColor3"] = Color3.fromRGB(255, 90, 93),
	["TextColor3"] = Color3.fromRGB(255, 90, 93),
	["StrokeColor3"] = Color3.fromRGB(255, 90, 93),
	["BackgroundColor3"] = Color3.fromRGB(255, 90, 93):Lerp(Color3.new(), 0.9),
	["CornerSize"] = 0.25,
	["Text"] = "Skip",
	["ZIndex"] = 3,
	["Visible"] = false
})
local v_u_45 = v36({
	["BackgroundColor3"] = Color3.new(1, 1, 1),
	["BackgroundTransparency"] = 0.8,
	["ZIndex"] = 3
})
local v_u_46 = v_u_44.Position
local v_u_47 = v_u_43.Position
v_u_6.Buttons = {
	["Roll"] = v_u_28,
	["QuickRoll"] = v_u_27,
	["AutoRoll"] = v26,
	["Equip"] = v_u_43,
	["Skip"] = v_u_44
}
local function v51(p_u_48)
	-- upvalues: (copy) v_u_10, (copy) v_u_35, (copy) v_u_33, (copy) v_u_40, (copy) v_u_41
	local v_u_49 = p_u_48:FindFirstChild("Context")
	local v_u_50 = Instance.new("UIScale", p_u_48)
	if v_u_49 then
		v_u_49.Text = p_u_48.Text
		p_u_48:GetPropertyChangedSignal("Text"):Connect(function()
			-- upvalues: (copy) v_u_49, (copy) p_u_48
			v_u_49.Text = p_u_48.Text
		end)
	end
	p_u_48.MouseEnter:Connect(function()
		-- upvalues: (ref) v_u_10, (ref) v_u_35, (copy) p_u_48, (copy) v_u_50
		v_u_10.PlaySFX("MouseHover", "UISounds")
		v_u_35.StopTween(p_u_48)
		v_u_35.RunTween(v_u_50, {
			["Easing"] = "Quart",
			["Time"] = 0.2
		}, {
			["Scale"] = 1.05
		})
	end)
	p_u_48.MouseLeave:Connect(function()
		-- upvalues: (ref) v_u_35, (copy) p_u_48, (copy) v_u_50
		v_u_35.StopTween(p_u_48)
		v_u_35.RunTween(v_u_50, {
			["Easing"] = "Quart",
			["Time"] = 0.2
		}, {
			["Scale"] = 1
		})
	end)
	v_u_33(p_u_48, v_u_40({}))
	v_u_33(p_u_48, v_u_41({}))
end
local function v_u_63(p52)
	-- upvalues: (copy) v_u_23, (copy) v_u_6, (copy) v_u_12, (copy) v_u_13, (copy) v_u_35, (copy) v_u_33, (copy) v_u_42, (copy) v_u_10
	if not v_u_23:GetAttribute("QuickRollEnabled") then
		v_u_6:AppearBackground()
		local v53 = v_u_12.GetRollEffectData
		local v54, v55, v56, v57 = table.unpack(v53())
		local v58 = v_u_12.GetCooldown() / v57
		local v59 = v_u_12.GetLuck()
		local v60 = nil
		for v61 = v54, v55, v56 do
			local v62 = v_u_6:GetRollUI(v_u_13.GetValue(v_u_12.GetRollTable(), v59).Value)
			if v60 then
				v_u_35.StopTween(v60)
				v60:Destroy()
			end
			v62.Position = UDim2.fromScale(0.5, 0.47)
			v62.Visible = true
			v_u_33(v_u_42, v62)
			v_u_10.PlaySFX("SpinningSound", "UISounds")
			task.defer(v_u_35.RunTween, v62, {
				["Time"] = 0.5,
				["Easing"] = "Quart"
			}, {
				["Position"] = UDim2.fromScale(0.5, 0.5)
			})
			task.wait(v61 * v58)
			v60 = v62
		end
		v_u_6:ClearBackground()
		if p52 then
			v_u_6:DisappearBackground()
		end
	end
end
local function v69(_)
	-- upvalues: (ref) v_u_7, (ref) v_u_8, (copy) v_u_45, (copy) v_u_31, (copy) v_u_44, (copy) v_u_46, (copy) v_u_43, (copy) v_u_47, (copy) v_u_5
	if workspace:GetServerTimeNow() <= v_u_7 and v_u_8 > 0 then
		local v64 = v_u_7 - workspace:GetServerTimeNow()
		local v65 = math.max(v64, 0) / v_u_8
		v_u_45.Size = UDim2.fromScale(v65, 1)
	else
		v_u_45.Size = UDim2.fromScale(0, 1)
	end
	local v66 = UDim2.fromScale(v_u_31.Value * (math.random(0, 1) == 0 and 1 or -1), v_u_31.Value * (math.random(0, 1) == 0 and 1 or -1))
	v_u_44.Position = v_u_46 + v66
	v_u_43.Position = v_u_47 + v66
	v_u_44.__object.Rotation = v_u_31.Value * 400 * (math.random(0, 1) == 0 and 1 or -1)
	v_u_43.__object.Rotation = v_u_31.Value * 400 * (math.random(0, 1) == 0 and 1 or -1)
	if v_u_31.Value > 0 then
		for _, v67 in v_u_5:GetTagged("Shake") do
			local v68 = v67:GetAttribute("AssetOrigin")
			if not v68 then
				v67:SetAttribute("AssetOrigin", v67.Position)
				v68 = v67.Position
			end
			v67.Position = v68 + v66
			v67.Rotation = v_u_31.Value * 400 * (math.random(0, 1) == 0 and 1 or -1)
		end
	end
end
function v_u_6.AppearBackground(_)
	-- upvalues: (copy) v_u_29, (copy) v_u_30, (copy) v_u_28, (copy) v_u_27, (copy) v_u_35, (copy) v_u_42
	v_u_29.Visible = true
	v_u_30.Visible = true
	v_u_28.Visible = false
	v_u_27.Visible = false
	v_u_35.StopTween(v_u_42)
	v_u_35.RunTween(v_u_42, {
		["Time"] = 0.2,
		["Easing"] = "Linear"
	}, {
		["BackgroundTransparency"] = 0.8
	})
end
function v_u_6.DisappearBackground(_)
	-- upvalues: (copy) v_u_29, (copy) v_u_30, (copy) v_u_28, (copy) v_u_27, (copy) v_u_43, (copy) v_u_44, (copy) v_u_35, (copy) v_u_42
	v_u_29.Visible = false
	v_u_30.Visible = false
	v_u_28.Visible = true
	v_u_27.Visible = true
	v_u_43.Visible = false
	v_u_44.Visible = false
	v_u_35.StopTween(v_u_42)
	v_u_35.RunTween(v_u_42, {
		["Time"] = 0.2,
		["Easing"] = "Linear"
	}, {
		["BackgroundTransparency"] = 1
	})
end
function v_u_6.ClearBackground(_)
	-- upvalues: (copy) v_u_42, (copy) v_u_35
	local v70 = v_u_42:FindFirstChildOfClass("TextLabel")
	if v70 then
		v_u_35.StopTween(v70)
		v70:Destroy()
	end
end
function v_u_6.GetRollUI(_, p71, p72, p73)
	-- upvalues: (copy) v_u_21, (copy) v_u_22
	local v74, v75 = table.unpack(p71:split("_"))
	local v76 = (v_u_21:WaitForChild(v74, 0.5) or v_u_21:WaitForChild("Common")):Clone()
	local v77 = v76:FindFirstChild("Rarity")
	if v75 then
		local v78 = v_u_22:WaitForChild(v74):WaitForChild(v75):Clone()
		v78.Name = "Mutation"
		v78.Parent = v76
	end
	if p73 and v76:FindFirstChild("Title") then
		v76:FindFirstChild("Title"):Destroy()
	end
	if not p72 and v77 then
		v77:Destroy()
	end
	return v76
end
function v_u_6.DisplayWarning(_, p79)
	-- upvalues: (copy) v_u_34
	local v80 = v_u_34.GetObject("WarningFrame")
	for v81, v82 in pairs(p79 or {}) do
		v80[v81] = v82
	end
	return v80:GetResult()
end
function v_u_6.DisplayMessage(_, p83)
	-- upvalues: (copy) v_u_34
	local v84 = v_u_34.GetObject("NotifyFrame")
	for v85, v86 in pairs(p83 or {}) do
		v84[v85] = v86
	end
	return v84:GetResult()
end
function v_u_6.PlayRollEffect(_, p87)
	-- upvalues: (copy) v_u_63
	return task.defer(v_u_63, p87)
end
function v_u_6.UpdateValues(_, p88, p89)
	-- upvalues: (ref) v_u_7, (ref) v_u_8
	v_u_7 = p88
	v_u_8 = p89
end
function v_u_6.ShowResponse(_, p90)
	-- upvalues: (copy) v_u_6, (copy) v_u_10, (copy) v_u_33, (copy) v_u_42, (copy) v_u_35, (copy) v_u_43, (copy) v_u_44
	local v91 = v_u_6:GetRollUI(p90.Value, true)
	local v92 = v91:FindFirstChild("Rarity")
	if v92 then
		v92.Text = ("1 in %*"):format((v_u_10.FormatNumber(p90.Rarity)))
		if not p90.Bypassed and #p90.FromWhat > 0 then
			local v93 = v92:Clone()
			v93.Size = UDim2.fromScale(1, 1)
			v93.AnchorPoint = Vector2.new(0.5, 0)
			v93.Position = UDim2.fromScale(0.5, 1.1)
			v93.Text = ("[From %*]"):format((string.gsub(p90.FromWhat, "Is", "")))
			v93.Parent = v92
		end
	end
	v91.Position = p90.PlayCutscene and UDim2.fromScale(0.5, 0.5) or UDim2.fromScale(0.5, 0.47)
	v91.Visible = true
	v_u_33(v_u_42, v91)
	if p90.PlayCutscene then
		v91:AddTag("Shake")
	else
		task.defer(v_u_35.RunTween, v91, {
			["Time"] = 0.5,
			["Easing"] = "Quart"
		}, {
			["Position"] = UDim2.fromScale(0.5, 0.5)
		})
	end
	v_u_43.Visible = true
	v_u_44.Visible = true
end
function v_u_6.SetShake(_, p94, p95, p96)
	-- upvalues: (copy) v_u_31, (copy) v_u_3
	v_u_31.Value = p94
	if p96 then
		task.wait(p96)
	end
	v_u_3:Create(v_u_31, p95, {
		["Value"] = 0
	}):Play()
end
function v_u_6.GetShake(_)
	-- upvalues: (copy) v_u_31
	return v_u_31
end
v_u_33(v_u_28, v_u_45)
v_u_33(v24, v_u_42)
v_u_33(v24, v_u_44)
v_u_33(v24, v_u_43)
v_u_33(v24, v39("WarningFrame")({}))
v_u_33(v24, v38("NotifyFrame")({}))
v51(v_u_28)
v51(v26)
v51(v_u_27)
v2.RenderStepped:Connect(v69)
return v_u_6
