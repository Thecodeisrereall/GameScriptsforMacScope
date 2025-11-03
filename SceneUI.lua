-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("StarterGui")
local v3 = game:GetService("RunService")
local v_u_4 = game:GetService("HttpService")
game:GetService("TweenService")
local v5 = game:GetService("ReplicatedStorage")
local v_u_6 = game:GetService("CollectionService")
v1.LocalPlayer:WaitForChild("PlayerGui")
local v_u_7 = require(script:WaitForChild("Assets"))
local v8 = v5:WaitForChild("Modules")
require(v8:WaitForChild("Utility"))
local v9 = v5:WaitForChild("Storage")
local v_u_10 = require(v9:WaitForChild("Cutscenes"))
local v11 = v8:WaitForChild("UI")
local v_u_12 = require(v11:WaitForChild("RollUI"))
local v_u_13 = require(v11:WaitForChild("Quad")).Store.GetStore("MasterVolumes")
local v_u_14 = {}
local v_u_15 = {}
local v16 = {}
local v_u_17 = nil
local v_u_18 = nil
local v_u_19 = {
	"BackgroundMusic",
	"OthersAuraSounds",
	"UISounds",
	"ServerMessageSounds"
}
local v_u_20 = v3:IsStudio()
local v_u_21 = print
local function v_u_22(...)
	-- upvalues: (copy) v_u_20, (copy) v_u_21
	if v_u_20 then
		v_u_21(...)
	end
end
local function v_u_24()
	-- upvalues: (copy) v_u_2, (copy) v_u_19, (copy) v_u_13, (ref) v_u_18
	v_u_2:SetCoreGuiEnabled(Enum.CoreGuiType.All, true)
	v_u_2:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
	v_u_2:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
	for _, v23 in v_u_19 do
		v_u_13[v23] = v23 == "BackgroundMusic" and (v_u_18 or 100) or 100
	end
end
local function v_u_26()
	-- upvalues: (copy) v_u_7
	for _, v25 in v_u_7 do
		if typeof(v25) == "Instance" and v25:IsA("Tween") then
			v25:Cancel()
		end
	end
	v_u_7.Colorboard:ClearAllChildren()
	v_u_7.Star:ClearAllChildren()
	v_u_7.Star2:ClearAllChildren()
	v_u_7.GradientBoard:ClearAllChildren()
	v_u_7.Colorboard.ImageColor3 = Color3.new(1, 1, 1)
	v_u_7.GradientBoard.ImageColor3 = Color3.new(1, 1, 1)
	v_u_7.Star.ImageColor3 = Color3.new(1, 1, 1)
	v_u_7.Star2.ImageColor3 = Color3.new(1, 1, 1)
	v_u_7.Star2.Image = "rbxassetid://17068400400"
	v_u_7.Star.Visible = false
	v_u_7.Star2.Visible = false
	v_u_7.Colorboard.ImageTransparency = 1
	v_u_7.GradientBoard.ImageTransparency = 1
	v_u_7.BlackBoard:ClearAllChildren()
end
function v16.PlayRollEffect(p_u_27, p28, p29)
	-- upvalues: (copy) v_u_12, (ref) v_u_17, (copy) v_u_6, (copy) v_u_10, (copy) v_u_22, (copy) v_u_2, (ref) v_u_18, (copy) v_u_13, (copy) v_u_19, (copy) v_u_26, (copy) v_u_4, (copy) v_u_7, (copy) v_u_24, (copy) v_u_14, (copy) v_u_15
	local v_u_30 = v_u_12:GetRollUI(p_u_27, false)
	if v_u_17 then
		if p29 then
			v_u_30:Destroy()
			return
		end
		task.cancel(v_u_17.thread)
		task.defer(v_u_17.yield)
		for _, v31 in v_u_6:GetTagged("CutsceneAsset") do
			v31:Destroy()
		end
	end
	if v_u_10:Exists(p_u_27) then
		v_u_22("Playing Custom Cutscene")
		v_u_2:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
		v_u_18 = v_u_13.BackgroundMusic
		for _, v32 in v_u_19 do
			v_u_13[v32] = 0
		end
		v_u_26()
		local v33 = tick()
		local v_u_34 = v_u_4:GenerateGUID(false)
		local v_u_35 = coroutine.running()
		v_u_17 = {
			["yield"] = v_u_35,
			["thread"] = task.defer(function()
				-- upvalues: (ref) v_u_10, (copy) p_u_27, (ref) v_u_7, (copy) v_u_30, (copy) v_u_35, (copy) v_u_34
				v_u_10:GetValue(p_u_27)(v_u_7.Interface, v_u_30)
				task.defer(v_u_35, v_u_34)
			end),
			["isCollection"] = p29,
			["session"] = v_u_34
		}
		if coroutine.yield() == v_u_34 then
			v_u_17 = nil
		end
		local v36 = v_u_22
		local v37 = (tick() - v33) * 1000
		v36((("Took : %*s"):format(math.ceil(v37) / 1000)))
		v_u_24()
		return
	end
	local v_u_38 = nil
	for _, v39 in ipairs(v_u_14) do
		if v39 > p28 then
			break
		end
		v_u_38 = v39
	end
	if v_u_38 then
		v_u_2:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
		v_u_18 = v_u_13.BackgroundMusic
		for _, v40 in v_u_19 do
			v_u_13[v40] = 0
		end
		v_u_26()
		local v_u_41 = v_u_4:GenerateGUID(false)
		local v_u_42 = coroutine.running()
		v_u_17 = {
			["yield"] = v_u_42,
			["session"] = v_u_41,
			["thread"] = task.defer(function()
				-- upvalues: (ref) v_u_15, (ref) v_u_38, (copy) v_u_30, (ref) v_u_7, (copy) p_u_27, (copy) v_u_42, (copy) v_u_41
				v_u_15[v_u_38](v_u_30, v_u_7, p_u_27)
				task.defer(v_u_42, v_u_41)
			end),
			["isCollection"] = p29
		}
		if coroutine.yield() == v_u_41 then
			v_u_17 = nil
		end
		v_u_24()
	end
end
task.defer(function()
	-- upvalues: (copy) v_u_15, (copy) v_u_14
	repeat
		task.wait()
	until game:IsLoaded()
	for _, v43 in script:WaitForChild("Default"):GetChildren() do
		local v44 = v43.Name
		local v45 = tonumber(v44)
		v_u_15[v45] = require(v43)
		local v46 = v_u_14
		table.insert(v46, v45)
	end
	table.sort(v_u_14, function(p47, p48)
		return p47 < p48
	end)
end)
return v16
