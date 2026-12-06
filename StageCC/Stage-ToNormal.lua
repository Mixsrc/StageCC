-- Stage-ToNormal.lua (05/12/2026)
-- Retour au mode normal (toggles Préparation / Régions éteints, Quitter quand CC est ouvert) :
-- CC se ferme, puis l'onglet du Player de CC se ferme sans enregistrer et sans question : son contenu est
-- d'abord remplacé par un projet vide (Stage-Vide.rpp, chargé « noprompt »), puis l'onglet est fermé.
-- Les autres Player.rpp éventuellement ouverts et les onglets des morceaux ne sont pas touchés.
-- (06/12/2026) dossier de Stage = dossier de ce script
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
local live = reaper.AddRemoveReaScript(true, 0, SD .. "Stage-Live.lua", false)
if live and live ~= 0 and reaper.GetToggleCommandStateEx(0, live) == 1 then
	reaper.Main_OnCommand(live, 0) -- relance = fermeture de CC
end
-- (05/12/2026) dossier de Stage = dossier de ce script ; barre normale remise ici (plus de __startup.lua)
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
local function resetBar()
	pcall(function()
		package.path = SD .. "?.lua;" .. package.path
		require('Stage-subs')
		if StageSetToolbar then StageSetToolbar(0) end
	end)
end
local function norm(fn) return (fn or ""):gsub("\\", "/"):lower() end
local t0 = reaper.time_precise()
local function closePlayer()
	if live and live ~= 0 and reaper.GetToggleCommandStateEx(0, live) == 1 and reaper.time_precise() - t0 < 3 then
		reaper.defer(closePlayer) -- on attend que CC soit bien fermé
		return
	end
	-- le Player de CC (publié par CC) ; à défaut, le seul Player.rpp ouvert
	local want = norm(reaper.GetExtState("StageLive", "PlayerFile"))
	local target, players = nil, {}
	local i = 0
	while true do
		local p, fn = reaper.EnumProjects(i)
		if not p then break end
		if norm(fn):match("([^/]+)$") == "player.rpp" then
			players[#players + 1] = p
			if want ~= "" and norm(fn) == want then target = p end
		end
		i = i + 1
	end
	if not target and #players == 1 then target = players[1] end
	resetBar()
	if not target then return end
	-- projet vide, fixe, rangé dans Stage\data (créé une seule fois)
	reaper.RecursiveCreateDirectory(SD .. "data", 0)
	local vide = SD .. "data/Stage-Vide.rpp"
	if not reaper.file_exists(vide) then
		local f = io.open(vide, "w")
		if f then f:write("<REAPER_PROJECT 0.1\n>\n") f:close() end
	end
	local prev = reaper.EnumProjects(-1)
	-- (05/12/2026) écran gelé pendant la manœuvre : on ne voit pas passer l'onglet Player
	local main = reaper.GetMainHwnd()
	local js = reaper.JS_WindowMessage_Send ~= nil
	if js then reaper.JS_WindowMessage_Send(main, "WM_SETREDRAW", 0, 0, 0, 0) end
	reaper.PreventUIRefresh(1)
	local ok, err = pcall(function()
		reaper.OnStopButtonEx(target)
		reaper.SelectProjectInstance(target)
		reaper.Main_openProject("noprompt:" .. vide)
		reaper.Main_OnCommand(40860, 0) -- Fermer l'onglet de projet courant (vide : aucune question)
		if prev ~= target and reaper.ValidatePtr(prev, "ReaProject*") then reaper.SelectProjectInstance(prev) end
	end)
	reaper.PreventUIRefresh(-1)
	if js then
		reaper.JS_WindowMessage_Send(main, "WM_SETREDRAW", 1, 0, 0, 0)
		if reaper.JS_Window_InvalidateRect then reaper.JS_Window_InvalidateRect(main, 0, 0, 10000, 10000, true) end
	end
	reaper.TrackList_AdjustWindows(false)
	reaper.UpdateArrange()
	reaper.UpdateTimeline()
	if not ok then reaper.ShowConsoleMsg("Stage : " .. tostring(err) .. "\n") end
end
reaper.defer(closePlayer)
