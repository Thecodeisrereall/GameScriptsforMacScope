-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
v1:IsRunning()
local v3 = v2:WaitForChild("Modules"):WaitForChild("UI")
local v4 = require(v3:WaitForChild("Quad"))
local _ = v4.Lang
local _ = v4.Round
local v5 = v4.Class
local _ = v4.Mount
local _ = v4.Store
local v_u_6 = v4.Event
local _ = v4.Tween
local _ = v4.Signal
local v_u_7 = v5("ImageLabel")
v5("Frame")
local v8 = v5.Extend()
function v8.Init(_, p9)
	p9:Default("Transparency", 0)
	p9:Default("ZIndex", 1)
	p9:Default("CornerImage", "rbxassetid://122624724590940")
	p9:Default("Color3", Color3.new(1, 1, 1))
	p9:Default("Size", 0.2)
	p9:Default("Mode", "Y")
end
function v8.Render(_, p_u_10)
	-- upvalues: (copy) v_u_7, (copy) v_u_6
	return v_u_7({
		["Size"] = UDim2.fromScale(1, 1),
		["Image"] = p_u_10("CornerImage"),
		["ImageColor3"] = p_u_10("Color3"),
		["ScaleType"] = Enum.ScaleType.Slice,
		["SliceCenter"] = Rect.new(70, 70, 530, 530),
		["ImageTransparency"] = p_u_10("Transparency"),
		["ZIndex"] = p_u_10("ZIndex"),
		["BorderSizePixel"] = 0,
		["BackgroundTransparency"] = 1,
		[v_u_6.Created] = function(p_u_11)
			-- upvalues: (copy) p_u_10
			if p_u_10.CornerImage == "rbxassetid://122624724590940" then
				p_u_11:AddTag("Corner")
			end
			local function v13()
				-- upvalues: (copy) p_u_11, (ref) p_u_10
				local v12 = p_u_11.AbsoluteSize[p_u_10.Mode] * p_u_10.Size
				p_u_11.SliceScale = math.max(v12, 1) / 8 * 0.15
			end
			local v14 = p_u_11.AbsoluteSize[p_u_10.Mode] * p_u_10.Size
			p_u_11.SliceScale = math.max(v14, 1) / 8 * 0.15
			p_u_10("Size"):Observe(v13)
			p_u_11:GetPropertyChangedSignal("AbsoluteSize"):Connect(v13)
		end
	})
end
return v8
