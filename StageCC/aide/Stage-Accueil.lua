-- Stage-Accueil.lua (06/12/2026)
-- Accueil de CC pour un nouvel utilisateur : aucun Player ouvert ni connu sur ce PC, aucun morceau enregistré à l'écran.
-- Explique le rôle du Player et le crée en un toucher, sans aucun choix :
--   Documents\StageCC\Player\Player.rpp, une piste « Clavier » avec ReaSynth, tous les claviers MIDI, en écoute.
-- Lancé par CC (Stage-subs.lua, ShowLive) ; à la fin, CC s'ouvre sur ce Player (StageAccueil.onCreated).

local TITLE = "StageCC"
local W, H = 560, 470
local C = { bg = { 1, 1, 1 }, text = { .12, .12, .12 }, sub = { .42, .42, .42 }, muted = { .66, .66, .66 },
	blue = { 0x18 / 255, 0x5F / 255, 0xA5 / 255 }, tint = { .90, .94, .98 }, white = { 1, 1, 1 }, red = { .70, .18, .18 } }
local function col(c, a) gfx.set(c[1], c[2], c[3], a or 1) end
local function font(sz, bold) gfx.setfont(1, "Segoe UI", sz, bold and string.byte("b") or 0) end
local function fillRound(x, y, w, h, r)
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

-- (06/12/2026) textes bilingues : TR(fr, en) vient de Stage-subs.lua (langue de Windows)
local POINTS = {
	{ TR("Le Player, c'est votre instrument", "The Player is your instrument"),
	  TR("Un projet REAPER avec une seule piste : celle de votre clavier. C'est sur lui que vous jouez, en répétition comme en concert.",
	     "A REAPER project with a single track: your keyboard's. This is what you play, in rehearsal as on stage.") },
	{ TR("Vos sons y deviennent des presets", "Your sounds become presets"),
	  TR("Chaque réglage de votre instrument s'enregistre en preset, que vous rappelez d'un toucher. Vous les rangez en setlists pour vos concerts.",
	     "Each setting of your instrument is saved as a preset you recall with one touch. You arrange them in setlists for your gigs.") },
	{ TR("Vos morceaux à côté", "Your songs alongside"),
	  TR("StageCC les retrouve et vous les fait écouter pendant que vous jouez.", "StageCC finds them and plays them back while you play.") },
}

local function playerPath()
	local home = os.getenv("USERPROFILE") or os.getenv("HOME") or reaper.GetResourcePath()
	return home .. "\\Documents\\StageCC\\Player", home .. "\\Documents\\StageCC\\Player\\Player.rpp"
end

