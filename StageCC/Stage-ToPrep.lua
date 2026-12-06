-- Stage-ToPrep.lua (05/12/2026)
-- Bouton Préparation (toggle), au même endroit sur toutes les barres :
--   CC en Préparation (bouton allumé)  -> retour au mode normal : CC et Player se ferment (Player sans enregistrer)
--   CC en Régions avec Player           -> CC passe en Préparation
--   CC sans Player, ou CC fermé         -> Player est chargé si besoin, puis CC s'ouvre en Préparation
-- (06/12/2026) dossier de Stage = dossier de ce script
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
local live = reaper.AddRemoveReaScript(true, 0, SD .. "Stage-Live.lua", false)
local open = live and live ~= 0 and reaper.GetToggleCommandStateEx(0, live) == 1
local view = reaper.GetExtState("StageLive", "View")
local run = tonumber(reaper.GetExtState("StageLive", "Running"))
local withPlayer = run and reaper.time_precise() - run < 2
if open and view == "prep" then
	dofile(SD .. "Stage-ToNormal.lua") -- retour au mode normal (CC et Player fermés)
elseif open and withPlayer then
	reaper.SetExtState("StageLive", "TB", "prep", false)
else
	dofile(SD .. "Stage-LoadPlayer.lua")
end
