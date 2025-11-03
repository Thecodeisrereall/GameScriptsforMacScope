-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
game:GetService("RunService")
local v1 = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("UI")
local v2 = require(v1:WaitForChild("Quad"))
local v_u_3 = require(script:WaitForChild("RadialImage"))
local v4 = v2.Class
local _ = v2.Mount
local v_u_5 = v2.Event
local v6 = v4.Extend()
local v_u_7 = v4("ImageLabel")
function v6.Init(_, p8)
	p8:Default("AnchorPoint", Vector2.one * 0.5)
	p8:Default("Position", UDim2.fromScale(0.5, 0.5))
	p8:Default("Size", UDim2.fromScale(1, 1))
	p8:Default("ZIndex", 0)
	p8:Default("Transparency", 0)
	p8:Default("ImageColor3", Color3.new(1, 1, 1))
	p8:Default("Config", "{\"version\":1,\"size\":200,\"count\":120,\"columns\":5,\"rows\":5,\"images\":[\"rbxassetid://99934397492090\",\"rbxassetid://118531568250767\",\"rbxassetid://70532029340958\",\"rbxassetid://127648781806896\",\"rbxassetid://118954456765592\"]}")
	p8:Default("StartAlpha", 0)
end
function v6.Render(p_u_9, p_u_10)
	-- upvalues: (copy) v_u_7, (copy) v_u_5, (copy) v_u_3
	return v_u_7({
		["AnchorPoint"] = p_u_10("AnchorPoint"),
		["Position"] = p_u_10("Position"),
		["Size"] = p_u_10("Size"),
		["ZIndex"] = p_u_10("ZIndex"),
		["Transparency"] = p_u_10("Transparency"),
		["ImageColor3"] = p_u_10("ImageColor3"),
		[v_u_5.Created] = function(p11)
			-- upvalues: (copy) p_u_9, (ref) v_u_3, (copy) p_u_10
			p_u_9.radialImage = v_u_3.new(p_u_10.Config, p11)
		end
	})
end
function v6.UpdateAlpha(p12, p13)
	if p12.radialImage then
		p12.radialImage:UpdateLabel(p13)
	end
end
return v6
