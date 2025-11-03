-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("TweenService")
local v4 = game:GetService("UserInputService")
local v5 = v2.Modules
local v6 = v5.UI.Components
local v7 = v5.Christmas
require(v7.Rarity)
local v_u_8 = require(v5.Utility)
require(v5.Serializer)
local v9 = require(v5.UI.Quad)
local v10 = v9.Class
local v11 = v9.Event
local _ = v9.Tween
local v12 = v9.Mount
local v13 = v9.Store
local _ = v9.Style
local v14 = v10("Frame")
v10("ScrollingFrame")
v10("ViewportFrame")
v10("TextLabel")
v10("TextButton")
v10("TextBox")
local v_u_15 = v10("ImageLabel")
v10("ImageButton")
v10("UIAspectRatioConstraint")
v10("UIListLayout")
v10("UIGradient")
v10("UIGridLayout")
v10("UIStroke")
v10(v6.Corner)
v10(v6.Shadow)
local _ = v2.Packets
local v_u_16 = v10(v5:WaitForChild("UI"):WaitForChild("Components"):WaitForChild("AuraLabel"))
v_u_16({
	["Aura"] = "Common",
	["Size"] = UDim2.fromScale(0.94, 0.94),
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5)
})
local v_u_17 = script.TextStyles
local v_u_18 = {}
local v19 = v1.LocalPlayer:WaitForChild("PlayerGui")
local v_u_20 = Instance.new("ScreenGui", v19)
v_u_20.IgnoreGuiInset = true
v_u_20.ResetOnSpawn = false
v_u_20.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
v_u_20.DisplayOrder = 9999
local v_u_21 = nil
local v_u_22 = nil
local v23 = v13.GetStore("Roulette")
v23.Text = ""
v23.Image = ""
v23.Color = ColorSequence.new(Color3.new())
v_u_21 = v14({
	["AnchorPoint"] = Vector2.new(0, 0),
	["Position"] = UDim2.fromScale(0, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["ZIndex"] = 99,
	["Visible"] = true,
	["Active"] = false,
	["BackgroundTransparency"] = 1,
	[v11.CreatedAsync] = function(p24)
		-- upvalues: (ref) v_u_21
		v_u_21 = p24
	end,
	v_u_15("Background")({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["ImageTransparency"] = 1,
		["Visible"] = true,
		["ZIndex"] = 1,
		["BackgroundTransparency"] = 0.5,
		[v11.CreatedAsync] = function(p25)
			-- upvalues: (ref) v_u_22
			v_u_22 = p25
		end,
		v14("Outcome")({
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.6, 0.6),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["BackgroundTransparency"] = 1
		})
	})
})
v12(v_u_20, v_u_21)
local v_u_26 = v_u_21.Background
local v_u_27 = v_u_26.Outcome
v4.InputBegan:Connect(function(p28, p29)
	-- upvalues: (copy) v_u_20, (copy) v_u_8, (copy) v_u_18
	if not p29 then
		if v_u_20.Enabled and (p28.UserInputType == Enum.UserInputType.MouseButton1 or p28.UserInputType == Enum.UserInputType.Touch) then
			v_u_8.PlaySFX("Click", "UISounds")
			v_u_18.hide()
		end
	end
end)
local v_u_30 = {}
for _, v31 in script:GetChildren() do
	if v31:IsA("Frame") then
		v31.Visible = false
		v31.Parent = v_u_27
		local v32 = v31.Name
		v_u_30[tonumber(v32)] = require(v31.ModuleScript)
	end
end
TweenInfo.new(0.4, Enum.EasingStyle.Quad)
function v_u_18.show(p33, p34, p35, p36, p37, p38)
	-- upvalues: (copy) v_u_27, (copy) v_u_20, (copy) v_u_18, (copy) v_u_16, (copy) v_u_15, (copy) v_u_17, (copy) v_u_30
	for _, v39 in v_u_27:GetChildren() do
		local v40 = v39:FindFirstChildWhichIsA("TextLabel")
		if v40 then
			v40:Destroy()
		end
		v39.ImageLabel.Image = ""
	end
	local v_u_41 = v_u_27:FindFirstChild(p37)
	v_u_20:SetAttribute("LastEnabled", time())
	task.delay(3, function()
		-- upvalues: (ref) v_u_20, (copy) v_u_41, (ref) v_u_18
		if v_u_20:GetAttribute("LastEnabled") + 3 <= time() then
			v_u_41.Visible = false
			v_u_18.hide()
		end
	end)
	v_u_20.Enabled = true
	local v42
	if p38 then
		v42 = v_u_16({
			["Aura"] = p33,
			["Size"] = UDim2.fromScale(1, 0.3),
			["AnchorPoint"] = Vector2.new(0.5, 1),
			["Position"] = UDim2.fromScale(0.5, 1),
			v_u_15("Shadow")({
				["Image"] = "rbxassetid://18243588527",
				["ImageColor3"] = Color3.new(0, 0, 0),
				["ImageTransparency"] = 0.4,
				["BackgroundTransparency"] = 1,
				["Size"] = UDim2.fromScale(1, 1),
				["ZIndex"] = 0
			})
		})
	else
		v42 = v_u_17:FindFirstChild(p37):Clone()
	end
	v42.Name = "ItemName"
	v42.Text = p33
	v42.Parent = v_u_41
	local v43, v44, v45 = p34:ToHSV()
	local v46, v47, v48 = p35:ToHSV()
	v_u_41.ImageLabel.Image = p36
	v_u_41.ImageLabel.UIGradient.Color = ColorSequence.new(Color3.fromHSV(v43, v44, v45 * 2.5), Color3.fromHSV(v46, v47, v48 * 2.5))
	v_u_41.Visible = true
	v_u_30[p37].activate()
	script.Sound:Play()
end
function v_u_18.hide()
	-- upvalues: (copy) v_u_3, (copy) v_u_26, (copy) v_u_20
	coroutine.wrap(function()
		-- upvalues: (ref) v_u_3, (ref) v_u_26, (ref) v_u_20
		v_u_3:Create(v_u_26, TweenInfo.new(0.5), {
			["BackgroundTransparency"] = 1
		}):Play()
		v_u_26.Interactable = false
		task.wait(0.5)
		v_u_20.Enabled = false
	end)()
end
v_u_18.hide()
return v_u_18
