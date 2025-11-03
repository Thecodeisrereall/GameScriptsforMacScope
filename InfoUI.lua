-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("HttpService")
local v4 = game:GetService("ReplicatedStorage"):WaitForChild("Modules")
local v_u_5 = require(v4:WaitForChild("Utility")).Replica.GetServerReplica()
local v6 = v1.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainInterface")
local v_u_7 = {
	["Day"] = Color3.fromRGB(255, 251, 137),
	["Night"] = Color3.fromRGB(129, 71, 255),
	["Unknown"] = Color3.fromRGB(36, 39, 59)
}
({}).RedFullMoon = "Unknown"
local v8 = {}
local v9 = v4:WaitForChild("UI")
local v10 = require(v9:WaitForChild("Quad"))
local v11 = v10.Mount
local v12 = v10.Class
local v13 = v10.Event
local v14 = v12("TextLabel")
v14.FontFace = v10.FontDefault
local v_u_15 = nil
local v_u_16 = nil
local v_u_17 = nil
local v_u_18 = nil
local v_u_19 = nil
local v_u_20 = {}
v11(v6, v14({
	["AnchorPoint"] = Vector2.new(0, 1),
	["Position"] = UDim2.new(0, 10, 0.89, -10),
	["Size"] = UDim2.fromScale(0.3, 0.03),
	["TextScaled"] = true,
	["BackgroundTransparency"] = 1,
	["TextTransparency"] = 0.6,
	["TextXAlignment"] = Enum.TextXAlignment.Left,
	v14({
		["TextScaled"] = true,
		["AnchorPoint"] = Vector2.new(0, 1),
		["Size"] = UDim2.fromScale(0, 0.7),
		["AutomaticSize"] = Enum.AutomaticSize.X,
		["BackgroundTransparency"] = 1,
		["TextTransparency"] = 0.6,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["ZIndex"] = 2,
		[v13.Created] = function(p21)
			-- upvalues: (ref) v_u_16
			v_u_16 = p21
		end
	}),
	v14({
		["Visible"] = false,
		["TextScaled"] = true,
		["AnchorPoint"] = Vector2.new(0, 1),
		["Size"] = UDim2.fromScale(0, 0.7),
		["AutomaticSize"] = Enum.AutomaticSize.X,
		["BackgroundTransparency"] = 1,
		["TextTransparency"] = 0.6,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextColor3"] = Color3.new(0.309804, 0.756863, 1),
		[v13.CreatedAsync] = function(p22)
			-- upvalues: (ref) v_u_18
			v_u_18 = p22
		end
	}),
	v14({
		["Visible"] = false,
		["TextScaled"] = true,
		["AnchorPoint"] = Vector2.new(0, 1),
		["Size"] = UDim2.fromScale(0, 0.7),
		["AutomaticSize"] = Enum.AutomaticSize.X,
		["BackgroundTransparency"] = 1,
		["TextTransparency"] = 0.6,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextColor3"] = Color3.new(1, 0.341176, 0.341176),
		[v13.CreatedAsync] = function(p23)
			-- upvalues: (ref) v_u_17
			v_u_17 = p23
		end
	}),
	v14({
		["TextScaled"] = true,
		["TextColor3"] = Color3.new(1, 1, 1),
		["AnchorPoint"] = Vector2.new(0, 1),
		["Size"] = UDim2.fromScale(1, 0.7),
		["Position"] = UDim2.fromScale(0, -0.7),
		["BackgroundTransparency"] = 1,
		["TextTransparency"] = 0.6,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["Text"] = ("v%*"):format(game.PlaceVersion / 1000)
	}),
	[v13.Created] = function(p24)
		-- upvalues: (ref) v_u_15
		v_u_15 = p24
	end
}))
local function v28(p25)
	-- upvalues: (copy) v_u_20, (ref) v_u_16
	local v26 = v_u_20.Biome
	local v27 = v_u_16
	if v26 then
		p25 = v26.Color or p25
	end
	v27.TextColor3 = p25
end
local function v_u_31()
	-- upvalues: (copy) v_u_3, (ref) v_u_17, (ref) v_u_18, (ref) v_u_16
	local v29 = ("[ %* ]"):format((v_u_3:GenerateGUID(false)))
	if not v29 then
		local v30 = math.random
		v29 = ("[ %* ]"):format((tostring(v30())))
	end
	v_u_17.Text = v29
	v_u_18.Text = v29
	v_u_16.Text = v29
	v_u_17.Position = UDim2.fromOffset(math.random(0, 10), 0)
	v_u_18.Position = UDim2.fromOffset(math.random(-10, 0), 0)
