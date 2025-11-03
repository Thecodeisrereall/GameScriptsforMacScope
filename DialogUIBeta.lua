-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v_u_1 = game:GetService("Debris")
game:GetService("Players")
local v_u_2 = game:GetService("TweenService")
local v_u_3 = game:GetService("SoundService")
local v4 = game:GetService("ReplicatedStorage")
local v_u_5 = {}
local v_u_6 = {}
local v_u_7 = {}
local v_u_8 = nil
local v_u_9 = script.Parent:WaitForChild("SpeakerCache")
local v_u_10 = Instance.new("WorldModel", v_u_9)
local v_u_11 = v4:WaitForChild("Assets"):WaitForChild("Voices")
local v_u_12 = v_u_11:WaitForChild("DefaultChat")
local v13 = v4:WaitForChild("Packets")
local v_u_14 = require(v13:WaitForChild("Dialog"))
local v15 = v4:WaitForChild("Storage")
require(v15:WaitForChild("ItemDB"))
require(v15:WaitForChild("PreviewModels"))
local v16 = v4:WaitForChild("Modules")
local v17 = require(script:WaitForChild("UI"))
local v18 = require(v16:WaitForChild("UI"):WaitForChild("Quad"))
local v_u_19 = require(v16:WaitForChild("Utility"))
local v_u_20 = require(v16:WaitForChild("Serializer"))
local v_u_21 = v17.DialogFrame
local v_u_22 = v17.SpeakerViewportFrame
local v_u_23 = v17.SpeakerViewportCamera
local v_u_24 = v17.SpeakerImageLabel
local v_u_25 = v17.SpeakerNameTextLabel
local v_u_26 = v17.ContextTextLabel
local v_u_27 = v17.SkipDetector
local v_u_28 = v17.ChoicesFrame
local v_u_29 = v17.ChoiceListLayout
local v_u_30 = v17.Choice
local v_u_31 = v18.Mount
local function v_u_42(p32)
	-- upvalues: (copy) v_u_42
	for v33, v34 in p32 do
		if type(v34) == "table" then
			v_u_42(v34)
		elseif type(v34) == "string" and v34:match("^@Instance\0([%s%w%p]+)") then
			local v35 = v34:match("^@Instance\0([%s%w%p]+)"):split(".")
			local v36 = v35[1] == "Workspace" and workspace or game:WaitForChild(v35[1])
			table.remove(v35, 1)
			for _, v37 in v35 do
				local v38 = v36:FindFirstChild(v37)
				if v38 then
					v36 = v38
				else
					error("Unexpected error occured while decoding dialog")
				end
			end
			p32[v33] = v36
		elseif type(v34) == "string" and v34:match("^@Color3\0([%d]+), ([%d]+), ([%d]+)") then
			local v39, v40, v41 = v34:match("^@Color3\0([%d]+), ([%d]+), ([%d]+)")
			p32[v33] = Color3.fromRGB(v39, v40, v41)
		end
		local _ = v33 == "ButtonColor3"
	end
	return p32
end
local function v_u_44(p43)
	-- upvalues: (copy) v_u_20, (copy) v_u_42
	return v_u_42((v_u_20.Decode(p43)))
end
local function v_u_49(p45, p46)
	local v47 = p45.CFrame * CFrame.new(0, 0, -3)
	local v48 = (CFrame.lookAt(v47.Position, p45.Position) * CFrame.new(0, 1.5, 0)):Inverse()
	if v48 then
		v48 = v48 + p46
	end
	return v48
end
local function v_u_60(p50)
	-- upvalues: (copy) v_u_22, (copy) v_u_9, (copy) v_u_10, (copy) v_u_6, (copy) v_u_23, (copy) v_u_49
	local v51 = v_u_22:FindFirstChildWhichIsA("WorldModel")
	if v51 then
		v51.Parent = v_u_9
	end
	if not p50.ViewportData then
		return v_u_10
	end
	local v52 = v_u_6[p50.ViewportData.Model]
	if v52 or not p50.ViewportData.Model then
		if v52 then
			v52.Parent = v_u_22
		end
		return v52
	end
	v_u_23.CFrame = CFrame.new()
	local v53 = Instance.new("WorldModel")
	v53.Name = p50.Name
	v53.Parent = v_u_22
	local v54 = p50.ViewportData.Model:Clone()
	v54.Parent = v53
	v54:PivotTo(CFrame.new())
	local v55 = v54:FindFirstChild("HumanoidRootPart")
	if v55 then
		local v56
		if p50.ViewportData.CameraOffset then
			v56 = p50.ViewportData.CameraOffset
		else
			local v57 = p50.ViewportData.CameraOffsetX
			local v58 = p50.ViewportData.CameraOffsetY
			local v59 = p50.ViewportData.CameraOffsetZ
			v56 = Vector3.new(v57, v58, v59)
		end
		v54:PivotTo((v_u_49(v55, v56)))
	else
		if v54:IsA("BasePart") then
			v54:PivotTo(v54:GetPivot() * CFrame.Angles(0, 3.141592653589793, 0))
		end
		if v54:IsA("Model") then
			v54:PivotTo(v54:GetPivot() * CFrame.Angles(0, 3.141592653589793, 0))
		end
	end
	v_u_6[p50.ViewportData.Model] = v53
	return v53
