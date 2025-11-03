-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
game:GetService("RunService")
game:GetService("TextService")
game:GetService("HttpService")
local v_u_3 = game:GetService("GuiService")
local v4 = {}
local v5 = v1.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v6 = v2:WaitForChild("Modules")
local v7 = v6:WaitForChild("Utility")
require(v7)
require(v6:WaitForChild("Serializer"))
local v8 = v6:WaitForChild("UI")
local v9 = v8:WaitForChild("Quad")
local v10 = v8:WaitForChild("Components")
local v11 = v2:WaitForChild("Storage")
require(v11:WaitForChild("ItemDB"))
require(v11:WaitForChild("PreviewModels"))
v2:WaitForChild("Packets")
local v12 = require(v9)
local v13 = v12.Class
local v14 = v12.Event
local v_u_15 = v12.Tween
local v16 = v12.Mount
local _ = v12.Store
local _ = v12.Style
local v17 = v13("Frame")
v13("ScrollingFrame")
v13("ViewportFrame")
local v18 = v13("TextLabel")
v13("TextButton")
v13("TextBox")
local v19 = v13("ImageLabel")
v13("ImageButton")
v13("UIAspectRatioConstraint")
v13("UIListLayout")
v13("UIGradient")
v13("UIGridLayout")
local v20 = v13("UIStroke")
local v21 = v13(v10:WaitForChild("Corner"))
local v22 = v13(v10:WaitForChild("Shadow"))
local v_u_23 = nil
local v_u_24 = nil
local v_u_25 = nil
local v_u_26 = nil
local v_u_27 = nil
local function v_u_30(p28)
	-- upvalues: (copy) v_u_15
	local v_u_29 = true
	p28.Destroying:Connect(function(_)
		-- upvalues: (ref) v_u_29
		v_u_29 = false
	end)
	while v_u_29 do
		v_u_15.RunTween(p28, {
			["Time"] = 0.5,
			["Easing"] = v_u_15.Easings.Quad,
			["Direction"] = v_u_15.Directions.In
		}, {
			["Position"] = UDim2.fromScale(0.5, 0.3),
			["Size"] = UDim2.fromScale(1.2, 0.8)
		})
		task.wait(0.5)
		v_u_15.RunTween(p28, {
			["Time"] = 0.5,
			["Easing"] = v_u_15.Easings.Quad,
			["Direction"] = v_u_15.Directions.Out
		}, {
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 1)
		})
		task.wait(0.5)
	end
