-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
debug.setmemorycategory("fish_debug inventory")
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = v1.LocalPlayer
local v4 = v2:WaitForChild("Modules")
local v5 = v4:WaitForChild("UI")
local v_u_6 = require(v5:WaitForChild("Quad"))
local v_u_7 = require(v4:WaitForChild("Utility"))
require(v4:WaitForChild("Queue"))
require(v4:WaitForChild("GoodSignal"))
local v_u_8 = require(v4:WaitForChild("Translator"))
local v9 = v_u_6.Class
local _ = v_u_6.Store
local _ = v_u_6.Event
local _ = v_u_6.Mount
local _ = v_u_6.Style
local v_u_10 = v9("TextLabel")
local v_u_11 = v9("UIStroke")
local v12 = v2:WaitForChild("Storage")
local v_u_13 = require(v12:WaitForChild("FishStore"))
local v14 = v2:WaitForChild("Packets")
local v_u_15 = require(v14:WaitForChild("Fishing"))
local v_u_16 = v_u_7.Replica.WaitForReplica(v3)
local v_u_17 = require(v5:WaitForChild("FishingInventoryUI"))
local v_u_18 = {}
local v_u_19 = {}
local v_u_20 = {}
local v_u_21 = {}
local v_u_22 = {}
local v_u_23 = nil
local v_u_24 = nil
local v_u_25 = {
	["common"] = 1,
	["uncommon"] = 2,
	["rare"] = 3
}
local v_u_26 = true
local v_u_27 = true
local v_u_28 = true
local v_u_29 = nil
local function v_u_37(p30)
	-- upvalues: (ref) v_u_26, (copy) v_u_13, (copy) v_u_17, (copy) v_u_8, (ref) v_u_23, (ref) v_u_29, (copy) v_u_6
	if v_u_26 then
		v_u_26 = false
		local v31 = p30._fish
		local v32 = p30._fishInfo
		if v31.biome then
			local v33 = v_u_13.getTagInfo(v31.biome)
			local v34 = p30.displayName or (p30.name or v31.id)
			v_u_17.Store.InventoryFishName = ("<font color=\"#%*\">%*</font> %*"):format(v33.color:ToHex(), v_u_8.translate(v33.text) or v33.text, v_u_8.translate(v34) or v34)
		else
			v_u_17.Store.InventoryFishName = ("%*"):format(p30.displayName or (p30.name or v31.id))
		end
		v_u_17.Store.CaughtAt = v31.time
		local v35 = v_u_17.Store
		local v36 = v32.weight * v31.scale * 100 + 0.5
		v35.Weight = math.floor(v36) / 100
		if v_u_23 then
			v_u_23:Destroy()
			v_u_23 = nil
		end
		v_u_23 = v_u_17.FishFrame({
			["fishId"] = v31.id,
			["biomeId"] = v31.biome,
			["isMutant"] = v31.isMutant,
			["modelSpin"] = true,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 1)
		})
		v_u_17.Store.SelectedFishUID = v31.uid
		if v31.uid == v_u_29 then
			v_u_17.Store.IsEquipped = true
		else
			v_u_17.Store.IsEquipped = false
		end
		v_u_6.Mount(v_u_17.Store.FishModelInInventoryFrame, v_u_23)
		v_u_26 = true
	end