end
local function v_u_64(p61)
	-- upvalues: (copy) v_u_11, (copy) v_u_12, (copy) v_u_3, (copy) v_u_1
	local v62
	if p61 then
		v62 = v_u_11:FindFirstChild(p61)
	else
		v62 = v_u_12
	end
	if v62 and v62:IsA("Sound") then
		local v63 = v62:Clone()
		v63.Name = math.random()
		v63.SoundGroup = v_u_12.SoundGroup
		v63.Parent = v_u_3
		v63:Play()
		v_u_1:AddItem(v63, v63.TimeLength * (1 / v63.PlaybackSpeed))
	end
end
local function v_u_66()
	-- upvalues: (copy) v_u_28
	for _, v65 in v_u_28:GetChildren() do
		if v65:IsA("TextButton") then
			v65:Destroy()
		end
	end
end
function v_u_5.CancelDialog(p67)
	-- upvalues: (ref) v_u_8, (copy) v_u_21
	if v_u_8 then
		task.spawn(v_u_8, true, p67)
	end
	v_u_21.Position = UDim2.fromScale(0.5, 1.5)
end
function v_u_5.DisplayDialog(p_u_68, p_u_69, p_u_70, p71, p72)
	-- upvalues: (ref) v_u_8, (copy) v_u_66, (copy) v_u_26, (copy) v_u_2, (copy) v_u_21, (copy) v_u_24, (copy) v_u_25, (copy) v_u_22, (copy) v_u_60, (copy) v_u_7, (copy) v_u_64, (copy) v_u_27, (copy) v_u_29, (copy) v_u_31, (copy) v_u_28, (copy) v_u_30, (copy) v_u_19, (copy) v_u_5, (copy) v_u_9
	if v_u_8 and not p72 then
		return "_failed"
	end
	local v_u_73 = coroutine.running()
	local v_u_74 = p71 == "" and "_finished" or p71
	v_u_8 = v_u_73
	local v_u_75 = nil
	v_u_75 = task.spawn(function()
		-- upvalues: (ref) v_u_66, (ref) v_u_26, (copy) p_u_69, (ref) v_u_2, (ref) v_u_21, (copy) p_u_68, (ref) v_u_24, (ref) v_u_25, (ref) v_u_22, (ref) v_u_60, (ref) v_u_7, (ref) v_u_75, (ref) v_u_64, (ref) v_u_27, (ref) v_u_29, (ref) v_u_31, (ref) v_u_28, (ref) v_u_30, (ref) v_u_19, (ref) v_u_8, (copy) v_u_73, (ref) v_u_74, (ref) v_u_5, (copy) p_u_70
		v_u_66()
		v_u_26.Text = ""
		if not p_u_69 then
			v_u_2:Create(v_u_21, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				["Position"] = UDim2.fromScale(0.5, 0.625)
			}):Play()
			task.wait(0.5)
		end
		for v76, v_u_77 in p_u_68.Contexts do
			local v78 = v_u_77.Speaker
			v_u_24.Visible = v78.ImageId ~= nil and true or v78.ViewportData == nil
			local v79 = v_u_24
			local v80
			if v78.ImageId then
				local v81 = v78.ImageId
				v80 = typeof(v81) == "number" and ("rbxassetid://%*"):format(v78.ImageId) or (v78.ImageId or "")
			else
				v80 = ""
			end
			v79.Image = v80
			v_u_25.Text = v78.Name
			v_u_22.Visible = not v_u_24.Visible
			if v_u_22.Visible and v78.ViewportData then
				local v82 = v_u_60(v78)
				if v78.ViewportData.AnimationId and v78.ViewportData.AnimationId ~= "" then
					local v83 = v82:FindFirstChildWhichIsA("Animator", true)
					if v83 then
						local v84 = v78.ViewportData.AnimationId
						local v85
						if v_u_7[v84] then
							v85 = v_u_7[v84]
						else
							v85 = Instance.new("Animation")
							v85.AnimationId = v84
							v_u_7[v84] = v85
						end
						v83:LoadAnimation(v85):Play()
					else
						warn("Animator not found.")
					end
				end
			end
			v_u_26.MaxVisibleGraphemes = 0
			v_u_26.Text = v_u_77.Text
			v_u_26.RichText = v_u_77.RichText or false
			local v_u_86 = nil
			v_u_86 = coroutine.running()
			local v92 = task.spawn(function()
				-- upvalues: (ref) v_u_26, (ref) v_u_64, (copy) v_u_77, (ref) v_u_86, (ref) v_u_75
				local v87 = v_u_26.LocalizedText
				local v88 = 0
				for v89, v90 in utf8.graphemes(v87) do
					v88 = v88 + 1
					local v91 = v87:sub(v89, v90)
					if v91 ~= " " and v91 ~= "\n" then
						v_u_64(v_u_77.Voice)
					end
					v_u_26.MaxVisibleGraphemes = v88
					task.wait(0.06)
				end
				if coroutine.status(v_u_86) == "suspended" and coroutine.status(v_u_75) ~= "dead" then
					task.spawn(v_u_86)
				end
			end)
			local v93 = v_u_27.MouseButton1Click:Connect(function()
				-- upvalues: (ref) v_u_86, (ref) v_u_75
				if coroutine.status(v_u_86) == "suspended" and coroutine.status(v_u_75) ~= "dead" then
					task.spawn(v_u_86)
				end
			end)
			coroutine.yield()
			if coroutine.status(v92) == "suspended" then
				task.cancel(v92)
			end
			v_u_26.MaxVisibleGraphemes = -1
			v93:Disconnect()
			if v76 == #p_u_68.Contexts then
				if p_u_68.Choices == nil then
					local v94 = task.wait
					local v95 = v_u_77.EndDelay or 0.65
					v94((math.max(v95, 0.65)))
				end
			else
				local v96 = task.wait
				local v97 = v_u_77.EndDelay or 0.65
				v96((math.max(v97, 0.65)))
			end
		end
		if p_u_68.Choices and next(p_u_68.Choices) then
			local v98 = #p_u_68.Choices
			local v_u_99 = coroutine.running()
			v_u_29.Padding = UDim.new(v98 > 1 and (0.1 / (v98 - 1) or 0) or 0, 0)
			local v_u_100 = nil
			for v101, v_u_102 in p_u_68.Choices do
				v_u_31(v_u_28, v_u_30({
					["Content"] = v_u_102.ButtonText,
					["Color"] = v_u_102.ButtonColor3,
					["LayoutOrder"] = v101,
					["NumberOfChoices"] = v98,
					["Result"] = v_u_102.Result,
					["Click"] = function()
						-- upvalues: (ref) v_u_19, (ref) v_u_66, (ref) v_u_100, (copy) v_u_102, (ref) v_u_8, (ref) v_u_73, (copy) v_u_99
						v_u_19.PlaySFX("Click", "UISounds")
						v_u_66()
						v_u_100 = v_u_102
						if v_u_8 == v_u_73 and coroutine.status(v_u_73) == "suspended" then
							task.spawn(v_u_99)
						end
					end
				}))
			end
			coroutine.yield()
			if v_u_100.NextDialog then
				v_u_74 = v_u_5.DisplayDialog(v_u_100.NextDialog, true, p_u_70, v_u_100.Result or v_u_74, true)
			else
				v_u_74 = v_u_100.Result or v_u_74
			end
		end
		if coroutine.status(v_u_73) == "suspended" then
			task.spawn(v_u_73)
		end
	end)
	local v103, v104 = coroutine.yield()
	local v105
	if v103 then
		v_u_74 = v104
		print("[Dialogue Cancelled]:", v104)
		if coroutine.status(v_u_75) == "suspended" then
			task.cancel(v_u_75)
			v105 = v_u_74
		else
			v105 = v_u_74
		end
	else
		v105 = v_u_74
	end
	v_u_8 = nil
	if not p_u_70 then
		v_u_2:Create(v_u_21, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
			["Position"] = UDim2.fromScale(0.5, 1.5)
		}):Play()
		task.wait(0.5)
	end
	local v106 = v_u_22:FindFirstChildWhichIsA("WorldModel")
	if v106 then
		v106.Parent = v_u_9
	end
	v_u_25.Text = ""
	v_u_24.Visible = false
	return v105
end
v_u_31(v18.MainInterface, v_u_21)
v_u_14.DisplayDialog.listen(function(p107)
	-- upvalues: (ref) v_u_44, (copy) v_u_5, (copy) v_u_14
	local v108 = v_u_44(p107.Dialog)
	local v109 = v_u_5.DisplayDialog(v108, p107.SkipOpenTween, p107.SkipCloseTween, p107.Result, p107.ForceStart)
	v_u_14.DialogResult.send(v109 or "_failed")
end)
v_u_14.CancelDialog.listen(function(_)
	-- upvalues: (copy) v_u_5, (copy) v_u_14
	v_u_5.CancelDialog()
	v_u_14.DialogCanceled.send()
end)
return v_u_5
