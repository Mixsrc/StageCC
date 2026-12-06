-- Stage-Quit.lua (04/12/2026)
-- Bouton Quitter des barres d'outils (zone commune, tout à gauche) :
--   CC ouvert -> retour au mode normal (CC et Player fermés, Player sans enregistrer) ; sinon -> quitte REAPER
-- (06/12/2026) dossier de Stage = dossier de ce script
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
local path = SD .. "Stage-Live.lua"
local live = reaper.AddRemoveReaScript(true, 0, path, false)
if live and live ~= 0 and reaper.GetToggleCommandStateEx(0, live) == 1 then
	dofile(SD .. "Stage-ToNormal.lua") -- (05/12/2026) retour au mode normal : CC et Player fermés
else
	-- (05/12/2026) barre normale remise avant de quitter (plus de __startup.lua au démarrage)
	pcall(function()
		local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
		package.path = SD .. "?.lua;" .. package.path
		require('Stage-subs')
		if StageSetToolbar then StageSetToolbar(0) end
	end)
	reaper.Main_OnCommand(40004, 0) -- Fichier : quitter REAPER (05/12/2026 : sans changer de screenset)
end
