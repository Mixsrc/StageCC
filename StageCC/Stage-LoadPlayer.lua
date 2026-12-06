-- Stage-LoadPlayer.lua (04/12/2026)
-- Bouton « Charger Player » de la barre Régions sans Player : ouvre Player.rpp dans un nouvel onglet,
-- puis relance CC, qui arrive toujours en Préparation avec Player (même si l'action de démarrage de
-- Player, GoStage, demande le mode concert).
-- Quel Player : le dernier Player.rpp ouvert sur ce PC (retenu par CC) ; à défaut, le plus récent des
-- fichiers récents de REAPER qui soit sur ce PC (jamais un chemin réseau \\…).
-- Un 2e appui pendant le chargement ne fait pas apparaître la boîte « ReaScript task control ».
-- (06/12/2026) dossier de Stage = dossier de ce script
local SD = (function() -- même forme de chemin qu'avant : <ressources REAPER>/Scripts/…/ (identifiants des scripts inchangés)
	local rp = reaper.GetResourcePath()
	local d = debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or (rp .. "/Scripts/Stage/")
	if d:sub(1, #rp):lower() == rp:lower() then d = rp .. (d:sub(#rp + 1):gsub("\\", "/")) end
	return d
end)()
reaper.set_action_options(1 | 2) -- relancé pendant qu'il tourne : l'instance en cours s'arrête, la nouvelle reprend

local WIN = "StageLive"
local function isPlayer(fn) return ((fn or ""):match("([^\\/]+)$") or ""):lower() == "player.rpp" end
local function isLocal(fn) return not (fn or ""):match("^[\\/][\\/]") end

-- déjà ouvert : on le montre
local i, found = 0, nil
while true do
	local p, fn = reaper.EnumProjects(i)
	if not p then break end
	if isPlayer(fn) then found = p break end
	i = i + 1
end
local prev = reaper.EnumProjects(-1) -- (05/12/2026) onglet affiché avant le chargement : il reste affiché
if found then
	-- déjà ouvert : rien à afficher (Player n'est affiché que s'il est le seul projet)
else
	local path
	local last = reaper.GetExtState("Stage", "PlayerPath")
	if isPlayer(last) and isLocal(last) and reaper.file_exists(last) then path = last end
	if not path then
		-- [Recent] de REAPER.ini : recent01 = le plus récent
		local rec = {}
		local f = io.open(reaper.get_ini_file(), "r")
		if f then
			local inRecent = false
			for line in f:lines() do
				local sec = line:match("^%[(.-)%]")
				if sec then inRecent = (sec == "Recent")
				elseif inRecent then
					local k, v = line:match("^recent(%d+)=(.*)$")
					if k then rec[#rec + 1] = { tonumber(k), v } end
				end
			end
			f:close()
		end
		table.sort(rec, function(a, b) return a[1] < b[1] end)
		for _, r in ipairs(rec) do
			if isPlayer(r[2]) and isLocal(r[2]) and reaper.file_exists(r[2]) then path = r[2] break end
		end
	end
	if not path then
		reaper.ShowMessageBox("Aucun Player.rpp trouvé sur ce PC (ni le dernier ouvert, ni dans les fichiers récents).",
			"Stage - Charger Player", 0)
		return
	end
	reaper.SetExtState(WIN, "WantPrep", tostring(reaper.time_precise()), false)
	-- (05/12/2026) REAPER affiche forcément un projet qu'il ouvre : on gèle l'écran pendant l'ouverture
	-- et on revient sur l'onglet d'avant avant de le dégeler (le clavier joue Player même en arrière-plan)
	local main = reaper.GetMainHwnd()
	local js = reaper.JS_WindowMessage_Send ~= nil
	if js then reaper.JS_WindowMessage_Send(main, "WM_SETREDRAW", 0, 0, 0, 0) end
	reaper.PreventUIRefresh(1)
	local ok, err = pcall(function()
		reaper.Main_OnCommand(41929, 0) -- nouvel onglet vide (sans modèle)
		reaper.Main_openProject("noprompt:" .. path)
		if prev and reaper.ValidatePtr(prev, "ReaProject*") and prev ~= reaper.EnumProjects(-1) then
			reaper.SelectProjectInstance(prev)
		end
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

-- CC : consigne « Préparation » (lue par CC à son démarrage, prioritaire sur GoStage), puis relance
reaper.SetExtState(WIN, "WantPrep", tostring(reaper.time_precise()), false)
local live = reaper.AddRemoveReaScript(true, 0, SD .. "Stage-Live.lua", false)
if not live or live == 0 then return end
if reaper.GetToggleCommandStateEx(0, live) == 1 then reaper.Main_OnCommand(live, 0) end -- relance = arrêt de CC
local t0 = reaper.time_precise()
local function relaunch()
	if reaper.GetToggleCommandStateEx(0, live) == 1 then
		if reaper.time_precise() - t0 < 3 then reaper.defer(relaunch) end
		return -- (CC relancé entre-temps, par GoStage par exemple : il lit la consigne lui-même)
	end
	reaper.SetExtState(WIN, "WantPrep", tostring(reaper.time_precise()), false)
	reaper.Main_OnCommand(live, 0)
end
reaper.defer(relaunch)
