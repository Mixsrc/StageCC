-- Stage-Live.lua
-- Fenêtre unique « Live » pour Player.rpp : frise du morceau écouté en arrière-plan
-- (régions, musiciens, snapshots) + presets de Player + ouverture des morceaux voisins.
-- Le code est dans Stage-subs.lua (fonction ShowLive).
-- (06/12/2026) dossier de Stage = dossier de ce script, où qu'il soit installé (ReaPack : Scripts\StageCC\)
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
package.path = SD .. "?.lua;" .. package.path
local sucess = require('Stage-subs')
ShowLive()
