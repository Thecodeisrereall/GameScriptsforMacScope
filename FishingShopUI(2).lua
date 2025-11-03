-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = v1.LocalPlayer
local v4 = v2:WaitForChild("Modules")
local v5 = v4:WaitForChild("UI")
local v_u_6 = require(v5:WaitForChild("Quad"))
local v_u_7 = require(v4:WaitForChild("Utility"))
require(v4:WaitForChild("Queue"))
require(v4:WaitForChild("GoodSignal"))
require(v4:WaitForChild("Translator"))
local v8 = v2:WaitForChild("Storage")
local v_u_9 = require(v8:WaitForChild("FishStore"))
local v10 = v2:WaitForChild("Packets")
local v_u_11 = require(v10:WaitForChild("Fishing"))
local v_u_12 = v_u_7.Replica.WaitForReplica(v3)
local v_u_13 = require(v5:WaitForChild("FishingShopUI"))
v_u_13.Store.FishPoints = v_u_12.Data.FishCoins
local v_u_14 = v_u_13.Store.SellButton
local v_u_15 = v_u_13.Store.SellAllButton
local v_u_16 = true
function v_u_14.Callback()
	-- upvalues: (copy) v_u_13, (ref) v_u_16, (copy) v_u_12, (copy) v_u_14, (copy) v_u_15, (copy) v_u_11
	local v17 = v_u_13.Store.SelectedFishUID
	if v_u_16 and v_u_12.Data.FishInventory[v17] then
		v_u_16 = false
		v_u_14.Processing = true
		v_u_15.Disabled = true
		v_u_13.Store.disableButtons = true
		v_u_11.sellFish.send(v17)
	end
end
function v_u_15.Callback()
	-- upvalues: (copy) v_u_13, (copy) v_u_12, (ref) v_u_16, (copy) v_u_14, (copy) v_u_15, (copy) v_u_11
	local v18 = v_u_13.Store.SelectedFishUID
	local v19 = v_u_12.Data.FishInventory[v18]
	if v_u_16 and v19 then
		v_u_16 = false
		v_u_14.Disabled = true
		v_u_15.Processing = true
		v_u_13.Store.disableButtons = true
		v_u_11.sellAllFish.send(v19.id)
	end