-- création (ou ouverture, s'il existe déjà) du Player, dans un nouvel onglet : le projet affiché n'est pas touché
local function createPlayer()
	local dir, path = playerPath()
	reaper.RecursiveCreateDirectory(dir, 0)
	-- projet affiché vide et non enregistré (cas du débutant) : il devient le Player ; sinon nouvel onglet
	local empty = reaper.GetProjectName(0) == "" and reaper.CountTracks(0) == 0 and reaper.CountMediaItems(0) == 0
	if not empty then reaper.Main_OnCommand(41929, 0) end
	if reaper.file_exists(path) then
		reaper.Main_openProject("noprompt:" .. path)
	else
		if not reaper.Main_SaveProjectEx then
			return false, TR("Cette version de REAPER est trop ancienne pour créer le Player (REAPER 6.x ou plus récent nécessaire).",
				"This REAPER version is too old to create the Player (REAPER 6.x or newer required).")
		end
		reaper.Undo_BeginBlock()
		reaper.InsertTrackAtIndex(0, true)
		local tr = reaper.GetTrack(0, 0)
		reaper.GetSetMediaTrackInfo_String(tr, "P_NAME", TR("Clavier", "Keyboard"), true)
		reaper.TrackFX_AddByName(tr, "ReaSynth", false, -1)
		reaper.SetMediaTrackInfo_Value(tr, "I_RECINPUT", 4096 + (63 << 5)) -- MIDI : tous les claviers, tous les canaux
		reaper.SetMediaTrackInfo_Value(tr, "I_RECMODE", 2) -- enregistrement : aucun (on joue, on n'enregistre pas)
		reaper.SetMediaTrackInfo_Value(tr, "I_RECMON", 1) -- écoute de l'entrée
		reaper.SetMediaTrackInfo_Value(tr, "I_RECARM", 1) -- armée : le clavier joue tout de suite
		reaper.Undo_EndBlock(TR("Création du Player", "Create Player"), -1)
		reaper.Main_SaveProjectEx(0, path, 0)
		-- Main_SaveProjectEx enregistre une copie : le projet affiché resterait « non enregistré » et CC rouvrirait
		-- le Player dans un 2e onglet. On rouvre donc Player.rpp à la place, dans ce même onglet.
		reaper.Main_openProject("noprompt:" .. path)
	end
	if StageRememberPlayer then StageRememberPlayer(path) end
	reaper.SetExtState("StageLive", "WantPrep", tostring(reaper.time_precise()), false) -- CC arrive en Préparation
	return true
end

local mouseWas, err, done, doneAt = 0, nil, false, nil
local function draw()
	col(C.bg) gfx.rect(0, 0, gfx.w, gfx.h, 1)
	local x, y, w = 24, 22, gfx.w - 48
	-- en-tête
	col(C.blue) fillRound(x, y, 44, 44, 10)
	col(C.white) font(22, true) local s = "CC" local sw, sh = gfx.measurestr(s)
	gfx.x, gfx.y = x + (44 - sw) / 2, y + (44 - sh) / 2 gfx.drawstr(s)
	font(19, true) col(C.text) gfx.x, gfx.y = x + 58, y + 2 gfx.drawstr(TR("Bienvenue dans StageCC", "Welcome to StageCC"))
	font(14) col(C.sub) gfx.x, gfx.y = x + 58, y + 26 gfx.drawstr(TR("Pour commencer, StageCC a besoin de votre Player", "To get started, StageCC needs your Player"))
	y = y + 66
	-- les trois points
	for i, p in ipairs(POINTS) do
		col(C.tint) fillRound(x, y, 32, 32, 8)
		col(C.blue) font(15, true) local n = tostring(i) local nw, nh = gfx.measurestr(n)
		gfx.x, gfx.y = x + (32 - nw) / 2, y + (32 - nh) / 2 gfx.drawstr(n)
		font(15, true) col(C.text) gfx.x, gfx.y = x + 46, y gfx.drawstr(p[1])
		font(14) col(C.sub) y = wrap(p[2], x + 46, y + 22, w - 46, 19) + 12
	end
	y = math.max(y + 8, gfx.h - 22 - 56 - (err and 50 or 0))
	if err then
		font(14) col(C.red) y = wrap(err, x, y, w, 19) + 8
	end
	-- bouton unique (56 px : tactile)
	local bx, by, bw, bh = x, gfx.h - 22 - 56, w, 56
	local hot = gfx.mouse_x >= bx and gfx.mouse_x < bx + bw and gfx.mouse_y >= by and gfx.mouse_y < by + bh
	col(C.blue, hot and .88 or 1) fillRound(bx, by, bw, bh, 10)
	col(C.white) font(17, true) local label = TR("+  Créer mon Player", "+  Create my Player") local lw, lh = gfx.measurestr(label)
	gfx.x, gfx.y = bx + (bw - lw) / 2, by + (bh - lh) / 2 gfx.drawstr(label)
	if not doneAt and hot and (gfx.mouse_cap & 1) == 0 and (mouseWas & 1) == 1 then
		local ok, msg = createPlayer()
		if ok then doneAt = reaper.time_precise() else err = msg end
	end
	-- (06/12/2026) confirmation visible avant l'ouverture de CC
	if doneAt then
		col(C.bg) gfx.rect(bx, by, bw, bh, 1)
		col(C.tint) fillRound(bx, by, bw, bh, 10)
		col(C.blue) font(17, true) local t = TR("Player créé  ·  Premiers pas…", "Player created  ·  First steps…") local tw, th = gfx.measurestr(t)
		gfx.x, gfx.y = bx + (bw - tw) / 2, by + (bh - th) / 2 gfx.drawstr(t)
		if reaper.time_precise() - doneAt > 1.8 then done = true end
	end
	mouseWas = gfx.mouse_cap
end

local _, _, sw, sh = reaper.my_getViewport(0, 0, 0, 0, 0, 0, 0, 0, true)
gfx.init(TITLE, W, H, 0, math.floor((sw - W) / 2), math.floor((sh - H) / 3))
local function loop()
	draw()
	gfx.update()
	if done then
		gfx.quit()
		local function openCC()
			if StageAccueil and StageAccueil.onCreated then StageAccueil.onCreated() end
			-- CC installe ses outils sur le Player (vu-mètre du Master…) : le Player est enregistré ensuite,
			-- pour qu'aucune question « enregistrer ? » n'apparaisse en quittant
			local t0 = reaper.time_precise()
			local function saveLater()
				if reaper.time_precise() - t0 < 3 then reaper.defer(saveLater) return end
				local _, fn = reaper.EnumProjects(-1)
				if (fn or ""):lower():match("player%.rpp$") then reaper.Main_SaveProject(0, false) end
			end
			reaper.defer(saveLater)
		end
		-- (06/12/2026) Premiers pas (instruments, sons, morceau, setlist), puis CC
		local pp = StageDir() .. "aide/Stage-PremiersPas.lua"
		if reaper.file_exists(pp) then
			StagePremiersPas = { onDone = openCC }
			dofile(pp)
		else
			openCC()
		end
		return
	end
	if gfx.getchar() < 0 then gfx.quit() return end
	reaper.defer(loop)
end
loop()
