-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v_u_1 = game:GetService("ReplicatedStorage")
local v2 = v_u_1:WaitForChild("Modules")
local v_u_3 = require(v2:WaitForChild("Utility"))
local v4 = v2:WaitForChild("UI")
local v_u_5 = require(v4:WaitForChild("Quad"))
local v6 = v_u_5.Class
local v7 = v_u_5.Store
local v8 = v_u_5.Mount
local v9 = v_u_5.Event
local v_u_10 = v7.GetStore("InventoryUIBeta")
v_u_10.searchText = ""
v_u_10.currentTab = "Gears"
local v11 = v4:WaitForChild("Components")
local v12 = require(v11:WaitForChild("Corner"))
local v13 = require(v11:WaitForChild("Shadow"))
local v14 = require(v11:WaitForChild("TextButton"))
local v15 = require(v11:WaitForChild("SidebarButton"))
local v16 = require(script:WaitForChild("GearViewport"))
local v17 = v6("Frame")
v17.BackgroundTransparency = 0
v17.BackgroundColor3 = Color3.new()
v17.BorderSizePixel = 0
local v18 = v6("ScrollingFrame")
v18.BorderSizePixel = 0
v18.ScrollBarThickness = 3
v18.ScrollBarImageColor3 = Color3.new(1, 1, 1)
v18.AutomaticCanvasSize = Enum.AutomaticSize.Y
v18.BackgroundTransparency = 1
v18.CanvasSize = UDim2.new()
v6("UIListLayout").SortOrder = Enum.SortOrder.LayoutOrder
local v19 = v6("ViewportFrame")
v19.BackgroundTransparency = 1
v19.BorderSizePixel = 0
local v20 = v6("TextLabel")
v20.FontFace = v_u_5.FontBold
v20.TextColor3 = Color3.new(1, 1, 1)
v20.BackgroundColor3 = Color3.new()
v20.BackgroundTransparency = 1
v20.BorderSizePixel = 0
local v21 = v6("TextBox")
v21.FontFace = v_u_5.FontBold
v21.BackgroundColor3 = Color3.new()
v21.BackgroundTransparency = 1
v21.BorderSizePixel = 0
local v22 = v6("ImageLabel")
v22.BackgroundColor3 = Color3.new()
v22.BackgroundTransparency = 1
v22.ImageColor3 = Color3.new(1, 1, 1)
v22.BorderSizePixel = 0
local v23 = v6("ImageButton")
v23.BackgroundColor3 = Color3.new()
v23.BackgroundTransparency = 0
v23.ImageColor3 = Color3.new(1, 1, 1)
v23.ImageTransparency = 1
v23.BorderSizePixel = 0
local v24 = v6("UIStroke")
v24.Thickness = 1.5
v24.Transparency = 0.5
v24.Color = Color3.new(1, 1, 1)
v24.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v6("UIAspectRatioConstraint")
local v25 = v6(v12)
local v26 = v6(v13)
v6(v14)
local v27 = v6(v15)
local v28 = v6(v16)
v27({
	["UsageText"] = "Inventory (Beta)",
	["Icon"] = "rbxassetid://114415250399047",
	["LayoutOrder"] = 3,
	["IconScale"] = 1.25,
	["Callback"] = function()
		-- upvalues: (copy) v_u_10, (copy) v_u_5
		local v29 = v_u_10.mainWindow
		if v29.Visible then
			v29.Visible = false
		else
			v_u_5.CloseAllWindows()
			v29.Visible = true
		end
	end
})
local v30 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.5, 0.55),
	["BackgroundTransparency"] = 0.4,
	["Visible"] = false
}
local v31 = {
	["Size"] = UDim2.fromScale(1, 0.08),
	["BackgroundTransparency"] = 0.65,
	["Text"] = "Inventory",
	["TextScaled"] = true
}
local v32 = {
	["AnchorPoint"] = Vector2.new(1, 0),
	["Position"] = UDim2.fromScale(1, 0),
	["BackgroundTransparency"] = 1,
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["Size"] = UDim2.fromScale(1, 1),
	v22({
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.75, 0.75),
		["Image"] = "http://www.roblox.com/asset/?id=6031094678"
	}),
	[v9("MouseButton1Down")] = function()
		-- upvalues: (copy) v_u_3, (copy) v_u_10
		v_u_3.PlaySFXv2("Click")
		v_u_10.mainWindow.Visible = false
	end
}
__set_list(v31, 1, {v23(v32), v25({
	["Size"] = 0.2
}), v24({})})
local v33 = v20(v31)
local v34 = {
	["Position"] = UDim2.fromScale(0.005, 0.09),
	["Size"] = UDim2.fromScale(0.29, 0.9),
	["BackgroundTransparency"] = 1
}
local v36 = {
	["Size"] = UDim2.fromScale(1, 0.585),
	["BackgroundTransparency"] = 0.65,
	["Visible"] = v_u_10("currentTab"):With(function(_, p35)
		return p35 == "Gears"
	end)
}
local v43 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(0.95, 0.95),
	v28({
		["position"] = UDim2.fromScale(0.8, 0.65),
		["backgroundText"] = "L",
		[v9.Created] = function(p37)
			-- upvalues: (copy) v_u_10
			v_u_10.leftGear = p37
		end
	}),
	v28({
		["position"] = UDim2.fromScale(0.2, 0.65),
		["backgroundText"] = "R",
		[v9.Created] = function(p38)
			-- upvalues: (copy) v_u_10
			v_u_10.rightGear = p38
		end
	}),
	[v9.Created] = function(p39)
		-- upvalues: (copy) v_u_1
		local v40 = Instance.new("Camera", p39)
		p39.CurrentCamera = v40
		local v41 = v_u_1:WaitForChild("Assets"):WaitForChild("InventoryDummy"):Clone()
		v41:WaitForChild("HumanoidRootPart")
		local v42 = v41:WaitForChild("Torso")
		v40.CFrame = CFrame.lookAt((v42.CFrame * CFrame.new(0, 0, -4)).Position, v42.Position)
	end
}
__set_list(v36, 1, {v19(v43)})
local v44 = v17(v36)
local v46 = {
	["Size"] = UDim2.fromScale(1, 0.585),
	["BackgroundTransparency"] = 0.65,
	["Visible"] = v_u_10("currentTab"):With(function(_, p45)
		return p45 == "Items"
	end)
}
local v48 = {
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Size"] = UDim2.fromScale(0.9, 0.75),
	["Position"] = UDim2.fromScale(0.5, 0.05),
	["BackgroundTransparency"] = 0.65,
	v25({
		["Size"] = 0.05
	}),
	v24({}),
	v26({}),
	[v9.Created] = function(p47)
		-- upvalues: (copy) v_u_10
		p47.CurrentCamera = Instance.new("Camera", p47)
		v_u_10.itemViewport = p47
	end
}
__set_list(v46, 1, {v19(v48), v17({
	["AnchorPoint"] = Vector2.new(0.5, 0),
	["Position"] = UDim2.fromScale(0.5, 0.86),
	["Size"] = UDim2.fromScale(0.8, 0.11),
	["BackgroundTransparency"] = 1,
	v21({})
})})
__set_list(v34, 1, {v44, v17(v46)})
__set_list(v30, 1, {v33, v17(v34)})
v_u_10.mainWindow = v17(v30)
v7.AddObject("Window", v_u_10.mainWindow)
v8(v_u_5.MainInterface, v_u_10.mainWindow)
return v_u_10
