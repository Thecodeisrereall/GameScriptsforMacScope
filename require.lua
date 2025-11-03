-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

--Decompiled by Medal, I take no credit I only Made The dumper and I I.. I iron man
if workspace or (game or script) then
	return function(p1)
		local v2 = type(p1)
		if v2 == "string" then
			local v_u_3 = script.Parent.Parent
			local v_u_4 = p1:gsub("/", ".")
			v_u_4:gsub("[^%.]+", function(p5)
				-- upvalues: (ref) v_u_3, (ref) v_u_4
				local v6 = v_u_3
				v_u_3 = v_u_3[p5]
				if not v_u_3 then
					v_u_3 = v6.libs
					return false, ("[Quad] (require) object %s was not found from this worktree, require failed"):format(v_u_4)
				end
			end)
			return require(v_u_3)
		end
		if v2 == "userdata" then
			return require(p1)
		end
	end
end