end
local function v_u_44(p38)
	-- upvalues: (ref) v_u_26, (copy) v_u_19, (copy) v_u_17, (copy) v_u_8, (ref) v_u_24, (copy) v_u_10, (copy) v_u_6, (copy) v_u_11
	if v_u_26 then
		v_u_26 = false
		local v39 = v_u_19[p38]
		local v40 = p38._fish.id
		local v41 = p38._fishInfo
		if v39.isHidden then
			v_u_17.Store.CollectionFishName = "???"
			v_u_17.Store.biggestWeight = "-"
			v_u_17.Store.everCaught = "-"
			v_u_17.Store.firstDiscover = ""
			v_u_17.Store.Description = "-"
		else
			v_u_17.Store.CollectionFishName = ("%*"):format((v_u_8.translate(p38.displayName or (p38.name or v40))))
			local v42 = v_u_17.Store
			local v43 = v41.weight * v39.biggestScale * 100 + 0.5
			v42.biggestWeight = math.floor(v43) / 100
			v_u_17.Store.everCaught = v39.everCaught
			v_u_17.Store.firstDiscover = v39.firstDiscover
			v_u_17.Store.Description = v41.description
		end
		v_u_17.Store.SelectedCollection = v40
		if v_u_24 then
			v_u_24:Destroy()
			v_u_24 = nil
		end
		if v39.isHidden then
			v_u_24 = v_u_10({
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["BackgroundColor3"] = Color3.new(),
				["BackgroundTransparency"] = 0.65,
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(0.95, 0.95),
				["Text"] = "?",
				["TextColor3"] = Color3.fromRGB(66, 66, 66),
				["FontFace"] = v_u_6.FontBold,
				["TextScaled"] = true,
				v_u_11({
					["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual,
					["Color"] = Color3.new(),
					["Thickness"] = 1.5,
					["Transparency"] = 0.5
				})
			})
		else
			v_u_24 = v_u_17.FishFrame({
				["fishId"] = v40,
				["modelSpin"] = true,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(1, 1)
			})
		end
		v_u_6.Mount(v_u_17.Store.FishModelInCollectionFrame, v_u_24)
		v_u_26 = true
	end
end
local function v_u_49(p45, p46)
	-- upvalues: (copy) v_u_25
	local v47 = v_u_25[p45._fishInfo.tier] or 0
	local v48 = v_u_25[p46._fishInfo.tier] or 0
	if v47 == v48 then
		return p45.index > p46.index
	else
		return v48 < v47
	end
end
local function v_u_54()
	-- upvalues: (ref) v_u_18, (copy) v_u_49
	local v50 = {}
	for v51, _ in v_u_18 do
		table.insert(v50, v51)
	end
	table.sort(v50, v_u_49)
	for v52, v53 in v50 do
		v53.sortIndex = v52
	end
end
local function v_u_59()
	-- upvalues: (copy) v_u_19, (copy) v_u_49
	local v55 = {}
	for v56, _ in v_u_19 do
		table.insert(v55, v56)
	end
	table.sort(v55, v_u_49)
	for v57, v58 in v55 do
		v58.sortIndex = v57
	end
end
local function v_u_65(p_u_60, p61, p62)
	-- upvalues: (copy) v_u_13, (copy) v_u_17, (copy) v_u_37, (ref) v_u_18, (copy) v_u_20, (copy) v_u_54, (copy) v_u_6
	local v63 = v_u_13.getFishInfo(p_u_60.id)
	local v_u_64 = v_u_17.Item({
		["fishId"] = p_u_60.id,
		["biome"] = p_u_60.biome,
		["name"] = p_u_60.id,
		["index"] = p61,
		["tier"] = v63.tier,
		["callback"] = v_u_37,
		["_fish"] = p_u_60,
		["_fishInfo"] = v63
	})
	v_u_64._fish = p_u_60
	v_u_64._fishInfo = v63
	v_u_64.__object.Destroying:Once(function()
		-- upvalues: (ref) v_u_18, (copy) v_u_64, (copy) p_u_60, (ref) v_u_20
		v_u_18[v_u_64] = nil
		if p_u_60.uid then
			v_u_20[p_u_60.uid] = nil
		end
	end)
	v_u_18[v_u_64] = p_u_60
	if p_u_60.uid then
		v_u_20[p_u_60.uid] = v_u_64
	end
	if p62 then
		v_u_54()
	end
	v_u_6.Mount(v_u_17.Store.ItemGrid, v_u_64)
end
local function v_u_73(p66, p67, _, p68)
	-- upvalues: (copy) v_u_13, (copy) v_u_17, (copy) v_u_44, (copy) v_u_19, (copy) v_u_21, (copy) v_u_22, (copy) v_u_59, (copy) v_u_6
	local v69 = v_u_13.getFishInfo(p66)
	local v70 = v_u_17.Item
	local v71 = {
		["fishId"] = p66,
		["name"] = p66,
		["tier"] = v69.tier,
		["callback"] = v_u_44,
		["_fish"] = {
			["id"] = p66
		},
		["_fishInfo"] = v69
	}
	local v72 = v70(v71)
	v72._fish = {
		["id"] = p66
	}
	v72._fishInfo = v69
	v_u_19[v72] = p67
	v_u_21[p66] = v72
	v_u_22[p66] = false
	if p68 then
		v_u_59()
	end
	v_u_6.Mount(v_u_17.Store.CollectionGrid, v72)
end
local function v_u_80(p74, p75, _, p76)
	-- upvalues: (copy) v_u_17, (copy) v_u_44, (copy) v_u_19, (copy) v_u_21, (copy) v_u_22, (copy) v_u_59, (copy) v_u_6
	local v77 = v_u_17.Item
	local v78 = {
		["fishId"] = p74,
		["name"] = p74,
		["tier"] = p75.tier,
		["isHidden"] = true,
		["callback"] = v_u_44,
		["_fish"] = {
			["id"] = p74
		},
		["_fishInfo"] = p75
	}
	local v79 = v77(v78)
	v79._fish = {
		["id"] = p74
	}
	v79._fishInfo = p75
	v_u_19[v79] = p75
	v_u_21[p74] = v79
	v_u_22[p74] = true
	if p76 then
		v_u_59()
	end
	v_u_6.Mount(v_u_17.Store.CollectionGrid, v79)
end
local function v92(p81)
	-- upvalues: (copy) v_u_16, (copy) v_u_20, (copy) v_u_65, (copy) v_u_17, (ref) v_u_23, (copy) v_u_54
	local v82 = {}
	for v83, v84 in p81 or v_u_16.Data.FishInventory do
		v82[v84.uid] = {
			["fish"] = v84,
			["index"] = v83
		}
	end
	for v85, v86 in v82 do
		if v_u_20[v85] then
			local v87 = v_u_20[v85]
			if v87 and v87.index ~= v86.index then
				v87.index = v86.index
			end
		else
			v_u_65(v86.fish, v86.index, false)
		end
	end
	for v88, v89 in v_u_20 do
		if not v82[v88] then
			local _ = v89.index
			v89:Destroy()
			if v88 == v_u_17.Store.SelectedFishUID then
				if v_u_23 then
					v_u_23:Destroy()
					v_u_23 = nil
				end
				v_u_17.Store.SelectedFishUID = ""
				v_u_17.Store.InventoryFishName = "..."
				v_u_17.Store.CaughtAt = ""
				v_u_17.Store.Weight = "-"
				v_u_17.Store.IsEquipped = false
			end
		end
	end
	local v90 = v_u_17.Store
	local v91 = 0
	for _, _ in v_u_16.Data.FishInventory do
		v91 = v91 + 1
	end
	v90.Fishes = v91
	v_u_54()
end
local function v96()
	-- upvalues: (ref) v_u_28, (copy) v_u_16, (copy) v_u_7, (copy) v_u_17, (copy) v_u_15
	if v_u_28 then
		local v93 = v_u_16.Data.Coins
		local v94 = v_u_16.Data.FishInventoryLevel
		local v95 = 1.005 ^ v94 * 3000 + v94 * 3
		if math.round(v95) <= v93 then
			v_u_28 = false
			v_u_7.PlaySFX("Click", "UISounds")
			v_u_17.Store.UpgradeButton.Processing = true
			v_u_15.upgrade.send()
		end
	end
end
local function v_u_98(p97)
	-- upvalues: (ref) v_u_27, (copy) v_u_17, (ref) v_u_29, (copy) v_u_7, (copy) v_u_15
	if v_u_27 or p97 then
		v_u_27 = false
		if v_u_17.Store.SelectedFishUID and (v_u_17.Store.SelectedFishUID ~= "" and v_u_29 == v_u_17.Store.SelectedFishUID) then
			v_u_7.PlaySFX("Click", "UISounds")
			v_u_17.Store.EquipButton.Processing = true
			v_u_15.unequipRequest.send(v_u_17.Store.SelectedFishUID)
		end
	end
end
v_u_17.Store.MaxCapacity = v_u_16.Data.FishInventorySize
local v99 = v_u_17.Store
local v100 = v_u_16.Data.FishInventoryLevel or 0
local v101 = 1.005 ^ v100 * 3000 + v100 * 3
v99.ExpendCost = math.round(v101)
v_u_17.Store.UpgradeButton.Callback = v96
function v_u_17.Store.EquipButton.Callback()
	-- upvalues: (copy) v_u_17, (copy) v_u_98, (ref) v_u_27, (ref) v_u_29, (copy) v_u_7, (copy) v_u_15
	if v_u_17.Store.SelectedFishUID == nil or v_u_17.Store.SelectedFishUID == "" then
		return
	elseif v_u_17.Store.IsEquipped then
		v_u_98()
	elseif v_u_27 then
		v_u_27 = false
		if v_u_29 ~= v_u_17.Store.SelectedFishUID then
			v_u_7.PlaySFX("Click", "UISounds")
			v_u_17.Store.EquipButton.Processing = true
			v_u_15.equipRequest.send(v_u_17.Store.SelectedFishUID)
		end
	end
end
local v_u_102 = v_u_29
local v_u_103 = v_u_27
local v_u_104 = v_u_28
local v_u_105 = v_u_18
local function v122(p106)
	-- upvalues: (copy) v_u_16, (copy) v_u_13, (copy) v_u_22, (copy) v_u_80, (copy) v_u_73, (copy) v_u_21, (copy) v_u_19, (copy) v_u_17, (copy) v_u_44, (copy) v_u_59
	local v107 = p106 or v_u_16.Data.FishCollection
	local v108 = {}
	for _, v109 in v_u_13.getDex() do
		local v110 = v109.fishId
		local v111 = v107[v110]
		if v111 then
			table.insert(v108, { v110, v111 })
		else
			local v112 = {
				v110,
				{
					["isHidden"] = true,
					["tier"] = v109.tier,
					["location"] = v109.location
				}
			}
			table.insert(v108, v112)
		end
	end
	table.sort(v108, function(p113, p114)
		return p113[1] < p114[1]
	end)
	for v115, v116 in v108 do
		local v117 = v116[1]
		local v118 = v116[2]
		local v119 = v118.isHidden == true
		if v_u_22[v117] == nil then
			if v119 then
				v_u_80(v117, v118, v115, false)
			else
				v_u_73(v117, v118, v115, false)
			end
		elseif v_u_22[v117] == v119 then
			if not v119 then
				local v120 = v_u_21[v117]
				if v120 then
					v_u_19[v120] = v118
					if v_u_17.Store.SelectedCollection == v117 then
						v_u_44(v120)
					end
				end
			end
		else
			local v121 = v_u_21[v117]
			if v121 then
				v121:Destroy()
			end
			if v119 then
				v_u_80(v117, v118, v115, false)
			else
				v_u_73(v117, v118, v115, false)
			end
		end
	end
	v_u_59()
end
local v123 = 0
repeat
	v123 = v123 + task.wait()
until next(v_u_16.Data.FishInventory) or v123 >= 3
local v124 = 0
repeat
	v124 = v124 + task.wait()
until next(v_u_16.Data.FishCollection) or v124 >= 3
v92()
v122()
v_u_16:ListenToChange("FishInventory", v92)
v_u_16:ListenToChange("FishCollection", v122)
v_u_16:ListenToChange("FishInventorySize", function()
	-- upvalues: (copy) v_u_16, (copy) v_u_17
	local v125 = v_u_16.Data.FishInventorySize
	v_u_17.Store.MaxCapacity = v125
end)
v_u_16:ListenToChange("FishInventoryLevel", function()
	-- upvalues: (copy) v_u_16, (copy) v_u_17
	local v126 = v_u_16.Data.FishInventoryLevel
	local v127 = v_u_17.Store
	local v128 = 1.005 ^ v126 * 3000 + v126 * 3
	v127.ExpendCost = math.round(v128)
end)
v_u_15.upgrade.listen(function(p129)
	-- upvalues: (copy) v_u_7, (ref) v_u_104, (copy) v_u_17
	if not p129 then
		v_u_7.Notify("Upgrade Failed", "You don\'t have enough coins.", 10, "Warn")
	end
	task.wait(0.5)
	v_u_104 = true
	v_u_17.Store.UpgradeButton.Processing = false
end)
v_u_15.equipResult.listen(function(p130)
	-- upvalues: (copy) v_u_7, (ref) v_u_103, (copy) v_u_17, (ref) v_u_102
	if not p130.success then
		v_u_7.Notify("Equip Failed", p130.message, 10, "Warn")
	end
	task.wait(0.5)
	v_u_103 = true
	v_u_17.Store.EquipButton.Processing = false
	v_u_102 = p130.fishUID
	if v_u_17.Store.SelectedFishUID == p130.fishUID then
		v_u_17.Store.IsEquipped = true
	end
end)
v_u_15.unequipResult.listen(function(p131)
	-- upvalues: (copy) v_u_7, (ref) v_u_103, (copy) v_u_17, (ref) v_u_102
	if not p131.success then
		v_u_7.Notify("Unequip Failed", p131.message, 10, "Warn")
	end
	task.wait(0.5)
	v_u_103 = true
	v_u_17.Store.EquipButton.Processing = false
	v_u_102 = nil
	if v_u_17.Store.SelectedFishUID == p131.fishUID then
		v_u_17.Store.IsEquipped = false
	end
end)
v_u_15.removeFish.listen(function(p132)
	-- upvalues: (ref) v_u_105
	local v133 = nil
	for v134, v135 in v_u_105 do
		if v135.uid == p132 then
			v133 = v134
			break
		end
	end
	if v133 then
		v_u_105[v133] = nil
	end
end)
