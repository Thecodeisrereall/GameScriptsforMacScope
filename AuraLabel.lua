-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
local v1 = game:GetService("ReplicatedStorage")
local v2 = v1:WaitForChild("Modules"):WaitForChild("UI")
local v_u_3 = require(v2:WaitForChild("Quad"))
local v_u_4 = require(v2:WaitForChild("RollUI"))
local v5 = v1:WaitForChild("Assets")
v5:WaitForChild("TiersUI")
v5:WaitForChild("TierSkinUIs")
local v6 = v1:WaitForChild("Storage")
local v_u_7 = require(v6:WaitForChild("RarityDB"))
local v8 = v_u_3.Class
local _ = v_u_3.Mount
local v_u_9 = v_u_3.Event
local v_u_10 = v8("TextLabel")
local v11 = v8.Extend()
local function v_u_16(p12)
	-- upvalues: (copy) v_u_7
	local v13 = p12.__self
	local v14 = v13.Aura
	if v13.UseCustomText then
		return v13.Text
	else
		local v15 = v_u_7:GetValueName(v14)
		if v15 then
			return v15:gsub("_", " : ")
		else
			return v14:gsub("_", " : ")
		end
	end
end
function v11.Init(_, p17)
	-- upvalues: (copy) v_u_3
	p17:Default("Size", UDim2.fromOffset(100, 100))
	p17:Default("Position", UDim2.fromScale(0.5, 0.5))
	p17:Default("AnchorPoint", Vector2.new(0.5, 0.5))
	p17:Default("Transparency", 0)
	p17:Default("ZIndex", 1)
	p17:Default("Visible", true)
	p17:Default("Aura", "Common")
	p17:Default("UseCustomText", false)
	p17:Default("UseScaledText", true)
	p17:Default("TextSize", 14)
	p17:Default("Text", "Text")
	p17:Default("TextXAlignment", Enum.TextXAlignment.Center)
	p17:Default("TextYAlignment", Enum.TextYAlignment.Center)
	p17.TextChanged = v_u_3.Signal.Bindable.New()
end
function v11.Render(p_u_18, p_u_19)
	-- upvalues: (copy) v_u_10, (copy) v_u_16, (copy) v_u_9, (copy) v_u_4, (copy) v_u_7
	return v_u_10({
		["Text"] = p_u_19("Aura,UseCustomText,Text"):With(v_u_16),
		["Size"] = p_u_19("Size"),
		["Position"] = p_u_19("Position"),
		["AnchorPoint"] = p_u_19("AnchorPoint"),
		["ZIndex"] = p_u_19("ZIndex"),
		["Visible"] = p_u_19("Visible"),
		["BackgroundTransparency"] = 1,
		["TextScaled"] = p_u_19("UseScaledText"),
		["TextWrapped"] = p_u_19("UseScaledText"),
		["TextSize"] = p_u_19("TextSize"),
		["TextXAlignment"] = p_u_19("TextXAlignment"),
		["TextYAlignment"] = p_u_19("TextYAlignment"),
		["TextTransparency"] = 1,
		["AutoLocalize"] = true,
		[v_u_9.CreatedAsync] = function(p_u_20)
			-- upvalues: (ref) v_u_4, (copy) p_u_18, (copy) p_u_19, (ref) v_u_7
			local function v30(p21)
				-- upvalues: (ref) v_u_4, (ref) p_u_18, (ref) p_u_19, (ref) v_u_7, (copy) p_u_20
				local v22 = v_u_4:GetRollUI(p21, false, true)
				if v22 then
					local v23 = v22:Clone()
					local _, v24 = table.unpack(p21:split("_"))
					if v24 then
						v23 = v23:FindFirstChild("Mutation")
					end
					if p_u_18._AuraLabel then
						p_u_18._AuraLabel:Destroy()
					end
					p_u_18._AuraLabel = v23
					v23.Size = UDim2.fromScale(1, 1)
					v23.Position = UDim2.fromScale(0.5, 0.5)
					v23.AnchorPoint = Vector2.new(0.5, 0.5)
					local v25 = p_u_19.__self
					local v26 = v25.Aura
					local v27
					if v25.UseCustomText then
						v27 = v25.Text
					else
						local v28 = v_u_7:GetValueName(v26)
						if v28 then
							v27 = v28:gsub("_", " : ")
						else
							v27 = v26:gsub("_", " : ")
						end
					end
					v23.Text = v27
					v23.TextXAlignment = p_u_19.TextXAlignment
					v23.TextYAlignment = p_u_19.TextYAlignment
					v23.TextScaled = p_u_19.UseScaledText
					v23.TextWrapped = p_u_19.UseScaledText
					v23.TextSize = p_u_19.TextSize
					v23.Parent = p_u_20
					v23.Interactable = false
					for _, v29 in v23:GetDescendants() do
						if v29:IsA("GuiObject") then
							v29.Interactable = false
						end
					end
					p_u_19.TextChanged:Fire(v23)
				end
			end
			local function v_u_36(p31)
				-- upvalues: (ref) p_u_19
				if p31:IsA("TextLabel") then
					if not p31:GetAttribute("lab_ogt") then
						p31:SetAttribute("lab_ogt", p31.TextTransparency)
					end
					local v32 = p31:GetAttribute("lab_ogt")
					local v33 = p_u_19.Transparency
					p31.TextTransparency = math.lerp(v32, 1, v33)
				elseif p31:IsA("UIStroke") then
					if not p31:GetAttribute("lab_ogt") then
						p31:SetAttribute("lab_ogt", p31.Transparency)
					end
					local v34 = p31:GetAttribute("lab_ogt")
					local v35 = p_u_19.Transparency
					p31.Transparency = math.lerp(v34, 1, v35)
				end
			end
			local function v39()
				-- upvalues: (ref) p_u_18, (copy) v_u_36
				if p_u_18._AuraLabel then
					local v37 = p_u_18._AuraLabel
					for _, v38 in v37:GetDescendants() do
						v_u_36(v38)
					end
					v_u_36(v37)
				end
			end
			v30(p_u_19.Aura)
			p_u_19("Aura"):Observe(v30)
			if p_u_18._AuraLabel then
				local v40 = p_u_18._AuraLabel
				for _, v41 in v40:GetDescendants() do
					v_u_36(v41)
				end
				v_u_36(v40)
			end
			p_u_19("Transparency"):Observe(v39)
		end,
		[v_u_9("Changed")] = function(p42, _)
			-- upvalues: (copy) p_u_18, (copy) p_u_19, (ref) v_u_7
			if p_u_18._AuraLabel then
				p_u_18._AuraLabel.TextXAlignment = p42.TextXAlignment
				p_u_18._AuraLabel.TextYAlignment = p42.TextYAlignment
				p_u_18._AuraLabel.TextScaled = p42.TextScaled
				p_u_18._AuraLabel.TextWrapped = p42.TextWrapped
				p_u_18._AuraLabel.TextSize = p42.TextSize
				local v43 = p_u_18._AuraLabel
				local v44 = p_u_19.__self
				local v45 = v44.Aura
				local v46
				if v44.UseCustomText then
					v46 = v44.Text
				else
					local v47 = v_u_7:GetValueName(v45)
					if v47 then
						v46 = v47:gsub("_", " : ")
					else
						v46 = v45:gsub("_", " : ")
					end
				end
				v43.Text = v46
			end
		end
	})
end
return v11
