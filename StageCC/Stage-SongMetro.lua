-- Stage-SongMetro.lua (04/12/2026)
-- Métronome des barres Régions : métronome du morceau écouté dans CC (ou de Player s'il n'y en a pas).
-- Sans CC avec Player : métronome de l'onglet affiché. CC allume le bouton selon ce métronome.
-- (06/12/2026) dossier de Stage = dossier de ce script, où qu'il soit installé (ReaPack : Scripts\StageCC\)
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
package.path = SD .. "?.lua;" .. package.path
require('Stage-subs')
local _, _, sec, cmd = reaper.get_action_context()
StageTBSend("met", function()
	reaper.Main_OnCommand(40364, 0) -- Options : métronome
	if cmd and cmd > 0 then
		reaper.SetToggleCommandState(sec, cmd, reaper.GetToggleCommandState(40364))
		reaper.RefreshToolbar2(sec, cmd)
	end
end)