end
v_u_11.sellFish.listen(function(p20)
	-- upvalues: (copy) v_u_13, (copy) v_u_12, (ref) v_u_16, (copy) v_u_11, (copy) v_u_9, (copy) v_u_6
	if v_u_13.Store.SelectedFishUID == p20 or not v_u_12.Data.FishInventory[p20] then
		local v21 = v_u_12.Data.FishInventory[p20]
		local v22 = v_u_9.getFishInfo(v21.id)
		local v23 = v21.biome and (("%* "):format(v_u_9.getTagInfo(v21.biome).text) or "") or ""
		local v24 = v21.isMutant and v22.mutantName or v22.name
		v_u_13.Store.sellConfirmTransparency = 1
		v_u_13.Store.sellConfirmScale = 1
		local v25 = v_u_13.Store.sellConfirmFrame
		local v26 = v22.weight * v21.scale * 100
		v25.Description = ("Do you really want to sell \"%*%* weighing %*?\""):format(v23, v24, math.floor(v26) / 100)
		v_u_6.Tween.RunTween(v_u_13.Store, {
			["Time"] = 0.3,
			["Easing"] = "Quart"
		}, {
			["sellConfirmTransparency"] = 0
		})
		local v27 = v_u_13.Store.sellConfirmFrame:GetResult(true)
		v_u_11.sellConfirm.send(v27 or false)
	else
		v_u_16 = true
		v_u_11.sellConfirm.send(false)
	end
end)
v_u_11.sellConfirm.listen(function()
	-- upvalues: (copy) v_u_6, (copy) v_u_13, (copy) v_u_14, (copy) v_u_15, (ref) v_u_16
	v_u_6.Tween.RunTween(v_u_13.Store, {
		["Time"] = 0.15,
		["Easing"] = "Quad",
		["Direction"] = "In"
	}, {
		["sellConfirmTransparency"] = 1,
		["sellConfirmScale"] = 0.8
	}, function()
		-- upvalues: (ref) v_u_13, (ref) v_u_14, (ref) v_u_15, (ref) v_u_16
		v_u_13.Store.disableButtons = false
		v_u_14.Processing = false
		v_u_15.Disabled = false
		v_u_16 = true
		v_u_13.Store.SelectedFishUID = ""
	end)
end)
v_u_11.sellAllFish.listen(function(p28)
	-- upvalues: (copy) v_u_13, (ref) v_u_16, (copy) v_u_11, (copy) v_u_12, (copy) v_u_6
	local v29 = v_u_13.Store.SelectedFishUID
	if not v29 then
		v_u_16 = true
		return v_u_11.sellAllFishConfirm.send(false)
	end
	local v30 = v_u_12.Data.FishInventory[v29]
	if not v30 then
		v_u_16 = true
		return v_u_11.sellAllFishConfirm.send(false)
	end
	if v30.id ~= p28 then
		v_u_16 = true
		return v_u_11.sellAllFishConfirm.send(false)
	end
	v_u_13.Store.sellConfirmTransparency = 1
	v_u_13.Store.sellConfirmScale = 1
	v_u_13.Store.sellConfirmFrame.Description = ("Do you really want to sell all of your %*?\""):format(p28)
	v_u_6.Tween.RunTween(v_u_13.Store, {
		["Time"] = 0.3,
		["Easing"] = "Quart"
	}, {
		["sellConfirmTransparency"] = 0
	})
	local v31 = v_u_13.Store.sellConfirmFrame:GetResult(true)
	v_u_11.sellAllFishConfirm.send(v31 or false)
end)
v_u_11.sellAllFishConfirm.listen(function()
	-- upvalues: (copy) v_u_6, (copy) v_u_13, (copy) v_u_14, (copy) v_u_15, (ref) v_u_16
	v_u_6.Tween.RunTween(v_u_13.Store, {
		["Time"] = 0.15,
		["Easing"] = "Quad",
		["Direction"] = "In"
	}, {
		["sellConfirmTransparency"] = 1,
		["sellConfirmScale"] = 0.8
	}, function()
		-- upvalues: (ref) v_u_13, (ref) v_u_14, (ref) v_u_15, (ref) v_u_16
		v_u_13.Store.disableButtons = false
		v_u_14.Disabled = false
		v_u_15.Processing = false
		v_u_16 = true
		v_u_13.Store.SelectedFishUID = ""
	end)
end)
v_u_11.initProducts.listen(function(p32)
	-- upvalues: (copy) v_u_13
	for _, v33 in p32 do
		v_u_13.addShopItem(v33)
	end
end)
v_u_11.openNPCWindow.listen(function(p34)
	-- upvalues: (copy) v_u_13, (copy) v_u_6
	v_u_13.Store.IsBuyPage = p34
	v_u_6.CloseAllWindows()
	v_u_13.Window.Visible = true
end)
v_u_11.purchaseResult.listen(function(p35)
	-- upvalues: (copy) v_u_7, (copy) v_u_13, (copy) v_u_12
	if p35.success then
		v_u_7.Notify("Purchase Complete", p35.message, 10, "Normal")
		local v36 = v_u_13.Store.sellingItems[v_u_13.Store.watchingIndex]
		if v36.quantity and v36.quantity >= (v_u_12.Data.FishShopPurchaseCount[v36.id] or 0) then
			v_u_13.closePurchase(true)
		end
	else
		v_u_7.Notify("Purchase Failed", p35.message, 10, "Warn")
	end
	task.wait(0.5)
	v_u_13.Store.isPurchasing = false
end)
function v_u_13.Store.processPurchase(p37)
	-- upvalues: (copy) v_u_11
	if p37.id ~= "" then
		v_u_11.purchaseItem.send(p37)
	end
end
v_u_11.removeFish.listen(function(p38)
	-- upvalues: (copy) v_u_13
	local v39 = nil
	for v40, v41 in v_u_13.Store.fishItems do
		if v41.uid == p38 then
			v39 = v40
			break
		end
	end
	if v39 then
		v_u_13.Store.fishItems[v39] = nil
		v_u_13.Store.fishRemoved:Fire(v39.index)
	end
end)
local v42 = 0
repeat
	v42 = v42 + task.wait()
until next(v_u_12.Data.FishInventory) or v42 >= 3
v_u_13.initFishItems()
v_u_12:ListenToChange("FishCoins", function(p43)
	-- upvalues: (copy) v_u_13
	v_u_13.Store.FishPoints = p43
end)
v_u_12:ListenToChange("FishInventory", function()
	-- upvalues: (copy) v_u_12, (copy) v_u_13
	local v44 = v_u_12.Data.FishInventory
	local v45 = {}
	for _, v46 in v_u_13.Store.fishItems do
		v45[v46.uid] = true
	end
	for _, v47 in v44 do
		if not v45[v47.uid] then
			v_u_13.addFishItem(v47)
		end
		v45[v47.uid] = nil
	end
	for v48, _ in v45 do
		v_u_13.removeFishItemByFishUID(v48)
	end
	v_u_13.sortFishItems()
	local v49 = nil
	for v50, v51 in v44 do
		if v51.uid == v_u_13.Store.SelectedFishUID then
			v49 = v50
			break
		end
	end
	if not v49 then
		v_u_13.clearFishModel()
		v_u_13.Store.SelectedFishUID = ""
		v_u_13.Store.FishName = "..."
		v_u_13.Store.FishDescription = "..."
		v_u_13.Store.SellsFor = 0
	end
end)
v_u_11.requestProducts.send()
