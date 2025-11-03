-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = v1:IsRunning()
local v4 = v2:WaitForChild("Modules"):WaitForChild("UI")
local v_u_5 = v_u_3 and require(v4:WaitForChild("Quad")) or {}
local _ = v_u_5.Lang
local _ = v_u_5.Round
local v6 = v_u_5.Class
local _ = v_u_5.Mount
local _ = v_u_5.Store
local v_u_7 = v_u_5.Event
local _ = v_u_5.Tween
local _ = v_u_5.Signal
local v_u_8 = v6("ImageLabel")
local v_u_9 = v6("CanvasGroup")
local v_u_10 = v6("Frame")
local v11 = v6.Extend()
local function v_u_19(p12, p13)
	local v14 = math.clamp(p13, 0.0001, 0.9999)
	local v15 = nil
	local v16 = nil
	for v17, v18 in ipairs(p12.Keypoints) do
		if v14 <= v18.Time then
			v15 = v18.Value
			v16 = p12.Keypoints[v17 - 1].Value
			v14 = v14 - p12.Keypoints[v17 - 1].Time
			break
		end
	end
	return v16:Lerp(v15, v14)
end
local function v_u_38(p_u_20, p_u_21)
	-- upvalues: (copy) v_u_19, (copy) v_u_3, (copy) v_u_5
	if p_u_21.UseCanvasGroup then
		return
	else
		if not p_u_20.Parent then
			p_u_20:GetPropertyChangedSignal("Parent"):Wait()
		end
		local v_u_22 = p_u_20.Parent
		task.wait(0.1)
		if v_u_22 then
			Vector2.new(p_u_20.Position.X.Scale, p_u_20.Position.Y.Scale)
			local function v_u_34()
				-- upvalues: (copy) v_u_22, (copy) p_u_20, (ref) v_u_19, (copy) v_u_34, (copy) p_u_21
				local v23 = v_u_22:FindFirstChildOfClass("UIGradient")
				if v23 then
					local v24 = p_u_20:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient", p_u_20)
					local v25 = p_u_20.Position.Y.Scale
					local v26 = p_u_20.Position.Y.Scale - p_u_20.Size.Y.Scale
					local v27 = math.abs(v26)
					local v28 = v_u_19(v23.Color, (math.min(v25, v27)))
					local v29 = v_u_19(v23.Color, (math.max(v25, v27)))
					local v30 = ColorSequence.new(v28, v29)
					v24.Rotation = 90
					v24.Color = v30
					v23:GetPropertyChangedSignal("Color"):Once(v_u_34)
				end
				local v31 = v_u_22.AbsoluteSize.Y * p_u_21.Size
				local v32 = math.ceil(v31)
				local v33 = math.max(v32, 1)
				p_u_20.Size = UDim2.fromOffset(v33, v33)
			end
			v_u_34()
			local v_u_35 = p_u_20.ChildAdded:Connect(v_u_34)
			local v_u_36 = v_u_22.AncestryChanged:Connect(v_u_34)
			local v_u_37
			if v_u_3 then
				v_u_37 = v_u_5.ScreenUpdated:Connect(v_u_34)
			else
				v_u_37 = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(v_u_34)
			end
			p_u_20.Destroying:Once(function()
				-- upvalues: (ref) v_u_35, (ref) v_u_37, (ref) v_u_36
				v_u_35:Disconnect()
				v_u_35 = nil
				v_u_37:Disconnect()
				v_u_37 = nil
				v_u_36:Disconnect()
				v_u_36 = nil
			end)
		end
	end
end
function v11.Init(_, p39)
	p39:Default("Transparency", 0)
	p39:Default("ZIndex", 1)
	p39:Default("Color3", Color3.new(1, 1, 1))
	p39:Default("Size", 0.2)
	p39:Default("UseCanvasGroup", false)
end
function v11.Render(_, p_u_40)
	-- upvalues: (copy) v_u_9, (copy) v_u_10, (copy) v_u_8, (copy) v_u_7, (copy) v_u_38
	return (p_u_40.UseCanvasGroup and v_u_9 or v_u_10)({
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = p_u_40("ZIndex"),
		v_u_8({
			["AnchorPoint"] = Vector2.new(0, 1),
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = p_u_40("Size"):With(function(_, p41)
				return UDim2.fromScale(p41, p41)
			end),
			["BackgroundTransparency"] = 1,
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = "rbxassetid://99920460968532",
			["ImageColor3"] = p_u_40("Color3"),
			["ImageTransparency"] = p_u_40("Transparency"),
			[v_u_7.CreatedAsync] = function(p42)
				-- upvalues: (ref) v_u_38, (copy) p_u_40
				v_u_38(p42, p_u_40)
			end
		}),
		v_u_8({
			["AnchorPoint"] = Vector2.new(1, 1),
			["Position"] = UDim2.fromScale(1, 1),
			["Size"] = p_u_40("Size"):With(function(_, p43)
				return UDim2.fromScale(p43, p43)
			end),
			["BackgroundTransparency"] = 1,
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = "rbxassetid://107520568741192",
			["ImageColor3"] = p_u_40("Color3"),
			["ImageTransparency"] = p_u_40("Transparency"),
			[v_u_7.CreatedAsync] = function(p44)
				-- upvalues: (ref) v_u_38, (copy) p_u_40
				v_u_38(p44, p_u_40)
			end
		}),
		v_u_8({
			["Size"] = p_u_40("Size"):With(function(_, p45)
				return UDim2.fromScale(p45, p45)
			end),
			["BackgroundTransparency"] = 1,
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = "rbxassetid://",
			["ImageColor3"] = p_u_40("Color3"),
			["ImageTransparency"] = p_u_40("Transparency"),
			[v_u_7.CreatedAsync] = function(p46)
				-- upvalues: (ref) v_u_38, (copy) p_u_40
				v_u_38(p46, p_u_40)
			end
		}),
		v_u_8({
			["AnchorPoint"] = Vector2.new(1, 0),
			["Position"] = UDim2.fromScale(1, 0),
			["Size"] = p_u_40("Size"):With(function(_, p47)
				return UDim2.fromScale(p47, p47)
			end),
			["BackgroundTransparency"] = 1,
			["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
			["Image"] = "rbxassetid://107366279631032",
			["ImageColor3"] = p_u_40("Color3"),
			["ImageTransparency"] = p_u_40("Transparency"),
			[v_u_7.CreatedAsync] = function(p48)
				-- upvalues: (ref) v_u_38, (copy) p_u_40
				v_u_38(p48, p_u_40)
			end
		})
	})
end
local _ = game:GetService("Players").LocalPlayer
return require(script:WaitForChild("CornerBeta"))
