-- (06/12/2026) dossier de Stage = dossier de ce script, où qu'il soit installé (ReaPack : Scripts\StageCC\)
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
package.path = SD .. "?.lua;" .. package.path
local sucess = require('Stage-subs')
-- Réglages : ouvre / ferme la fenêtre de l'instrument actif de Player
-- (05/12/2026) Player même s'il n'est pas l'onglet affiché
local proj = StagePlayerProj and StagePlayerProj() or 0
local track = reaper.GetTrack(proj, 0)
if not track then return end
local _, Fx_index, _ = ActiveInst(track) -- recupere le numero de fx actif
if not Fx_index then return end
fx_window_opened = reaper.TrackFX_GetOpen(track, Fx_index)
if fx_window_opened then
  reaper.TrackFX_Show(track, Fx_index, 2) -- 2 = fermer la fenêtre flottante
else
  reaper.TrackFX_Show(track, Fx_index, 3) -- 3 = fenêtre flottante
end
