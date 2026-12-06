-- Stage-ToRegions.lua (05/12/2026)
-- Bouton Régions (toggle, boussole), au même endroit sur toutes les barres :
--   CC en Régions (bouton allumé) -> retour au mode normal : CC et Player se ferment (Player sans enregistrer)
--   CC en Préparation             -> CC passe en Régions
--   CC fermé                      -> CC s'ouvre en Régions (sur le morceau ouvert ; sans morceau, en Préparation)
-- (06/12/2026) dossier de Stage = dossier de ce script
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
local live = reaper.AddRemoveReaScript(true, 0, SD .. "Stage-Live.lua", false)
if not live or live == 0 then return end
local open = reaper.GetToggleCommandStateEx(0, live) == 1
local view = reaper.GetExtState("StageLive", "View")
if open and view == "regions" then
	dofile(SD .. "Stage-ToNormal.lua") -- retour au mode normal (CC et Player fermés)
elseif open then
	reaper.SetExtState("StageLive", "TB", "regions", false)
else
	reaper.Main_OnCommand(live, 0) -- ouverture de CC
end
