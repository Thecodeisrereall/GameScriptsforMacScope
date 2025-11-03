-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("UI")
local v_u_2 = require(v1:WaitForChild("Quad"))
local v_u_3 = v_u_2.MainInterface.AbsoluteSize.Y / 777
local _ = v_u_2.Lang
local _ = v_u_2.Round
local v4 = v_u_2.Class
local _ = v_u_2.Mount
local _ = v_u_2.Store
local _ = v_u_2.Event
local _ = v_u_2.Tween
local _ = v_u_2.Signal
local v_u_5 = v4("ImageLabel")
local v_u_6 = v4("UIGradient")
local v7 = v4.Extend()
v_u_6.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(0.1, 0.318),
	NumberSequenceKeypoint.new(0.258, 0.644),
	NumberSequenceKeypoint.new(0.445, 0.906),
	NumberSequenceKeypoint.new(0.736, 1),
	NumberSequenceKeypoint.new(1, 1)
})
function v7.Init(_, p8)
	-- upvalues: (copy) v_u_3
	p8:Default("Visible", true)
	p8:Default("Transparency", 0)
	p8:Default("ZIndex", 1)
	p8:Default("Scale", 1)
	p8:Default("UseCustomSize", false)
	p8:Default("TopSize", UDim.new(0, 30 * v_u_3))
	p8:Default("LeftSize", UDim.new(0, 40 * v_u_3))
	p8:Default("RightSize", UDim.new(0, 40 * v_u_3))
	p8:Default("BottomSize", UDim.new(0, 50 * v_u_3))
end
function v7.Render(_, p_u_9)
	-- upvalues: (copy) v_u_5, (copy) v_u_6
	return v_u_5({
		["BackgroundTransparency"] = 1,
		["ImageTransparency"] = 1,
		["Size"] = p_u_9("Scale"):With(function(_, p10)
			return UDim2.fromScale(p10, p10)
		end),
		["ZIndex"] = p_u_9("ZIndex"),
		["Visible"] = p_u_9("Visible"),
		v_u_5({
			["Image"] = "rbxassetid://6030947500",
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = p_u_9("Transparency"):With(function(_, p11)
				return math.lerp(0.75, 1, p11)
			end),
			["BorderSizePixel"] = 0,
			["ZIndex"] = 0,
			["Position"] = UDim2.fromScale(0, 1),
			["Size"] = p_u_9("BottomSize"):With(function(_, p12)
				return UDim2.new(UDim.new(1, 0), p12)
			end),
			["ImageTransparency"] = 1,
			v_u_6({
				["Rotation"] = 90
			})
		}),
		v_u_5({
			["Image"] = "rbxassetid://6030946815",
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = p_u_9("Transparency"):With(function(_, p13)
				return math.lerp(0.75, 1, p13)
			end),
			["BorderSizePixel"] = 0,
			["ZIndex"] = 0,
			["Size"] = p_u_9("LeftSize"):With(function(_, p14)
				return UDim2.new(p14, UDim.new(1, 0))
			end),
			["AnchorPoint"] = Vector2.new(1, 0),
			["ImageTransparency"] = 1,
			v_u_6({
				["Rotation"] = 180
			})
		}),
		v_u_5({
			["Image"] = "rbxassetid://6030947326",
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = p_u_9("Transparency"):With(function(_, p15)
				return math.lerp(0.75, 1, p15)
			end),
			["BorderSizePixel"] = 0,
			["ZIndex"] = 0,
			["Size"] = p_u_9("TopSize"):With(function(_, p16)
				return UDim2.new(UDim.new(1, 0), p16)
			end),
			["AnchorPoint"] = Vector2.new(0, 1),
			["ImageTransparency"] = 1,
			v_u_6({
				["Rotation"] = -90
			})
		}),
		v_u_5({
			["Image"] = "rbxassetid://6030947135",
			["BackgroundColor3"] = Color3.new(),
			["BackgroundTransparency"] = p_u_9("Transparency"):With(function(_, p17)
				return math.lerp(0.75, 1, p17)
			end),
			["BorderSizePixel"] = 0,
			["ZIndex"] = 0,
			["Position"] = UDim2.fromScale(1, 0),
			["Size"] = p_u_9("RightSize"):With(function(_, p18)
				return UDim2.new(p18, UDim.new(1, 0))
			end),
			["ImageTransparency"] = 1,
			v_u_6({
				["Rotation"] = 0
			})
		}),
		v_u_5({
			["Image"] = "rbxassetid://6030947802",
			["BackgroundTransparency"] = 1,
			["ZIndex"] = 0,
			["Position"] = UDim2.fromScale(0, 1),
			["AnchorPoint"] = Vector2.new(1, 0),
			["Size"] = p_u_9("BottomSize,LeftSize"):With(function()
				-- upvalues: (copy) p_u_9
				return UDim2.new(p_u_9.LeftSize, p_u_9.BottomSize)
			end),
			["ImageTransparency"] = p_u_9("Transparency")
		}),
		v_u_5({
			["Image"] = "rbxassetid://6030948089",
			["BackgroundTransparency"] = 1,
			["ZIndex"] = 0,
			["Position"] = UDim2.fromScale(1, 1),
			["Size"] = p_u_9("BottomSize,RightSize"):With(function()
				-- upvalues: (copy) p_u_9
				return UDim2.new(p_u_9.RightSize, p_u_9.BottomSize)
			end),
			["ImageTransparency"] = p_u_9("Transparency")
		}),
		v_u_5({
			["Image"] = "rbxassetid://6030947654",
			["BackgroundTransparency"] = 1,
			["ZIndex"] = 0,
			["AnchorPoint"] = Vector2.new(1, 1),
			["Size"] = p_u_9("TopSize,LeftSize"):With(function()
				-- upvalues: (copy) p_u_9
				return UDim2.new(p_u_9.LeftSize, p_u_9.TopSize)
			end),
			["ImageTransparency"] = p_u_9("Transparency")
		}),
		v_u_5({
			["Image"] = "rbxassetid://6030947949",
			["BackgroundTransparency"] = 1,
			["ZIndex"] = 0,
			["Position"] = UDim2.fromScale(1, 0),
			["AnchorPoint"] = Vector2.new(0, 1),
			["Size"] = p_u_9("RightSize,TopSize"):With(function()
				-- upvalues: (copy) p_u_9
				return UDim2.new(p_u_9.RightSize, p_u_9.TopSize)
			end),
			["ImageTransparency"] = p_u_9("Transparency")
		})
	})
end
function v7.AfterRender(p_u_19)
	-- upvalues: (copy) v_u_2
	task.spawn(function()
		-- upvalues: (ref) v_u_2, (copy) p_u_19
		repeat
			task.wait()
		until game:IsLoaded()
		local v_u_20 = v_u_2.MainInterface.AbsoluteSize.Y / 777
		local function v21()
			-- upvalues: (ref) p_u_19, (copy) v_u_20
			p_u_19.TopSize = UDim.new(0, 30 * v_u_20)
			p_u_19.LeftSize = UDim.new(0, 40 * v_u_20)
			p_u_19.RightSize = UDim.new(0, 40 * v_u_20)
			p_u_19.BottomSize = UDim.new(0, 50 * v_u_20)
		end
		v21()
		v_u_2.ScreenUpdated:Connect(v21)
	end)
end
return v7
