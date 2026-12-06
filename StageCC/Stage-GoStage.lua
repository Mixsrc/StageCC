-- Stage-GoStage.lua
-- Action de démarrage de Player.rpp (action perso « GoStage ») :
-- métronome coupé, puis CC ouvert directement sur l'écran Scène, en mode concert.
-- (CC déjà ouvert : il passe en mode concert ; sinon il est lancé et démarre en mode concert)
-- (05/12/2026) plus de changement de screenset (perturbant)
-- (06/12/2026) dossier de Stage = dossier de ce script, où qu'il soit installé (ReaPack : Scripts\StageCC\)
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
package.path = SD .. "?.lua;" .. package.path
require('Stage-subs')
-- (05/12/2026) métronome de Player, même s'il n'est pas l'onglet affiché
StageOnPlayer(function() reaper.Main_OnCommand(41746, 0) end) -- Métronome : désactivé
reaper.SetExtState("StageLive", "GoConcert", "1", false)
local path = SD .. "Stage-Live.lua"
local id = reaper.AddRemoveReaScript(true, 0, path, true)
if id and id ~= 0 and reaper.GetToggleCommandStateEx(0, id) ~= 1 then
	reaper.Main_OnCommand(id, 0)
end