end
local function v_u_35(p32)
	-- upvalues: (copy) v_u_20, (ref) v_u_16, (ref) v_u_19, (ref) v_u_17, (ref) v_u_18, (copy) v_u_5, (copy) v_u_2, (copy) v_u_31
	local v33 = v_u_20.Biome
	local v34 = v_u_16
	if p32 == "Glitched" or p32 == "TestBiome" then
		if not v_u_19 then
			v_u_16.AutoLocalize = false
			v_u_19 = v_u_2.RenderStepped:Connect(v_u_31)
			v_u_17.Visible = true
			v_u_18.Visible = true
		end
	else
		if v_u_19 then
			v_u_19:Disconnect()
			v_u_19 = nil
			v_u_17.Visible = false
			v_u_18.Visible = false
		end
		if v33 then
			v34.Text = ("[ %* ]"):format((v33.Text:upper()))
			v34.TextColor3 = v33.Color
		else
			v34.Text = ("[ %* ]"):format((v_u_5.Data.BiomeName:upper()))
		end
		v_u_16.AutoLocalize = true
	end
end
local function v39(p36)
	-- upvalues: (copy) v_u_20, (ref) v_u_15, (copy) v_u_7
	local v37 = v_u_20.Time
	local v38 = v_u_15
	if v37 then
		v38.Text = v37.Text:upper()
		v38.TextColor3 = v37.Color
	else
		v38.Text = ("%*TIME"):format((p36:upper()))
		v38.TextColor3 = v_u_7[p36]
	end
end
function v8.GetBiomeText(_)
	-- upvalues: (copy) v_u_5
	return v_u_5.Data.BiomeName:upper()
end
function v8.OverwriteText(_, p40, p41, p42)
	-- upvalues: (ref) v_u_16, (ref) v_u_15, (copy) v_u_20, (copy) v_u_35, (copy) v_u_5, (copy) v_u_7
	local _ = p40 == "Biome" and v_u_16
	v_u_20[p40] = {
		["Text"] = p41,
		["Color"] = p42
	}
	v_u_35(v_u_5.Data.Biome)
	local v43 = v_u_5.Data.Time
	local v44 = v_u_20.Time
	local v45 = v_u_15
	if v44 then
		v45.Text = v44.Text:upper()
		v45.TextColor3 = v44.Color
	else
		v45.Text = ("%*TIME"):format((v43:upper()))
		v45.TextColor3 = v_u_7[v43]
	end
	local v46 = v_u_5.Data.BiomeColor3 or Color3.new(1, 1, 1)
	local v47 = v_u_20.Biome
	local v48 = v_u_16
	if v47 then
		v46 = v47.Color or v46
	end
	v48.TextColor3 = v46
end
function v8.RemoveOverwriteState(_, p49)
	-- upvalues: (copy) v_u_20, (copy) v_u_35, (copy) v_u_5, (ref) v_u_15, (copy) v_u_7, (ref) v_u_16
	v_u_20[p49] = nil
	v_u_35(v_u_5.Data.Biome)
	local v50 = v_u_5.Data.Time
	local v51 = v_u_20.Time
	local v52 = v_u_15
	if v51 then
		v52.Text = v51.Text:upper()
		v52.TextColor3 = v51.Color
	else
		v52.Text = ("%*TIME"):format((v50:upper()))
		v52.TextColor3 = v_u_7[v50]
	end
	local v53 = v_u_5.Data.BiomeColor3 or Color3.new(1, 1, 1)
	local v54 = v_u_20.Biome
	local v55 = v_u_16
	if v54 then
		v53 = v54.Color or v53
	end
	v55.TextColor3 = v53
end
v_u_35(v_u_5.Data.Biome)
local v56 = v_u_5.Data.Time
local v57 = v_u_20.Time
local v58 = v_u_15
if v57 then
	v58.Text = v57.Text:upper()
	v58.TextColor3 = v57.Color
else
	v58.Text = ("%*TIME"):format((v56:upper()))
	v58.TextColor3 = v_u_7[v56]
end
local v59 = v_u_5.Data.BiomeColor3 or Color3.new(1, 1, 1)
local v60 = v_u_20.Biome
if v60 then
	v59 = v60.Color or v59
end
v_u_16.TextColor3 = v59
v_u_5:ListenToChange("BiomeName", v_u_35)
v_u_5:ListenToChange("BiomeColor3", v28)
v_u_5:ListenToChange("Time", v39)
return v8
