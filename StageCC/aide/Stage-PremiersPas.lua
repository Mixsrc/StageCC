-- Stage-PremiersPas.lua (06/12/2026)
-- « Premiers pas » / « First steps » : après la création du Player, conduit le nouvel utilisateur jusqu'à la
-- Préparation puis au Concert, en 4 étapes, dans une seule fenêtre (Material, bleu) :
--   1 Instruments : les instruments (VSTi, VST3i, CLAP) déjà analysés par REAPER, cochés puis posés sur la piste
--     du Player sous le nom « Inst <nom> » (ReaSynth si rien n'est coché) ; alerte si aucun clavier MIDI n'est vu.
--   2 Sons : un premier preset de CC par instrument (l'utilisateur peut d'abord ouvrir l'instrument et choisir un son).
--   3 Morceau : copie d'un projet récent de REAPER (tout son dossier) à côté du Player, l'original n'est pas touché ;
--     ou un morceau d'exemple créé sur place (MIDI + ReaSynth, régions Intro / Couplet / Refrain, sans droits) ;
--     une région « tout le morceau » est ajoutée s'il n'en a aucune.
--   4 Concert : preset lié au morceau, grille, setlist « Mon premier concert » active ; CC s'ouvre en Préparation
--     ou directement en Concert.
-- Lancé par l'accueil (aide/Stage-Accueil.lua) ou repris par CC (ShowLive) tant que ce n'est pas fini :
--   StagePremiersPas = { onDone = function() … end, start = n } puis dofile(ce fichier).
-- État dans l'ExtState persistant « Stage/FirstSteps » : étapes faites (« 1 2 … ») ou « done ».
-- Textes bilingues : TR(fr, en) de Stage-subs.lua.

local CFG = StagePremiersPas or {}
local TITLE = TR("CC - Premiers pas", "CC - First steps")
local W, H = 600, 600
local C = { bg = { 1, 1, 1 }, text = { .12, .12, .12 }, sub = { .42, .42, .42 }, muted = { .66, .66, .66 },
	blue = { 0x18 / 255, 0x5F / 255, 0xA5 / 255 }, tint = { .90, .94, .98 }, white = { 1, 1, 1 },
	line = { .88, .88, .88 }, track = { .86, .87, .89 }, hover = { .96, .97, .98 }, amber = { .99, .95, .86 }, amberT = { .52, .33, .03 } }
local function col(c, a) gfx.set(c[1], c[2], c[3], a or 1) end
local function font(sz, bold) gfx.setfont(1, "Segoe UI", sz, bold and string.byte("b") or 0) end
local function fillRound(x, y, w, h, r)
	r = math.min(r, math.floor(h / 2), math.floor(w / 2))
	gfx.rect(x + r, y, w - 2 * r, h, 1) gfx.rect(x, y + r, w, h - 2 * r, 1)
	gfx.circle(x + r, y + r, r, 1, 1) gfx.circle(x + w - r - 1, y + r, r, 1, 1)
	gfx.circle(x + r, y + h - r - 1, r, 1, 1) gfx.circle(x + w - r - 1, y + h - r - 1, r, 1, 1)
end
local function wrap(text, x, y, w, lh)
	local line = ""
	for word in text:gmatch("%S+") do
		local t = line == "" and word or (line .. " " .. word)
		if gfx.measurestr(t) > w and line ~= "" then gfx.x, gfx.y = x, y gfx.drawstr(line) y = y + lh line = word
		else line = t end
	end
	if line ~= "" then gfx.x, gfx.y = x, y gfx.drawstr(line) y = y + lh end
	return y
end
local function clip(s, w)
	if gfx.measurestr(s) <= w then return s end
	while #s > 1 and gfx.measurestr(s .. "…") > w do s = s:sub(1, -2) end
	return s .. "…"
end

local mouseWas, wheelWas, clicked = 0, 0, false
local function hot(x, y, w, h) return gfx.mouse_x >= x and gfx.mouse_x < x + w and gfx.mouse_y >= y and gfx.mouse_y < y + h end
local function hit(x, y, w, h) return clicked and hot(x, y, w, h) end
local function button(label, x, y, w, h, primary)
	local hv = hot(x, y, w, h)
	if primary then
		col(C.blue, hv and .88 or 1) fillRound(x, y, w, h, 8) col(C.white)
	else
		if hv then col(C.tint) fillRound(x, y, w, h, 8) end
		col(C.blue)
	end
	font(15, true) local sw, sh = gfx.measurestr(label)
	gfx.x, gfx.y = x + (w - sw) / 2, y + (h - sh) / 2 gfx.drawstr(label)
	return hit(x, y, w, h)
end
local function checkbox(x, y, on)
	if on then col(C.blue) fillRound(x, y, 18, 18, 3) col(C.white)
		gfx.line(x + 4, y + 9, x + 8, y + 13) gfx.line(x + 8, y + 13, x + 14, y + 5)
		gfx.line(x + 4, y + 10, x + 8, y + 14) gfx.line(x + 8, y + 14, x + 14, y + 6)
	else col(C.muted) gfx.rect(x, y, 18, 18, 0) gfx.rect(x + 1, y + 1, 16, 16, 0) end
end
local function radio(x, y, on)
	col(on and C.blue or C.muted) gfx.circle(x + 9, y + 9, 9, 0, 1) gfx.circle(x + 9, y + 9, 8, 0, 1)
	if on then gfx.circle(x + 9, y + 9, 5, 1, 1) end
end

---------------------------------------------------------------------------------------------------
-- État
---------------------------------------------------------------------------------------------------
local function stateGet()
	local v = reaper.GetExtState("Stage", "FirstSteps")
	local t = {}
	for n in v:gmatch("%d") do t[tonumber(n)] = true end
	return t, v == "done"
end
local function stateSet(n)
	local t = stateGet()
	t[n] = true
	local l = {}
	for i = 1, 4 do if t[i] then l[#l + 1] = tostring(i) end end
	reaper.SetExtState("Stage", "FirstSteps", #l == 4 and "done" or table.concat(l, " "), true)
end

local function playerProj() return (StagePlayerProj and StagePlayerProj()) or 0 end
local function playerTrack() return reaper.GetTrack(playerProj(), 0) end
local function shortName(n) return (n:gsub("%s*%(.-%)%s*$", "")) end
local function safeName(n) return (n:gsub('[\\/:%*%?"<>|]', "_")):gsub("^%s+", ""):gsub("%s+$", "") end

-- instruments de la piste du Player : { idx, name } pour chaque effet « Inst … »
local function playerInstruments()
	local tr, out = playerTrack(), {}
	if not tr then return out end
	for i = 0, reaper.TrackFX_GetCount(tr) - 1 do
		local _, n = reaper.TrackFX_GetFXName(tr, i, "")
		local inst = n:match("^Inst%s+(.+)$")
		if inst then out[#out + 1] = { idx = i, name = inst } end
	end
	return out
end

---------------------------------------------------------------------------------------------------
-- 1. Instruments : liste lue dans les caches de REAPER (aucune analyse)
---------------------------------------------------------------------------------------------------
local function scanInstruments()
	local list, seen = {}, {}
	local function add(name, kind, prefix)
		name = name:gsub("^%s+", ""):gsub("%s+$", "")
		if name == "" then return end
		local key = shortName(name):lower()
		if seen[key] then
			if kind == "VST3" and seen[key].kind == "VST" then seen[key].kind, seen[key].add = kind, prefix .. name end
			return
		end
		local vendor = name:match("%(([^%(%)]-)%)%s*$") or ""
		local e = { name = shortName(name), vendor = vendor, kind = kind, add = prefix .. name, on = false }
		seen[key] = e list[#list + 1] = e
	end
	local rp = reaper.GetResourcePath()
	for _, f in ipairs({ "reaper-vstplugins64.ini", "reaper-vstplugins_arm64.ini", "reaper-vstplugins.ini" }) do
		local h = io.open(rp .. "/" .. f, "r")
		if h then
			for line in h:lines() do
				local file, val = line:match("^(.-)=(.*)$")
				if file and val:find("!!!VSTi") then
					local nm = val:match("^[^,]*,[^,]*,(.-)!!!VSTi")
					if nm then
						if file:lower():match("%.vst3$") then add(nm, "VST3", "VST3i: ") else add(nm, "VST", "VSTi: ") end
					end
				end
			end
			h:close()
		end
	end
	local h = io.open(rp .. "/reaper-clap-win64.ini", "r")
	if h then
		for line in h:lines() do
			local flags, nm = line:match("^[^=_][^=]*=(%d+)|(.+)$")
			if flags and (tonumber(flags) or 0) % 2 == 1 then add(nm, "CLAP", "CLAPi: ") end
		end
		h:close()
	end
	-- ReaSynth (livré avec REAPER) : toujours proposé, ajouté par son nom simple
	if not seen["reasynth"] then add("ReaSynth (Cockos)", "REAPER", "") end
	local rs = seen["reasynth"]
	rs.vendor, rs.kind, rs.add = TR("REAPER · gratuit", "REAPER · free"), "REAPER", "ReaSynth"
	table.sort(list, function(a, b) return a.name:lower() < b.name:lower() end)
	return list
end
local function midiKeyboards()
	local n = 0
	for i = 0, reaper.GetNumMIDIInputs() - 1 do
		local ok = reaper.GetMIDIInputName(i, "")
		if ok then n = n + 1 end
	end
	return n
end

---------------------------------------------------------------------------------------------------
-- 3. Morceau : projets récents de REAPER, copie (tâche cachée) et morceau d'exemple
---------------------------------------------------------------------------------------------------
local function baseDir()
	local b = (StagePlayerBaseDir and StagePlayerBaseDir()) or ""
	if b == "" then b = (os.getenv("USERPROFILE") or reaper.GetResourcePath()) .. "\\Documents\\StageCC" end
	return b
end
local function recentProjects()
	local out, seen = {}, {}
	local h = io.open(reaper.get_ini_file(), "r")
	if not h then return out end
	local inRecent = false
	local base = baseDir():lower():gsub("/", "\\")
	local rp = reaper.GetResourcePath():lower():gsub("/", "\\")
	for line in h:lines() do
		local sec = line:match("^%[(.-)%]")
		if sec then inRecent = sec:lower() == "recent"
		elseif inRecent then
			local p = line:match("^recent%d+=(.+)$")
			if p then
				local norm = p:gsub("/", "\\")
				local low = norm:lower()
				if reaper.file_exists(norm) and low:match("%.rpp$") and not seen[low]
					and not low:match("\\player%.rpp$") and low:sub(1, #base) ~= base and low:sub(1, #rp) ~= rp then
					seen[low] = true
					out[#out + 1] = { path = norm, name = norm:match("([^\\]+)%.[Rr][Pp][Pp]$"), dir = norm:match("^(.*)\\[^\\]+$") }
				end
			end
		end
	end
	h:close()
	return out
end
local function tmpDir() return (StageTempDir and StageTempDir()) or (os.getenv("TEMP") or reaper.GetResourcePath()) end
local function writeAll(p, s) local f = io.open(p, "wb") if not f then return false end f:write(s) f:close() return true end
local function runHidden(bat)
	local vbs = bat .. ".vbs"
	writeAll(vbs, 'CreateObject("WScript.Shell").Run """' .. bat .. '""", 0, False\r\n')
	reaper.ExecProcess('wscript.exe //nologo "' .. vbs .. '"', -2)
end
local function freeDir(name)
	local d = baseDir() .. "\\" .. name
	local k = 2
	while reaper.file_exists(d) or reaper.EnumerateFiles(d, 0) or reaper.EnumerateSubdirectories(d, 0) do
		d = baseDir() .. "\\" .. name .. " (" .. k .. ")" k = k + 1
	end
	return d
end
local function rppCount(dir)
	local n, i = 0, 0
	while true do
		local f = reaper.EnumerateFiles(dir, i)
		if not f then break end
		if f:lower():match("%.rpp$") then n = n + 1 end
		i = i + 1
	end
	return n
end
-- ouvre un projet dans un nouvel onglet, fait fn(), enregistre, ferme l'onglet et revient au Player
local function inNewTab(path, fn)
	local player = playerProj()
	reaper.Main_OnCommand(41929, 0) -- nouvel onglet
	if path then reaper.Main_openProject("noprompt:" .. path) end
	local ok, res = pcall(fn)
	reaper.Main_OnCommand(40860, 0) -- fermer l'onglet
	if player and player ~= 0 and reaper.ValidatePtr(player, "ReaProject*") then reaper.SelectProjectInstance(player) end
	return ok, res
end
local function ensureRegion(path, name)
	local added = false
	inNewTab(path, function()
		local _, _, nRgn = reaper.CountProjectMarkers(0)
		if nRgn == 0 then
			local len = reaper.GetProjectLength(0)
			if len > 0 then
				reaper.AddProjectMarker2(0, true, 0, len, name, -1, 0)
				reaper.Main_SaveProject(0, false)
				added = true
			end
		end
	end)
	return added
end
local function makeDemo()
	local name = TR("Morceau exemple", "Demo song")
	local dir = freeDir(name)
	reaper.RecursiveCreateDirectory(dir, 0)
	local path = dir .. "\\" .. name .. ".rpp"
	inNewTab(nil, function()
		reaper.SetTempoTimeSigMarker(0, -1, 0, -1, -1, 100, 4, 4, false)
		reaper.UpdateTimeline()
		local bar = 2.4 -- 4 temps à 100 BPM
		reaper.InsertTrackAtIndex(0, true)
		local tr = reaper.GetTrack(0, 0)
		reaper.GetSetMediaTrackInfo_String(tr, "P_NAME", TR("Accords", "Chords"), true)
		reaper.SetMediaTrackInfo_Value(tr, "D_VOL", 0.5)
		reaper.TrackFX_AddByName(tr, "ReaSynth", false, -1)
		local item = reaper.CreateNewMIDIItemInProj(tr, 0, 20 * bar, false)
		local take = item and reaper.GetActiveTake(item)
		if take then
			local chords = { { 57, 60, 64 }, { 53, 57, 60 }, { 48, 52, 55, 60 }, { 55, 59, 62 } } -- La m, Fa, Do, Sol
			for b = 0, 19 do
				local s = reaper.MIDI_GetPPQPosFromProjTime(take, b * bar)
				local e = reaper.MIDI_GetPPQPosFromProjTime(take, (b + 1) * bar - 0.05)
				for _, p in ipairs(chords[b % 4 + 1]) do reaper.MIDI_InsertNote(take, false, false, s, e, 0, p, 80, true) end
			end
			reaper.MIDI_Sort(take)
		end
		reaper.AddProjectMarker2(0, true, 0, 4 * bar, "Intro", -1, 0)
		reaper.AddProjectMarker2(0, true, 4 * bar, 12 * bar, TR("Couplet", "Verse"), -1, 0)
		reaper.AddProjectMarker2(0, true, 12 * bar, 20 * bar, TR("Refrain", "Chorus"), -1, 0)
		reaper.Main_SaveProjectEx(0, path, 0)
		-- Main_SaveProjectEx écrit une copie : on rouvre le fichier pour fermer l'onglet sans question d'enregistrement
		reaper.Main_openProject("noprompt:" .. path)
	end)
	return reaper.file_exists(path) and path or nil, name
end

---------------------------------------------------------------------------------------------------
-- Pages
---------------------------------------------------------------------------------------------------
local done0 = stateGet()
local P = { page = CFG.start or 1, insts = nil, search = "", scroll = 0, busy = nil, err = nil,
	recents = nil, pick = nil, wantRegion = true, song = nil, songPath = nil, presets = {}, finished = false }
if not CFG.start then for i = 1, 4 do if not done0[i] then P.page = i break end end end
local STEPS = { TR("Instruments", "Instruments"), TR("Sons", "Sounds"), TR("Morceau", "Song"), TR("Concert", "Concert") }
local SETLIST = TR("Mon premier concert", "My first concert")

local function header(y, x, w)
	font(13) col(C.sub) gfx.x, gfx.y = x, y
	gfx.drawstr(TR("Premiers pas  ·  étape ", "First steps  ·  step ") .. P.page .. TR(" sur 4", " of 4"))
	y = y + 22
	local sw = (w - 18) / 4
	for i = 1, 4 do
		col(i <= P.page and C.blue or C.track) fillRound(x + (i - 1) * (sw + 6), y, sw, 4, 2)
		font(12, i == P.page) col(i == P.page and C.blue or C.sub)
		gfx.x, gfx.y = x + (i - 1) * (sw + 6), y + 10 gfx.drawstr(i .. "  " .. STEPS[i])
	end
	return y + 36
end
local function title(t, sub, x, y, w)
	font(20, true) col(C.text) gfx.x, gfx.y = x, y gfx.drawstr(t)
	font(14) col(C.sub)
	return wrap(sub, x, y + 30, w, 19) + 10
end
local function banner(t, x, y, w, btn)
	font(13)
	local bh = 16 + 18 * math.max(1, math.ceil(gfx.measurestr(t) / (w - 40 - (btn and 150 or 0))))
	col(C.amber) fillRound(x, y, w, bh, 8)
	col(C.amberT) wrap(t, x + 12, y + 8, w - 24 - (btn and 150 or 0), 18)
	local r = false
	if btn then
		local bw = 140
		r = button(btn, x + w - bw - 8, y + (bh - 30) / 2, bw, 30, false)
	end
	return y + bh + 10, r
end

-- 1. Instruments -----------------------------------------------------------------------------
local function pageInstruments(x, y, w, bottom)
	if not P.insts then P.insts = scanInstruments() P.midi = midiKeyboards() end
	y = title(TR("Quels instruments voulez-vous jouer ?", "Which instruments do you want to play?"),
		TR("Trouvés sur cet ordinateur. Cochez ceux que vous utiliserez sur scène.", "Found on this computer. Tick the ones you will use on stage."), x, y, w)
	if P.midi == 0 then
		local yy, b = banner(TR("Aucun clavier MIDI n'est vu par REAPER : branchez-le, puis activez-le dans les préférences MIDI.",
			"REAPER sees no MIDI keyboard: plug it in, then enable it in the MIDI preferences."), x, y, w, TR("Préférences", "Preferences"))
		y = yy
		if b then reaper.Main_OnCommand(40016, 0) P.midi = nil P.insts = nil end
	end
	-- recherche
	col(C.line) gfx.rect(x, y, w, 34, 0)
	font(14) col(P.search == "" and C.muted or C.text) gfx.x, gfx.y = x + 12, y + 8
	gfx.drawstr(P.search == "" and TR("Rechercher (tapez au clavier)", "Search (just type)") or (P.search .. "|"))
	y = y + 44
	-- liste
	local shown = {}
	local q = P.search:lower()
	for _, e in ipairs(P.insts) do
		if q == "" or e.name:lower():find(q, 1, true) or e.vendor:lower():find(q, 1, true) then shown[#shown + 1] = e end
	end
	local rowH, listH = 38, bottom - y - 10
	local rows = math.max(1, math.floor(listH / rowH))
	P.scroll = math.max(0, math.min(P.scroll, #shown - rows))
	col(C.line) gfx.rect(x, y, w, rows * rowH, 0)
	for i = 1, rows do
		local e = shown[i + P.scroll]
		if not e then break end
		local ry = y + (i - 1) * rowH
		if hot(x, ry, w, rowH) then col(C.hover) gfx.rect(x + 1, ry + 1, w - 2, rowH - 1, 1) end
		checkbox(x + 12, ry + 10, e.on)
		font(15) col(C.text) gfx.x, gfx.y = x + 42, ry + 9 gfx.drawstr(clip(e.name, w - 250))
		font(12) col(C.sub) local v = clip(e.vendor .. "  ·  " .. e.kind, 190)
		gfx.x, gfx.y = x + w - 12 - gfx.measurestr(v), ry + 12 gfx.drawstr(v)
		if i > 1 then col(C.line) gfx.line(x + 1, ry, x + w - 2, ry) end
		if hit(x, ry, w, rowH) then e.on = not e.on end
	end
	if #shown == 0 then font(14) col(C.sub) gfx.x, gfx.y = x + 12, y + 10 gfx.drawstr(TR("Aucun instrument trouvé.", "No instrument found.")) end
	if hot(x, y, w, rows * rowH) and gfx.mouse_wheel ~= 0 then
		P.scroll = P.scroll - (gfx.mouse_wheel > 0 and 1 or -1) * 3 gfx.mouse_wheel = 0
	end
end
local function addInstruments()
	local tr = playerTrack()
	if not tr then P.err = TR("Le Player n'a pas de piste.", "The Player has no track.") return end
	local chosen = {}
	for _, e in ipairs(P.insts or {}) do if e.on then chosen[#chosen + 1] = e end end
	if #chosen == 0 then -- rien de coché : ReaSynth
		for _, e in ipairs(P.insts or {}) do if e.add == "ReaSynth" then chosen = { e } end end
	end
	-- le ReaSynth posé par l'accueil (pas encore « Inst ») s'en va si on ne l'a pas choisi, ou devient « Inst ReaSynth »
	local wantRS = false
	for _, e in ipairs(chosen) do if e.add == "ReaSynth" then wantRS = true end end
	for i = reaper.TrackFX_GetCount(tr) - 1, 0, -1 do
		local _, n = reaper.TrackFX_GetFXName(tr, i, "")
		if not n:match("^Inst ") and n:lower():find("reasynth", 1, true) then
			if wantRS then reaper.TrackFX_SetNamedConfigParm(tr, i, "renamed_name", "Inst ReaSynth") wantRS = "done"
			else reaper.TrackFX_Delete(tr, i) end
		end
	end
	P.queue = {}
	for _, e in ipairs(chosen) do
		if not (e.add == "ReaSynth" and wantRS == "done") then P.queue[#P.queue + 1] = e end
	end
	P.failed = {}
	P.busy = "add"
end
local function stepAdd() -- un instrument par passage : la fenêtre reste vivante pendant les chargements lourds
	local e = table.remove(P.queue, 1)
	if not e then
		local tr = playerTrack()
		local insts = playerInstruments()
		for k, it in ipairs(insts) do reaper.TrackFX_SetEnabled(tr, it.idx, k == 1) end
		stateSet(1)
		P.busy, P.page = nil, 2
		if #P.failed > 0 then P.err = TR("Non chargé : ", "Could not load: ") .. table.concat(P.failed, ", ") end
		return
	end
	P.busyText = TR("Chargement de ", "Loading ") .. e.name .. "…"
	local tr = playerTrack()
	local idx = reaper.TrackFX_AddByName(tr, e.add, false, -1)
	if idx < 0 and e.add ~= e.name then idx = reaper.TrackFX_AddByName(tr, e.name, false, -1) end
	if idx < 0 then P.failed[#P.failed + 1] = e.name return end
	reaper.TrackFX_SetNamedConfigParm(tr, idx, "renamed_name", "Inst " .. e.name)
	reaper.TrackFX_Show(tr, idx, 2) -- fenêtre flottante éventuelle refermée
end

-- 2. Sons ------------------------------------------------------------------------------------
local function pageSounds(x, y, w, bottom)
	y = title(TR("Votre premier son pour chaque instrument", "Your first sound for each instrument"),
		TR("Ouvrez un instrument pour y choisir un son si vous le souhaitez, puis continuez : chaque instrument devient un preset de CC, rappelé d'un toucher.",
		   "Open an instrument to pick a sound if you wish, then continue: each instrument becomes a CC preset, recalled with one touch."), x, y, w)
	local tr = playerTrack()
	local insts = playerInstruments()
	if #insts == 0 then font(14) col(C.sub) gfx.x, gfx.y = x, y gfx.drawstr(TR("Aucun instrument sur le Player.", "No instrument on the Player.")) return end
	for i, it in ipairs(insts) do
		local ry = y + (i - 1) * 50
		if ry + 44 > bottom then break end
		col(C.tint) fillRound(x, ry, w, 44, 8)
		font(15, true) col(C.text) gfx.x, gfx.y = x + 14, ry + 12 gfx.drawstr(clip(it.name, w - 200))
		local open = reaper.TrackFX_GetOpen(tr, it.idx)
		if button(open and TR("Fermer", "Close") or TR("Ouvrir", "Open"), x + w - 130, ry + 7, 120, 30, false) then
			reaper.TrackFX_Show(tr, it.idx, open and 2 or 3)
		end
	end
end
local function saveSounds()
	local tr = playerTrack()
	local insts = playerInstruments()
	P.presets = {}
	for _, it in ipairs(insts) do
		for _, o in ipairs(insts) do reaper.TrackFX_SetEnabled(tr, o.idx, o.idx == it.idx) end
		local f = safeName(it.name) .. ".chunk"
		SaveTheChunk(f)
		P.presets[#P.presets + 1] = f
		reaper.TrackFX_Show(tr, it.idx, 2)
	end
	for k, it in ipairs(insts) do reaper.TrackFX_SetEnabled(tr, it.idx, k == 1) end
	local g = StageSets.Grid()
	local have = {}
	for _, f in ipairs(g) do have[f] = true end
	for _, f in ipairs(P.presets) do if not have[f] then g[#g + 1] = f end end
	StageSets.SaveGrid(g)
	stateSet(2)
	P.page = 3
end

-- 3. Morceau ---------------------------------------------------------------------------------
local function pageSong(x, y, w, bottom)
	if not P.recents then P.recents = recentProjects() P.pick = (#P.recents > 0) and 1 or 0 end
	y = title(TR("Un morceau pour commencer", "A song to start with"),
		TR("CC en fait une copie à côté de votre Player : l'original n'est jamais modifié.",
		   "CC copies it next to your Player: the original is never changed."), x, y, w)
	local rowH = 40
	local maxRows = math.floor((bottom - y - 50) / rowH) - 1
	local items = {}
	for i = 1, math.min(#P.recents, maxRows) do items[#items + 1] = { k = i, t = P.recents[i].name, s = P.recents[i].dir } end
	items[#items + 1] = { k = 0, t = TR("Morceau d'exemple", "Demo song"),
		s = TR("créé pour vous : accords, régions Intro, Couplet, Refrain", "made for you: chords, Intro, Verse, Chorus regions") }
	for i, it in ipairs(items) do
		local ry = y + (i - 1) * rowH
		if hot(x, ry, w, rowH) then col(C.hover) gfx.rect(x, ry, w, rowH, 1) end
		radio(x + 8, ry + 11, P.pick == it.k)
		font(15) col(C.text) gfx.x, gfx.y = x + 38, ry + 3 gfx.drawstr(clip(it.t, w - 50))
		font(12) col(C.sub) gfx.x, gfx.y = x + 38, ry + 22 gfx.drawstr(clip(it.s, w - 50))
		if hit(x, ry, w, rowH) then P.pick = it.k end
	end
	local cy = y + #items * rowH + 8
	if P.pick ~= 0 then
		checkbox(x + 8, cy, P.wantRegion)
		font(13) col(C.text) gfx.x, gfx.y = x + 36, cy + 1
		gfx.drawstr(TR("S'il n'a pas de régions : une région pour tout le morceau", "If it has no regions: one region for the whole song"))
		if hit(x, cy - 4, w, 26) then P.wantRegion = not P.wantRegion end
	end
end
local function startSong()
	if P.pick == 0 then
		P.busyText = TR("Création du morceau d'exemple…", "Creating the demo song…")
		P.busy = "demo"
		return
	end
	local r = P.recents[P.pick]
	local dest = freeDir(r.name)
	P.song, P.songPath = r.name, dest .. "\\" .. r.name .. ".rpp"
	P.busyText = TR("Copie de « ", "Copying \"") .. r.name .. TR(" »…", "\"…")
	if rppCount(r.dir) == 1 then
		-- tout le dossier (audio compris), en tâche cachée
		local done = tmpDir() .. "\\firststeps-copy.done"
		os.remove(done)
		local bat = tmpDir() .. "\\firststeps-copy.bat"
		writeAll(bat, "@echo off\r\nchcp 65001 >nul\r\n"
			.. 'robocopy "' .. r.dir .. '" "' .. dest .. '" /E /XF *.rpp-bak *.RPP-UNDO /R:1 /W:1 /NFL /NDL /NJH /NJS /NP >nul\r\n'
			.. 'echo ok> "' .. done .. '"\r\n')
		runHidden(bat)
		P.copyDone, P.copyT = done, reaper.time_precise()
		P.busy = "copy"
	else
		-- dossier partagé par plusieurs projets : copie du projet seul (ses fichiers audio restent où ils sont)
		reaper.RecursiveCreateDirectory(dest, 0)
		inNewTab(r.path, function() reaper.Main_SaveProjectEx(0, P.songPath, 0) end)
		P.busy = "region"
	end
end
local function stepSong()
	if P.busy == "demo" then
		local path, name = makeDemo()
		if not path then P.err = TR("Le morceau d'exemple n'a pas pu être créé.", "The demo song could not be created.") P.busy = nil return end
		P.song, P.songPath = name, path
		P.busy = "linked"
	elseif P.busy == "copy" then
		if not reaper.file_exists(P.copyDone) then
			if reaper.time_precise() - P.copyT > 600 then P.err = TR("La copie prend trop de temps.", "The copy is taking too long.") P.busy = nil end
			return
		end
		os.remove(P.copyDone)
		P.busy = "region"
	elseif P.busy == "region" then
		if not reaper.file_exists(P.songPath) then
			P.err = TR("La copie du morceau a échoué.", "Copying the song failed.") P.busy = nil return
		end
		if P.wantRegion then ensureRegion(P.songPath, P.song) end
		P.busy = "linked"
	elseif P.busy == "linked" then
		stateSet(3)
		P.busy, P.page = nil, 4
	end
end

-- 4. Concert ---------------------------------------------------------------------------------
local function makeSetlist()
	local tr = playerTrack()
	local insts = playerInstruments()
	for k, it in ipairs(insts) do reaper.TrackFX_SetEnabled(tr, it.idx, k == 1) end
	local files = {}
	if P.song then
		local f = safeName(P.song) .. ".chunk"
		SaveTheChunk(f)
		if LiveSet and LiveSet.Link then LiveSet.Link(P.song, f) end
		files[1] = f
		local g = StageSets.Grid()
		local have = false
		for _, x in ipairs(g) do if x == f then have = true end end
		if not have then g[#g + 1] = f StageSets.SaveGrid(g) end
	else
		files = StageSets.Grid()
	end
	local list, found = StageSets.Concerts(), false
	for _, c in ipairs(list) do if c.name == SETLIST then c.files = files found = true end end
	if not found then list[#list + 1] = { name = SETLIST, files = files } end
	StageSets.SaveConcerts(list)
	StageIni.Set("CC", "setlist", SETLIST)
	stateSet(4)
	local p = playerProj()
	if p then reaper.Main_SaveProject(p, false) end
end
local function pageConcert(x, y, w, bottom)
	if not P.made then makeSetlist() P.made = true end
	y = title(TR("Tout est prêt", "You're all set"),
		TR("Votre setlist « " .. SETLIST .. " » est créée" .. (P.song and (" avec « " .. P.song .. " ».") or "."),
		   "Your setlist \"" .. SETLIST .. "\" is ready" .. (P.song and (" with \"" .. P.song .. "\".") or ".")), x, y, w)
	local cards = {
		{ TR("Préparation", "Preparation"), TR("Votre grille de sons et vos setlists : touchez un son pour l'essayer, glissez-le dans une setlist, réglez vos morceaux.",
			"Your grid of sounds and your setlists: touch a sound to try it, drag it into a setlist, tune your songs.") },
		{ TR("Concert", "Concert"), TR("L'écran de scène : un toucher par morceau, le son et le morceau suivent. Tout est sombre et lisible de loin.",
			"The stage screen: one touch per song, the sound and the song follow. Dark and readable from afar.") },
	}
	for _, c in ipairs(cards) do
		font(14) local h = 40 + 19 * math.ceil(gfx.measurestr(c[2]) / (w - 40))
		col(C.tint) fillRound(x, y, w, h, 10)
		font(16, true) col(C.blue) gfx.x, gfx.y = x + 16, y + 10 gfx.drawstr(c[1])
		font(14) col(C.text) wrap(c[2], x + 16, y + 34, w - 32, 19)
		y = y + h + 12
	end
end

---------------------------------------------------------------------------------------------------
-- Fenêtre
---------------------------------------------------------------------------------------------------
local function finish(mode)
	if mode == "concert" then
		reaper.DeleteExtState("StageLive", "WantPrep", false)
		reaper.SetExtState("StageLive", "GoConcert", "1", false)
	elseif mode == "prep" then
		reaper.SetExtState("StageLive", "WantPrep", tostring(reaper.time_precise()), false)
	end
	P.finished = true
end

local function draw()
	col(C.bg) gfx.rect(0, 0, gfx.w, gfx.h, 1)
	local x, w = 24, gfx.w - 48
	local y = header(20, x, w)
	local bottom = gfx.h - 22 - 46 - (P.err and 30 or 0)
	if P.page == 1 then pageInstruments(x, y, w, bottom)
	elseif P.page == 2 then pageSounds(x, y, w, bottom)
	elseif P.page == 3 then pageSong(x, y, w, bottom)
	else pageConcert(x, y, w, bottom) end
	if P.err then font(13) col({ .70, .18, .18 }) gfx.x, gfx.y = x, gfx.h - 22 - 46 - 24 gfx.drawstr(clip(P.err, w)) end
	-- pied : action en cours, ou boutons
	local by = gfx.h - 22 - 44
	if P.busy then
		col(C.tint) fillRound(x, by, w, 44, 8)
		font(15, true) col(C.blue) local t = P.busyText or "…" local tw, th = gfx.measurestr(t)
		gfx.x, gfx.y = x + (w - tw) / 2, by + (44 - th) / 2 gfx.drawstr(t)
		return
	end
	local later = TR("Plus tard", "Later")
	if P.page < 4 then
		if button(P.page == 1 and TR("Passer", "Skip") or later, x, by, 120, 44, false) then
			if P.page == 1 then stateSet(1) P.page = 2 else finish(nil) end
		end
	end
	if P.page == 1 then
		local n = 0 for _, e in ipairs(P.insts or {}) do if e.on then n = n + 1 end end
		local lab = n == 0 and TR("Continuer avec ReaSynth", "Continue with ReaSynth")
			or (n == 1 and TR("Ajouter 1 instrument", "Add 1 instrument") or TR("Ajouter " .. n .. " instruments", "Add " .. n .. " instruments"))
		if button(lab, x + w - 260, by, 260, 44, true) then P.err = nil addInstruments() end
	elseif P.page == 2 then
		if button(TR("Continuer", "Continue"), x + w - 220, by, 220, 44, true) then P.err = nil saveSounds() end
	elseif P.page == 3 then
		if button(P.pick == 0 and TR("Créer l'exemple", "Create the demo") or TR("Copier ce morceau", "Copy this song"), x + w - 240, by, 240, 44, true) then
			P.err = nil startSong()
		end
	else
		if button(TR("Essayer le concert", "Try the concert"), x, by, 200, 44, false) then finish("concert") end
		if button(TR("Ouvrir la Préparation", "Open Preparation"), x + w - 240, by, 240, 44, true) then finish("prep") end
	end
end

local function keys(c)
	if P.page ~= 1 or P.busy then return end
	if c == 8 then P.search = P.search:sub(1, -2) P.scroll = 0 -- retour arrière (simple : lettres ASCII)
	elseif c == 27 then P.search = "" P.scroll = 0
	elseif c >= 32 and c < 127 then P.search = P.search .. string.char(c) P.scroll = 0
	end
end

local _, _, sw, sh = reaper.my_getViewport(0, 0, 0, 0, 0, 0, 0, 0, true)
gfx.init(TITLE, W, H, 0, math.floor((sw - W) / 2), math.floor((sh - H) / 4))
local function close()
	gfx.quit()
	StagePremiersPas = nil
	if CFG.onDone then CFG.onDone() end
end
local function loop()
	clicked = (gfx.mouse_cap & 1) == 0 and (mouseWas & 1) == 1
	if P.busy == "add" then stepAdd()
	elseif P.busy then stepSong() end
	draw()
	mouseWas = gfx.mouse_cap
	gfx.update()
	if P.finished then close() return end
	local c = gfx.getchar()
	if c < 0 then close() return end -- croix : on reprendra plus tard
	if c > 0 then keys(c) end
	reaper.defer(loop)
end
loop()
