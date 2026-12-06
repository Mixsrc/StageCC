-- Stage-LiveSnapshots.lua
-- Copie de la fenêtre Snapshots utilisée par Live : elle vise le morceau écouté en arrière-plan,
-- Player reste affiché. Lancée par le bouton Snapshots de CC, ou par le bouton Snapshots de la Main toolbar
-- (vise alors le projet actif).
-- La fenêtre d'origine reste Stage-Snapshots.lua.
-- (06/12/2026) dossier de Stage = dossier de ce script, où qu'il soit installé (ReaPack : Scripts\StageCC\)
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
package.path = SD .. "?.lua;" .. package.path
local sucess = require('Stage-subs')

SnapsViewLive()