end
local v31 = v17("Tutorial")
local v32 = {
	["AnchorPoint"] = Vector2.new(0, 0),
	["Position"] = UDim2.fromScale(0, 0),
	["Size"] = UDim2.fromScale(1, 1),
	["ZIndex"] = 99,
	["Active"] = false,
	["BackgroundTransparency"] = 1
}
local v33 = v17("TutorialArrowFrame")
local v35 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0, 0),
	["Size"] = UDim2.fromScale(0.1, 0.1),
	["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
	["BackgroundTransparency"] = 1,
	["Visible"] = false,
	["Active"] = false,
	[v14.CreatedAsync] = function(p34)
		-- upvalues: (ref) v_u_23
		v_u_23 = p34
	end
}
local v36 = v17("TutorialArrowImageFrame")
local v39 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, 0.5),
	["Size"] = UDim2.fromScale(1, 1),
	["Rotation"] = 180,
	["BackgroundTransparency"] = 1,
	v19("TutorialArrowImageLabel")({
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Rotation"] = 0,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundTransparency"] = 1,
		["Image"] = "rbxassetid://115802885885792",
		["Active"] = false,
		[v14.CreatedAsync] = function(p37)
			-- upvalues: (ref) v_u_25, (copy) v_u_30
			v_u_25 = p37
			task.defer(v_u_30, p37)
		end
	}),
	[v14.CreatedAsync] = function(p38)
		-- upvalues: (ref) v_u_24
		v_u_24 = p38
	end
}
local v40 = v36(v39)
local v41 = v18("TutorialTextLabel")
local v43 = {
	["AnchorPoint"] = Vector2.new(0.5, 0.5),
	["Position"] = UDim2.fromScale(0.5, -0.7),
	["Size"] = UDim2.fromScale(6, 0.75),
	["Text"] = "\237\138\156\237\134\160\235\166\172\236\150\188 \237\133\141\236\138\164\237\138\184\234\176\128 \236\151\172\234\184\176\236\151\144 \235\147\164\236\150\180\234\176\145\235\139\136\235\139\164.",
	["TextColor"] = BrickColor.new(1, 1, 1),
	["TextSize"] = 24,
	["TextXAlignment"] = Enum.TextXAlignment.Center,
	["TextYAlignment"] = Enum.TextYAlignment.Center,
	["BackgroundColor"] = BrickColor.new(0, 0, 0),
	["BackgroundTransparency"] = 0.4,
	["Active"] = false,
	v20({
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
		["Color"] = Color3.new(1, 1, 1),
		["Transparency"] = 0.5,
		["Thickness"] = 1.5
	}),
	v21({}),
	v22({}),
	[v14.CreatedAsync] = function(p42)
		-- upvalues: (ref) v_u_26
		v_u_26 = p42
	end
}
__set_list(v35, 1, {v40, v41(v43)})
local v44 = v33(v35)
local v45 = v17("TutorialMaskFrame")
local v47 = {
	["Active"] = false,
	["Visible"] = false,
	["BackgroundTransparency"] = 1,
	["Position"] = UDim2.fromScale(0, 0),
	["Size"] = UDim2.fromScale(1, 1),
	v19({
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = UDim2.fromScale(251, 251),
		["BackgroundTransparency"] = 1,
		["ImageTransparency"] = 0.4,
		["Image"] = "rbxassetid://123830225007297",
		["ResampleMode"] = Enum.ResamplerMode.Pixelated,
		["Active"] = false
	}),
	[v14.CreatedAsync] = function(p46)
		-- upvalues: (ref) v_u_27
		v_u_27 = p46
	end
}
__set_list(v32, 1, {v44, v45(v47)})
TutorialFrame = v31(v32)
v16(v5, TutorialFrame)
function v4.ShowTutorialArrow(p48, _)
	-- upvalues: (copy) v_u_3, (ref) v_u_24, (ref) v_u_26, (ref) v_u_23
	local v49 = p48.AbsolutePosition + p48.AbsoluteSize / 2 - workspace.CurrentCamera.ViewportSize / 2 + v_u_3:GetGuiInset()
	local v50 = v49.X
	local v51 = v49.Y
	if math.abs(v51) < v50 then
		v_u_24.Rotation = 90
		v_u_26.AnchorPoint = Vector2.new(1, 0.5)
		v_u_26.Position = UDim2.fromScale(-0.7, 0.5)
	else
		local v52 = v49.X
		local v53 = v49.Y
		if v52 < -math.abs(v53) then
			v_u_24.Rotation = -90
			v_u_26.AnchorPoint = Vector2.new(0, 0.5)
			v_u_26.Position = UDim2.fromScale(0.7, 0.5)
		else
			local v54 = v49.Y
			local v55 = v49.X
			if math.abs(v55) <= v54 then
				v_u_24.Rotation = 180
				v_u_26.AnchorPoint = Vector2.new(0.5, 1)
				v_u_26.Position = UDim2.fromScale(0.5, -0.7)
			else
				local v56 = v49.Y
				local v57 = v49.X
				if v56 <= -math.abs(v57) then
					v_u_24.Rotation = 0
					v_u_26.AnchorPoint = Vector2.new(0.5, 0)
					v_u_26.Position = UDim2.fromScale(0.5, 0.7)
				end
			end
		end
	end
	v_u_23.Position = UDim2.fromOffset(p48.AbsolutePosition.X + p48.AbsoluteSize.X / 2 + v_u_3:GetGuiInset().X, p48.AbsolutePosition.Y + p48.AbsoluteSize.Y / 2 + v_u_3:GetGuiInset().Y)
	v_u_23.Visible = true
end
function v4.HideTutorialArrow()
	-- upvalues: (ref) v_u_23
	v_u_23.Visible = false
end
function v4.ShowTutorialMask(p58)
	-- upvalues: (copy) v_u_3, (ref) v_u_27, (copy) v_u_15
	local v59 = p58.AbsolutePosition + v_u_3:GetGuiInset()
	v_u_27.Visible = true
	v_u_15.RunTween(v_u_27, {
		["Time"] = 1
	}, {
		["Position"] = UDim2.fromOffset(v59.X - 16, v59.Y - 16),
		["Size"] = UDim2.fromOffset(p58.AbsoluteSize.X + 32, p58.AbsoluteSize.Y + 32)
	})
end
function v4.HideTutorialMask()
	-- upvalues: (copy) v_u_15, (ref) v_u_27
	v_u_15.RunTween(v_u_27, {
		["Time"] = 1,
		["Ended"] = function()
			-- upvalues: (ref) v_u_27
			v_u_27.Visible = false
		end
	}, {
		["Position"] = UDim2.fromScale(0, 0),
		["Size"] = UDim2.fromScale(1, 1)
	})
end
return v4
