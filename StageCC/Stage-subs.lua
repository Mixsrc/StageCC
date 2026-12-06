-- Définition des couleurs
local blanc 		=  {1,     1,   1, 1}
local noir 			=  {0,     0,   0, 1}
local gris_blanc 	=  {0.7, 0.7, 0.7, 1}
local gris_clair 	=  {0.6, 0.6, 0.6, 1}
local gris 			=  {0.4, 0.4, 0.4, 1}
local gris_moyen 	=  {0.3, 0.3, 0.3, 1}
local gris_fonce 	=  {0.2, 0.2, 0.2, 1}
local vert 			=  {0.1, 0.6, 0.1, 1}
local vert_clair 	=  {0.4, 0.7, 0.4, 1}
local bleu_blanc	=  {0.95, 0.95, 0.98, 1}
local bleu_lumineux =  {0.81, 0.87, 0.94, 1}
local bleu_clair 	=  {0.4, 0.6, 0.8, 1}
local bleu		 	=  {0.3, 0.3, 0.9, 1}
local bleu_moyen 	=  {0.25, 0.25, 0.95, 1}
local bleu_fonce 	=  {0.2, 0.2,   1, 1}
local violet	 	=  {0.5, 0.5, 0.9, 1}
local jaune_clair 	=  {0.7, 0.7, 0.4, 1}
local rouge			=  {  1,   0,   0, 1}
local rouge_fonce	=  {0.6,   0,   0, 1}
local rouge_clair 	=  {0.7, 0.4, 0.4, 1}
local rose 			=  {0.8, 0.5, 0.5, 1}

-- Definition des boutons
local ButBgDefault 	= bleu_clair
local ButHighlight 	= rouge_clair
local ButTxtCol 	= {1, 1, 1, 1}  -- couleur du texte (remplie par le thème)
local WdwBgDefault 	= gris_blanc --gris_blanc
local BotBtnWidth 	= 100
local BotBtnHeight 	= 40

------------------------------------------------------------------------------------------------
-- THÈMES (style YC Studio) : les couleurs ci-dessus sont remplies par le thème choisi
-- et mises à jour en direct quand on change de thème (script Stage-Theme.lua).
------------------------------------------------------------------------------------------------
-- ===== Début de l'ancien Stage-theme.lua (intégré) =====
Theme = (function()
-- Stage-theme.lua
-- Thèmes de couleurs de Stage : Tokyo Night, Gruvbox, Forêt, Océan, Nuit, Minuit, Reaper.
-- Le thème choisi est mémorisé (ExtState "Stage_Theme") et toutes les fenêtres
-- Stage ouvertes l'appliquent en direct.

local Theme = {}

-- Version de Stage (dossiers C:\ReaperDev\« NNN - date - sujet ») : à monter à chaque nouvelle version
STAGE_VERSION = "001"
-- dossier de la version en cours sur le PC de développement (nil ailleurs, ex. GalaxyPro)
function StageDevDir()
	local root, best = "C:\\ReaperDev", nil
	local i = 0
	while true do
		local d = reaper.EnumerateSubdirectories(root, i)
		if not d then break end
		if d:match("^%d%d%d %- ") and (not best or d > best) then best = d end
		i = i + 1
	end
	return best and (root .. "\\" .. best) or nil
end

Theme.font = "Segoe UI"
Theme.order = { "tokyo", "gruvbox", "foret", "ocean", "scene", "minuit", "reaper" }
Theme.labels = {
	ocean   = "Océan",
	scene   = "Nuit",
	minuit  = "Minuit",
	reaper  = "Reaper (couleurs du thème REAPER)",
	tokyo   = "Tokyo Night",
	gruvbox = "Gruvbox",
	foret   = "Forêt",
}

-- Palettes (mêmes valeurs que YC Studio)
local P = {
	-- 26/11/2026 : palettes choisies sur maquette (Tokyo Night, Gruvbox, Forêt).
	-- Elles colorent les régions par type (intro, couplet, refrain, pont, outro, sans nom) :
	-- couleurs douces pour les régions, une seule couleur franche pour la région en cours.
	-- regions[type] = { fond, texte } ; cur = région en cours.
	tokyo = { -- « Tokyo Night » : bleu nuit, néons doux
		dark = true,
		bg = "1a1b26", bg2 = "1d1e2b", panel = "24283b", panel2 = "2a2f45",
		line = "2f334d", line2 = "3b4261", text = "c0caf5", muted = "a9b1d6", dim = "787c99",
		accent = "7aa2f7", accent2 = "8fb3fa", amber = "e0af68", ok = "9ece6a", blue = "7aa2f7",
		hover = "2f3550",
		tints = { "3d59a1", "7a5cb8", "b8683a", "2e7d8c", "5c7f3a", "a8435a", "4f5b8a", "8a6a3a" },
		regions = {
			intro = { "24283b", "a9b1d6" }, couplet = { "1f3330", "9ece6a" }, refrain = { "3a3322", "e0af68" },
			pont = { "3a2230", "f7768e" }, noname = { "1f2030", "565f89" }, cur = { "7aa2f7", "1a1b26" },
		},
	},
	gruvbox = { -- « Gruvbox » : chaud et rétro, tons terre et ambre
		dark = true,
		bg = "282828", bg2 = "2e2c2b", panel = "3c3836", panel2 = "45403d",
		line = "504945", line2 = "665c54", text = "ebdbb2", muted = "d5c4a1", dim = "a89984",
		accent = "d65d0e", accent2 = "fe8019", amber = "fabd2f", ok = "98971a", blue = "458588",
		hover = "504945",
		tints = { "a84a2a", "3f7a7c", "7a7d1e", "b07a1a", "8a4a72", "4a7a5a", "a0352c", "6f6458" },
		regions = {
			intro = { "3c3836", "d5c4a1" }, couplet = { "3b4a2c", "b8bb26" }, refrain = { "4a3e1e", "fabd2f" },
			pont = { "4a2a26", "fb4934" }, noname = { "32302f", "7c6f64" }, cur = { "fabd2f", "282828" },
		},
	},
	foret = { -- « Forêt » : vert sapin profond et tons bois
		dark = true,
		bg = "1c2520", bg2 = "202a24", panel = "26322b", panel2 = "2d3a32",
		line = "344238", line2 = "46564b", text = "e4e8df", muted = "c3cdbf", dim = "8fa095",
		accent = "b9744f", accent2 = "c98a66", amber = "e8c77a", ok = "6a9a45", blue = "4e8c7a",
		hover = "344238",
		tints = { "9a5a3c", "3f7f70", "5f7f3a", "a8803a", "6f5a8f", "3d6f80", "9a4a46", "5e6b5a" },
		regions = {
			intro = { "2c3830", "c3cdbf" }, couplet = { "2e4632", "a8d5a0" }, refrain = { "4a4026", "e8c77a" },
			pont = { "4a2e2a", "e89a8a" }, noname = { "222c26", "64756a" }, cur = { "e8c77a", "1c2520" },
		},
	},
	reaper = { dark = true }, -- calculé à la volée (Theme.reaperPalette)
	ocean = {
		dark = true,
		bg = "102538", bg2 = "16324d", panel = "1b3b5a", panel2 = "214566",
		line = "2b5274", line2 = "376186", text = "e8f2fa", muted = "a3bfd6", dim = "6f8ea9",
		accent = "3ab0e8", accent2 = "5cc3f2", amber = "f2b441", ok = "46d19a", blue = "3ab0e8",
		hover = "2a5378",
	},
	scene = { -- « Nuit » (clé "scene" gardée pour le réglage mémorisé)
		-- 26/11/2026 : dans le style d'OxyOTT : ardoise bleutée, un seul accent bleu électrique,
		-- texte blanc cassé, teintes en camaïeu de bleus-gris (plus de couleurs franches)
		dark = true,
		bg = "1b1f25", bg2 = "21252c", panel = "272c34", panel2 = "2e343d",
		line = "363d47", line2 = "4b5461", text = "e8ecf1", muted = "b3bbc6", dim = "7d8693",
		accent = "2f9cec", accent2 = "4dadf2", amber = "e9a93c", ok = "2f9cec", blue = "2f9cec",
		hover = "353c46",
		tints = { "28527a", "2f6390", "354d68", "3a4656", "2a6584", "414f70", "2c4a6e", "37617e" },
	},
	minuit = { -- « Minuit » : bleu nuit profond, néons doux
		dark = true,
		-- fond éclairci le 25/11/2026 (le noir-bleu faisait trop de contraste avec les boutons)
		bg = "171e36", bg2 = "1b223b", panel = "202746", panel2 = "252d4e",
		line = "2f375f", line2 = "3b4672", text = "eef2ff", muted = "c0c9ea", dim = "8e9cc4",
		-- accord du 25/11/2026 : bleus et violets de nuit (couleurs voisines) + un seul accent chaud,
		-- l'or « clair de lune » (complémentaire du bleu nuit) ; plus de rose ni de brun qui juraient
		-- « actif » (ok) en bleu ciel plutôt qu'en vert : le vert jurait avec le bleu-violet de la nuit
		-- boutons atténués (à mi-chemin du fond) le 25/11/2026
		-- ensemble assombri de 22 % (fond, panneaux, boutons) le 25/11/2026
		-- snapshots encore adoucis (bleu de sélection et teintes proches du fond)
		accent = "f2c14e", accent2 = "f7d070", amber = "f0a24a", ok = "33567d", blue = "2a3e6f",
		hover = "2c345f",
		tints = { "27325a", "223859", "3c3a44", "2d2e5a", "243455", "353057", "2a3252", "30355e" }, -- sans vert
	},
}
Theme.palettes = P

local function hex(h)
	return {
		tonumber(h:sub(1, 2), 16) / 255,
		tonumber(h:sub(3, 4), 16) / 255,
		tonumber(h:sub(5, 6), 16) / 255,
		1,
	}
end

function Theme.mix(a, b, t)
	return {
		a[1] + (b[1] - a[1]) * t,
		a[2] + (b[2] - a[2]) * t,
		a[3] + (b[3] - a[3]) * t,
		1,
	}
end

function Theme.lum(c)
	local function lin(v)
		if v <= 0.03928 then return v / 12.92 end
		return ((v + 0.055) / 1.055) ^ 2.4
	end
	return 0.2126 * lin(c[1]) + 0.7152 * lin(c[2]) + 0.0722 * lin(c[3])
end

-- Couleur de texte lisible sur un fond donné (table {r,g,b} ou couleur native)
function Theme.textOn(bg)
	if type(bg) ~= "table" then
		local n = math.floor(bg or 0)
		bg = { (n & 0xFF) / 255, ((n >> 8) & 0xFF) / 255, ((n >> 16) & 0xFF) / 255 }
	end
	local C = Theme.C
	local L = Theme.lum(bg)
	-- Contraste avec le texte sombre et avec le blanc : on garde le meilleur
	local dark = C.darkText
	local cd = (L + 0.05) / (Theme.lum(dark) + 0.05)
	local cw = 1.05 / (L + 0.05)
	if cw >= 2.6 then return C.white end -- blanc dès qu'il est bien lisible (boutons colorés, sélection)
	return (cd >= cw) and dark or C.white
end

-- Couleur native (pour gfx.clear)
function Theme.native(c)
	local r = math.floor(c[1] * 255 + 0.5)
	local g = math.floor(c[2] * 255 + 0.5)
	local b = math.floor(c[3] * 255 + 0.5)
	return r + (g << 8) + (b << 16)
end

-- Rôles dérivés d'une palette
-- Thème "Reaper" : palette calculée à partir des couleurs du thème REAPER en cours
local function toHex(c)
	return string.format("%02x%02x%02x", math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5))
end

local function reaperColor(key)
	if not reaper.GetThemeColor then return nil end
	local v = reaper.GetThemeColor(key, 0)
	if not v or v < 0 then return nil end
	local r, g, b = reaper.ColorFromNative(v)
	if not (r and g and b) then return nil end
	return { r / 255, g / 255, b / 255, 1 }
end

local function saturation(c)
	local mx, mn = math.max(c[1], c[2], c[3]), math.min(c[1], c[2], c[3])
	if mx == 0 then return 0 end
	return (mx - mn) / mx
end

function Theme.reaperPalette()
	local bg = reaperColor("col_main_bg2") or reaperColor("col_main_bg") or reaperColor("col_tr1_bg") or hex("2b2b2b")
	local L = Theme.lum(bg)
	local dark = L < 0.35
	local text = reaperColor("col_main_text2") or reaperColor("col_main_text")
	-- texte peu lisible sur ce fond : on prend blanc ou presque noir
	if not text or math.abs(Theme.lum(text) - L) < 0.25 then
		text = dark and hex("f2f2f2") or hex("1f1a17")
	end
	-- accent : première couleur bien colorée du thème REAPER
	local accent
	for _, key in ipairs({ "toolbararmed_color", "col_toolbar_text_on", "genlist_selbg", "col_seltrack", "playcursor_color" }) do
		local c = reaperColor(key)
		if c and saturation(c) > 0.3 and math.abs(Theme.lum(c) - L) > 0.08 then accent = c break end
	end
	accent = accent or hex(dark and "ff3b2f" or "e5392b")
	local m = Theme.mix
	local panel = dark and m(bg, text, 0.06) or m(bg, { 1, 1, 1 }, 0.7)
	return {
		dark = dark,
		bg = toHex(bg), bg2 = toHex(m(bg, text, 0.03)),
		panel = toHex(panel), panel2 = toHex(m(bg, text, dark and 0.11 or 0.05)),
		line = toHex(m(bg, text, 0.16)), line2 = toHex(m(bg, text, 0.26)),
		text = toHex(text), muted = toHex(m(text, bg, 0.35)), dim = toHex(m(text, bg, 0.55)),
		accent = toHex(accent), accent2 = toHex(m(accent, { 1, 1, 1 }, 0.2)),
		amber = dark and "f2b441" or "d98a14", ok = dark and "3ddc84" or "1fa463", blue = dark and "4da3ff" or "2b7de9",
		hover = toHex(m(bg, text, 0.14)),
	}
end

local function build(name)
	local p = P[name] or P.tokyo
	if name == "reaper" then p = Theme.reaperPalette() end
	local C = {}
	for k, v in pairs(p) do
		if type(v) == "string" then C[k] = hex(v) end
	end
	C.white = { 1, 1, 1, 1 }
	C.onAccent = { 1, 1, 1, 1 }
	-- Texte sombre de référence (pour les fonds clairs, même en thème sombre)
	C.darkText = p.dark and hex("1c1a18") or C.text
	-- Fond des boutons : panneau clair en thème clair, un cran au-dessus en sombre
	C.btn = p.dark and C.panel2 or C.panel
	C.btnBorder = C.line2
	C.shadowA = p.dark and 0.35 or 0.10
	C.dark = p.dark
	if p.regions then
		C.regions = {}
		for k, v in pairs(p.regions) do C.regions[k] = { hex(v[1]), hex(v[2]) } end
	end
	return C
end

-- Type d'une région d'après son nom (intro, couplet, refrain, pont, outro, sans nom)
local function regionType(name)
	local n = (name or ""):lower()
	if n == "" or n:find("no name", 1, true) then return "noname" end
	if n:find("refrain") or n:find("chorus") then return "refrain" end
	if n:find("couplet") or n:find("verse") then return "couplet" end
	if n:find("pont") or n:find("bridge") or n:find("solo") then return "pont" end
	if n:find("outro") or n:find("coda") or n:find("fin") then return "outro" end
	return "intro" -- intro et autres : couleur neutre
end

-- Couleurs d'une région pour les thèmes qui colorent par type :
-- renvoie fond, texte (nil si le thème garde les couleurs de région REAPER)
function Theme.regionColors(name, current)
	local R = Theme.C and Theme.C.regions
	if not R or name == nil then return nil end
	local c = current and R.cur or R[regionType(name)] or R.intro
	if not c then return nil end
	return c[1], c[2]
end

Theme.current = nil
Theme.C = build("tokyo")
Theme.version = 0

-- Tables de couleurs du script à remplir quand le thème change
-- bindings[i] = { table = <couleur>, role = "accent" | function(C) ... }
local bindings = {}

function Theme.bind(colorTable, role)
	bindings[#bindings + 1] = { t = colorTable, role = role }
end

local function fill(t, c)
	t[1], t[2], t[3] = c[1], c[2], c[3]
	t[4] = t[4] or 1
end

-- Teintes partagées (mises à jour en place à chaque changement de thème)
Theme.tints = {}
for i = 1, 8 do Theme.tints[i] = { 1, 1, 1, 1 } end
local tintNext = 0

-- Couleur de bouton accordée au thème. Avec une clé (ex. chemin de fichier), la couleur
-- est toujours la même pour cette clé ; sans clé, les teintes se suivent.
function Theme.tint(key)
	local n = #Theme.tints
	if type(key) == "number" then -- rang du bouton : 1er = 1re teinte (rouge), 2e = bleu, 3e = vert…
		return Theme.tints[(math.floor(key) - 1) % n + 1]
	end
	if key then
		local h = 0
		for i = 1, #key do h = (h * 31 + key:byte(i)) % 1000003 end
		return Theme.tints[h % n + 1]
	end
	tintNext = tintNext % n + 1
	return Theme.tints[tintNext]
end

-- Adoucit une couleur vive (ex. couleur de région REAPER) pour qu'elle s'accorde au thème :
-- un peu désaturée, puis rapprochée du fond des boutons (clair) ou d'un gris moyen (sombre).
function Theme.soft(c)
	local C = Theme.C
	local g = 0.2126 * c[1] + 0.7152 * c[2] + 0.0722 * c[3]
	local d = Theme.mix(c, { g, g, g }, 0.15)
	if C.dark and math.max(c[1], c[2], c[3]) < 0.15 then d = C.dim end -- noir sur fond sombre : on passe en gris
	if C.dark then
		-- en sombre : on éclaircit vers le gris du texte pour que bleu foncé ou noir restent visibles
		return Theme.mix(Theme.mix(d, C.muted, 0.3), C.panel, 0.2)
	end
	-- les couleurs très claires (jaune, vert vif) sont un peu assombries pour garder du corps
	local lumi = 0.2126 * d[1] + 0.7152 * d[2] + 0.0722 * d[3]
	if lumi > 0.6 then d = Theme.mix(d, C.text, 0.12) end
	return Theme.mix(d, C.panel, 0.38)
end

-- Version "franche mais pas criarde" d'une couleur (barres de couleur des régions)
function Theme.vivid(c)
	local C = Theme.C
	local g = 0.2126 * c[1] + 0.7152 * c[2] + 0.0722 * c[3]
	local d = Theme.mix(c, { g, g, g }, 0.3)
	if C.dark and math.max(c[1], c[2], c[3]) < 0.15 then d = C.dim end
	if C.dark then return Theme.mix(d, C.text, 0.22) end
	return Theme.mix(d, C.text, 0.15)
end

-- Images à recharger quand le thème change : idx -> nom de fichier
local images = {}
-- bulles d'aide des boutons-icônes : texte selon le fichier de l'icône (toutes les fenêtres Stage) ;
-- une fenêtre peut préciser ou remplacer un texte avec Theme.setTips({ ["New.png"] = "…" })
Theme.TIPS = {
	["Video.png"] = "Vidéo du morceau", ["SnapShots.png"] = "Snapshots du morceau",
	["Metronome.png"] = "Métronome du morceau", ["CountIn.png"] = "Décompte de 2 mesures avant la lecture",
	["AutoRepeat.png"] = "Lecture en boucle", ["PlayStop.png"] = "Lecture / arrêt",
	["Play.png"] = "Lecture / arrêt", ["Quit.png"] = "Fermer",
	["All.png"] = "Tous les musiciens", ["NoOne.png"] = "Couper tous les musiciens",
	["Eye.png"] = "Afficher / masquer les pistes", ["QSave.png"] = "Enregistrer", ["Qsave.png"] = "Enregistrer",
	["New.png"] = "Nouveau", ["Delete.png"] = "Supprimer",
	["BarNew.png"] = "Nouveau preset", ["BarQSave.png"] = "Enregistrer le preset", ["BarDel.png"] = "Supprimer le preset",
	["BarClose.png"] = "Fermer ce morceau",
	["Instruments.png"] = "Choisir l'instrument", ["FxSettings.png"] = "Réglages de l'instrument",

	["Player.png"] = "Mode Player (presets)", ["Regions.png"] = "Vue Régions du morceau",
	["LiveSet.png"] = "Preset lié au morceau", ["LiveSetOff.png"] = "Preset lié au morceau",
	["TSelLeft.png"] = "Début de la sélection", ["TSelRight.png"] = "Fin de la sélection",
	["SnapPanel.png"] = "Panneau des pistes", ["SnapFold.png"] = "Replier les dossiers",
	["SnapUnfold.png"] = "Déplier les dossiers", ["SnapFilter.png"] = "Filtrer les pistes",
	["SnapEditor.png"] = "Ouvrir l'éditeur de snapshots",
}
function Theme.setTips(t) for k, v in pairs(t) do Theme.winTips = Theme.winTips or {} Theme.winTips[k] = v end end
function Theme.tipFor(img)
	local f = img and images[img]
	if not f then return nil end
	return (Theme.winTips and Theme.winTips[f]) or Theme.TIPS[f]
end

function Theme.dir()
	return (debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or "")
end

-- (05/12/2026) structure du dossier de Stage (dossier de ce fichier, où qu'il soit installé) :
--   Stage-*.lua, Stage-subs.lua, Stage.ini      à la racine
--   data\Presets\ (presets, ex-Chunks), data\Stage-Vide.rpp
--   icons\ (icônes des fenêtres, ex-Tools), tools\ (TapBeat…), temp\ (fichiers temporaires)
function StageDir() return Theme.dir() end
function StageDataDir() return Theme.dir() .. "data/" end
function StageChunksDir() return Theme.dir() .. "data/Presets/" end
function StageIconsDir() return Theme.dir() .. "icons/" end
-- (06/12/2026) icônes d'onglets choisies par l'utilisateur : Documents\StageCC\Icones\<nom>.png|jpg
-- (hors du dossier installé par ReaPack : une mise à jour ne les écrase jamais ; elles passent avant celles du paquet)
function StageUserIconsDir()
	local home = os.getenv("USERPROFILE") or os.getenv("HOME") or reaper.GetResourcePath()
	return home .. "\\Documents\\StageCC\\Icones\\"
end
-- (06/12/2026) LANGUE DU GUIDAGE : anglais par défaut, français si Windows est en français (lu une fois, mémorisé
-- dans l'ExtState « Stage/Lang » ; le mettre à "fr" ou "en" à la main force la langue). TR(fr, en) choisit le texte.
-- Seul le guidage (accueil, Premiers pas, messages d'aide) est bilingue ; le reste de CC est en français.
function StageLang()
	if StageLangCache then return StageLangCache end
	local v = reaper.GetExtState("Stage", "Lang")
	if v ~= "fr" and v ~= "en" then
		v = "en"
		if reaper.GetOS():match("Win") then
			local out = reaper.ExecProcess('reg query "HKCU\\Control Panel\\International" /v LocaleName', 3000) or ""
			if out:match("LocaleName%s+REG_SZ%s+fr") then v = "fr" end
		elseif (os.getenv("LANG") or ""):match("^fr") then
			v = "fr"
		end
		reaper.SetExtState("Stage", "Lang", v, true)
	end
	StageLangCache = v
	return v
end
function TR(fr, en) return StageLang() == "fr" and fr or en end
-- nom de fichier sans caractère interdit par Windows
function StageIconFileName(name) return ((name or ""):gsub('[\\/:%*%?"<>|]', "_")) end
function StageTempDir()
	local d = Theme.dir() .. "temp"
	reaper.RecursiveCreateDirectory(d, 0)
	return (d:gsub("/", "\\"))
end
-- (06/12/2026) dossier de Stage relatif au dossier de ressources de REAPER (ex. « Scripts\Stage », « Scripts\StageCC ») :
-- Stage peut être installé ailleurs que dans Scripts\Stage (ReaPack)
function StageRelDir()
	local rp = (reaper.GetResourcePath():gsub("/", "\\"):gsub("\\+$", ""))
	local d = (StageDir():gsub("/", "\\"):gsub("\\+$", ""))
	if d:sub(1, #rp + 1):lower() == (rp .. "\\"):lower() then return d:sub(#rp + 2) end
	return "Scripts\\Stage"
end
-- déplacement unique des anciens emplacements (Chunks, Stage-Vide.rpp, Tools) vers la nouvelle structure
do
	local function isDir(path) -- (dossier non vide : rien à déplacer sinon ; liste rafraîchie, REAPER la met en cache)
		reaper.EnumerateFiles(path, -1) reaper.EnumerateSubdirectories(path, -1)
		return reaper.EnumerateFiles(path, 0) ~= nil or reaper.EnumerateSubdirectories(path, 0) ~= nil
	end
	local function isFile(path) local f = io.open(path, "rb") if f then f:close() return true end return false end
	local function moveContent(src, dst, keep) -- fichier par fichier (keep(fn) : fichier laissé sur place)
		reaper.RecursiveCreateDirectory(dst, 0)
		local i = 0
		while true do
			local fn = reaper.EnumerateFiles(src, i)
			if not fn then break end
			if not (keep and keep(fn)) and not isFile(dst .. "/" .. fn) and os.rename(src .. "/" .. fn, dst .. "/" .. fn) then
				-- (déplacé : l'index ne bouge pas, la liste a raccourci)
			else i = i + 1 end
		end
		local j = 0
		while true do
			local sd = reaper.EnumerateSubdirectories(src, j)
			if not sd then break end
			if isDir(dst .. "/" .. sd) then moveContent(src .. "/" .. sd, dst .. "/" .. sd) j = j + 1
			elseif not os.rename(src .. "/" .. sd, dst .. "/" .. sd) then j = j + 1 end
		end
	end
	local d = Theme.dir()
	if d ~= "" then
		local ok = pcall(function()
			-- presets : Chunks puis data\Chunks -> data\Presets (06/12/2026)
			for _, old in ipairs({ "Chunks", "data/Chunks" }) do
				if isDir(d .. old) then
					reaper.RecursiveCreateDirectory(d .. "data", 0)
					if not isDir(d .. "data/Presets") and os.rename(d .. old, d .. "data/Presets") then
					else moveContent(d .. old, d .. "data/Presets") end
				end
			end
			if isFile(d .. "Stage-Vide.rpp") then
				reaper.RecursiveCreateDirectory(d .. "data", 0)
				if not isFile(d .. "data/Stage-Vide.rpp") then os.rename(d .. "Stage-Vide.rpp", d .. "data/Stage-Vide.rpp")
				else os.remove(d .. "Stage-Vide.rpp") end
			end
			-- icônes : Tools -> icons. Attention : sous Windows « Tools » et « tools » (TapBeat) sont le même
			-- dossier : on ne déplace que les icônes (jamais les .lua / .ini), et seulement s'il en reste
			if isFile(d .. "Tools/Quit.png") then
				moveContent(d .. "Tools", d .. "icons", function(fn) return fn:match("%.lua$") or fn:match("%.ini$") end)
			end
			-- (TapBeat parti par erreur avec les icônes au premier déménagement : remis dans tools)
			for _, fn in ipairs({ "TapBeat.lua", "TapBeat.ini" }) do
				if isFile(d .. "icons/" .. fn) then
					reaper.RecursiveCreateDirectory(d .. "tools", 0)
					if isFile(d .. "tools/" .. fn) then os.remove(d .. "icons/" .. fn)
					else os.rename(d .. "icons/" .. fn, d .. "tools/" .. fn) end
				end
			end
		end)
	end
end

local function exists(path)
	local f = io.open(path, "rb")
	if f then f:close() return true end
	return false
end

-- Chemin d'une image : version du thème si elle existe, sinon l'originale
function Theme.imgPath(file)
	local base = StageIconsDir()
	local themed = base .. "themes/" .. (Theme.current or "tokyo") .. "/" .. file
	if exists(themed) then return themed end
	if Theme.C and Theme.C.dark then -- thème sombre sans icônes propres : celles de Nuit
		local near = base .. "themes/scene/" .. file
		if exists(near) then return near end
	end
	return base .. file
end

-- Charge une image du thème dans le slot idx et la mémorise pour les changements de thème
function Theme.loadimg(idx, file)
	images[idx] = file
	return gfx.loadimg(idx, Theme.imgPath(file))
end

function Theme.apply(name)
	if not P[name] then name = "tokyo" end
	Theme.current = name
	Theme.C = build(name)
	for _, b in ipairs(bindings) do
		local c = type(b.role) == "function" and b.role(Theme.C) or Theme.C[b.role]
		if c then fill(b.t, c) end
	end
	-- Teintes douces pour les listes de boutons (presets, snapshots, fichiers récents…)
	local C = Theme.C
	-- Teintes de base : couleurs du thème, puis quelques teintes neutres d'appoint ;
	-- on écarte les doublons (certains thèmes ont la même couleur pour deux rôles).
	local cand = {
		C.accent, C.blue, C.ok, C.amber,
		Theme.mix(C.blue, C.accent, 0.5), Theme.mix(C.ok, C.blue, 0.5),
		Theme.mix(C.accent, C.amber, 0.5), hex("7b61c9"), hex("2a9d8f"), hex("d1497a"),
		hex("6a8caf"), C.muted,
	}
	local hues = {}
	for _, c in ipairs(cand) do
		local ok = true
		for _, h in ipairs(hues) do
			local d = math.abs(c[1] - h[1]) + math.abs(c[2] - h[2]) + math.abs(c[3] - h[3])
			if d < 0.25 then ok = false break end
		end
		if ok then hues[#hues + 1] = c end
		if #hues == #Theme.tints then break end
	end
	local k = C.dark and 0.62 or 0.62 -- part du fond : plus doux en clair, plus présent en sombre
	local own = P[name] and P[name].tints -- teintes propres au thème : utilisées telles quelles (couleurs franches)
	for i, t in ipairs(Theme.tints) do
		if own and own[i] then fill(t, hex(own[i]))
		else fill(t, Theme.mix(hues[i] or C.muted, C.panel, k)) end
	end
	for idx, file in pairs(images) do
		gfx.loadimg(idx, Theme.imgPath(file))
	end
	if gfx and gfx.w and gfx.w > 0 then
		gfx.clear = Theme.native(Theme.C.bg)
	end
	Theme.version = Theme.version + 1
end

local EXT = "Stage_Theme"

function Theme.saved()
	local n = reaper.GetExtState(EXT, "name")
	if P[n] then return n end
	return "tokyo"
end

function Theme.set(name)
	if not P[name] then return end
	reaper.SetExtState(EXT, "name", name, true)
	Theme.apply(name)
end

-- Style d'affichage (forme des boutons), indépendant des couleurs du thème
Theme.styleOrder = { "atelier", "scene", "epure" }
Theme.styleLabels = { atelier = "Cartes (Atelier)", scene = "Tuiles (Scène)", epure = "Épuré" }
Theme.style = "atelier"

function Theme.savedStyle()
	local s = reaper.GetExtState(EXT, "style")
	if Theme.styleLabels[s] then return s end
	return "atelier"
end

function Theme.setStyle(name)
	if not Theme.styleLabels[name] then return end
	reaper.SetExtState(EXT, "style", name, true)
	Theme.style = name
	Theme.version = Theme.version + 1
end

-- À appeler souvent : applique un thème ou un style choisi depuis une autre fenêtre Stage
local lastCheck = 0
function Theme.tick()
	local now = reaper.time_precise()
	if now - lastCheck < 0.3 then return end
	lastCheck = now
	local n = Theme.saved()
	if n ~= Theme.current then Theme.apply(n) end
	-- thème "Reaper" : on suit les changements de thème de REAPER (vérifié toutes les 2 s)
	if Theme.current == "reaper" and now - (Theme.lastReaperCheck or 0) > 2 then
		Theme.lastReaperCheck = now
		local sig = table.concat({ reaper.GetThemeColor("col_main_bg2", 0), reaper.GetThemeColor("col_main_text2", 0),
			reaper.GetThemeColor("genlist_selbg", 0), reaper.GetThemeColor("col_toolbar_text_on", 0) }, ",")
		if Theme.reaperSig and sig ~= Theme.reaperSig then Theme.apply("reaper") end
		Theme.reaperSig = sig
	end
	local st = Theme.savedStyle()
	if st ~= Theme.style then Theme.style = st; Theme.version = Theme.version + 1 end
end

-- Menu (clic droit) : style d'affichage puis thème de couleurs
function Theme.menu()
	local items = { "#Style d'affichage" }
	for _, n in ipairs(Theme.styleOrder) do
		items[#items + 1] = (n == Theme.style and "!" or "") .. Theme.styleLabels[n]
	end
	items[#items + 1] = "#Couleurs"
	local themeStart = #items
	for _, n in ipairs(Theme.order) do
		items[#items + 1] = (n == Theme.current and "!" or "") .. Theme.labels[n]
	end
	local winStart = #items + 1
	items[#items + 1] = "" -- séparateur
	items[#items + 1] = "Réglages de Stage…" -- (05/12/2026) fenêtre Réglages (script à part)
	local regIdx = #items
	items[#items + 1] = "#Stage version " .. STAGE_VERSION -- grisé : information seulement
	gfx.x, gfx.y = gfx.mouse_x, gfx.mouse_y
	local choice = gfx.showmenu(table.concat(items, "|"))
	if not choice or choice < 1 then return end
	if choice >= 2 and choice <= 1 + #Theme.styleOrder then
		Theme.setStyle(Theme.styleOrder[choice - 1])
	elseif choice > themeStart and choice < winStart then
		Theme.set(Theme.order[choice - themeStart])
	elseif choice == regIdx - 1 then -- (les séparateurs ne comptent pas dans les numéros de gfx.showmenu)
		local id = reaper.AddRemoveReaScript(true, 0, StageDir() .. "Stage-Reglages.lua", true)
		if id and id > 0 then reaper.Main_OnCommand(id, 0) end
	end
end

-- Boutons de la barre de titre (comme YC Studio) : chaque appui passe au suivant, en boucle
function Theme.cycleStyle()
	local o, cur = Theme.styleOrder, Theme.style
	local i = 1
	for k, n in ipairs(o) do if n == cur then i = k end end
	local n = o[i % #o + 1]
	Theme.setStyle(n)
	return Theme.styleLabels[n]
end

-- bouton Thème de la Main toolbar (Stage-Theme.lua) : thème suivant pour toutes les fenêtres Stage
function StageCycleTheme()
	Theme.cycleTheme()
	reaper.SetExtState(EXT, "flash", string.format("%.3f", reaper.time_precise() + 2.5) .. "|", false)
end

function Theme.cycleTheme()
	local o, cur = Theme.order, Theme.current
	local i = 1
	for k, n in ipairs(o) do if n == cur then i = k end end
	local n = o[i % #o + 1]
	Theme.set(n)
	return Theme.labels[n]
end

-- Petit bouton rond (pastille du thème) : clic = menu des thèmes.
-- Dessiné en bas à gauche par défaut ; renvoie true si le menu a été ouvert.

------------------------------------------------------------------------------------------------
-- Fenêtres sans barre de titre Windows (nécessite l'extension js_ReaScriptAPI)
-- La barre bleue de Windows est remplacée par une barre aux couleurs du thème :
-- titre à gauche, croix de fermeture à droite ; on la glisse pour déplacer la fenêtre.
-- Principe : la fenêtre est agrandie de la hauteur de la barre ; le script dessine dans une
-- image hors écran, recopiée sous la barre à chaque image ; la souris et gfx.h sont décalés
-- d'autant, si bien que le script ne voit aucune différence.
------------------------------------------------------------------------------------------------
Theme.barH = 54 -- assez haut pour le doigt (écran tactile)
local BUF = 1023 -- image hors écran (indice inutilisé par Stage)
-- couleur-clé (rendue transparente par Windows) : un gris foncé à peine teinté (34, 33, 34), et non plus
-- le magenta : quand Windows la montre un instant (sortie du mode concert), elle passe presque inaperçue
Theme.KEY = { 34 / 255, 33 / 255, 34 / 255 }
local KEY_RGB = 0x222122 -- (même valeur lue dans les deux ordres RVB / BVR)
local CBUF = 1022 -- milieu de la fenêtre composé à part quand des ailes sont ouvertes

function Theme.framelessOn()
	return reaper.JS_Window_SetStyle ~= nil
end

local win = { title = nil, hwnd = nil, done = false, drag = nil, leftWas = false, active = false,
	rawX = 0, rawY = 0, closeHot = false }

-- Fenêtres redimensionnables : la fenêtre appelle Theme.resizable(clé) juste après gfx.init.
-- On tire le bord droit, le bord bas ou le coin bas-droit (zones larges, pour le doigt).
-- La taille est retenue (par clé) et relue avec Theme.savedSize(clé).
local SIZE_EXT = "Stage_Tailles"
function Theme.savedSize(key)
	local v = reaper.GetExtState(SIZE_EXT, key)
	local w, h = v:match("^(%d+),(%d+)$")
	if w then return tonumber(w), tonumber(h) end
end
local function realSize()
	if win.hwnd and reaper.JS_Window_GetClientSize then
		local ok, cw, ch = reaper.JS_Window_GetClientSize(win.hwnd)
		if ok and cw and cw > 0 then return cw - (win.insetL or 0) - (win.insetR or 0), ch - (win.active and Theme.barH or 0) end
	end
end
local function saveSize(key, w, h)
	if key and w and h and w > 50 and h > 50 then
		reaper.SetExtState(SIZE_EXT, key, math.floor(w) .. "," .. math.floor(h), true)
	end
end
function Theme.resizable(key, minW, minH, maxW, maxH)
	win.resize = { key = key, minW = minW or 200, minH = minH or 120, maxW = maxW, maxH = maxH }
end
-- bouton à bascule dans la barre de titre Stage (à gauche des boutons Disposition/Thème/croix)
-- t = { label = "Lane 2", get = function() return état end, toggle = function() ... end }
-- t.inStyle = true : pas de bouton séparé, la bascule est intégrée au bouton Disposition (Vue) ;
-- t.available() dit si elle a un sens (ex. le morceau a une 2e lane)
function Theme.setBarToggle(t) win.toggle = t end
local function toggleShown() return win.toggle ~= nil and not win.toggle.inStyle end
-- menu déroulant à la place du titre de la barre Stage
-- t = { label = function() return texte end, width = function() return largeur end, click = function() ... end }
function Theme.setBarMenu(t) win.menu = t end
-- glisser la fenêtre depuis une zone vide du contenu : fn(x, y) dit si (x, y) (coordonnées du script)
-- est une zone vide ; nil = seulement par la barre
function Theme.setBodyDrag(fn) win.bodyDrag = fn end
-- Échap : par défaut, ferme la fenêtre comme la croix ; fn() peut l'utiliser à la place (renvoie vrai)
function Theme.setEscape(fn) win.escape = fn end
local MENU_X = 64 -- (0 à 60 px : poignée de déplacement, de la taille d'un doigt)
local BTN = 60 -- largeur des boutons de la barre (cible tactile)
local GAP = 12 -- espace entre les boutons de la barre
local SB_W = 28 -- largeur de l'ascenseur (saisissable au doigt)
-- (thème : bouton de la Main toolbar, script Stage-Theme.lua ; le clic droit garde le menu des thèmes)
local STYLE_K = 1 -- rang du bouton Disposition (0 = croix)
-- une fenêtre peut masquer le bouton Disposition quand il ne sert à rien (ex. CC en mode Player)
-- (03/12/2026) bouton de remplacement à la place de Disposition (ex. lune de CC en mode concert) :
-- t = { visible = fn, draw = fn(x, y, w, h, hot), click = fn }
local function styleOver() local o = win.styleOver return o and (not o.visible or o.visible()) and o or nil end
function Theme.setStyleOverride(t) win.styleOver = t end
local function styleShown() return styleOver() ~= nil or not (win.styleHidden and win.styleHidden()) end
-- (05/12/2026) bouton Réglages ⚙ (ex. CC) : à gauche du bouton Disposition (ou de la croix) ; t = { click = fn }
local function gearShown() return win.gear ~= nil and (not win.gear.visible or win.gear.visible()) end
function Theme.setGear(t) win.gear = t end
local function SK() return (styleShown() and STYLE_K or STYLE_K - 1) + (gearShown() and 1 or 0) end -- bord gauche des boutons de droite
function Theme.setStyleHidden(fn) win.styleHidden = fn end
local MENU_FONT, MENU_MIN = 30, 150 -- police (la même que dans la liste des morceaux) et largeur minimale du menu de la barre
-- fenêtre étroite : barre compacte (poignée, boutons et menu resserrés) pour descendre
-- à la largeur d'une seule colonne de boutons
local COMPACT_W = 480
local function updateCompact()
	local c = (gfx.w or 0) < COMPACT_W
	MENU_X, BTN, GAP = c and 40 or 64, c and 46 or 60, c and 4 or 12
	MENU_FONT, MENU_MIN = c and 26 or 30, c and 136 or 150
end
-- icône juste à droite du menu de la barre (ex. LIVE de NewRegion)
-- t = { img = function() return image end, frames = 3, visible = function() end, active = function() end, click = function() end }
function Theme.setBarIcon(t) win.icon = t end
local function iconShown() return win.icon ~= nil and win.menu ~= nil and (not win.icon.visible or win.icon.visible()) end
local extrasList -- (défini plus bas)
-- les icônes supplémentaires (ex. maison) sont tout à gauche de la barre : le menu se décale d'autant
local function leadW()
	local ex = extrasList and extrasList()
	return (ex and #ex > 0) and #ex * (Theme.barH - 7 + 8) or 0
end
-- volets latéraux (ex. bibliothèque / setlists de CC) : petit triangle discret dans la barre, à gauche du menu
-- et juste avant la croix. t = { L = { open = fn, toggle = fn }, R = {…}, visible = fn }
local PANEL_W = 50 -- (zone tactile)
function Theme.setBarPanels(t) win.panels = t end
local function panelOn(side)
	local p = win.panels
	return p ~= nil and p[side] ~= nil and (not p.visible or p.visible())
end
local function menuX() return MENU_X + leadW() + (panelOn("L") and PANEL_W or 0) end
-- volet ouvert : le triangle se pose sur la ligne de séparation volet / milieu (à cheval) ; fermé : à sa place
-- (glisse avec le volet : p.progress() = 0 fermé … 1 ouvert, la même courbe que le glissement du volet)
local function panelT(side)
	local p = win.panels and win.panels[side]
	local ins = side == "L" and (win.insetL or 0) or (win.insetR or 0)
	if not p or ins <= 0 then return 0 end
	if p.progress then return math.max(0, math.min(1, p.progress() or 0)) end
	return (p.open and p.open()) and 1 or 0
end
local function panelLX()
	local t = panelT("L")
	local a, b = MENU_X + leadW() - 4, -math.floor(PANEL_W / 2)
	return math.floor(a + (b - a) * t + 0.5)
end
-- bord gauche des boutons de droite (Lane 2 / Disposition / Thème / croix)
local function rightEdge()
	local r = gfx.w - BTN - SK() * (BTN + GAP) -- bouton Disposition (ou la croix s'il est masqué)
	if panelOn("R") then r = r - PANEL_W end
	if toggleShown() then r = r - GAP - 96 - 6 end
	return r
end
-- largeur réelle du menu : celle demandée, réduite pour ne jamais passer sous les boutons de droite
local function menuW()
	if not win.menu then return 0 end
	local want = win.menu.width and win.menu.width() or 300
	local icon = iconShown() and (Theme.barH - 7 + 8) or 0
	local avail = rightEdge() - GAP - icon - menuX()
	return math.floor(math.max(MENU_MIN, math.min(want, avail)))
end
-- menu de la barre : sa zone (coordonnées du milieu, y de la fenêtre entière) ; surlignage « déposer ici »
function Theme.menuRect()
	if not win.menu or (win.menu.titleOnly and win.menu.titleOnly()) then return nil end
	return menuX(), 3, menuW(), Theme.barH - 7
end
function Theme.setMenuDrop(on) if win.menuDrop ~= on then win.menuDrop = on end end
-- icône à droite du menu : sa zone (coordonnées du milieu), si elle est affichée
function Theme.iconRect()
	if not (win.icon and win.menu and (not win.icon.visible or win.icon.visible())) then return nil end
	return menuX() + menuW() + 8, 3, Theme.barH - 7, Theme.barH - 7
end
-- largeur minimale de la fenêtre pour que la barre reste utilisable (menu à MENU_MIN)
function Theme.barMinW()
	if not win.menu then return 0 end
	local icon = iconShown() and (Theme.barH - 7 + 8) or 0
	-- (mesurée avec la barre compacte : c'est elle qui s'applique aux petites largeurs)
	local tog = toggleShown() and (4 + 96 + 6) or 0
	return 40 + leadW() + 136 + icon + 4 + ((SK() + 1) * 46 + SK() * 4) + tog
end
local function iconX() return menuX() + menuW() + 8 end
-- icônes supplémentaires toujours visibles juste après l'icône : { img, click }
extrasList = function() return win.icon and win.icon.extras and win.icon.extras() or nil end
local function extraX(k) return MENU_X - 4 + (k - 1) * (Theme.barH - 7 + 8) end
local function toolX(k) -- position du k-ième outil à droite de l'icône (et de ses icônes supplémentaires)
	local S2 = Theme.barH - 7
	local x0 = win.icon and win.icon.toolsX and win.icon.toolsX()
	return (x0 or (iconX() + S2 + 8)) + (k - 1) * (S2 + 8)
end
-- position de l'icône (x, taille) pour ouvrir une liste à côté
function Theme.barIconRect()
	if not (win.active and iconShown()) then return end
	return iconX(), Theme.barH - 7
end
function Theme.barMenuRect()
	if not (win.menu and win.active) then return end
	return menuX(), menuW()
end
local TOG_W = 96
local function toggleX() return gfx.w - BTN - SK() * (BTN + GAP) - GAP - TOG_W end
-- vrai pendant qu'on redimensionne (les fenêtres peuvent ignorer les clics)
function Theme.resizing() return win.rs ~= nil end
-- la fenêtre de ce script (pas une autre de même titre)
function Theme.hwnd() return win.hwnd or win.ownHwnd or (win.title and reaper.JS_Window_Find and reaper.JS_Window_Find(win.title, true)) end
-- pas de redimensionnement de la fenêtre par le bord gauche (la fenêtre s'en occupe elle-même, ex. CC : largeur
-- de la bibliothèque)
function Theme.setNoLeftResize(on) win.noLeftResize = on end
-- vrai pendant qu'on déplace la fenêtre (poignée, barre ou zone vide)
function Theme.dragging() return win.drag ~= nil end
-- Contenu plus haut que la fenêtre : la fenêtre dessine sur toute la hauteur du contenu
-- (gfx.h vaut alors cette hauteur), on en montre une partie qui défile (molette ou doigt).
function Theme.setContentHeight(h) win.contentH = h end
-- hauteur réellement visible de la zone utile (gfx.h peut valoir la hauteur du contenu s'il défile)
-- et décalage de défilement : pour placer une liste dans la partie visible
function Theme.viewHeight() return (win.active and win.viewH) or gfx.h end
function Theme.scrollY() return (win.active and win.scroll) or 0 end
-- change la taille de la zone utile de la fenêtre courante (sans la recréer)
function Theme.resizeTo(w, h)
	if w then w = math.max(w, Theme.barMinW()) end -- la barre doit rester utilisable
	if not (reaper.JS_Window_Find and reaper.JS_Window_SetPosition) or not win.title then return end
	local hwnd = win.hwnd or win.ownHwnd or reaper.JS_Window_Find(win.title, true)
	if not hwnd then return end
	local ok, l, t, r, b = reaper.JS_Window_GetRect(hwnd)
	local _, cw, ch = reaper.JS_Window_GetClientSize(hwnd)
	if not ok or not cw then return end
	local dw, dh = (r - l) - cw, (b - t) - ch
	local bar = win.active and Theme.barH or 0
	local wi = (win.insetL or 0) + (win.insetR or 0) -- ailes ouvertes : elles s'ajoutent à la zone utile
	reaper.JS_Window_SetPosition(hwnd, l, t, math.floor(w + wi + dw), math.floor(h + bar + dh))
end

-- position (coin haut-gauche de la fenêtre) et taille de la zone utile (sans la barre Stage)
function Theme.windowRect()
	if not (reaper.JS_Window_GetRect and win.title) then return end
	local hwnd = win.hwnd or win.ownHwnd or reaper.JS_Window_Find(win.title, true)
	if not hwnd then return end
	local ok, l, t = reaper.JS_Window_GetRect(hwnd)
	local _, cw, ch = reaper.JS_Window_GetClientSize(hwnd)
	if not ok or not cw then return end
	local il, ir = win.insetL or 0, win.insetR or 0 -- (ailes : la fenêtre « utile » est celle du milieu)
	return l + il, t, cw - il - ir, ch - (win.active and Theme.barH or 0)
end
-- place la fenêtre : coin haut-gauche en (x, y), zone utile w × h
function Theme.placeAt(x, y, w, h)
	if w then w = math.max(w, Theme.barMinW()) end -- la barre doit rester utilisable
	if not (reaper.JS_Window_Find and reaper.JS_Window_SetPosition) or not win.title then return end
	local hwnd = win.hwnd or win.ownHwnd or reaper.JS_Window_Find(win.title, true)
	if not hwnd then return end
	local ok, l, t, r, b = reaper.JS_Window_GetRect(hwnd)
	local _, cw, ch = reaper.JS_Window_GetClientSize(hwnd)
	if not ok or not cw then return end
	local dw, dh = (r - l) - cw, (b - t) - ch
	local bar = win.active and Theme.barH or 0
	local il, ir = win.insetL or 0, win.insetR or 0
	reaper.JS_Window_SetPosition(hwnd, math.floor(x - il), math.floor(y), math.floor(w + il + ir + dw), math.floor(h + bar + dh))
end

-- AILES (29/11/2026) : panneaux à gauche / à droite qui ÉLARGISSENT la fenêtre (bibliothèque et concerts de CC).
-- Le script garde ses coordonnées : sa zone (gfx.w, souris) est celle du milieu ; les ailes sont dessinées par
-- fn(insetG, insetD, largeurTotale, hauteurTotale, largeurMilieu), en coordonnées de la fenêtre entière, avant
-- le contenu du milieu (qui les recouvre). La souris dans une aile : x < 0 (gauche) ou x >= gfx.w (droite).
function Theme.setWings(fn) win.wings = fn end
function Theme.insets() return win.insetL or 0, win.insetR or 0 end
-- largeurs visibles des ailes : la fenêtre s'élargit de ce côté, le milieu ne bouge pas à l'écran
-- (si l'écran manque de place, la fenêtre se décale pour rester visible)
-- coins arrondis actifs = couleur-clé magenta (transparente) : les ailes peuvent rester en place, invisibles
-- (vrai dès l'ouverture si la couleur-clé sera posée à l'apparition : la fenêtre prend tout de suite la place
-- des ailes, au lieu de bouger au moment où elle devient visible)
function Theme.colorKey() return win.round == true or win.roundExpected == true end
-- keepWindow : la fenêtre ne bouge pas, c'est le milieu qui change de largeur (poignée d'une aile)
function Theme.setInsets(l, r, noClamp, keepWindow)
	l, r = math.max(0, math.floor(l or 0)), math.max(0, math.floor(r or 0))
	local L0, R0 = win.insetL or 0, win.insetR or 0
	if l == L0 and r == R0 then return end
	if keepWindow and win.hwnd and win.active then win.insetL, win.insetR = l, r return end
	local hwnd = win.hwnd
	if not (hwnd and win.active and reaper.JS_Window_GetRect and reaper.JS_Window_SetPosition and reaper.JS_Window_GetClientSize) then return end
	local ok, wl, wt, wr, wb = reaper.JS_Window_GetRect(hwnd)
	local _, cw = reaper.JS_Window_GetClientSize(hwnd)
	if not ok or not cw then return end
	local dw = (wr - wl) - cw
	local ccL, ccW = wl + L0, cw - L0 - R0
	local nl, fw = ccL - l, ccW + l + r
	if reaper.my_getViewport and not noClamp then
		local vl, _, vr = reaper.my_getViewport(0, 0, 0, 0, wl, wt, wr, wb, true)
		if vl and vr and vr > vl then
			if nl + fw + dw > vr then nl = vr - fw - dw end
			if nl < vl then nl = vl end
		end
	end
	win.insetL, win.insetR = l, r
	reaper.JS_Window_SetPosition(hwnd, math.floor(nl), wt, math.floor(fw + dw), wb - wt)
end

local function applyFrameless()
	if win.done or not win.title then return end
	local hwnd = win.ownHwnd or reaper.JS_Window_Find(win.title, true)
	if not hwnd then return end
	win.hwnd, win.done = hwnd, true
	local ok, l, t = reaper.JS_Window_GetRect(hwnd)
	local _, cw, ch = reaper.JS_Window_GetClientSize(hwnd)
	if not ok or not cw then return end
	reaper.JS_Window_SetStyle(hwnd, win.hidden and "POPUP" or "POPUP|VISIBLE")
	-- la fenêtre garde sa position ; la zone utile prend la place de l'ancienne barre Windows
	reaper.JS_Window_SetPosition(hwnd, l, t, cw, ch)
	if win.fade and reaper.JS_Window_SetOpacity then reaper.JS_Window_SetOpacity(hwnd, "ALPHA", 0) end
	-- l'animation d'ouverture de Windows (~0,2 s) ignore la transparence (mini CC, puis fantôme des ailes) :
	-- la fenêtre, cachée depuis sa création, est montrée réduite à 1 pixel, le temps que l'animation se joue
	-- sans rien montrer ; elle reprend ensuite sa taille (si le script ne l'a pas déjà placée), puis apparaît
	if win.hidden and reaper.JS_Window_Show then
		win.hidden = nil
		win.shrunk = { l, t, cw, ch, untilT = reaper.time_precise() + 0.3 }
		reaper.JS_Window_SetPosition(hwnd, l + math.floor(cw / 2), t + math.floor(ch / 2), 1, 1)
		reaper.JS_Window_Show(hwnd, "SHOW")
	end
end

-- après chaque appel qui met à jour la souris / la taille : on cache la barre au script
local function shiftForScript()
	if not win.active then return end
	-- position de la souris relue depuis Windows : gfx.mouse_y peut rester figé quand le contenu
	-- défile (fenêtre plus petite que son contenu) et la barre ne répondait plus
	if win.hwnd and reaper.JS_Window_ScreenToClient then
		local sx, sy = reaper.GetMousePosition()
		local cx, cy = reaper.JS_Window_ScreenToClient(win.hwnd, sx, sy)
		if cx and cy then gfx.mouse_x, gfx.mouse_y = cx, cy end
	end
	win.rawX, win.rawY = gfx.mouse_x, gfx.mouse_y
	-- ailes ouvertes : le script ne voit que la zone du milieu (largeur et souris décalées)
	local il, ir = win.insetL or 0, win.insetR or 0
	if il + ir > 0 and win.hwnd and reaper.JS_Window_GetClientSize then
		local _, cw = reaper.JS_Window_GetClientSize(win.hwnd)
		if cw and cw > 0 then win.fullW = cw end
		gfx.mouse_x = gfx.mouse_x - il
		gfx.w = math.max(1, (win.fullW or gfx.w) - il - ir)
	end
	win.scriptW = gfx.w
	gfx.mouse_y = gfx.mouse_y - Theme.barH
	win.fullH = gfx.h
	local viewH = math.max(1, gfx.h - Theme.barH)
	win.viewH = viewH
	if win.contentH and win.contentH > viewH then
		win.scroll = math.max(0, math.min(win.scroll or 0, win.contentH - viewH))
		gfx.h = math.floor(win.contentH)
		gfx.mouse_y = gfx.mouse_y + win.scroll
	else
		win.scroll = 0
		gfx.h = viewH
	end
	if win.rs then gfx.mouse_x, gfx.mouse_y = -10000, -10000 end
	win.scriptH = gfx.h
end

-- prépare l'image hors écran pour l'image suivante
local function beginFrame()
	if not win.active then return end
	local w, h = gfx.w, gfx.h
	if w ~= win.bufW or h ~= win.bufH then
		gfx.setimgdim(BUF, 0, 0)
		gfx.setimgdim(BUF, w, h)
		win.bufW, win.bufH = w, h
	end
	gfx.dest = BUF
	-- même règle que REAPER pour l'écran : effacé à la couleur gfx.clear (si >= 0)
	local clr = math.floor(gfx.clear or -1)
	if clr >= 0 then
		local a, mode = gfx.a, gfx.mode
		gfx.a, gfx.mode = 1, 0
		gfx.set((clr & 255) / 255, ((clr >> 8) & 255) / 255, ((clr >> 16) & 255) / 255, 1)
		gfx.rect(0, 0, w, h, 1)
		gfx.a, gfx.mode = a, mode
	end
end

-- dessine la barre de titre et recopie le contenu dessous, à l'écran
local function barX(k) return gfx.w - BTN - k * (BTN + GAP) end -- k = 0 croix, 1 thème, 2 organisation
-- croix : tout à droite de la fenêtre entière (aile de droite ouverte : au-dessus d'elle), en coordonnées du milieu
local function closeX()
	local IL, IR = win.insetL or 0, win.insetR or 0
	if IR > 0 then return ((win.visX1 or (gfx.w + IL + IR)) - IL) - BTN end
	return barX(0)
end
-- poignée à 6 points (x = bord gauche de la barre, en coordonnées de l'image cible)
local function drawGrip6(x0, B)
	local C = Theme.C
	gfx.set(C.dim[1], C.dim[2], C.dim[3], 1)
	for i = 0, 2 do
		for j = 0, 1 do gfx.circle(x0 + 14 + i * 6, B / 2 - 4 + j * 8, 1.6, 1, 1) end
	end
end
-- triangle de volet : pointe vers l'extérieur (volet fermé : il sortira de ce côté) ou vers l'intérieur (ouvert)
local function drawPanelIcon(x0, B, side, hot)
	local p = win.panels and win.panels[side]
	if not p then return end
	local C = Theme.C
	local open = p.open and p.open()
	local left = (side == "L") ~= (open == true) -- pointe à gauche ?
	local c = hot and C.text or Theme.mix(C.panel2, C.text, 0.55) -- discret ; plus net au survol
	gfx.set(c[1], c[2], c[3], 1)
	local cx, cy, hw, hh = x0 + PANEL_W / 2, math.floor(B / 2), 6, 11 -- (05/12/2026) 50 % plus grand
	for k = 0, 2 * hw do -- triangle plein, petit
		local h = math.floor(hh * (left and k or (2 * hw - k)) / (2 * hw))
		gfx.line(cx - hw + k, cy - h, cx - hw + k, cy + h, 1)
	end
end
local function panelRX()
	local t = panelT("R")
	-- (fermé : à gauche des boutons de droite, ⚙ compris ; ouvert : sur la séparation)
	local a, b = barX(SK()) - PANEL_W, gfx.w - math.floor(PANEL_W / 2)
	return math.floor(a + (b - a) * t + 0.5)
end
-- position (coordonnées du milieu) de l'icône d'un volet, pour le script ; largeur PANEL_W, toute la barre
function Theme.panelX(side) if side == "L" then return panelLX(), PANEL_W end return panelRX(), PANEL_W end
-- croix dessinée (x en coordonnées de l'image cible)
local function drawClose(cx, B)
	local C = Theme.C
	local m = B / 2
	if win.closeHot then
		gfx.set(C.accent[1], C.accent[2], C.accent[3], 1)
		gfx.rect(cx, 0, BTN, B - 1, 1)
	end
	local xc = win.closeHot and C.onAccent or C.text
	gfx.set(xc[1], xc[2], xc[3], 1)
	local c0 = cx + BTN / 2
	for d = -1, 1 do -- croix plus épaisse
		gfx.line(c0 - 10 + d, m - 10, c0 + 10 + d, m + 10, 1)
		gfx.line(c0 - 10 + d, m + 10, c0 + 10 + d, m - 10, 1)
	end
end

local ROUND_R = 10 -- rayon des coins des fenêtres Stage (px)
-- BOUTONS À BASCULE (03/12/2026), règle de la Main toolbar : ACTIVÉ = icône claire avec un cadre clair ;
-- DÉSACTIVÉ = icône assombrie, sans cadre ; survol : vue éclaircie (2) dans les deux cas.
-- (les images ont 3 vues : normale, survol, enfoncée = sombre avec cadre ; la 3e n'est plus utilisée ici)
TOGGLE_DIM = 0.45 -- opacité de l'icône désactivée (sur le fond sombre, elle paraît éteinte)
function DrawToggleIcon(img, frames, x, y, w, h, on, hot)
	local iw, ih = gfx.getimgdim(img)
	if iw <= 0 then return end
	local fw = iw / frames
	local off = (hot and frames >= 2) and 2 or 1
	gfx.a = on and 1 or TOGGLE_DIM
	gfx.blit(img, 1, 0, fw * (off - 1), 0, fw, ih, x, y, w, h)
	gfx.a = 1
	if on then -- cadre clair arrondi, 2 px, au bord de l'icône
		local r = math.floor(math.min(w, h) * 0.2)
		gfx.set(0.86, 0.88, 0.91, 1)
		for i = 1, 2 do gfx.roundrect(x + i, y + i, w - 2 * i - 1, h - 2 * i - 1, r, 1) end
	end
end

local function composeFrame()
	updateCompact()
	local C = Theme.C
	local a, mode = gfx.a, gfx.mode
	local W, B = gfx.w, Theme.barH
	-- ailes ouvertes : le milieu (barre comprise) est composé à part, puis posé à côté des ailes
	local IL, IR = win.insetL or 0, win.insetR or 0
	local winged = (IL + IR) > 0 and win.wings ~= nil
	if winged and (W ~= win.cbW or gfx.h + B ~= win.cbH) then
		gfx.setimgdim(CBUF, 0, 0)
		gfx.setimgdim(CBUF, W, gfx.h + B)
		win.cbW, win.cbH = W, gfx.h + B
	end
	gfx.dest = winged and CBUF or -1
	gfx.a, gfx.mode = 1, 0
	-- barre
	gfx.set(C.panel2[1], C.panel2[2], C.panel2[3], 1)
	gfx.rect(0, 0, W, B, 1)
	gfx.set(C.line[1], C.line[2], C.line[3], 1)
	gfx.line(0, B - 1, W, B - 1)
	-- poignée (6 points) pour montrer qu'on peut saisir la barre (aile de gauche ouverte : posée plus tard,
	-- tout à gauche de la fenêtre entière)
	if not (winged and IL > 0) then drawGrip6(0, B) end
	-- (à cheval sur la séparation : dessinés plus tard, sur la fenêtre entière)
	if not winged then
		if panelOn("L") then drawPanelIcon(panelLX(), B, "L", win.panelHot == "L") end
		if panelOn("R") then drawPanelIcon(panelRX(), B, "R", win.panelHot == "R") end
	end
	-- titre
	gfx.setfont(16, Theme.font, 19)
	local _, th = gfx.measurestr("Ag")
	local only = win.menu and win.menu.titleOnly and win.menu.titleOnly()
	if only then -- simple titre centré (ex. nom du concert en mode concert), sans tirette
		local txt = only
		local x0, x1 = menuX(), rightEdge() - GAP
		local cx = math.floor(gfx.w / 2)
		local half = math.min(cx - x0, x1 - cx)
		-- le plus grand possible : toute la hauteur de la barre (marge de 2 px), sans dépasser la largeur
		-- (05/12/2026) taille et texte mémorisés : la recherche ne se refait que si le titre ou la place change
		local key = txt .. "|" .. B .. "|" .. half .. "|" .. tostring(Theme.font)
		local fs
		if win.titleFit and win.titleFit.key == key then
			fs, txt = win.titleFit.fs, win.titleFit.txt
			gfx.setfont(16, Theme.font, fs)
		else
			fs = math.floor(B * 1.25)
			gfx.setfont(16, Theme.font, fs)
			while fs > MENU_FONT do
				local tw0, th0 = gfx.measurestr(txt)
				if th0 <= B - 2 and tw0 <= 2 * half then break end
				fs = fs - 1
				gfx.setfont(16, Theme.font, fs)
			end
			while #txt > 1 and gfx.measurestr(txt) > 2 * half do
				local ok, o = pcall(utf8.offset, txt, -1)
				txt = txt:sub(1, ((ok and o) or #txt) - 1)
				if gfx.measurestr(txt .. "…") <= 2 * half then txt = txt .. "…" break end
			end
			win.titleFit = { key = key, fs = fs, txt = txt }
		end
		local tw, th4 = gfx.measurestr(txt)
		local tc = C.text or {0.9, 0.9, 0.9}
		gfx.set(tc[1], tc[2], tc[3], 1)
		gfx.x, gfx.y = cx - tw / 2, (B - th4) / 2 - 1
		gfx.drawstr(txt)
	elseif win.menu then
		-- menu déroulant (ex. morceau écouté) : bouton de la largeur de sa liste, texte à gauche, ▼ à droite
		local mw = menuW()
		local bg = win.menuHot and C.hover or C.btn
		if win.menuDrop then bg = Theme.mix(C.btn, { 0.52, 0.72, 0.92 }, 0.55) end -- un set survole le menu : le lâcher le lie
		gfx.set(bg[1], bg[2], bg[3], 1)
		gfx.rect(menuX(), 3, mw, B - 7, 1)
		gfx.set(C.line2[1], C.line2[2], C.line2[3], 1)
		gfx.rect(menuX(), 3, mw, B - 7, 0)
		local tc = Theme.textOn(bg)
		gfx.set(tc[1], tc[2], tc[3], 1)
		gfx.setfont(16, Theme.font, MENU_FONT)
		local txt = win.menu.label and win.menu.label() or ""
		local _, th3 = gfx.measurestr("Ag")
		-- le titre prend toute la largeur ; la petite flèche ▼ se pose par-dessus la fin
		if gfx.measurestr(txt) > mw - 20 then -- trop long : on raccourcit, avec « … »
			while #txt > 1 and gfx.measurestr(txt .. "…") > mw - 20 do
				local ok, o = pcall(utf8.offset, txt, -1)
				txt = txt:sub(1, ((ok and o) or #txt) - 1)
			end
			txt = txt .. "…"
		end
		gfx.x, gfx.y = menuX() + 12, (B - th3) / 2 - 2
		gfx.drawstr(txt)
		local H, x0 = 9, menuX() + mw - 30
		local y0 = math.floor((B - H) / 2) - 2
		-- léger halo de la couleur du bouton sous la flèche, pour qu'elle reste lisible sur le texte
		gfx.set(bg[1], bg[2], bg[3], 0.75)
		gfx.rect(x0 - 4, y0 - 4, 2 * H + 8, H + 8, 1)
		gfx.set(tc[1], tc[2], tc[3], 1)
		for k = 0, H - 1 do gfx.rect(x0 + k, y0 + k, 2 * (H - k), 1, 1) end
		-- icône à droite du menu (3 images : normal, survol, appuyé)
		if iconShown() then
			local S2 = B - 7
			local img = win.icon.img and win.icon.img()
			if img then
				local iw, ih = gfx.getimgdim(img)
				local fr = win.icon.frames or 3
				local fw = iw / fr
				local off = (win.icon.active and win.icon.active()) and 3 or (win.iconHot and 2 or 1)
				-- (icône d'une seule image : fond de survol / fond « actif » dessinés ici, transparence possible)
				local ibg = win.icon.bg and win.icon.bg()
				if fr == 1 then
					off = 1
					if not ibg and win.iconHot then ibg = C.hover end
				end
				if ibg then gfx.set(ibg[1], ibg[2], ibg[3], 1) gfx.rect(iconX(), 3, S2, S2, 1) end
				gfx.a = (win.icon.alpha and win.icon.alpha()) or 1
				if fr == 1 then -- petite icône centrée (62 % de la case)
					local d = math.floor(S2 * 0.62)
					gfx.blit(img, 1, 0, 0, 0, fw, ih, iconX() + math.floor((S2 - d) / 2), 3 + math.floor((S2 - d) / 2), d, d)
				elseif win.icon.active then -- bascule : règle de la Main toolbar
					gfx.a = 1
					DrawToggleIcon(img, fr, iconX(), 3, S2, S2, win.icon.active() and true or false, win.iconHot)
				else
					gfx.blit(img, 1, 0, fw * (off - 1), 0, fw, ih, iconX(), 3, S2, S2)
				end
				gfx.a = 1
			end
			local ex = extrasList()
			if ex then
				for k, e in ipairs(ex) do
					local iw3, ih3 = gfx.getimgdim(e.img)
					if iw3 > 0 then
						local fw3 = iw3 / 3
						local held = win.pressed == "extra" and win.pressedExtra == k
						local off3 = held and 3 or (win.extraHot == k and 2 or 1)
						gfx.blit(e.img, 1, 0, fw3 * (off3 - 1), 0, fw3, ih3, extraX(k), 3, S2, S2)
					end
				end
			end
			local tl = win.icon.tools and win.icon.tools()
			if tl then
				for k, t in ipairs(tl) do
					local iw2, ih2 = gfx.getimgdim(t.img)
					local fw2 = iw2 / 3
					local off2 = (win.toolHot == k) and 2 or 1
					gfx.blit(t.img, 1, 0, fw2 * (off2 - 1), 0, fw2, ih2, toolX(k), 3, S2, S2)
					if t.badge then -- pastille rouge avec un nombre, en haut à droite de l'icône
						local bx, by = toolX(k) + S2 - 7, 9
						gfx.set(0.85, 0.2, 0.2, 1)
						gfx.circle(bx, by, 9, 1, 1)
						gfx.set(1, 1, 1, 1)
						gfx.setfont(16, Theme.font, 15)
						local bw2, bh2 = gfx.measurestr(t.badge)
						gfx.x, gfx.y = bx - bw2 / 2, by - bh2 / 2
						gfx.drawstr(t.badge)
					end
				end
			end
		end
	else
		gfx.set(C.muted[1], C.muted[2], C.muted[3], 1)
		gfx.x, gfx.y = 38, (B - th) / 2
		gfx.drawstr(win.title or "")
	end
	local m = B / 2
	-- message temporaire après un changement : disposition et thème en cours (toutes les fenêtres Stage)
	local fl = reaper.GetExtState(EXT, "flash")
	local until_ = tonumber(fl:match("^([%d%.]+)|") or "")
	if until_ and reaper.time_precise() < until_ then
		local txt = "Disposition : " .. (Theme.styleLabels[Theme.style] or "") .. "   ·   Thème : " .. (Theme.labels[Theme.current] or "")
		if win.toggle and win.toggle.inStyle and (not win.toggle.available or win.toggle.available()) then
			txt = txt .. "   ·   " .. (win.toggle.label or "") .. " : " .. (win.toggle.get() and "affichée" or "masquée")
		end
		gfx.setfont(16, Theme.font, 14) -- discret : petite police grise, sans fond
		local tw, th2 = gfx.measurestr(txt)
		local px = math.max(34 + gfx.measurestr(win.title or "") + 30, math.min((W - tw) / 2, (toggleShown() and toggleX() or barX(SK())) - tw - 16))
		gfx.set(C.dim[1], C.dim[2], C.dim[3], 1)
		gfx.x, gfx.y = px, (B - th2) / 2
		gfx.drawstr(txt)
	end
	-- bouton à bascule de la fenêtre (ex. Lane 2) : pastille allumée = actif
	if toggleShown() then
		local gx = toggleX()
		local on = win.toggle.get and win.toggle.get()
		local bg = on and C.accent or (win.toggleHot and C.hover or C.panel)
		gfx.set(bg[1], bg[2], bg[3], 1)
		local bh = B - 12
		gfx.rect(gx + 4, 6 + 4, TOG_W - 8, bh - 8, 1)
		gfx.circle(gx + 4, 6 + bh / 2, (bh - 8) / 2, 1, 1)
		gfx.circle(gx + TOG_W - 4, 6 + bh / 2, (bh - 8) / 2, 1, 1)
		local fc = on and (C.onAccent or C.text) or C.text
		gfx.set(fc[1], fc[2], fc[3], 1)
		gfx.setfont(16, Theme.font, 17)
		local tw2, th2 = gfx.measurestr(win.toggle.label or "")
		gfx.x, gfx.y = gx + (TOG_W - tw2) / 2, (B - th2) / 2
		gfx.drawstr(win.toggle.label or "")
	end
	-- bouton Organisation (style d'affichage) : icône fenêtre à bandeau et colonne
	local ox = barX(STYLE_K)
	local over = styleOver()
	if over then
		if over.draw then over.draw(ox, 0, BTN, B, win.styleHot) end
	elseif styleShown() then
	if win.styleHot then
		gfx.set(C.hover[1], C.hover[2], C.hover[3], 1)
		gfx.rect(ox, 0, BTN, B - 1, 1)
	end
	gfx.set(C.text[1], C.text[2], C.text[3], 1)
	local ix, iy, iw = ox + BTN / 2 - 14, m - 14, 28
	for t = 0, 1 do gfx.roundrect(ix + t, iy + t, iw - 2 * t, iw - 2 * t, 5, 1) end
	gfx.rect(ix, iy + 8, iw, 2, 1)
	gfx.rect(ix + 8, iy + 8, 2, iw - 8, 1)
	end
	-- (05/12/2026) bouton Réglages : engrenage (8 dents), couleur du texte
	if gearShown() then
		local gx0 = barX(SK())
		if win.gearHot then gfx.set(C.hover[1], C.hover[2], C.hover[3], 1) gfx.rect(gx0, 0, BTN, B - 1, 1) end
		local cx, cy = gx0 + BTN / 2, m
		if not (StageMd and StageMd("settings", cx, cy, 32, C.text)) then -- (dessin de secours)
			gfx.set(C.text[1], C.text[2], C.text[3], 1)
			for t = 0, 7 do
				local a = t * math.pi / 4
				local tx, ty = cx + math.cos(a) * 11, cy + math.sin(a) * 11
				gfx.circle(tx, ty, 3.2, 1, 1)
			end
			gfx.circle(cx, cy, 10, 1, 1)
			local bgc = win.gearHot and C.hover or (C.panel or C.bg)
			gfx.set(bgc[1], bgc[2], bgc[3], 1)
			gfx.circle(cx, cy, 4, 1, 1)
		end
	end
	-- croix de fermeture (aile de droite ouverte : posée plus tard, tout à droite de la fenêtre entière)
	if not (winged and IR > 0) then drawClose(barX(0), B) end
	-- contenu du script, sous la barre (partie visible si le contenu défile)
	local sc = math.floor(win.scroll or 0)
	gfx.blit(BUF, 1, 0, 0, sc, W, gfx.h, 0, B, W, gfx.h)
	if win.contentH and win.contentH > gfx.h then
		-- ascenseur assez large pour le doigt (SB_W px) : piste discrète, curseur arrondi
		local h = gfx.h
		local bh = math.max(60, h * h / win.contentH)
		local y = B + (h - bh) * (sc / (win.contentH - h))
		local x = W - SB_W + 4
		gfx.set(C.dim[1], C.dim[2], C.dim[3], 0.18)
		gfx.rect(x + 4, B + 4, SB_W - 16, h - 8, 1)
		local tc = win.sb and C.text or C.dim -- opaque : pas de double teinte où les formes se chevauchent
		gfx.set(tc[1], tc[2], tc[3], 1)
		local tw = SB_W - 8 -- curseur en forme de gélule : rectangle + deux demi-disques
		local r = tw / 2
		gfx.rect(x, y + 2 + r, tw, bh - 4 - 2 * r, 1)
		gfx.circle(x + r - 0.5, y + 2 + r, r, 1, 1)
		gfx.circle(x + r - 0.5, y + bh - 2 - r, r, 1, 1)
	end
	-- fin contour à la place du cadre Windows (coins arrondis quand la couleur-clé est active)
	gfx.set(C.line2[1], C.line2[2], C.line2[3], 1)
	if not win.round then gfx.rect(0, 0, W, gfx.h + B, 0) end
	-- poignée de redimensionnement (coin bas-droit)
	if win.resize and not winged then
		local H = gfx.h + B
		gfx.set(C.dim[1], C.dim[2], C.dim[3], 1)
		for k = 1, 5 do -- poignée plus visible (zone de prise tactile : 64 px)
			local d = 7 * k
			gfx.line(W - 3 - d, H - 3, W - 3, H - 3 - d, 1)
			gfx.line(W - 3 - d, H - 4, W - 4, H - 3 - d, 1)
		end
	end
	-- bulle d'aide : après 0,6 s sous la souris (boutons du contenu et de la barre de titre)
	-- (Theme.noTips : aucune bulle, ex. mode concert de CC : elles déconcentrent sur scène)
	if Theme.noTips then Theme.tipCand = nil end
	if not Theme.noTips then
		-- le bouton survolé reste retenu tant que la souris est dessus (certaines fenêtres ne se redessinent
		-- pas à chaque image)
		local t = Theme.tipCand
		if t then
			local mx, my = (win.rawX or -1) - IL, (win.rawY or -1) - B + math.floor(win.scroll or 0)
			if not (mx >= t.x and mx < t.x + t.w and my >= t.y and my < t.y + t.h) or (win.rawY or 0) < B then
				t = nil Theme.tipCand = nil
			end
		end
		if not t then
			if win.closeHot then t = { x = closeX(), y = -B, w = BTN, h = B, text = "Fermer", bar = true }
			elseif win.gearHot then t = { x = barX(SK()), y = -B, w = BTN, h = B, text = "Réglages de Stage", bar = true }
			elseif win.styleHot then t = { x = barX(STYLE_K), y = -B, w = BTN, h = B, text = "Disposition des boutons", bar = true }
			elseif win.iconHot and win.icon and win.icon.tip then
				local tip = win.icon.tip
				if type(tip) == "function" then tip = tip() end
				if tip then t = { x = iconX(), y = -B, w = B, h = B, text = tip, bar = true } end
			end
		end
		local key = t and (t.text .. "@" .. math.floor(t.x) .. "," .. math.floor(t.y))
		if key ~= win.tipKey then win.tipKey, win.tipT = key, reaper.time_precise() end
		if t and (gfx.mouse_cap or 0) == 0 and reaper.time_precise() - (win.tipT or 0) > 0.6 then
			gfx.setfont(16, Theme.font, 30) -- assez gros pour être lu d'un coup d'œil
			local tw, th = gfx.measurestr(t.text)
			local bw, bh = tw + 32, th + 18
			local by0 = t.y + B - (t.bar and 0 or math.floor(win.scroll or 0)) -- coordonnées de la fenêtre
			local bx = math.max(4, math.min(W - bw - 4, t.x + t.w / 2 - bw / 2))
			local by = by0 + t.h + 6
			if by + bh > gfx.h + B - 4 then by = by0 - bh - 6 end -- pas la place dessous : au-dessus
			gfx.set(0, 0, 0, 0.35) gfx.rect(bx + 2, by + 3, bw, bh, 1)
			gfx.set(C.panel2[1], C.panel2[2], C.panel2[3], 1) gfx.rect(bx, by, bw, bh, 1)
			gfx.set(C.line2[1], C.line2[2], C.line2[3], 1) gfx.rect(bx, by, bw, bh, 0)
			gfx.set(C.text[1], C.text[2], C.text[3], 1)
			gfx.x, gfx.y = bx + 16, by + 9
			gfx.drawstr(t.text)
		end
	end
	-- coins arrondis : les pixels hors de l'arrondi sont peints en magenta, couleur rendue transparente
	-- par Windows (fenêtre « layered », couleur-clé posée à l'apparition, voir revealTick)
	if (win.round or win.roundExpected) and not winged then
		local H, R = gfx.h + B, ROUND_R
		gfx.set(Theme.KEY[1], Theme.KEY[2], Theme.KEY[3], 1)
		for dy = 0, R - 1 do
			local yy = R - dy - 0.5
			local dx = math.floor(R - math.sqrt(math.max(0, R * R - yy * yy)) + 0.5)
			if dx > 0 then
				gfx.rect(0, dy, dx, 1, 1) gfx.rect(W - dx, dy, dx, 1, 1)
				gfx.rect(0, H - 1 - dy, dx, 1, 1) gfx.rect(W - dx, H - 1 - dy, dx, 1, 1)
			end
		end
		gfx.set(C.line2[1], C.line2[2], C.line2[3], 1)
		gfx.roundrect(0, 0, W - 1, H - 1, R, false)
	end
	if winged then -- ailes à l'écran, puis le milieu par-dessus, puis poignée et coins de la fenêtre entière
		local FW, H = W + IL + IR, gfx.h + B
		gfx.dest = -1
		-- fn renvoie la partie visible [x0, x1[ (aile en train de glisser : le reste est peint en couleur-clé,
		-- donc transparent, et la fenêtre ne bouge qu'une fois, au début et à la fin du glissement)
		-- (couleur-clé prévue : les ailes fermées sont peintes en couleur-clé dès avant l'apparition, sinon elles
		-- se montrent opaques un instant au moment où la fenêtre devient visible)
		local okw, r1, r2 = pcall(win.wings, IL, IR, FW, H, W, win.round == true or win.roundExpected == true)
		if not okw and r1 ~= win.wingErr then win.wingErr = r1 reaper.ShowConsoleMsg("Stage (ailes) : " .. tostring(r1) .. "\n") end
		local X0 = (okw and tonumber(r1)) or 0
		local X1 = (okw and tonumber(r2)) or FW
		win.visX0, win.visX1 = X0, X1 -- (bords visibles : redimensionnement au bord droit visible)
		gfx.dest = -1
		gfx.a, gfx.mode = 1, 0
		gfx.blit(CBUF, 1, 0, 0, 0, W, H, IL, 0, W, H)
		if IR > 0 then
			drawClose(X1 - BTN, B)
		end
		if IL > 0 then drawGrip6(X0, B) end
		if panelOn("L") then drawPanelIcon(IL + panelLX(), B, "L", win.panelHot == "L") end
		if panelOn("R") then drawPanelIcon(IL + panelRX(), B, "R", win.panelHot == "R") end
		local x0w, FW = X0, X1 -- (poignée et coins : sur la partie visible)
		if win.resize then
			gfx.set(C.dim[1], C.dim[2], C.dim[3], 1)
			for k = 1, 5 do
				local d = 7 * k
				gfx.line(FW - 3 - d, H - 3, FW - 3, H - 3 - d, 1)
				gfx.line(FW - 3 - d, H - 4, FW - 4, H - 3 - d, 1)
			end
		end
		if win.round or win.roundExpected then
			local R = ROUND_R
			gfx.set(Theme.KEY[1], Theme.KEY[2], Theme.KEY[3], 1)
			for dy = 0, R - 1 do
				local yy = R - dy - 0.5
				local dx = math.floor(R - math.sqrt(math.max(0, R * R - yy * yy)) + 0.5)
				if dx > 0 then
					gfx.rect(x0w, dy, dx, 1, 1) gfx.rect(FW - dx, dy, dx, 1, 1)
					gfx.rect(x0w, H - 1 - dy, dx, 1, 1) gfx.rect(FW - dx, H - 1 - dy, dx, 1, 1)
				end
			end
			gfx.set(C.line2[1], C.line2[2], C.line2[3], 1)
			gfx.roundrect(x0w, 0, FW - x0w - 1, H - 1, R, false)
		else
			gfx.set(C.line2[1], C.line2[2], C.line2[3], 1)
			gfx.rect(x0w, 0, FW - x0w, H, 0)
		end
	end
	gfx.a, gfx.mode = a, mode
end

-- souris / doigt dans la barre : glisser = déplacer, ≡ = menu, croix = fermer.
-- Renvoie "quit" (fermer), "style" ou "theme" (bouton appuyé).
local function handleBar()
	updateCompact()
	local cap = gfx.mouse_cap or 0
	local left = (cap & 1) == 1
	local mx, my = win.rawX - (win.insetL or 0), win.rawY -- (ailes : coordonnées du milieu)
	local B = Theme.barH
	local inBar = mx >= 0 and mx < gfx.w and my >= 0 and my < B
	local RW = gfx.w + (win.insetR or 0) -- bord droit de la fenêtre entière
	if win.visX1 and ((win.insetL or 0) + (win.insetR or 0)) > 0 then RW = win.visX1 - (win.insetL or 0) end -- (partie visible)
	-- barre continue au-dessus des ailes : toute sa largeur déplace la fenêtre
	local inBarW = my >= 0 and my < B and mx >= -(win.insetL or 0) and mx < RW
	win.closeHot = inBarW and mx >= closeX() and mx < closeX() + BTN
	win.styleHot = styleShown() and inBar and mx >= barX(STYLE_K) and mx < barX(STYLE_K) + BTN
	win.gearHot = gearShown() and inBar and mx >= barX(SK()) and mx < barX(SK()) + BTN
	win.toggleHot = inBar and toggleShown() and mx >= toggleX() - 6 and mx < toggleX() + TOG_W + 6
	win.menuHot = inBar and win.menu ~= nil and not (win.menu.titleOnly and win.menu.titleOnly())
		and mx >= menuX() and mx < menuX() + menuW()
	win.iconHot = inBar and iconShown() and mx >= iconX() and mx < iconX() + B - 7
	win.extraHot = nil
	local exl = inBar and iconShown() and extrasList()
	if exl then
		for k = 1, #exl do
			local ex0 = extraX(k)
			if mx >= ex0 and mx < ex0 + B - 7 then win.extraHot = k end
		end
	end
	win.panelHot = nil
	if inBarW and panelOn("L") and mx >= panelLX() and mx < panelLX() + PANEL_W then win.panelHot = "L" end
	if inBarW and panelOn("R") and mx >= panelRX() and mx < panelRX() + PANEL_W then win.panelHot = "R" end
	win.toolHot = nil
	local tl = inBar and iconShown() and win.icon.tools and win.icon.tools()
	if tl then
		for k = 1, #tl do
			local tx = toolX(k)
			if mx >= tx and mx < tx + B - 7 then win.toolHot = k end
		end
	end
	local result
	-- redimensionnement : bord droit, bord bas, coin bas-droit (zones larges pour le doigt)
	if win.resize and win.hwnd then
		local H = gfx.h
		local RZ, CZ = 18, 64 -- zones de prise à la taille du doigt (tactile : coin bien plus grand que son dessin)
		local corner = mx >= RW - CZ and my >= H - CZ and mx < RW + 2 and my < H + 2
		local fixedH = win.resize.maxH and win.resize.maxH <= win.resize.minH
		local onR = corner or (mx >= RW - RZ and mx < RW + 2 and my >= B)
		local onB = (corner or (my >= H - RZ and my < H + 2)) and not fixedH
		-- bord gauche (partie visible de la fenêtre entière) : largeur par la gauche, le bord droit ne bouge pas
		-- (bande de 12 px : les premiers boutons commencent juste après)
		local LW = -(win.insetL or 0)
		if win.visX0 and ((win.insetL or 0) + (win.insetR or 0)) > 0 then LW = win.visX0 - (win.insetL or 0) end
		local onL = not win.noLeftResize and not onR and mx >= LW - 2 and mx < LW + 12 and my >= B and my < H - CZ
		if left and not win.leftWas and (onR or onB or onL) and not inBar then
			local sx, sy = reaper.GetMousePosition()
			local ok, l, t, r, b = reaper.JS_Window_GetRect(win.hwnd)
			if ok then win.rs = { r = onR, b = onB, lft = onL, sx = sx, sy = sy, l = l, t = t, w = r - l, h = b - t } end
		end
		if win.rs then
			if left then
				local sx, sy = reaper.GetMousePosition()
				local rs = win.rs
				local wi = (win.insetL or 0) + (win.insetR or 0)
				local minW = math.max(win.resize.minW + wi, Theme.barMinW() + wi)
				local nw = rs.r and math.max(minW, rs.w + sx - rs.sx) or rs.w
				if rs.lft then nw = math.max(minW, rs.w - (sx - rs.sx)) end
				local nh = rs.b and math.max(win.resize.minH + B, rs.h + sy - rs.sy) or rs.h
				if win.resize.maxW and (rs.r or rs.lft) then nw = math.min(nw, win.resize.maxW) end
				if win.resize.maxH and rs.b then nh = math.min(nh, win.resize.maxH + B) end
				local nl = rs.lft and (rs.l + rs.w - math.floor(nw)) or rs.l -- (par la gauche : le bord droit reste)
				local _, ocw, och = reaper.JS_Window_GetClientSize(win.hwnd)
				reaper.JS_Window_SetPosition(win.hwnd, nl, rs.t, math.floor(nw), math.floor(nh))
				-- fenêtre agrandie : REAPER ne repeint que l'ancienne taille, la bande ajoutée restait noire le temps
				-- d'une image. On la peint tout de suite en couleur-clé (transparente), directement dans la fenêtre
				if win.round and ocw and reaper.JS_GDI_GetClientDC then
					local _, ncw, nch = reaper.JS_Window_GetClientSize(win.hwnd)
					if ncw and (ncw > ocw or nch > och) then
						pcall(function()
							win.keyBrush = win.keyBrush or reaper.JS_GDI_CreateFillBrush(KEY_RGB)
							win.keyPen = win.keyPen or reaper.JS_GDI_CreatePen(1, KEY_RGB)
							local dc = reaper.JS_GDI_GetClientDC(win.hwnd)
							if not dc then return end
							local ob = reaper.JS_GDI_SelectObject(dc, win.keyBrush)
							local op = reaper.JS_GDI_SelectObject(dc, win.keyPen)
							if ncw > ocw then reaper.JS_GDI_FillRect(dc, ocw, 0, ncw + 1, nch + 1) end
							if nch > och then reaper.JS_GDI_FillRect(dc, 0, och, ncw + 1, nch + 1) end
							reaper.JS_GDI_SelectObject(dc, ob)
							reaper.JS_GDI_SelectObject(dc, op)
							reaper.JS_GDI_ReleaseDC(dc, win.hwnd)
						end)
					end
				end
			else
				win.rs = nil
				local rw, rh = realSize()
				saveSize(win.resize.key, rw or gfx.w, rh or (gfx.h - B))
			end
			win.leftWas = left
			return nil
		end
		if reaper.JS_Mouse_SetCursor and reaper.JS_Mouse_LoadCursor and (onR or onB or onL) and mx >= LW - 2 and my >= 0 then
			reaper.JS_Mouse_SetCursor(reaper.JS_Mouse_LoadCursor((onR and onB) and 32642 or (onR or onL) and 32644 or 32645))
		end
	end
	-- zone vide du contenu : on déplace la fenêtre comme par la barre
	if left and not win.leftWas and not inBar and win.hwnd and win.bodyDrag and not win.drag
		and mx >= 0 and mx < gfx.w and my >= B and my < gfx.h
		and win.bodyDrag(mx, my - B + (win.scroll or 0)) then
		local sx, sy = reaper.GetMousePosition()
		local _, l, t = reaper.JS_Window_GetRect(win.hwnd)
		win.drag = { sx = sx, sy = sy, l = l, t = t }
	end
	if left and not win.leftWas and inBarW then
		if win.closeHot then
			win.pressed = "close"
		elseif win.gearHot then
			win.pressed = "gear"
		elseif win.styleHot then
			win.pressed = "style"
		elseif win.toggleHot then
			win.pressed = "toggle"
		elseif win.iconHot then
			win.pressed = "icon"
		elseif win.extraHot then
			win.pressed = "extra" win.pressedExtra = win.extraHot win.pressT = reaper.time_precise()
		elseif win.toolHot then
			win.pressed = "tool" win.pressedTool = win.toolHot
		elseif win.panelHot then
			win.pressed = "panel" win.pressedPanel = win.panelHot
		elseif win.menuHot then
			win.pressed = "menu"
		elseif win.hwnd then
			local sx, sy = reaper.GetMousePosition()
			local _, l, t = reaper.JS_Window_GetRect(win.hwnd)
			win.drag = { sx = sx, sy = sy, l = l, t = t }
		end
	end
	if win.drag then
		if left then
			local sx, sy = reaper.GetMousePosition()
			reaper.JS_Window_Move(win.hwnd, win.drag.l + sx - win.drag.sx, win.drag.t + sy - win.drag.sy)
		else
			win.drag = nil
		end
	end
	if win.pressed and not left then
		if win.pressed == "close" and win.closeHot then result = "quit" end
		if win.pressed == "style" and win.styleHot then
			local over = styleOver()
			if over then if over.click then over.click() end else result = "style" end
		end
		if win.pressed == "gear" and win.gearHot and win.gear and win.gear.click then win.gear.click() end
		if win.pressed == "toggle" and win.toggleHot and win.toggle and win.toggle.toggle then win.toggle.toggle() end
		if win.pressed == "menu" and win.menuHot and win.menu and win.menu.click then win.menu.click() end
		if win.pressed == "icon" and win.iconHot and win.icon and win.icon.click then win.icon.click() end
		if win.pressed == "extra" and win.extraHot == win.pressedExtra then
			local exl2 = extrasList()
			local e = exl2 and exl2[win.extraHot]
			if e then
				if e.click then e.click() end -- (05/12/2026) plus d'appui long : il ne marche pas au doigt
			end
		end
		if win.pressed == "panel" and win.panelHot == win.pressedPanel then
			local p = win.panels and win.panels[win.panelHot]
			if p and p.toggle then p.toggle() end
		end
		if win.pressed == "tool" and win.toolHot == win.pressedTool and win.icon and win.icon.tools then
			local tl2 = win.icon.tools()
			local t = tl2 and tl2[win.toolHot]
			if t and t.click then t.click() end
		end
		win.pressed = nil
	end
	win.leftWas = left
	return result
end

-- Clic droit n'importe où dans une fenêtre Stage (ou bouton ≡ de la barre) = menu.
-- On s'accroche à gfx.init(), gfx.update(), gfx.getchar() et reaper.defer().
local rightWasDown = false
function Theme.hookUpdate()
	if Theme.hooked or not gfx or not gfx.update then return end
	Theme.hooked = true

	local init = gfx.init
	gfx.init = function(title, w, h, ...)
		if type(title) == "string" and title ~= "" and w and h then
			win.title, win.hwnd, win.done, win.drag, win.closed = title, nil, false, nil, false
			win.closeReq = nil
			win.resize, win.rs, win.contentH, win.scroll, win.ts = nil, nil, nil, 0, nil
			win.toggle, win.toggleHot = nil, false
			win.menu, win.menuHot = nil, false
			win.icon, win.iconHot = nil, false
			win.bodyDrag = nil
			win.escape = nil
			win.insetL, win.insetR, win.wings, win.panels, win.noLeftResize = 0, 0, nil, nil, nil
			win.active = Theme.framelessOn()
			if win.active then h = h + Theme.barH end
			-- (30/11/2026) créée sous un titre unique, pour la retrouver elle et pas une autre fenêtre de même nom
			-- (par exemple une instance précédente restée ouverte, invisible), puis renommée
			local tmp = title .. " [" .. string.format("%06x", math.floor(reaper.time_precise() * 1000) % 0xffffff) .. "]"
			local r = init(tmp, w, h, ...)
			win.ownHwnd = reaper.JS_Window_Find and reaper.JS_Window_Find(tmp, true) or nil
			init(title) -- (nom non vide, fenêtre déjà ouverte : elle est seulement renommée)
			-- Windows fait apparaître la nouvelle fenêtre en fondu, encore blanche (vu sur la vidéo :
			-- ~100 ms de blanc) : on la rend invisible tout de suite, et visible après le 1er affichage
			win.fade = nil
			win.roundExpected = win.active and reaper.JS_Window_SetOpacity ~= nil
			if win.active and reaper.JS_Window_SetOpacity then
				local hwnd = win.ownHwnd or reaper.JS_Window_Find(title, true)
				if hwnd then
					reaper.JS_Window_SetOpacity(hwnd, "ALPHA", 0)
					win.fade, win.fadeN = hwnd, 0
					win.fadeUntil = reaper.time_precise() + 0.3
					-- l'animation d'ouverture de Windows (~0,2 s) ignore la transparence : elle montrait la
					-- fenêtre encore minuscule (« mini CC »). La fenêtre est donc cachée tout de suite, et
					-- montrée seulement à sa 1re apparition, à sa taille et sa place définitives (revealTick)
					if reaper.JS_Window_Show then reaper.JS_Window_Show(hwnd, "HIDE") win.hidden = true end
				end
			end
			shiftForScript()
			beginFrame()
			return r
		end
		return init(title, w, h, ...)
	end

	local quitf = gfx.quit
	gfx.quit = function(...)
		-- une seule sauvegarde, à la 1re fermeture : un 2e gfx.quit() (croix puis boucle du script)
		-- mesurait la fenêtre sans retirer la barre Stage -> +54 px à chaque réouverture
		if win.resize and not win.closed and gfx.w and gfx.w > 0 then
			local rw, rh = realSize()
			saveSize(win.resize.key, rw or gfx.w, rh or (win.active and (win.viewH or gfx.h) or gfx.h))
		end
		win.resize = nil
		win.insetL, win.insetR, win.wings = 0, 0, nil
		win.closed, win.active = true, false
		return quitf(...)
	end

	-- dessin dans l'image hors écran : on note qu'une image est en cours
	for _, name in ipairs({ "rect", "drawstr", "blit", "roundrect", "circle", "line", "triangle", "gradrect" }) do
		local f = gfx[name]
		if f then
			gfx[name] = function(...)
				if gfx.dest == BUF then win.drawn = true end
				return f(...)
			end
		end
	end

	-- Fin d'image : barre de titre + contenu à l'écran, clic droit. Renvoie "quit" si fermée.
	-- quelques images affichées (fond, barre, sans cadre Windows, et la fenêtre a pris sa place et
	-- sa taille définitives : CC les ajuste juste après l'ouverture) : la fenêtre devient visible.
	-- Appelé à chaque image : par gfx.update, ou par le relais de reaper.defer (fenêtres comme
	-- Snapshots qui n'appellent pas gfx.update elles-mêmes)
	-- fenêtre invisible le temps de quelques images (grand changement de place / de taille, ex. plein écran
	-- du mode concert : sinon l'ancienne image s'affiche un instant à la nouvelle place)
	-- quick : 5 images seulement, sans durée minimale (changement de présentation, ex. Scène <-> Régions)
	function Theme.hideBriefly(quick)
		local hwnd = win.hwnd or win.ownHwnd or (win.title and reaper.JS_Window_Find and reaper.JS_Window_Find(win.title, true))
		if not (hwnd and win.active and reaper.JS_Window_SetOpacity) then return end
		reaper.JS_Window_SetOpacity(hwnd, "ALPHA", 0)
		win.fade, win.fadeN = hwnd, -2 -- (5 images, et au moins 0,3 s)
		win.fadeUntil = reaper.time_precise() + (quick and 0 or 0.3)
	end
	function revealTick()
		local sh = win.shrunk
		if sh then
			if reaper.time_precise() < sh.untilT then return end -- (animation de Windows en cours)
			win.shrunk = nil
			local hwnd = win.hwnd or win.ownHwnd
			local _, cw, ch = reaper.JS_Window_GetClientSize(hwnd)
			if cw and cw <= 2 and ch <= 2 then reaper.JS_Window_SetPosition(hwnd, sh[1], sh[2], sh[3], sh[4]) end
			if win.fade then win.fadeN = math.min(win.fadeN or 0, 0) end -- (quelques images pour la redessiner)
			return
		end
		if win.fade and reaper.JS_Window_SetOpacity then
			win.fadeN = (win.fadeN or 0) + 1
			if win.fadeN >= 3 and reaper.time_precise() >= (win.fadeUntil or 0) and win.hidden then
				-- fenêtre cachée par Windows (ouverture) : on la montre d'abord encore transparente, et elle ne
				-- devient visible que 3 images plus tard, une fois redessinée (une fenêtre cachée n'est pas
				-- peinte : montrée et visible d'un coup, elle laissait voir un instant les ailes fermées)
				win.hidden = nil
				reaper.JS_Window_SetOpacity(win.fade, "ALPHA", 0)
				reaper.JS_Window_Show(win.fade, "SHOW")
				win.fadeN = 0
			elseif win.fadeN >= 3 and reaper.time_precise() >= (win.fadeUntil or 0) then
				-- couleur-clé (coins arrondis, ailes fermées transparentes), posée directement : « opaque puis
				-- couleur-clé » laissait parfois voir, entre les deux, les ailes fermées (fantôme des ailes)
				if reaper.JS_Window_SetOpacity(win.fade, "COLOR", KEY_RGB) then win.round = true
				else reaper.JS_Window_SetOpacity(win.fade, "ALPHA", 1) end
				win.fade = nil
			end
		end
	end

	local function endOfFrame()
		Theme.tick()
		local quit
		if win.active then
			applyFrameless()
			gfx.mouse_y = win.rawY
			gfx.h = win.fullH or gfx.h + Theme.barH
			quit = handleBar()
			-- défilement du contenu (molette, ou glisser vertical du doigt)
			local viewH = gfx.h - Theme.barH
			if win.contentH and win.contentH > viewH and not win.rs then
				local mx, my = win.rawX - (win.insetL or 0), win.rawY
				local inside = mx >= 0 and mx < gfx.w and my >= Theme.barH and my < gfx.h
				if gfx.mouse_wheel ~= 0 and inside then
					win.scroll = (win.scroll or 0) - gfx.mouse_wheel / 120 * 60
					gfx.mouse_wheel = 0
				end
				local left = ((gfx.mouse_cap or 0) & 1) == 1
				-- ascenseur (bande de SB_W px à droite, assez large pour le doigt) : on le saisit et on le fait glisser
				local bh = math.max(60, viewH * viewH / win.contentH)
				if left and not win.scrollWas and inside and not win.drag and mx >= gfx.w - SB_W then
					TouchScrolling = true -- le bouton sous l'ascenseur ne recevra pas ce clic
					local y = Theme.barH + (viewH - bh) * ((win.scroll or 0) / (win.contentH - viewH))
					local s0 = win.scroll or 0
					if my < y or my > y + bh then -- toucher la piste : l'ascenseur vient sous le doigt
						s0 = (my - Theme.barH - bh / 2) / math.max(1, viewH - bh) * (win.contentH - viewH)
					end
					win.sb = { y0 = my, s0 = s0 }
				end
				if win.sb then
					if left then
						win.scroll = win.sb.s0 + (my - win.sb.y0) * (win.contentH - viewH) / math.max(1, viewH - bh)
						TouchScrolling = true
					else
						win.sb = nil
					end
				elseif left and not win.scrollWas then
					TouchScrolling = false
					if inside and not win.drag then win.ts = { x0 = mx, y0 = my, s0 = win.scroll or 0, moved = false } end
				end
				if win.ts and not win.sb then
					if left then
						local dx, dy = mx - win.ts.x0, my - win.ts.y0
						if not win.ts.moved and math.abs(dy) > 10 and math.abs(dy) > 1.5 * math.abs(dx)
							and not (DraggedThing and DraggedThing.ready) and not Theme.noTouchScroll then
							win.ts.moved = true
						end
						if win.ts.moved then
							win.scroll = win.ts.s0 - dy
							TouchScrolling = true
						end
					else
						win.ts = nil
					end
				end
				win.scrollWas = left
				win.scroll = math.max(0, math.min(win.scroll or 0, win.contentH - viewH))
			end
			gfx.h = gfx.h - Theme.barH
			composeFrame()
			gfx.h = gfx.h + Theme.barH
		end
		if quit == "theme" or quit == "style" then
			local tg = win.toggle
			if quit == "theme" then Theme.cycleTheme()
			elseif tg and tg.inStyle and (not tg.available or tg.available()) then
				-- Vue : pour chaque disposition, avec puis sans l'option (ex. Lane 2)
				if tg.get() then tg.toggle() else tg.toggle() Theme.cycleStyle() end
			else Theme.cycleStyle() end
			reaper.SetExtState(EXT, "flash", string.format("%.3f", reaper.time_precise() + 2.5) .. "|", false)
			quit = nil
		end
		-- croix : on ne ferme pas ici. On prévient la fenêtre (gfx.getchar() renverra -1),
		-- et c'est SA sortie habituelle qui ferme, une seule fois (un seul chemin de fermeture).
		if quit and not win.closeReq then win.closeReq = reaper.time_precise() end
		local down = ((gfx.mouse_cap or 0) & 2) == 2
		local inside = gfx.mouse_x >= 0 and gfx.mouse_y >= 0 and gfx.mouse_x < gfx.w and gfx.mouse_y < gfx.h
		if rightWasDown and not down and inside and not win.active then -- clic droit : seulement sans barre Stage
			rightWasDown = false
			if Theme.menu() == "quit" then return "quit" end
		else
			rightWasDown = down and (inside or rightWasDown)
		end
		Theme.overButton = false
	end

	-- REAPER remet gfx.dest, la souris et gfx.h à leurs vraies valeurs entre deux cycles
	-- (reaper.defer) : on les réapplique au début de chaque cycle. Les fenêtres qui
	-- n'appellent pas gfx.update() sont composées à la fin du cycle.
	local defer = reaper.defer
	reaper.defer = function(f)
		return defer(function()
			win.updated, win.drawn = false, false
			if win.active then
				if gfx.h ~= win.scriptH or gfx.w ~= win.scriptW then shiftForScript() end
				gfx.dest = BUF
			end
			local r = f()
			-- filet de sécurité : fenêtre qui ne lit pas gfx.getchar() -> on ferme nous-mêmes
			if win.closeReq and not win.closed and reaper.time_precise() - win.closeReq > 0.5 then
				gfx.quit()
				return r
			end
			if not win.updated and win.drawn and not win.closed then
				if endOfFrame() ~= "quit" and win.active then
					revealTick()
					shiftForScript()
					beginFrame()
				end
			end
			return r
		end)
	end

	local getchar = gfx.getchar
	gfx.getchar = function(...)
		if win.active then gfx.h = win.fullH or gfx.h; gfx.mouse_y = win.rawY end
		local r = getchar(...)
		if win.active then shiftForScript() end
		-- Échap = la croix, dans toutes les fenêtres Stage (sauf si la fenêtre l'utilise elle-même, ex. fermer une liste)
		if r == 27 and select("#", ...) == 0 and not win.closed then
			if not (win.escape and win.escape()) then
				win.closeReq = win.closeReq or reaper.time_precise()
			end
			r = 0
		end
		if win.closeReq and not win.closed then return -1 end -- croix touchée : « fenêtre fermée » pour le script
		return r
	end

	local update = gfx.update
	gfx.update = function(...)
		win.updated = true
		if endOfFrame() == "quit" then return end
		local r = update(...)
		revealTick()
		if win.active then
			shiftForScript()
			beginFrame()
		end
		return r
	end
end

Theme.style = Theme.savedStyle()
Theme.apply(Theme.saved())

return Theme
end)()
-- ===== Fin de l'ancien Stage-theme.lua =====
do
	local mix = Theme.mix
	Theme.bind(gris_blanc,     "bg")       -- fond des fenêtres
	Theme.bind(bleu_clair,     "btn")      -- boutons par défaut
	Theme.bind(rouge_clair,    "accent")   -- sélection / bouton actif
	Theme.bind(ButTxtCol,      "text")
	Theme.bind(noir,           "text")
	Theme.bind(gris_moyen,     "darkText")
	Theme.bind(gris_clair,     "line")
	Theme.bind(gris,           "panel2")
	Theme.bind(gris_fonce,     "dim")
	Theme.bind(vert,           "ok")
	Theme.bind(vert_clair,     "ok")
	Theme.bind(jaune_clair,    "amber")
	Theme.bind(rouge,          "accent")
	Theme.bind(rouge_fonce,    function(C) return mix(C.accent, {0, 0, 0}, 0.3) end)
	Theme.bind(rose,           "accent2")
	Theme.bind(bleu,           "blue")
	Theme.bind(bleu_moyen,     "blue")
	Theme.bind(bleu_fonce,     "blue")
	Theme.bind(violet,         function(C) return mix(C.blue, C.accent, 0.35) end)
	Theme.bind(bleu_lumineux,  function(C) return mix(C.blue, C.panel, 0.75) end)
	Theme.bind(bleu_blanc,     "panel2")
	-- Boutons des musiciens (écran Structure du morceau) : actif / coupé
	MusicOn  = {1, 1, 1, 1}
	MusicOff = {1, 1, 1, 1}
	Theme.bind(MusicOn,  function(C) return mix(C.ok, C.dark and C.panel or C.panel, C.dark and 0.35 or 0.3) end)
	Theme.bind(MusicOff, function(C) return C.dark and C.panel or C.line end)
	Theme.apply(Theme.current)
	Theme.hookUpdate() -- clic droit dans une fenêtre Stage = choix du thème
end

-- Definition Alignement pour gfx.drawstr()
local FlagHCenter   =   1	--Centré horizontalement
local FlagVCenter   =   4	--Centré verticalement
local FlagHVCent    =   5	--Centré Horizontal et vertical

local SnapWindow	 = "SnapshotSelector"   -- fenetre de selection et manipulation des snaphots
local PresetWindow 	= "ViewPresets"			-- fenetre de selection des presets
local PlayerProject = "Player.rpp"
ActiveDrag = nil     -- un element est il draggué

function ActiveInst(track) -- retourne le nom du FX,le numero du FX, le nom du preset

  -- Get the first active preset
	local fx_count = reaper.TrackFX_GetCount(track)

    for Fx_index = 0, fx_count - 1 do

      -- Check if the FX is active
		if reaper.TrackFX_GetEnabled(track,Fx_index) then
			local _,Fx_Name		= reaper.TrackFX_GetFXName(track, Fx_index)
			local _,PresetName 	= reaper.TrackFX_GetPreset(track,Fx_index)
			if string.match (Fx_Name,"^Inst ") then
				return Fx_Name,Fx_index,PresetName
			end

		end
	end
	return false
end

function read_ini(track,Fx_index)
	local file_path= reaper.TrackFX_GetUserPresetFilename(track,Fx_index)

	-- Lit le fichier.ini du FXpreset choisi
	local file = io.open(file_path, "r")
	local Dump_Ini_File = file:read("*all")
	file:close()
	return Dump_Ini_File
end

-------------------------------------------------------------------------------------------------------------
------------------------------------------------FONCTIONS GENERALES--------------------------------------------------------
-------------------------------------------------------------------------------------------------------------
-- Vérifier si les commandes SWS sont disponibles
function SWSInstalled()
	return reaper.APIExists("CF_GetSWSVersion")
end

-- Charger un icone dans sous repertoire /tools
-- Remise à zéro rapide (« panic », 28/11/2026) : réunit l'ancien Reset (action « Custom: Reset ») et
-- l'ancienne réinitialisation de la carte son (Stage-AudioDeviceReset.lua), plus les notes coincées
-- options d'onglets de REAPER pour jouer le preset de Player pendant qu'on regarde un morceau (29/11/2026) :
-- Player continue de tourner (et d'écouter le clavier MIDI) quand l'onglet du morceau est affiché, et la
-- fenêtre de l'instrument reste visible. Retrouvées par leur nom dans la liste des actions (pas d'ID figé).
function StageEnsureBackgroundRun()
	if not reaper.kbd_enumerateActions then return end
	local want = { -- bout de nom (minuscules) -> état voulu
		{ "run background projects", true, "stopped" }, -- (pas « run stopped… »)
		{ "run stopped background projects", true },
		{ "hide background project fx", false },
	}
	local i = 0
	while true do
		local id, name = reaper.kbd_enumerateActions(0, i)
		if not id or id == 0 then break end
		local n = (name or ""):lower()
		for _, w in ipairs(want) do
			if n:find(w[1], 1, true) and not (w[3] and n:find(w[3], 1, true)) and not n:find("play ", 1, true) then
				local st = reaper.GetToggleCommandState(id)
				if st >= 0 and (st == 1) ~= w[2] then reaper.Main_OnCommand(id, 0) end
			end
		end
		i = i + 1
	end
end

function StagePanic()
	-- notes coincées : « all notes off » et sustain relâché sur les 16 canaux
	reaper.Main_OnCommand(40345, 0) -- envoyer « all notes off » à toutes les sorties MIDI et à tous les plugins
	for ch = 0, 15 do
		reaper.StuffMIDIMessage(0, 0xB0 + ch, 64, 0)
		reaper.StuffMIDIMessage(0, 0xB0 + ch, 123, 0)
	end
	-- arrêt de la lecture dans tous les onglets
	local i = 0
	while true do
		local p = reaper.EnumProjects(i)
		if not p then break end
		reaper.OnStopButtonEx(p)
		i = i + 1
	end
	-- ex-« Custom: Reset » (sur l'onglet affiché, choix de François du 05/12/2026 : Player ou morceau)
	-- (05/12/2026) plus de changement de screenset (perturbant)
	reaper.Main_OnCommand(40020, 0) -- plus de sélection de temps ni de boucle
	reaper.Main_OnCommand(40295, 0) -- zoom sur tout le projet
	reaper.Main_OnCommand(1012, 0)  -- un cran de zoom horizontal
	reaper.Main_OnCommand(40042, 0) -- retour au début
	if reaper.GetToggleCommandState(40346) ~= 1 then reaper.Main_OnCommand(40346, 0) end -- plein écran, sans le quitter s'il y est déjà
	-- ex-Stage-AudioDeviceReset.lua : la carte son est fermée puis rouverte, sans rien afficher
	-- (API Audio_Quit / Audio_Init ; réouverture 0,3 s plus tard pour laisser le pilote se libérer)
	if reaper.Audio_Quit and reaper.Audio_Init then
		reaper.Audio_Quit()
		local t0 = reaper.time_precise()
		local function reopen()
			if reaper.time_precise() - t0 < 0.3 then reaper.defer(reopen) return end
			reaper.Audio_Init()
		end
		reaper.defer(reopen)
	elseif reaper.JS_Window_Find then -- ancien REAPER : par les Préférences audio (« Appliquer »)
		reaper.Main_OnCommand(40099, 0) -- préférences audio
		local w = reaper.JS_Window_Find("REAPER Preferences", true)
		if w then
			reaper.JS_WindowMessage_Send(w, "WM_COMMAND", 1144, 0, 0, 0) -- Appliquer
			reaper.JS_Window_Destroy(w)
		end
	end
end

function LoadIcn(icon,Idx)
	local script_path = debug.getinfo(1, "S").source:match([[^@?(.*[\/])[^\/]-$]])
	local IcnHandle = Theme.loadimg(Idx, icon) -- version du thème si elle existe
	local w, h = gfx.getimgdim(IcnHandle)
	return {Icon=IcnHandle, W=w, H=h, Idx=Idx}
end

--- Renvoie la width maximale d'un texte meme sur plusieurs lignes
function TextWidth(texte)
	    -- Diviser le texte en lignes
    local lignes = {}
    for line in texte:gmatch("[^\n]+") do
        table.insert(lignes, line)
    end

    -- Calculer la hauteur totale du texte
    local total_text_height = 0
	local Max_text_width = 0
    for _, ligne in ipairs(lignes) do
        _, text_height = gfx.measurestr(ligne)
        total_text_height = total_text_height+text_height -- Ajouter de l'espace entre les lignes
		local text_width, _ = gfx.measurestr(ligne)
		Max_text_width = math.max(Max_text_width,text_width)
    end

	return total_text_height, Max_text_width,lignes
end

-- plus grande taille de police (entre min et max) pour que le texte tienne dans max_width.
-- Recherche par dichotomie + mémoire des résultats (30/11/2026) : la recherche pas à pas créait
-- une police Windows par taille essayée (~1 s pour les grands boutons du mode concert)
local T2W_CACHE, T2W_N = {}, 0
function Text2Width(text, max_width, font_name, max_font_size, min_font_size)
  local hi = math.floor(max_font_size or 30)
  local lo = math.floor(min_font_size or 8)
  font_name = font_name or ""
  local key = text .. "\0" .. math.floor(max_width) .. "\0" .. font_name .. "\0" .. hi .. "\0" .. lo
  local hit = T2W_CACHE[key]
  if hit then gfx.setfont(1, font_name, hit) return hit end
  local function fits(fs)
    gfx.setfont(1, font_name, fs)
    for line in text:gmatch("[^\r\n]+") do
      if gfx.measurestr(line) > max_width then return false end
    end
    return true
  end
  local res
  if hi < lo then res = lo
  elseif fits(hi) then res = hi
  elseif not fits(lo) then res = lo
  else
    -- fits(lo) vrai, fits(hi) faux
    local a, b = lo, hi
    while b - a > 1 do
      local m = math.floor((a + b) / 2)
      if fits(m) then a = m else b = m end
    end
    res = a
  end
  if T2W_N > 4000 then T2W_CACHE, T2W_N = {}, 0 end
  T2W_CACHE[key], T2W_N = res, T2W_N + 1
  gfx.setfont(1, font_name, res)
  return res
end

-- fonction pour distribuer des boutons sur une largeur donnée ou à defaut sur gfx.w
local function SpreadBtn(index, total_buttons, button_width, Width)
	Width = Width or gfx.w
	local margin = 10

		local total_buttons_width = total_buttons * button_width + (total_buttons - 1) * margin
		-- Calculer la position de départ pour centrer le groupe
		local start_pos = (Width - total_buttons_width) / 2
		-- Calculer la position x pour le bouton spécifique
		local xpos = start_pos + (index - 1) * (button_width + margin)
		return xpos
end

-- Fonction afficher au centre de la fenetre
function DrawCenter( texte,font_size, y_offset, font,couleur)
    couleur = couleur or ButTxtCol
	font = font or Theme.font
	font_size = font_size or 20

    -- Récupérer la largeur et la hauteur de la fenêtre
    local window_width, window_height = gfx.w, gfx.h

    -- Définir la police et la taille de la police
    gfx.setfont(1, font, font_size)
    local total_text_height,_,lignes = TextWidth(texte)

	  -- Calculer le point de départ pour centrer le texte verticalement si y_offset n'est pas spécifié
	y_offset = y_offset or ((window_height - total_text_height) / 2)
    local x,y,w,h = window_width,y_offset,0,total_text_height

    -- Afficher chaque ligne centrée horizontalement et verticalement

    for _, ligne in ipairs(lignes) do
        text_width, _ = gfx.measurestr(ligne)
        local x_position = (window_width - text_width) / 2
        gfx.set(table.unpack(couleur)) -- Couleur blanche
        gfx.x = x_position
        gfx.y = y_offset
        gfx.drawstr(ligne)
        y_offset = y_offset + font_size -- Déplacer vers le bas pour la ligne suivante
		w = math.max(w,text_width)
		x = math.min(x_position,x)
    end

    gfx.update()
	return x,y,w,h
end

-- Choix automatique de la couleur du texte sur un background donné
function BestTextCol(bg_color)
	local r, g, b

	if type(bg_color) == "table" then
		r = bg_color[1]
		g = bg_color[2]
		b = bg_color[3]
	else
		r = ((bg_color >> 16) & 0xFF) / 255
		g = ((bg_color >> 8)  & 0xFF) / 255
		b = (bg_color         & 0xFF) / 255
	end

	-- Texte sombre du thème ou blanc, selon le meilleur contraste
	-- (on rend les couleurs liées au thème pour que les boutons suivent un changement de thème)
	return (Theme.textOn({r, g, b}) == Theme.C.white) and blanc or gris_moyen
end
-- fonction choisissant au hasard une couleur pastel
function randomPastelColor(key)
		-- Couleur douce accordée au thème choisi (voir Stage-theme.lua)
		return Theme.tint(key)
	end

-- Fonction pour convertir une couleur en binaire
function rgbToHex(color)
    -- Assure que la table a au moins trois éléments (R, G, B)
    local r = math.floor(color[3] * 255)
    local g = math.floor(color[2] * 255)
    local b = math.floor(color[1] * 255)

    -- Combine les trois composantes et retourne la couleur hexadécimale
    return (r << 16) + (g << 8) + b
end

function Hex2Rgb(color)
    -- Extraire les composantes RGB
	local r = (color ) & 0xFF
	local g = (color >> 8) & 0xFF
	local b = (color >> 16) & 0xFF
    return {r/255, g/255, b/255}
end

-- Fonction pour rechercher une action dans reaper-kb.ini et retourner son command_id
function DoUserCd(search_name,DoIt)

local scr_regex = '^SCR%s+%d+%s+%d+%s+(RS%S+)%s+"Custom:%s*([^"]+)%.lua"'
local act_regex = '^ACT%s+%d+%s+%d+%s+"([a-f0-9_]+)"%s+"Custom:%s*([^"]+)"'

    -- Chemin du fichier reaper-kb.ini
    local kb_ini_path = reaper.GetResourcePath() .. "/reaper-kb.ini"

    -- Ouvrir le fichier
    local file = io.open(kb_ini_path, "r")
    if not file then
        reaper.ShowConsoleMsg("Erreur : Impossible d'ouvrir le fichier reaper-kb.ini\n")
        return
    end

    -- Parcourir le fichier ligne par ligne
    for line in file:lines() do

		-- Extraire le command_id de la ligne correspondante
		local command_id,command_name = line:match(scr_regex )
		if command_name == search_name then
			file:close()
			IdAction = reaper.NamedCommandLookup("_"..command_id)
			if DoIt then  reaper.Main_OnCommand(IdAction,0)	end
			return IdAction
		else
			command_id,command_name = line:match(act_regex)
			if command_name == search_name then
				file:close()
				IdAction = reaper.NamedCommandLookup("_"..command_id)
				if DoIt then reaper.Main_OnCommand(IdAction,0) end
				return IdAction
			end
		end

	end
	file:close()
	reaper.ShowConsoleMsg("Aucune action trouvée contenant : " .. search_name .. "\n")
	return false
end

-- Fonction pour arrondir la position du curseur aux incréments spécifiés
function roundToStep(value, step)
	return math.floor((value + step / 2) / step) * step
end

-- Fonction générique pour vérifier si la souris drag sur un slider
function IsDragged(element)
		if gfx.mouse_cap & 1 == 1 and IsHovered(element) then -- Bouton gauche de la souris enfoncé
			element.IsDragged = true
			return true
		else
			element.IsDragged = false
			return false
		end
end

-- Fonction générique et variable globale pour detecter un drag
local DraggedThing = nil
function DraggedBox(element)
	local SeuilX = 5
    local mx, my = gfx.mouse_x, gfx.mouse_y
    local lb = gfx.mouse_cap & 1

    -- Démarrer un drag
    if not DraggedThing and lb == 1 and IsHovered(element) then
        DraggedThing = {
            start_x = mx,
            current_x = mx,
            ready = false,
            processed = false,
            kill = function(self)
                if self == DraggedThing then DraggedThing = nil end
            end
        }
    end

    -- Si drag en cours et bouton appuyé, mettre à jour la position courante
    if DraggedThing and lb == 1 and IsHovered(element) then
        DraggedThing.current_x = mx
        local dist = math.abs(DraggedThing.current_x - DraggedThing.start_x)
        if dist >= SeuilX then
            DraggedThing.ready = true
        else
            DraggedThing.ready = false
        end
    end

    -- Terminer un drag
    if DraggedThing and lb == 0 and IsHovered(element) then
        if DraggedThing.ready then
            if not DraggedThing.processed then
                DraggedThing.processed = true
                -- Calcul des bornes
                local x1, x2 = DraggedThing.start_x, DraggedThing.current_x
                DraggedThing.start, DraggedThing.finish = math.min(x1, x2), math.max(x1, x2)
                local result = DraggedThing
				local IsMulti = not (DraggedThing.start_x >= element.x and DraggedThing.start_x <= element.x+element.width)
                local IsGrowing = x1<= x2

				DraggedThing = nil
                return result,IsGrowing,IsMulti
            end
        else
            -- Drag annulé (distance < seuil)
            DraggedThing:kill()
        end
    end

    return nil
end
-- MUSICIENS AU DOIGT (03/12/2026, choix « C ») : mêmes gestes dans Régions, dans la bande d'analyse du
-- mode concert et dans Structure du morceau.
--   toucher = couper / rétablir ce musicien
--   glisser vers la droite (25 px) = lui seul (solo) ; vers la gauche = tous sauf lui
-- Le geste ne concerne que le musicien touché au départ, où que le doigt se lève ; pendant le geste, les
-- boutons montrent déjà le résultat (aperçu). Un glissé vertical (défilement) annule.
-- list : boutons (b.track, b.x, b.y, b.width, b.height) ; setMute(track, 0|1) ; blocked : pas de nouveau geste.
-- Renvoie l'aperçu { [track] = true si coupé } pendant un glissé, sinon nil.
MUSIC_SWIPE = 25
local MusicG, MusicGWas = nil, false
function MusicGesture(list, setMute, blocked)
	local down = (gfx.mouse_cap & 1) == 1
	local mx, my = gfx.mouse_x, gfx.mouse_y
	local function inside(b) return b and mx >= b.x and mx < b.x + b.width and my >= b.y and my < b.y + b.height end
	if down and not MusicGWas and not MusicG and not blocked then
		for _, b in ipairs(list) do
			if inside(b) then MusicG = { track = b.track, x0 = mx, y0 = my, b = b } break end
		end
	end
	MusicGWas = down
	local g = MusicG
	if not g then return nil end
	local dx, dy = mx - g.x0, my - g.y0
	-- le premier sens franchi décide : horizontal = glissé (le doigt peut ensuite partir n'importe où),
	-- vertical = défilement (geste annulé)
	if not g.h and not g.cancel then
		if math.abs(dx) >= MUSIC_SWIPE then g.h = true
		elseif TouchScrolling or math.abs(dy) > MUSIC_SWIPE then g.cancel = true end
	end
	local dir = (g.h and math.abs(dx) >= MUSIC_SWIPE) and (dx > 0 and 1 or -1) or 0
	local function muted(t) return (dir > 0 and t ~= g.track) or (dir < 0 and t == g.track) end
	if down then
		if dir == 0 then return nil end
		local prev = {}
		for _, o in ipairs(list) do prev[o.track] = muted(o.track) end
		return prev
	end
	MusicG = nil -- doigt levé : le geste se termine ici, quoi qu'il arrive
	if g.cancel then return nil end
	if dir ~= 0 then
		for _, o in ipairs(list) do setMute(o.track, muted(o.track) and 1 or 0) end
	elseif not g.h and inside(g.b) then -- (pas de ValidatePtr : il ne cherche que dans l'onglet affiché)
		setMute(g.track, reaper.GetMediaTrackInfo_Value(g.track, "B_MUTE") == 1 and 0 or 1)
	end
	return nil
end
-- Fonction générique  pour detecter un clic
-- Défilement commun (molette + doigt) pour les fenêtres Stage redimensionnables.
-- st = { scroll = 0 } ; zone [top, bottom[ ; contentH = hauteur totale du contenu.
-- Un glissé de plus de 10 px fait défiler et annule le clic en cours (TouchScrolling).
TouchScrolling = false
-- liste des morceaux de CC : taille de police des titres (lisible au doigt)
SONG_FS = 30
-- texte raccourci par la fin (« … ») pour tenir dans maxW px avec la police donnée
function FitText(t, maxW, face, size)
	gfx.setfont(1, face, size)
	if gfx.measurestr(t) <= maxW then return t end
	local n = utf8.len(t) or #t
	local cut = t
	while n > 1 do -- on retire un caractère entier (UTF-8) à la fois
		n = n - 1
		cut = t:sub(1, (utf8.offset(t, n + 1) or (#t + 1)) - 1)
		if gfx.measurestr(cut .. "…") <= maxW then break end
	end
	return (cut:gsub("%s+$", "")) .. "…"
end
function ScrollArea(st, top, bottom, contentH, x0, x1)
	x0, x1 = x0 or 0, x1 or gfx.w
	local before = st.scroll or 0
	local maxS = math.max(0, contentH - (bottom - top))
	local inside = gfx.mouse_x >= x0 and gfx.mouse_x < x1 and gfx.mouse_y >= top and gfx.mouse_y < bottom
	local down = (gfx.mouse_cap & 1) == 1
	if gfx.mouse_wheel ~= 0 and inside then
		st.scroll = before - gfx.mouse_wheel / 120 * 60
		gfx.mouse_wheel = 0
	end
	if down and not st.wasDown then
		TouchScrolling = false
		if inside then st.t = { y0 = gfx.mouse_y, s0 = before, moved = false } end
	end
	if st.t then
		if down then
			local dy = gfx.mouse_y - st.t.y0
			if math.abs(dy) > 10 then st.t.moved = true end
			if st.t.moved then
				st.scroll = st.t.s0 - dy
				TouchScrolling = true
			end
		else
			st.t = nil
		end
	end
	st.wasDown = down
	st.scroll = math.max(0, math.min(st.scroll or 0, maxS))
	st.max = maxS
	return math.floor(st.scroll) ~= math.floor(before)
end
-- petit indicateur de défilement à droite de la zone
function DrawScrollHint(st, top, bottom, contentH)
	if not st.max or st.max <= 0 then return end
	local h = bottom - top
	local bh = math.max(30, h * h / contentH)
	local y = top + (h - bh) * (st.scroll / st.max)
	local C = Theme and Theme.C
	if C then gfx.set(C.dim[1], C.dim[2], C.dim[3], 0.7) else gfx.set(0.5, 0.5, 0.5, 0.7) end
	gfx.rect(gfx.w - 6, y, 4, bh, 1)
end

function IsClicked(element)
    local lb = gfx.mouse_cap & 1

    -- un glissé du doigt fait défiler : pas de clic
    if TouchScrolling then
        element.ClicStarted = false
        return false
    end

    -- Bloquer clic si drag valide en cours
    if DraggedThing and DraggedThing.ready then
		element.ClicStarted = false
        return false
    end

    if lb == 1 and IsHovered(element) then
        element.ClicStarted = true
    end

    if element.ClicStarted and lb == 0 then
        element.ClicStarted = false
        if IsHovered(element) then
            return true
        end
    end

    return false
end

-- Fonction générique pour vérifier si la souris survole sur un bouton
-- afficheur LCD à 7 segments (même dessin que BeatFollow dans CC) : jusqu'à 3 chiffres calés à droite,
-- « BPM » en petit en haut à gauche, et une petite mention en bas à gauche (ex. « x0.8 »)
-- vitesse : un cran ▼ / ▲ = ± 0,1, arrondie au dixième, entre 0,25 et 2 (limite basse : celle de REAPER, qui
-- refuse moins de x0.25 ; avant le 30/11/2026 : 0,5). Juste au-dessus du plancher : 0,3 -> 0,25
function StageRateStep5(base, rate, dir)
	local r = math.floor((rate + (dir > 0 and 0.1 or -0.1)) * 10 + 0.5) / 10
	if dir > 0 and rate < 0.3 - 1e-6 then r = 0.3 end -- (de 0,25 on remonte à 0,3)
	return math.max(0.25, math.min(2, r))
end
-- texte « x0.55 » de la vitesse (x1 : rien) : 2 décimales au plus
function StageRateText(r)
	if math.abs(r - 1) <= 0.001 then return "" end
	local s = string.format("%.2f", r):gsub("0$", "")
	return "x" .. s
end
function StageDrawLCD(b, text, dimmed, sub, drawFn)
	local C = Theme.C
	b.label = ""
	b.BgColor = Theme.mix(C.text, C.accent, 0.14)
	if drawFn then drawFn(b) else b:draw() end
	local dig = C.bg
	local fs = math.max(10, math.floor(b.height * 0.2))
	gfx.setfont(1, Theme.font .. " Semibold", fs)
	gfx.set(dig[1], dig[2], dig[3], 0.65)
	gfx.x, gfx.y = b.x + 8, b.y + 4
	gfx.drawstr("BPM")
	if sub and sub ~= "" then
		gfx.setfont(1, Theme.font .. " Semibold", fs * 2) -- multiplicateur : deux fois plus gros que « BPM »
		local _, sh = gfx.measurestr(sub)
		gfx.set(dig[1], dig[2], dig[3], 0.9)
		gfx.x, gfx.y = b.x + 8, b.y + b.height - sh - 2
		gfx.drawstr(sub)
	end
	local SEG = { ["0"] = "abcdef", ["1"] = "bc", ["2"] = "abged", ["3"] = "abgcd", ["4"] = "fgbc", ["5"] = "afgcd",
		["6"] = "afgedc", ["7"] = "abc", ["8"] = "abcdefg", ["9"] = "abcdfg", ["-"] = "g", ["o"] = "cdeg", ["F"] = "afge" }
	local DH = math.floor(b.height * 0.64 + 0.5)
	local DW = math.floor(DH * 0.62 + 0.5)
	local TK = math.max(3, math.floor(DH * 0.15 + 0.5))
	local GP = math.floor(DH * 0.2 + 0.5)
	local SK, G = 0.06, 0.8
	local x0 = b.x + b.width - 9 - 3 * DW - 2 * GP
	local y0 = math.floor(b.y + (b.height - DH) / 2) + 2
	text = tostring(text or "")
	text = string.rep(" ", math.max(0, 3 - #text)) .. text:sub(-3)
	-- couleur pleine (pas de transparence) : les triangles d'un segment se recouvrent sur leurs bords, et
	-- une couleur transparente y laissait des traits plus foncés (chiffres « en contour »)
	local dc = dimmed and Theme.mix(b.BgColor, dig, 0.45) or dig
	gfx.set(dc[1], dc[2], dc[3], 1)
	local function poly(pts)
		for k = 2, #pts - 1 do gfx.triangle(pts[1][1], pts[1][2], pts[k][1], pts[k][2], pts[k + 1][1], pts[k + 1][2]) end
	end
	for i = 1, 3 do
		local on = SEG[text:sub(i, i)] or ""
		local x = x0 + (i - 1) * (DW + GP)
		local function P(px, py) return { px + (y0 + DH - py) * SK, py } end
		local m, h = y0 + DH / 2, TK / 2
		local function hs(yy) return { P(x + h + G, yy + h), P(x + TK + G, yy), P(x + DW - TK - G, yy), P(x + DW - h - G, yy + h), P(x + DW - TK - G, yy + TK), P(x + TK + G, yy + TK) } end
		local function vs(xx, ya, yb) return { P(xx + h, ya + G), P(xx + TK, ya + h + G), P(xx + TK, yb - h - G), P(xx + h, yb - G), P(xx, yb - h - G), P(xx, ya + h + G) } end
		local segs = { a = hs(y0), g = hs(m - h), d = hs(y0 + DH - TK),
			f = vs(x, y0 + h, m), b = vs(x + DW - TK, y0 + h, m), e = vs(x, m, y0 + DH - h), c = vs(x + DW - TK, m, y0 + DH - h) }
		for sg in on:gmatch(".") do poly(segs[sg]) end
	end
end

function IsHovered(element)
    return gfx.mouse_x > element.x and gfx.mouse_x < element.x + element.width
       and gfx.mouse_y > element.y and gfx.mouse_y < element.y + element.height
end

-- Fonction pour fermer toutes les fenetre de FX
-------------------------------------------------------------------------------------------------------------
-- (05/12/2026) PLAYER SANS ÊTRE AFFICHÉ
-- Player n'est affiché que s'il est le seul projet (le clavier le joue aussi en arrière-plan). Les fonctions
-- qui travaillent sur « le projet affiché » (presets, fenêtres de plugins…) passent par StageOnPlayer :
-- Player devient le projet actif le temps de la fonction (écran gelé), puis l'onglet affiché revient.
-------------------------------------------------------------------------------------------------------------
function StagePlayerProj()
	-- (05/12/2026) le Player utilisé par CC d'abord (plusieurs Player.rpp peuvent être ouverts)
	if StageCurPlayer and reaper.ValidatePtr(StageCurPlayer, "ReaProject*") then return StageCurPlayer end
	local act, afn = reaper.EnumProjects(-1)
	if ((afn or ""):match("([^\\/]+)$") or ""):lower() == "player.rpp" then return act end
	local i = 0
	while true do
		local p, fn = reaper.EnumProjects(i)
		if not p then return nil end
		if ((fn or ""):match("([^\\/]+)$") or ""):lower() == "player.rpp" then return p end
		i = i + 1
	end
end
function StageOnPlayer(fn, ...)
	local pl, cur = StagePlayerProj(), reaper.EnumProjects(-1)
	if not pl or pl == cur then return fn(...) end
	-- garde-fou lecture : les onglets qui jouent avant la bascule rejouent après, à leur position
	local playing, i = {}, 0
	while true do
		local p = reaper.EnumProjects(i)
		if not p then break end
		if (reaper.GetPlayStateEx(p) & 1) == 1 then playing[#playing + 1] = { p = p, pos = reaper.GetPlayPositionEx(p) } end
		i = i + 1
	end
	local hwnd = reaper.JS_WindowMessage_Send and reaper.GetMainHwnd()
	if hwnd then reaper.JS_WindowMessage_Send(hwnd, "WM_SETREDRAW", 0, 0, 0, 0) end
	reaper.PreventUIRefresh(1)
	reaper.SelectProjectInstance(pl)
	local r = table.pack(pcall(fn, ...))
	if reaper.ValidatePtr(cur, "ReaProject*") then reaper.SelectProjectInstance(cur) end
	reaper.PreventUIRefresh(-1)
	if hwnd then
		reaper.JS_WindowMessage_Send(hwnd, "WM_SETREDRAW", 1, 0, 0, 0)
		if reaper.JS_Window_InvalidateRect then reaper.JS_Window_InvalidateRect(hwnd, 0, 0, 10000, 10000, true) end
	end
	reaper.UpdateArrange()
	for _, t in ipairs(playing) do
		if reaper.ValidatePtr(t.p, "ReaProject*") and (reaper.GetPlayStateEx(t.p) & 1) == 0 then
			reaper.SetEditCurPos2(t.p, t.pos, false, false)
			reaper.OnPlayButtonEx(t.p)
		end
	end
	if not r[1] then error(r[2], 0) end
	return table.unpack(r, 2, r.n)
end
-- onglet à afficher à certains moments (lancement de CC, ouverture / fermeture d'un morceau) : Player
-- seulement s'il est le seul projet ; sinon le morceau pref, ou l'onglet morceau déjà affiché, ou le premier
-- autre onglet. Le reste du temps, rien n'est imposé : on peut afficher Player à la main.
function StageFrontTab(player, pref)
	local function isProj(p) return p and reaper.ValidatePtr(p, "ReaProject*") end
	if not isProj(player) then return end
	local a = reaper.EnumProjects(-1)
	if isProj(a) and a ~= player then return end -- un morceau est déjà affiché : on n'y touche pas
	local want
	if isProj(pref) and pref ~= player then want = pref end
	if not want then
		local i = 0
		while true do
			local p = reaper.EnumProjects(i)
			if not p then break end
			if p ~= player then want = p break end
			i = i + 1
		end
	end
	want = want or player
	if reaper.EnumProjects(-1) ~= want then reaper.SelectProjectInstance(want) end
end
function CloseAllFXWindows() return StageOnPlayer(CloseAllFXWindows_) end
function CloseAllFXWindows_()
    local trackCount = reaper.CountTracks(0) -- Nombre total de pistes
    for i = 0, trackCount - 1 do
        local track = reaper.GetTrack(0, i) -- Récupère la piste
        if track then
            local fxCount = reaper.TrackFX_GetCount(track) -- Nombre de FX sur la piste
            for j = 0, fxCount - 1 do
                if reaper.TrackFX_GetOpen(track, j) then -- Vérifie si la fenêtre du FX est ouverte
                    reaper.TrackFX_SetOpen(track, j, false) -- Ferme la fenêtre du FX
                end
            end
        end
    end
end

function createButton(x, y, width, height, label, BgColor, FtColor, FtSize, textFlags, action)
    return {
        x = x, y = y,
        width = width, height = height,
        label = label,
        BgColor = BgColor or ButBgDefault,
        BgDefault = BgColor or ButBgDefault,
        FtColor = FtColor or ButTxtCol,
        FtColDefault = FtColor or BestTextCol(BgColor or ButBgDefault),
        FtSize = FtSize or 20,
        textFlags = textFlags or FlagHVCent,
        action = action,
        IsSelected = false,
        IsHovered = false,
        IsClicked = false,

        radius = 8,      -- arrondi des coins (0 = carré)
        hoverAmt = 0,    -- 0..1, sert à l'animation du survol

        -- Change la couleur du bouton
        setColor = function(self, newColor)
            self.BgColor = newColor
        end,

        -- Fonction pour calculer la taille de police optimale
        calculateOptimalFontSize = function(self, text)
            if self.fixedFs then return self.FtSize end -- taille imposée (le texte est déjà raccourci à la largeur)
            -- Cache : on ne recalcule que si le texte ou la taille du bouton change
            if self.fsText == text and self.fsW == self.width and self.fsH == self.height then
                return self.fsValue
            end

            local maxWidth = self.width * 0.90
            local maxHeight = self.height * 0.80
            local fontSize = self.FtSize or 20
            local minFontSize = 8

            while fontSize > minFontSize do
                gfx.setfont(1, Theme.font, fontSize)
                local textHeight, textWidth = TextWidth(text)
                if textWidth <= maxWidth and textHeight <= maxHeight then break end
                fontSize = fontSize - 1
            end

            self.fsText, self.fsW, self.fsH, self.fsValue = text, self.width, self.height, fontSize
            return fontSize
        end,

        draw = function(self)
            Theme.tick() -- applique un changement de thème fait dans une autre fenêtre
            local C = Theme.C
            -- signale qu'un bouton est sous la souris (pour ne pas déplacer la fenêtre à sa place)
            if gfx.mouse_x >= self.x and gfx.mouse_x < self.x + self.width
               and gfx.mouse_y >= self.y and gfx.mouse_y < self.y + self.height then
                Theme.overButton = true
                -- bulle d'aide : texte donné au bouton (tip), sinon celui de son icône
                local tip = self.tip or (type(self.label) == "table" and Theme.tipFor(self.label.Icon))
                if tip then Theme.tipCand = { x = self.x, y = self.y, w = self.width, h = self.height, text = tip } end
            end
            local x, y = math.floor(self.x), math.floor(self.y)
            local w, h = math.floor(self.width), math.floor(self.height)
            local r = math.floor(math.min(self.radius, w / 2, h / 2))
            local push = self.IsClicked and 1 or 0   -- le bouton s'enfonce d'1px au clic

            -- Animation du survol (transition douce)
            local target = self.IsHovered and 1 or 0
            self.hoverAmt = self.hoverAmt + (target - self.hoverAmt) * 0.25
            if math.abs(target - self.hoverAmt) < 0.01 then self.hoverAmt = target end

            ---- Cas d'un texte en label --------------------------------------------
            if type(self.label) == "string" then
                local optimalFontSize = self:calculateOptimalFontSize(self.label)
                local style = Theme.style
                local hov = self.hoverAmt

                -- rectangle plein à coins arrondis
                local function fillRound(xx, yy, ww, hh, rad, col, alpha)
                    -- rayon limité pour que les cercles des coins ne dépassent pas du bouton
                    -- (sinon petites bosses en haut et en bas des pilules)
                    rad = math.floor(math.max(0, math.min(rad, (ww - 1) / 2, (hh - 1) / 2)))
                    gfx.set(col[1], col[2], col[3], alpha or 1)
                    if rad < 1 then gfx.rect(xx, yy, ww, hh, 1) return end
                    gfx.rect(xx + rad, yy, ww - 2 * rad, hh, 1)
                    gfx.rect(xx, yy + rad, ww, hh - 2 * rad, 1)
                    gfx.circle(xx + rad,          yy + rad,          rad, 1, 1)
                    gfx.circle(xx + ww - rad - 1, yy + rad,          rad, 1, 1)
                    gfx.circle(xx + rad,          yy + hh - rad - 1, rad, 1, 1)
                    gfx.circle(xx + ww - rad - 1, yy + hh - rad - 1, rad, 1, 1)
                end
                local function outline(xx, yy, ww, hh, rad, col, thick)
                    gfx.set(col[1], col[2], col[3], 1)
                    for t = 0, (thick or 1) - 1 do
                        local iw, ih = ww - 1 - 2 * t, hh - 1 - 2 * t
                        local rr = math.floor(math.max(0, math.min(rad - t, (iw - 1) / 2, (ih - 1) / 2)))
                        gfx.roundrect(xx + t, yy + t, iw, ih, rr, 1)
                    end
                end
                local function hovered(col, k)
                    return Theme.mix(col, Theme.textOn(col), (k or 0.06) * hov + (self.IsClicked and 0.08 or 0))
                end
                -- Texte sur une ou plusieurs lignes ("\n"), dessiné ligne par ligne
                -- (drawstr ne gère pas bien le centrage vertical d'un texte multi-ligne)
                local function label(col, xx, yy, ww, hh, flags)
                    local lines = {}
                    for l in (self.label .. "\n"):gmatch("(.-)\n") do lines[#lines + 1] = l end
                    local fs = optimalFontSize
                    -- régions : police demi-grasse et jamais minuscule (le texte trop long est abrégé « … »)
                    local reg = self.kind == "region"
                    local face = (reg or self._selDraw) and (Theme.font .. " Semibold") or Theme.font
                    local minFs = reg and 12 or 8
                    if reg then fs = 21 end -- même taille pour toutes les régions
                    gfx.setfont(1, face, fs)
                    local _, lh = gfx.measurestr("Ag")
                    if lh * #lines > hh and #lines > 0 then -- trop haut pour la zone : on réduit
                        fs = math.max(minFs, math.floor(fs * hh / (lh * #lines)))
                        gfx.setfont(1, face, fs)
                        _, lh = gfx.measurestr("Ag")
                    end
                    local split = reg and self.bpm ~= nil and #lines >= 2 -- (2e ligne : mesure à gauche, tempo à droite)
                    if reg then
                        for i, l in ipairs(lines) do
                            if not (split and i == 2) and gfx.measurestr(l) > ww - 4 then
                                local t = l
                                while #t > 1 and gfx.measurestr(t .. "…") > ww - 4 do
                                    local ok, o = pcall(utf8.offset, t, -1)
                                    t = t:sub(1, ((ok and o) or #t) - 1)
                                end
                                lines[i] = (#t > 0 and t or "") .. "…"
                            end
                        end
                    end
                    gfx.set(col[1], col[2], col[3], col[4] or 1)
                    local ty = yy
                    if (flags & 4) ~= 0 then ty = yy + (hh - lh * #lines) / 2 end
                    for i, l in ipairs(lines) do
                        if reg and i == 2 then -- mesures : police normale, couleur secondaire (sauf cartes colorées)
                            gfx.setfont(1, Theme.font, fs - 1)
                            local c2 = (style ~= "atelier") and C.muted or col
                            gfx.set(c2[1], c2[2], c2[3], 1)
                        end
                        if split and i == 2 then
                            -- (01/12/2026) mesure de départ calée à gauche (couleur secondaire), tempo moyen de
                            -- la région calé à droite (couleur du texte) ; trop étroit : le tempo seul
                            local m0 = l:match("^%s*(%-?%d+)") or ""
                            local bt = tostring(self.bpm)
                            local mw, bw = gfx.measurestr(m0), gfx.measurestr(bt)
                            local yy2 = math.floor(ty + (i - 1) * lh)
                            if mw + bw + 18 <= ww then
                                gfx.x, gfx.y = math.floor(xx + 7), yy2
                                gfx.drawstr(m0)
                            end
                            if bw + 10 <= ww then
                                gfx.set(col[1], col[2], col[3], col[4] or 1)
                                gfx.x, gfx.y = math.floor(xx + ww - bw - 7), yy2
                                gfx.drawstr(bt)
                            end
                            goto nextLine
                        end
                        do
                        local tw = gfx.measurestr(l)
                        local tx = xx
                        if (flags & 1) ~= 0 then tx = xx + (ww - tw) / 2
                        elseif (flags & 2) ~= 0 then tx = xx + ww - tw end
                        gfx.x, gfx.y = math.floor(tx), math.floor(ty + (i - 1) * lh)
                        gfx.drawstr(l)
                        end
                        ::nextLine::
                    end
                end

                if self.kind == "region" then
                    ------------------------------------------------ RÉGIONS
                    local raw = Theme.vivid(self.regionColor or C.blue)
                    local cur = self.isCurrent
                    local tFill, tText = Theme.regionColors(self.regionName, cur)
                    if tFill and style ~= "atelier" then raw = cur and tFill or (C.dark and tText or tFill) end
                    if tFill and style == "atelier" then
                        -- thème à régions typées : la région en cours est la seule couleur franche
                        if not self.IsClicked then fillRound(x, y + 2, w, h, 10, {0, 0, 0}, C.shadowA) end
                        fillRound(x, y + push, w, h, 10, cur and tFill or hovered(tFill))
                        label(tText, x, y + push, w, h, FlagHVCent)
                    elseif style == "scene" then
                        local fill = cur and Theme.mix(raw, C.panel, 0.82) or hovered(C.panel)
                        fillRound(x, y + push, w, h, 6, fill)
                        outline(x, y + push, w, h, 6, cur and raw or C.line, cur and 2 or 1)
                        fillRound(x + 6, y + push + 6, w - 12, 4, 2, raw)
                        label(C.text, x, y + push + 12, w, h - 12, FlagHVCent)
                    elseif style == "epure" then
                        local bh = cur and 12 or 7
                        fillRound(x + 2, y + push + (cur and 0 or 2), w - 4, bh, bh / 2, Theme.mix(raw, C.bg, 0.15 * (1 - hov)))
                        label(C.text, x, y + push + 13, w, h - 13, FlagHVCent)
                    else -- atelier
                        local fill = hovered(Theme.soft(self.regionColor or C.blue))
                        if not self.IsClicked then fillRound(x, y + 2, w, h, 10, {0, 0, 0}, C.shadowA) end
                        fillRound(x, y + push, w, h, 10, fill)
                        if cur then outline(x, y + push, w, h, 10, C.accent, 2) end
                        label(Theme.textOn(fill), x, y + push, w, h, FlagHVCent)
                    end

                elseif self.kind == "musician" then
                    ------------------------------------------------ MUSICIENS (actif / coupé)
                    local on = not self.isMuted
                    local tc = on and C.text or C.dim
                    local ind = 10 -- taille de l'indicateur
                    gfx.setfont(1, Theme.font, optimalFontSize)
                    local tw, th = gfx.measurestr(self.label)
                    local total = ind + 10 + tw
                    local cx0 = x + math.max(8, (w - total) / 2)
                    local cy = y + push + h / 2
                    if style == "scene" then
                        fillRound(x, y + push, w, h, 6, on and hovered(C.btn) or C.bg)
                        outline(x, y + push, w, h, 6, on and C.line2 or C.line)
                        if on then
                            gfx.set(C.ok[1], C.ok[2], C.ok[3], 0.25)
                            gfx.circle(cx0 + ind / 2, cy, ind / 2 + 4, 1, 1)
                        end
                        local lc = on and C.ok or C.line2
                        gfx.set(lc[1], lc[2], lc[3], 1)
                        gfx.circle(cx0 + ind / 2, cy, ind / 2, 1, 1)
                    elseif style == "epure" then
                        if on then fillRound(x, y + push, w, h, 8, hovered(C.panel2)) end
                        local sq = 14
                        if on then
                            fillRound(cx0, cy - sq / 2, sq, sq, 3, C.ok)
                            gfx.set(1, 1, 1, 1)
                            gfx.line(cx0 + 3, cy, cx0 + 6, cy + 3, 1)
                            gfx.line(cx0 + 6, cy + 3, cx0 + 11, cy - 3, 1)
                        else
                            outline(cx0, cy - sq / 2, sq, sq, 3, C.line2)
                        end
                        ind = sq
                    else -- atelier : carte teintée de violet quand le musicien joue (le vert est déjà partout)
                        local mc = Theme.mix(C.blue, C.accent, 0.35) -- violet du thème
                        local rr = 8 -- coins peu arrondis : boutons plus carrés
                        if on and not self.IsClicked then fillRound(x, y + 2, w, h, rr, {0, 0, 0}, C.shadowA) end
                        local pf = C.dark and Theme.mix(mc, C.panel, 0.6) or Theme.mix(mc, C.panel, 0.8)
                        local pl = Theme.mix(mc, C.panel, 0.45)
                        if Theme.current == "reaper" then
                            -- thème Reaper : à peine teinté, proche du fond
                            pf, pl = Theme.mix(mc, C.panel, 0.88), Theme.mix(mc, C.panel, 0.75)
                        end
                        fillRound(x, y + push, w, h, rr, on and hovered(pf) or C.bg)
                        outline(x, y + push, w, h, rr, on and pl or C.line)
                        if on then tc = C.dark and C.text or Theme.mix(mc, C.text, 0.55) end
                        local dc = on and mc or C.line2
                        gfx.set(dc[1], dc[2], dc[3], 1)
                        gfx.circle(cx0 + ind / 2, cy, ind / 2 - 1, 1, 1)
                    end
                    gfx.set(tc[1], tc[2], tc[3], 1)
                    gfx.x, gfx.y = cx0 + ind + 10, cy - th / 2
                    gfx.drawstr(self.label)

                else
                    ------------------------------------------------ BOUTONS ORDINAIRES
                    -- Couleur de base : sélection = accent, sauf si couleur forcée via setColor
                    local c = self.BgColor
                    local isAccent = self.IsSelected and (self.BgColor == self.BgDefault)
                    if isAccent then c = ButHighlight end
                    local selected = isAccent or c == ButHighlight
                    local isDefault = (c == ButBgDefault)

                    local fill, rad, shadow, border
                    -- sélection façon Material Design : conteneur « sélectionné » vert doux,
                    -- texte demi-gras (la couleur n'est pas le seul indice ; plus de coche depuis le 29/11/2026)
                    local matSel = selected and style ~= "epure"
                    if style == "scene" then
                        fill = hovered({c[1], c[2], c[3]}); rad = 6; shadow = false; border = C.line
                    elseif style == "epure" then
                        if selected then
                            fill = C.blue
                            -- thème Reaper : bleu de sélection adouci vers le fond (trop de contraste)
                            if Theme.current == "reaper" then fill = hovered(Theme.mix(C.blue, C.panel, 0.5)) end
                        elseif isDefault then fill = hovered(C.panel2)
                        else fill = hovered({c[1], c[2], c[3]}) end
                        rad = 8; shadow = false; border = nil
                    else
                        fill = hovered({c[1], c[2], c[3]}, 0.07); rad = r; shadow = true
                        border = Theme.mix(C.btnBorder, C.accent, 0.6 * hov)
                    end
                    if self.roundR then rad = self.roundR end -- arrondi imposé (boutons des ailes de CC), quel que soit le style

                    if shadow and not self.IsClicked then
                        gfx.set(0, 0, 0, C.shadowA)
                        gfx.roundrect(x, y + 2, w - 1, h - 1, rad, 1)
                        gfx.set(0, 0, 0, C.shadowA * 0.5)
                        gfx.roundrect(x, y + 3, w - 1, h - 1, rad, 1)
                    end
                    local selText
                    if matSel then
                        if C.dark then
                            fill = hovered(Theme.mix(C.ok, C.panel, 0.45)); selText = C.white or {1, 1, 1}
                        else
                            fill = hovered(Theme.mix(C.ok, {1, 1, 1}, 0.72)); selText = Theme.mix(C.ok, {0, 0, 0}, 0.65)
                        end
                        -- couleurs de sélection propres au bouton (presets de CC, 29/11/2026)
                        if self.selFill then fill = hovered(self.selFill) end
                        if self.selText then selText = self.selText end
                    end
                    local fa = FlashAmount(self)
                    if fa > 0 then -- clignotement après un enregistrement (comme l'ancien BlinkButton : +0,3)
                        fill = { math.min(1, fill[1] + 0.3), math.min(1, fill[2] + 0.3), math.min(1, fill[3] + 0.3), 1 }
                    end
                    fillRound(x, y + push, w, h, rad, fill)
                    if border then outline(x, y + push, w, h, rad, border) end

                    -- Texte : couleur lisible sur le fond, sauf couleur imposée
                    local fc = self.FtColor
                    if selected or fc == blanc or fc == ButTxtCol or fc == gris_moyen or fc == nil then
                        fc = Theme.textOn(fill)
                    end
                    local tx = x
                    if (self.textFlags & 1) == 0 then tx = x + 10 end -- justifié à gauche : padding
                    if matSel then
                        fc = selText
                        self._selDraw = true
                        local cw = 0 -- (plus de coche devant le sélectionné, 29/11/2026 : fond et demi-gras suffisent)
                        if cw > 0 then
                            -- coche dessinée juste avant le texte centré
                            gfx.setfont(1, Theme.font .. " Semibold", optimalFontSize or self.FtSize or 20)
                            local tw = gfx.measurestr((self.label:gsub("\n.*", "")))
                            local tStart = ((self.textFlags & 1) == 0) and (tx + cw) or (tx + cw + (w - (tx - x) - cw - tw) / 2)
                            local cxk, cyk = math.floor(tStart - 15), math.floor(y + push + h / 2)
                            gfx.set(fc[1], fc[2], fc[3], 1)
                            for d = 0, 1 do
                                gfx.line(cxk, cyk + d, cxk + 4, cyk + 4 + d, 1)
                                gfx.line(cxk + 4, cyk + 4 + d, cxk + 11, cyk - 4 + d, 1)
                            end
                        end
                        label(fc, tx + cw, y + push, w - (tx - x) - cw, h, self.textFlags)
                        self._selDraw = nil
                    else
                        label(fc, tx, y + push, w - (tx - x), h, self.textFlags)
                    end
                end

            -- cas d'une icone
            elseif type(self.label) == "table" then
                local icon = self.label.Icon
                local frames = self.label.frames

                if self.toggle ~= nil then -- bascule : voir DrawToggleIcon
                    DrawToggleIcon(icon, frames, x + push, y + push, w, h, self.toggle, IsHovered(self))
                    return
                end
                local offset = self.offset or 1
                if offset > frames then offset = frames end
                if offset < 1 then offset = 1 end

                local frameWidth = gfx.getimgdim(icon) / frames
                local frameHeight = select(2, gfx.getimgdim(icon))
                local srcX = frameWidth * (offset - 1)

                gfx.a = 1
                gfx.blit(icon, 1, 0, srcX, 0, frameWidth, frameHeight, x + push, y + push, w, h)
                gfx.a = 1
            end
        end,
----------------------------------------------------------------
        Clicked = function(self)
            return IsClicked(self)
        end
    }
end

-- Fonction pour faire clignoter un bouton pendant un certain nombre de fois
-- Clignotement d'enregistrement, identique à l'ancienne Liste des presets (BlinkButton) :
-- 8 phases de 0,1 s, le fond alterne entre sa couleur et cette couleur éclaircie de +0,3.
-- Mémorisé aussi par libellé, pour survivre aux reconstructions de la fenêtre (CC).
FlashLabels = {}
function FlashButton(b, dur)
	local t = reaper.time_precise()
	b.flashT0, b.flashDur = t, dur or 0.8
	if b.label and type(b.label) == "string" then FlashLabels[b.label] = { t = t, d = b.flashDur } end
end
-- fait clignoter, par son libellé, un bouton qui sera peut-être reconstruit entre-temps
function FlashLabel(label, dur)
	if label then FlashLabels[label] = { t = reaper.time_precise(), d = dur or 0.8 } end
end
function FlashAmount(b)
	local t0, d = b.flashT0, b.flashDur
	local f = type(b.label) == "string" and FlashLabels[b.label]
	if f and (not t0 or f.t > t0) then t0, d = f.t, f.d end
	if not t0 then return 0 end
	local e = reaper.time_precise() - t0
	if e >= d or e < 0 then return 0 end
	return (math.floor(e / 0.1) % 2 == 1) and 1 or 0 -- phases impaires : éclairci
end

function BlinkButton(button)

    local blinkCount = 8  -- Nombre de clignotements
    local currentBlink = 0
    local blinkInterval = 0.1  -- Intervalle entre les clignotements en secondes
    local lastBlinkTime = reaper.time_precise()
    local originalColor = {table.unpack(button.BgColor)}  -- Mémoriser la couleur d'origine

    -- Fonction de clignotement
	button.Blinking = true
    local function blink()
        local now = reaper.time_precise()
        if currentBlink < blinkCount then
            -- Vérifier si l'intervalle de temps est écoulé
            if now - lastBlinkTime >= blinkInterval then
                -- Alterner entre la couleur normale et la couleur de survol
                local color = (currentBlink % 2 == 0) and originalColor or {originalColor[1] + 0.3, originalColor[2] + 0.3 , originalColor[3] + 0.3, 1}
                button:setColor(color)  -- Applique la couleur au bouton
                gfx.update()
                -- Mettre à jour le temps du dernier clignotement
                lastBlinkTime = now
                currentBlink = currentBlink + 1
            end
            -- Reprogrammer le prochain clignotement
            reaper.defer(blink)
        else
            -- Réinitialiser la couleur du bouton après le dernier clignotement
            button:setColor(originalColor)  -- Restaurer la couleur d'origine
			button.Blinking = false
            gfx.update()
        end
    end

    -- Démarrer le clignotement
    blink()
end





-- Fonction pour retrouver la position de la fenetre
function LoadWindowPos(Window_Name)
	local WdwX = tonumber(reaper.GetExtState(Window_Name, "WindowX")) or 100
	local WdwY = tonumber(reaper.GetExtState(Window_Name, "WindowY")) or 100
	return WdwX,WdwY
end

-- Fonction pour sauver la position de la fenetre
function SaveWindowPos(Window_Name)
	local _, x, y, _ = gfx.dock(-1, 0, 0, 0, 0) -- cherche et donne la position de la fenetre active mystere
	if not x or x < -10000 or y < -10000 or x > 10000 or y > 10000 then return end -- (encore hors de l'écran, à l'ouverture)
	if Theme and Theme.insets then x = x + (Theme.insets()) end -- aile gauche ouverte : position du milieu
	-- (05/12/2026) écriture (persistante) seulement si la fenêtre a bougé : plus à chaque image
	SavedWinPos = SavedWinPos or {}
	local k = x .. "," .. y
	if SavedWinPos[Window_Name] == k then return end
	SavedWinPos[Window_Name] = k
	reaper.SetExtState(Window_Name, "WindowX", x, true)
	reaper.SetExtState(Window_Name, "WindowY", y, true)
end

	-- Récupère les dimensions de la fenêtre principale
function GetWSize()
    local retval, MainLeft, MainTop, MainRight, MainBottom = reaper.JS_Window_GetRect(reaper.GetMainHwnd())
	local MainWidth, MainHeight = 0,0
    if retval then
        MainWidth = MainRight - MainLeft
        MainHeight = MainBottom - MainTop
		return MainWidth,MainHeight
    end
end
-------------------------------------------------------------------------------------------------------------
------------------------------------------------MENU PRESETS-------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------------------
------------------------------------------------METRONOME----------------------------------------------------
-------------------------------------------------------------------------------------------------------------




--Affiche la fenetre Tap Bpm


-------------------------------------------------------------------------------------------------------------
------------------------------------------------------------VIEWPRESETS----------------------------------------
-------------------------------------------------------------------------------------------------------------

-- Fonction pour sauver un fichier chunk contenant tous les parametres du track 0
function SaveTrackChunk()
	-- Demander un nom de fichier valide
	local filename = InputName("Titre")

	-- Vérifier si un nom a été saisi
	if filename then
		-- Vérifier si le nom est valide
		while not CheckName(filename) do
			filename = InputName("Caracteres invalides")  -- Rouvrir la boîte
			if not filename then break end  -- Si l'utilisateur annule
		end

		-- Afficher le nom du fichier valide
		if filename  then
			SaveTheChunk(filename..".chunk")
			-- Enregistrement sans persistance - Fermez et rouvrez Reaper : la donnée ne sera plus disponible.
			reaper.SetExtState(PresetWindow, "CurrentPreset", filename, false)
			return filename  -- Renvoie le nom de fichier validé
		end
	end
	return nil  -- Renvoie nil si aucun nom valide n'est saisi
end

-- Fonction pour vérifier si un nom de fichier est valide sous Windows
function CheckName(filename)
    -- Liste des caractères interdits
    local invalid_chars = '[\\/:*?"<>|]'
    -- Vérifier si le nom de fichier contient des caractères interdits
    return (not filename:match(invalid_chars)) and filename ~= ""
end

-- Fonction pour afficher la boîte de saisie et récupérer l'input
function InputName(message)

-- Récupérer une donnée persistante
	local CurrentPreset = reaper.GetExtState(PresetWindow, "CurrentPreset")
	-- si pas de extstate on prend le nom du projet
	-- (05/12/2026) nom de Player, même s'il n'est pas l'onglet affiché
	local ProjectName = (reaper.GetProjectName(StagePlayerProj() or 0) or ""):match("(.+)%..+$") or "Titre"

	if ProjectName == "Player" and CurrentPreset == "Default" then CurrentPreset = "Titre" else end
	if CurrentPreset == "Default" then
		CurrentPreset = ProjectName
	end

    local retval, filename = reaper.GetUserInputs(message, 1, "Entrez un", CurrentPreset)

    if retval then
        return filename
    else
        return nil
    end
end

-- Fonction pour supprimer un fichier chunk avec une boîte de confirmation
function DelChunk(Titre)

    -- Obtenir le chemin du script en cours d'exécution
    local script_path = debug.getinfo(1, "S").source:match("^@(.+/)")
    if not script_path then
        reaper.ShowConsoleMsg("Erreur : Impossible de déterminer le chemin du script.\n")
        return false
    end

    -- Construire le chemin vers le répertoire "chunks"
    local chunk_path = StageChunksDir() .. Titre .. ".chunk"

    -- Vérifier si le fichier existe
    local file = io.open(chunk_path, "r")
    if not file then
        reaper.ShowConsoleMsg("Erreur : le preset « " .. Titre .. " » n'existe pas.\n")
        return false
    end
    file:close()

    -- Boîte de confirmation
    local confirm = reaper.ShowMessageBox("Supprimer le preset « " .. Titre .. " » ?", "Effacer", 4)
    if confirm ~= 6 then -- 6 correspond au bouton "Oui"
        return false
    end

    -- Supprimer le fichier
    local success, err = os.remove(chunk_path)
    if success then
        return true
    else
        reaper.ShowConsoleMsg("Erreur : impossible de supprimer le preset « " .. Titre .. " ». Raison : " .. err .. "\n")
        return false
    end
end
-- Fonction pour sauvegarder le chunk du track 0 dans un fichier
function SaveTheChunk(filename) return StageOnPlayer(SaveTheChunk_, filename) end -- (05/12/2026) toujours sur Player
function SaveTheChunk_(filename)
    -- Obtenir le chemin du script en cours d'exécution
    local script_path = debug.getinfo(1, "S").source:match("^@(.+/)")
    if not script_path then
        reaper.ShowConsoleMsg("Erreur : Impossible de déterminer le chemin du script.\n")
        return
    end

    -- Créer le chemin vers le sous-répertoire "chunks"
    local chunks_dir = StageChunksDir()
    -- Vérifier si le répertoire "chunks" existe, sinon le créer
    if not reaper.RecursiveCreateDirectory(chunks_dir, 0) then
        reaper.ShowConsoleMsg("Erreur : impossible de créer le dossier des presets.\n")
        return
    end

    -- Construire le chemin complet vers le fichier
    local filepath = chunks_dir .. filename

    -- Obtenir le track 0
    local track = reaper.GetTrack(0, 0)
    if not track then
        reaper.ShowConsoleMsg("Erreur : aucune piste trouvée (la piste 1 est vide).\n")
        return
    end

    -- Obtenir le chunk du track
    local retval, chunk = reaper.GetTrackStateChunk(track, "", false)
    if not retval then
        reaper.ShowConsoleMsg("Erreur : impossible de lire le preset de la piste.\n")
        return
    end

	-- tempo et mesure du preset (28/11/2026) : morceau lié ouvert → recalcul, sinon on garde
	-- ceux du fichier, sinon 120 en 4/4 (voir PresetSig)
	local CalcTempo, num, denom = PresetSig(filename)
	local content = "<Sig>\n"        ..
		"<Tempo>"..CalcTempo.."</Tempo>\n" ..
		"<Num>"..num.."</Num>\n"       ..
		"<Denom>"..denom.."</Denom>\n" ..
		"</Sig>\n"                     ..
		(ChunkTypeTag(filename) and ("<Type>" .. ChunkTypeTag(filename) .. "</Type>\n") or "") .. -- type : conservé
		LiveSet.Block(LiveSet.Songs(filename), "\n") .. -- lien avec les morceaux : conservé
		"<Chunk>\n"..chunk.."</Chunk>"

    -- Écrire le chunk dans le fichier
    local file = io.open(filepath, "w")
    if file then
        file:write(content)
        file:close()
    else
        reaper.ShowConsoleMsg("Erreur : Impossible d'écrire dans le fichier.\n")
    end
end
-- BeatFollow : au choix du set, envoie « tempo;instant;morceaux liés » (tempo 0 = inconnu). L'extension
-- préremplit la case de plage (Lent, Moyen, Rapide) d'après ce tempo et en part ; un nouveau set efface
-- la case choisie à la main
function BFSendSetTempo(bpm, projs)
	bpm = tonumber(bpm) or 0
	if bpm < 0 then bpm = 0 end
	reaper.SetExtState("BeatFollow", "plage", "", false)
	reaper.SetExtState("BeatFollow", "tempo_set", string.format("%.2f;%.3f;%s", bpm, reaper.time_precise(), projs or ""), false)
end
function BFSendSetTempoOf(filename)
	if not filename or filename == "Default.chunk" then BFSendSetTempo(0) return end -- pas de set
	local script_path = debug.getinfo(1, "S").source:match("^@(.+/)")
	local f = io.open(StageChunksDir() .. filename, "r")
	if not f then BFSendSetTempo(0) return end
	local head = f:read(3000) or ""
	f:close()
	local projs = {}
	local ls = head:match("<LiveSet>(.-)</LiveSet>") or ""
	for m in ls:gmatch("<Morceau>(.-)</Morceau>") do projs[#projs + 1] = m end
	BFSendSetTempo(head:match("<Tempo>(.-)</Tempo>"), table.concat(projs, "|"))
end
-- Fonction pour charger un chunk dans le track 0 depuis un fichier
function LoadTheChunk(filename) StageChunkGen = (StageChunkGen or 0) + 1 return StageOnPlayer(LoadTheChunk_, filename) end -- (05/12/2026) toujours sur Player
function LoadTheChunk_(filename)

    -- Obtenir le chemin du script en cours d'exécution
    local script_path = debug.getinfo(1, "S").source:match("^@(.+/)")
    if not script_path then
        reaper.ShowConsoleMsg("Erreur : Impossible de déterminer le chemin du script.\n")
        return
    end

    -- Construire le chemin vers le sous-répertoire "chunks"
    local chunks_dir = StageChunksDir()
    local filepath = chunks_dir .. filename -- Chemin complet du fichier

    -- Vérifier si le track 0 existe
    local track = reaper.GetTrack(0, 0)
    if not track then
        reaper.ShowConsoleMsg("Erreur : aucune piste trouvée (la piste 1 est vide).\n")
        return
    end

    -- Lire le chunk depuis le fichier
    local file = io.open(filepath, "r")
    if not file then
        reaper.ShowConsoleMsg("Erreur : Impossible d'ouvrir le fichier : " .. filepath .. "\n")
        return
    end

    local content = file:read("*all")
    file:close()

    -- Extraire les informations de la signature temporelle
    local Tempo = content:match("<Tempo>(.-)</Tempo>")
    local Num = content:match("<Num>(.-)</Num>")
    local Denom = content:match("<Denom>(.-)</Denom>")

    -- Extraire le chunk du track
    local chunk = content:match("<Chunk>(.-)</Chunk>")

	local project = 0
	-- Paramètres pour le nouveau marqueur
	local timepos = 0  -- Début du projet (en secondes)
	local lineartempo = false -- Tempo linéaire (non utilisé ici mais nécessaire pour la fonction)

    -- Restaurer la signature temporelle
    if reaper.GetProjectName(0) == PlayerProject or (filename ~= "Default.chunk" ) then
		if not Num  or not Denom then
			reaper.ShowConsoleMsg("Erreur : Signature temporelle non trouvée dans le fichier.\n")
		end
	end

    local ProjectLength = reaper.GetProjectLength(0)

	-- tempo et mesure du preset (28/11/2026) : la carte de tempo de Player est effacée (elle n'a rien
	-- à y faire) et remplacée par un seul marqueur au début, au tempo et à la mesure du preset
	-- (120 en 4/4 s'il n'en a pas) ; la vitesse revient à x1
	local newplayrate = 1
	local bpm = tonumber(Tempo) or 120
	if bpm <= 0 then bpm = 120 end
	-- BeatFollow : le tempo du set fixe sa plage de détection (l'octave centrée sur ce tempo) et son point de départ
	BFSendSetTempoOf(filename)
	local n, d = tonumber(Num) or 4, tonumber(Denom) or 4
	for i = reaper.CountTempoTimeSigMarkers(project) - 1, 0, -1 do reaper.DeleteTempoTimeSigMarker(project, i) end
	reaper.SetTempoTimeSigMarker(project, -1, timepos, -1, -1, bpm, n, d, lineartempo)
	-- motif de clic standard (fort puis faibles : ABBB en 4/4) ; efface un motif laissé par un ancien décompte
	reaper.TimeMap_GetMetronomePattern(project, timepos, "SET:A" .. string.rep("B", math.max(0, math.floor(n) - 1)))
	reaper.UpdateTimeline()
	reaper.CSurf_OnPlayRateChange(newplayrate)

	-- sauvegarde des notes existante qui risquent l'ecrasement par SetTrackStateChunk
	local _, existing_note = reaper.GetSetMediaTrackInfo_String(track, "P_EXT:note", "", false)
    -- Appliquer le chunk au track ainsi que la note prexistant
    local retval = reaper.SetTrackStateChunk(track, chunk, false)
	reaper.GetSetMediaTrackInfo_String(track, "P_EXT:note", existing_note, true)

	reaper.SetOnlyTrackSelected(track)
    if retval then
		-- Enregistrement sans persistance - Fermez et rouvrez Reaper : la donnée ne sera plus disponible.
		reaper.SetExtState(PresetWindow, "CurrentPreset", filename:match("^(.-)%.%w+$"), false)
	else
        reaper.ShowConsoleMsg("Erreur : impossible de charger le preset dans la piste.\n")
    end

	reaper.SetMediaTrackInfo_Value(track, "B_SOLO_DEFEAT", 1) -- empeche les autres track solo de muted ce track

	return tonumber(Tempo),newplayrate
end

-- Fonction pour lire le contenu d'un répertoire et créer une liste adaptée au menu
function ListChunks() return StageOnPlayer(ListChunks_) end -- (05/12/2026) filtre sur le nom de Player
function ListChunks_()
    -- Obtenir le chemin du script en cours d'exécution
    local script_path = debug.getinfo(1, "S").source:match("^@(.+/)")
    if not script_path then
        reaper.ShowConsoleMsg("Erreur : Impossible de déterminer le chemin du script.\n")
        return
    end

    -- Construire le chemin vers le répertoire "chunks"
    local chunks_dir = StageChunksDir()

    -- Vérifier si le répertoire existe
    local dir_handle = reaper.EnumerateFiles(chunks_dir, 0)
    if not dir_handle then
        -- (06/12/2026) nouvel utilisateur : pas encore de preset, ce n'est pas une erreur (dossier créé, liste vide)
        reaper.RecursiveCreateDirectory(chunks_dir, 0)
        return {}
    end

    -- Liste des fichiers sous forme de menu_items
    local menu_items = {}

    -- Parcourir les fichiers dans le répertoire
    local index = 0
	while true do
		local file_name = reaper.EnumerateFiles(chunks_dir, index)
		if not file_name then break end

		if file_name:sub(-6) == ".chunk" then
			local retval, size, accessedTime, modifiedTime = reaper.JS_File_Stat(chunks_dir .. file_name)

			local ProjectFile = reaper.GetProjectName()
			local ProjectName = ProjectFile:match("^(.-)%.%w+$")
			local Titre = file_name:match("^(.-)%.%w+$")
			local Filter = (Titre == "Default" or ProjectFile == PlayerProject) or (Titre:sub(1, #ProjectName) == ProjectName)

			if Filter then
				table.insert(menu_items, {
					Titre = Titre,
					file = file_name,
					Date = modifiedTime,
					Idx = tostring(index)
				})
			end
		end
		index = index + 1
	end

    -- Trier la liste pour que "Defaut" apparaisse en premier
    table.sort(menu_items,
		function(a, b)
			if a.Titre == "Default" then
				return true
			elseif b.Titre == "Default" then
				return false
			else
				return a.Titre < b.Titre
			end
		end
	)

    return menu_items
end

-- MAIN Fonction principale pour afficher et gérer la liste des morceaux
-- Charge un screenset SANS toucher à la fenêtre principale de REAPER :
-- le screenset 2 « Stage » vient du portable et contient la taille de son écran
-- (ce qui mettait pcgame2 en plein écran). On remet la fenêtre telle qu'elle était.
-- dernier screenset chargé par Stage (40455 = 2 « Stage », 40454 = 1) : évite de recharger
-- inutilement le screenset 2, ce qui fait sauter la fenêtre de REAPER (élargie puis remise)
function MarkScreenset(cmd) reaper.SetExtState("Stage", "Screenset", tostring(cmd), true) end
function LoadScreenset(cmd)
	MarkScreenset(cmd)
	local hwnd = reaper.GetMainHwnd()
	local ok, l, t, r, b, maxed
	if reaper.JS_Window_GetRect then ok, l, t, r, b = reaper.JS_Window_GetRect(hwnd) end
	if reaper.JS_Window_GetLong then
		local st = math.floor(reaper.JS_Window_GetLong(hwnd, "STYLE") or 0)
		maxed = (st & 0x01000000) ~= 0 -- WS_MAXIMIZE
	end
	reaper.Main_OnCommand(cmd, 0)
	if ok and reaper.JS_Window_SetPosition then
		if maxed then
			if reaper.JS_Window_Show then reaper.JS_Window_Show(hwnd, "SHOWMAXIMIZED") end
		else
			if reaper.JS_Window_Show then reaper.JS_Window_Show(hwnd, "SHOWNORMAL") end
			reaper.JS_Window_SetPosition(hwnd, l, t, r - l, b - t)
		end
	end
end


-------------------------------------------------------------------------------------------------------------
------------------------------------------------------------SNAPSHOTS----------------------------------------
-------------------------------------------------------------------------------------------------------------

-- comptacter une table à stocker en ExState
local function SerializeSnaps(tbl)

	local str = ""
	for i, entry in ipairs(tbl) do
		str = str ..           i .. "," .. entry.title .. ";"
	end
	return str
end
-- décompacter une table stockée en ExState
local function DeserializeSnaps(str)

	local tbl , tblsorted = {},{}
	for index, title in string.gmatch(str, "(%d+),([^;]+);") do
		table.insert(tbl, {index = tonumber(index), title = title})
	end
	table.sort(tbl, function(a, b) return tonumber(a.index) < tonumber(b.index) end)

	for _, elem in ipairs(tbl) do
		table.insert(tblsorted, {title=elem.title})
	end
	return tblsorted
end


-------------------------------------------------------------------------------------------------------------
-- COPIE DE LA FENÊTRE SNAPSHOTS POUR LIVE (SnapsViewLive) : vise le morceau écouté en arrière-plan.
-- Sans morceau désigné, elle vise l'onglet affiché : elle remplace l'ancienne fenêtre Snapshots (retirée le 25/11/2026).
-------------------------------------------------------------------------------------------------------------
do
-- projet visé par la fenêtre Snapshots : 0 = projet affiché ; sinon un morceau en arrière-plan
-- (fenêtre ouverte depuis Live : Player reste affiché)
LSnapP = 0
function LSnapIsBg() return LSnapP ~= 0 and LSnapP ~= (reaper.EnumProjects(-1)) end
function LSnapFile(proj)
	proj = proj or LSnapP
	if proj == 0 then local _, fn = reaper.EnumProjects(-1, "") return fn end
	local i = 0
	while true do
		local p, fn = reaper.EnumProjects(i)
		if not p then return nil end
		if p == proj then return fn end
		i = i + 1
	end
end
-- gèle le dessin de REAPER pendant une bascule technique d'onglet (js_ReaScriptAPI)
function LStageFrozen(fn)
	local main = reaper.GetMainHwnd()
	local js = reaper.JS_WindowMessage_Send ~= nil
	if js then reaper.JS_WindowMessage_Send(main, "WM_SETREDRAW", 0, 0, 0, 0) end
	reaper.PreventUIRefresh(1)
	local ok, err = pcall(fn)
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
-- action SWS sur le projet visé : sur un morceau d'arrière-plan, micro-bascule écran gelé puis retour
function LSnapRun(fn)
	if not LSnapIsBg() then return fn() end
	local cur = reaper.EnumProjects(-1)
	LStageFrozen(function()
		reaper.SelectProjectInstance(LSnapP)
		local ok, err = pcall(fn)
		reaper.SelectProjectInstance(cur)
		if not ok then error(err) end
	end)
end
-- snapshots modifiés depuis le dernier enregistrement du morceau (le fichier n'est plus à jour)
-- Une seule fenêtre Snapshots : elle signale qu'elle tourne (battement), et une nouvelle demande
-- d'ouverture lui est transmise (« Retarget ») au lieu de lancer une deuxième instance.
function LSnapAlive()
	local t = tonumber(reaper.GetExtState(SnapWindow, "Alive")) or 0
	return reaper.time_precise() - t < 1.5
end
-- targetFile : fichier du morceau visé, ou nil pour le projet actif
function LSnapOpen(targetFile)
	if LSnapAlive() then
		reaper.SetExtState(SnapWindow, "Retarget", targetFile or "@", false)
		if reaper.JS_Window_Find then
			local h = reaper.JS_Window_Find("Snapshots Selector", true)
			if h then reaper.JS_Window_SetForeground(h) end
		end
		return
	end
	reaper.SetExtState(SnapWindow, "Target", targetFile or "", false)
	-- action déjà enregistrée (comme avant) ; l'enregistrement à la volée ne sert qu'en dernier recours,
	-- car il rafraîchit la liste des actions de REAPER (fenêtre blanche fugitive)
	-- (06/12/2026) d'abord par le nom du fichier (marche quel que soit le dossier de Stage), puis comme avant
	LSnapActionId = LSnapActionId or StageEnsureScript("Stage-LiveSnapshots.lua", true) or DoUserCd("Stage-LiveSnapshots")
	if not LSnapActionId or LSnapActionId == 0 then
		LSnapActionId = reaper.AddRemoveReaScript(true, 0, StageDir() .. "Stage-LiveSnapshots.lua", true)
	end
	local id = LSnapActionId
	if id and id ~= 0 then
		reaper.SetToggleCommandState(0, id, 0)
		reaper.Main_OnCommand(id, 0)
	end
end
-- bascule (bouton de Regions) : ferme la fenêtre Snapshots si elle est ouverte, quelle que soit
-- la façon dont elle a été lancée ; sinon l'ouvre
function LSnapToggle()
	if LSnapAlive() then reaper.SetExtState(SnapWindow, "CloseReq", "1", false) else LSnapOpen(nil) end
end
-- morceau choisi dans CC, seulement si CC est ouvert (il note « Running » à chaque image) ; sinon ""
function LSnapCCTarget()
	local t = tonumber(reaper.GetExtState("StageLive", "Running"))
	if not t or reaper.time_precise() - t > 2 then return "" end
	return reaper.GetExtState("StageLive", "Target")
end
function LSnapIsPlayer(p)
	local q, fn = p, nil
	if p == 0 or p == nil then q, fn = reaper.EnumProjects(-1)
	else
		local i = 0
		while true do
			local r, f = reaper.EnumProjects(i)
			if not r then break end
			if r == p then fn = f break end
			i = i + 1
		end
	end
	return ((fn or ""):match("([^\\/]+)$") or ""):lower() == "player.rpp"
end
local function LSnapFind(tgt)
	local i = 0
	while true do
		local p, fn = reaper.EnumProjects(i)
		if not p then return nil end
		if (fn or ""):lower() == tgt:lower() then return p end
		i = i + 1
	end
end
function LSnapMarkDirty(name) reaper.SetExtState(SnapWindow, "Dirty" .. (name or ""), "1", false) end
function LSnapIsDirty(name) return reaper.GetExtState(SnapWindow, "Dirty" .. (name or "")) == "1" end
-- lit un snapshot SWS dans le fichier du projet : { [GUID] = { vol, pan, mute, solo } }
function LSnapReadFromFile(proj, title)
	local f = io.open(LSnapFile(proj) or "", "r")
	if not f then return nil end
	local found, cur = nil, nil
	for line in f:lines() do
		local t = line:match('^%s*<SWSSNAPSHOT%s+"([^"]*)"')
		if t then
			if found then break end
			if t == title then cur = {} found = cur else cur = nil end
		elseif cur then
			local guid, vol, pan, mute, solo = line:match("^%s*<TRACK%s+(%b{})%s+(%S+)%s+(%S+)%s+(%-?%d+)%s+(%-?%d+)")
			if guid then
				cur[guid:upper()] = { vol = tonumber(vol), pan = tonumber(pan), mute = tonumber(mute), solo = tonumber(solo) }
			elseif line:match("^%s*<S&M") or line:match("^  >") then
				cur = nil
			end
		end
	end
	f:close()
	return found
end
-- rappel sans bascule : volume, pan, mute et solo appliqués directement aux pistes du projet
function LSnapApply(proj, snap)
	reaper.PreventUIRefresh(1)
	for t = 0, reaper.CountTracks(proj) - 1 do
		local tr = reaper.GetTrack(proj, t)
		local st = snap[reaper.GetTrackGUID(tr):upper()]
		if st then
			if st.vol then reaper.SetMediaTrackInfo_Value(tr, "D_VOL", st.vol) end
			if st.pan then reaper.SetMediaTrackInfo_Value(tr, "D_PAN", st.pan) end
			if st.mute then reaper.SetMediaTrackInfo_Value(tr, "B_MUTE", st.mute ~= 0 and 1 or 0) end
			if st.solo then reaper.SetMediaTrackInfo_Value(tr, "I_SOLO", st.solo) end
		end
	end
	reaper.PreventUIRefresh(-1)
end
-- rappel d'un snapshot d'un morceau d'arrière-plan : direct depuis le fichier s'il est à jour,
-- sinon (snapshots modifiés et pas encore enregistrés) par SWS avec micro-bascule gelée
function LSnapRecallBg(title, proj)
	proj = proj or LSnapP
	local name = reaper.GetProjectName(proj) or ""
	if not LSnapIsDirty(name) then
		local snap = LSnapReadFromFile(proj, title)
		if snap then LSnapApply(proj, snap) return true end
	end
	return false
end

local function LextractSnapshots()
	local snapshots = {}
	local SnapList = {}
	local projectFileName = LSnapFile()

	if not projectFileName or projectFileName == "" then
		reaper.ShowConsoleMsg("Attention: Le projet n'a pas encore été sauvegardé.\n")
		return snapshots
	end

	local file = io.open(projectFileName, "r")
	if not file then
		reaper.ShowConsoleMsg("Erreur: Impossible d'accéder au fichier du projet.\n")
		return snapshots
	end

	-- Lecture ligne par ligne pour réduire l'utilisation mémoire
	for line in file:lines() do
		if line:find("<SWSSNAPSHOT") then
			local title = line:match('"([^"]*)"')
			local index = line:match('"[^"]*"%s+(%d+)')
			if title and index then
				table.insert(SnapList, { title = title, index = tonumber(index) })
			end
		end
	end
	file:close()

	-- Trier par index
	table.sort(SnapList, function(a, b) return a.index < b.index end)
	for _, snap in ipairs(SnapList) do
		table.insert(snapshots, {title=snap.title})
	end
	return snapshots
end
-- Fonction pour comparer snapshots et SavedSnaps sans tenir compte de l'ordre
local function LDifferSnaps(snapshots)
		local SavedSnaps = LextractSnapshots()
    -- Vérifier si les tables ont le même nombre d'éléments
    if #snapshots ~= #SavedSnaps then
        return true
    end

    -- Créer une table de recherche pour les titres de SavedSnaps
    local savedTitlesSet = {}

    -- Remplir la table avec les titres de SavedSnaps
    for _, item in ipairs(SavedSnaps) do
        savedTitlesSet[item.title] = true
    end

    -- Vérifier si tous les éléments de snapshots sont dans SavedSnaps
    for _, item in ipairs(snapshots) do
        if not savedTitlesSet[item.title] then
            return true
        end
    end

    -- Si les tables ont la même taille et tous les éléments de snapshots
    -- sont dans SavedSnaps, alors elles contiennent les mêmes éléments
    return false

end
-- comptacter une table à stocker en ExState
local function LSerializeSnaps(tbl)

	local str = ""
	for i, entry in ipairs(tbl) do
		str = str ..           i .. "," .. entry.title .. ";"
	end
	return str
end
-- décompacter une table stockée en ExState
local function LDeserializeSnaps(str)

	local tbl , tblsorted = {},{}
	for index, title in string.gmatch(str, "(%d+),([^;]+);") do
		table.insert(tbl, {index = tonumber(index), title = title})
	end
	table.sort(tbl, function(a, b) return tonumber(a.index) < tonumber(b.index) end)

	for _, elem in ipairs(tbl) do
		table.insert(tblsorted, {title=elem.title})
	end
	return tblsorted
end
-- Cree une barre de track/volume/meter
function LCreateVolSlider(TrackIdx, x, y, width, height, FntSize, displayName, BackGnd)
    local slider = {
        x = x,
        y = y,
        width = width or 200,
        height = height or 40,
        db_min = -80,
        db_max = 12,
        value = 1.0,
        FontSize = FntSize or 20,
        track = reaper.GetTrack(LSnapP, TrackIdx),
        -- onglet réel de la piste (LSnapP = 0 veut dire « onglet affiché à la création »)
        proj = (LSnapP == 0) and reaper.EnumProjects(-1) or LSnapP,
        peak_output = 0,          -- Stockage du pic de sortie
        has_clipped = false       -- Indicateur de dépassement 0 dB
    }

    local function log10(x)
        return math.log(x) / math.log(10)
    end

    -- Piste MIDI (envoie seulement du MIDI à un instrument) : elle n'a pas de son propre,
    -- son vumètre montre l'activité MIDI (vélocité des notes en cours à la position de lecture)
    local function IsMidiOnly(tr)
        if not tr then return false end
        for i = 0, reaper.GetTrackNumSends(tr, 0) - 1 do
            if reaper.GetTrackSendInfo_Value(tr, 0, i, "I_SRCCHAN") < 0 then return true end
        end
        return false
    end
    slider.midiOnly = IsMidiOnly(slider.track)

    local function MidiActivity(tr)
        -- niveau (0..1) des notes qui sonnent à la position de lecture, 0 si arrêt ou muet :
        -- vélocité × décroissance depuis l'attaque (une note tenue retombe, comme un son réel)
        if (reaper.GetPlayStateEx(slider.proj) & 1) ~= 1 then return 0 end
        if reaper.GetMediaTrackInfo_Value(tr, "B_MUTE") == 1 then return 0 end
        local pos = reaper.GetPlayPositionEx(slider.proj)
        local best = 0
        for i = 0, reaper.CountTrackMediaItems(tr) - 1 do
            local it = reaper.GetTrackMediaItem(tr, i)
            local st = reaper.GetMediaItemInfo_Value(it, "D_POSITION")
            if pos >= st and pos < st + reaper.GetMediaItemInfo_Value(it, "D_LENGTH")
                and reaper.GetMediaItemInfo_Value(it, "B_MUTE") ~= 1 then
                local take = reaper.GetActiveTake(it)
                if take and reaper.TakeIsMIDI(take) then
                    local ppq = reaper.MIDI_GetPPQPosFromProjTime(take, pos)
                    local _, notes = reaper.MIDI_CountEvts(take)
                    for n = 0, notes - 1 do
                        local _, _, muted, sp, ep, _, _, vel = reaper.MIDI_GetNote(take, n)
                        if sp > ppq then break end -- notes triées par début
                        if not muted and ep > ppq then
                            local age = pos - reaper.MIDI_GetProjTimeFromPPQPos(take, sp)
                            local lvl = vel * math.exp(-math.max(0, age) / 0.25) -- retombe de 63 % en 0,25 s
                            if lvl > best then best = lvl end
                        end
                    end
                end
            end
        end
        return best / 127
    end

    function slider:SetValue(val)
        self.value = math.max(0.0001, math.min(3.981, val))
        if self.track then
            reaper.SetMediaTrackInfo_Value(self.track, "D_VOL", self.value)
        end
    end


    function slider:Update()
        -- Mise à jour du réglage de volume
        self.value = reaper.GetMediaTrackInfo_Value(self.track, "D_VOL")

        -- Mise à jour du niveau de sortie (peak meters)
        if self.midiOnly then
            -- activité MIDI, avec une retombée douce pour rester lisible
            -- échelle : vélocité 0..127 → -60..-6 dB (une note forte ne colle plus le vumètre au maximum)
            -- (05/12/2026) activité MIDI recalculée 10 fois par seconde (parcours des notes coûteux)
            local nowM = reaper.time_precise()
            if not self.midiT or nowM - self.midiT >= 0.1 then self.midiT, self.midiV = nowM, MidiActivity(self.track) end
            local v = self.midiV or 0
            local g = v > 0 and 10 ^ ((-60 + 54 * v) / 20) or 0
            g = g * (self.value or 1) -- suit le volume de la piste MIDI (même échelle que le curseur)
            self.peak_output = math.max(g, (self.peak_output or 0) * 0.6) -- retombée rapide
        else
            -- onglet de la piste non affiché (morceau écouté pendant que Player est affiché) : REAPER n'y
            -- rafraîchit plus le vumètre (la valeur retient le plus haut pic, figée) -> vumètre grisé
            self.grey = self.proj ~= reaper.EnumProjects(-1)
            if self.grey then
                self.peak_output = 0
            else
                local current_output_l = reaper.Track_GetPeakInfo(self.track, 0)  -- Canal gauche
                local current_output_r = reaper.Track_GetPeakInfo(self.track, 1)  -- Canal droit
                self.peak_output = math.max(current_output_l, current_output_r)  -- On prend le pic le plus élevé
            end
        end

        -- Vérification du dépassement de 0 dB
        local output_db = 20 * log10(math.max(self.peak_output, 0.0001))
        if output_db > 0 then
            self.has_clipped = true
        end

        -- Gestion du drag du slider
        if IsDragged(self) then
            local rel = (gfx.mouse_x - self.x) / self.width
            rel = math.max(0, math.min(1, rel))
            local db = self.db_min + rel * (self.db_max - self.db_min)
            local gain = 10^(db / 20)
            self:SetValue(gain)
			self.has_clipped = false
        end
    end

    function slider:Clicked()
        return false
    end

    function slider:draw()
        -- Mise à jour des données avant dessin

        -- Fond du slider
        gfx.set(table.unpack(BackGnd))
        gfx.rect(self.x, self.y, self.width, self.height, 1)

        -- Valeur en dB et pourcentage
        local db = 20 * log10(math.max(self.value, 0.0001))
        local rel = (db - self.db_min) / (self.db_max - self.db_min)
        rel = math.max(0, math.min(1, rel))
        local fill_w = rel * self.width

        -- Coordonnées et dimensions du remplissage
        local shadowOffset = 4
        local fillX = self.x+shadowOffset/2
        local fillY = self.y+shadowOffset/2
        local fillW = fill_w-shadowOffset
        local fillH = self.height-shadowOffset

        -- Couleurs
        local baseColor

        -- Changer la couleur du slider en fonction de l'état de dépassement
        if self.has_clipped then
            baseColor = rouge -- Rose clair
        else
            baseColor = bleu_clair
        end


        -- Curseur principal (barre de volume)
        gfx.set(baseColor[1], baseColor[2], baseColor[3], 0.5) -- opacité plus marquée (était 0.3)
        gfx.rect(fillX, fillY, fillW, fillH, 1)

        -- Barre d'indication de volume en haut de l'objet (5px d'épaisseur)
        -- Conversion en dB du niveau de sortie
        local output_db = 20 * log10(math.max(self.peak_output, 0.0001))

        -- Normalisation du niveau sur l'échelle de notre slider
        local output_rel = (output_db - self.db_min) / (self.db_max - self.db_min)
        output_rel = math.max(0, math.min(1, output_rel))
        local output_width = output_rel * self.width

        -- Position du 0dB
        local zero_db_rel = (-self.db_min) / (self.db_max - self.db_min)
        local zero_db_pos = zero_db_rel * self.width

        if self.grey then -- vumètre indisponible (onglet en arrière-plan) : barre grise pleine largeur
            gfx.set(0.5, 0.5, 0.5, 0.35)
            gfx.rect(self.x, self.y, self.width, 5, 1)
        end
        -- Dessin de la partie bleue (niveau jusqu'à 0dB ou le niveau actuel si inférieur à 0dB)
        gfx.set(table.unpack(bleu_fonce))
        local norm_width = math.min(output_width, zero_db_pos)
        if norm_width > 0 then
            gfx.rect(self.x, self.y, norm_width, 5, 1)
        end

        -- Dessin de la partie rouge (niveau au-dessus de 0dB si applicable)
        if output_db > 0 then
            gfx.set(1, 0, 0, 1) -- Rouge
            local red_start = zero_db_pos
            local red_width = output_width - zero_db_pos
            if red_width > 0 then
                gfx.rect(self.x + red_start, self.y, red_width, 5, 1)
            end
        end

        -- Nom de la piste affiché dans le fond
        if self.track then
            gfx.setfont(1, Theme.font, self.FontSize)
            local tw, th = gfx.measurestr(displayName)
            local tc = Theme.textOn(BackGnd)
            -- indentation : petit coude d'arborescence (└) devant le nom, décalé d'un cran par niveau
            -- (dessiné en traits plutôt qu'en caractère, pour ne pas dépendre de la police)
            local step, ind = 14, self.indent or 0
            local nx = self.x + 5
            if ind > 0 then
                local cx = math.floor(self.x + 8 + (ind - 1) * step)
                local my = math.floor(self.y + self.height / 2)
                gfx.set(tc[1], tc[2], tc[3], 0.5)
                gfx.rect(cx, self.y + 8, 2, my - self.y - 7, 1) -- branche verticale
                gfx.rect(cx, my - 1, 9, 2, 1)                   -- coude vers le nom
                nx = cx + 14
            end
            gfx.set(table.unpack(tc))
            gfx.x = nx
            gfx.y = self.y + (self.height - th) / 2
            gfx.drawstr(displayName)
        end

        -- Contour général du slider
        gfx.set(table.unpack(blanc))
    end

    return slider
end
-- Afficher les snapshots
-- Pistes « utiles » pour les fenêtres de mix : chaque bus (piste lead avec tag mute/solo dans
-- ses notes, ou meneuse d'un groupe mute/solo/volume) qui a au moins une piste dépendante non vide,
-- plus ces pistes dépendantes non vides. Dépendantes = enfants du dossier, pistes qui envoient
-- vers le bus, suiveuses de ses groupes (de proche en proche). Renvoie un ensemble {piste = true}.
function LStageBusTracks(busesOnly) -- busesOnly : ne renvoyer que les bus (pas leurs pistes)
	local nTr = reaper.CountTracks(LSnapP)
	local function isBus(tr)
		local _, notes = reaper.GetSetMediaTrackInfo_String(tr, "P_NOTES", "", false)
		notes = (notes or ""):lower()
		if notes:match("lead") and (notes:match("mute") or notes:match("solo")) then return true end
		for _, g in ipairs({ "MUTE_LEAD", "SOLO_LEAD", "VOLUME_LEAD" }) do
			if reaper.GetSetTrackGroupMembership(tr, g, 0, 0) ~= 0 then return true end
		end
		return false
	end
	local function dependents(lead)
		local seen, todo, out = {}, { lead }, {}
		local function add(t) if t and not seen[t] then todo[#todo + 1] = t end end
		while #todo > 0 do
			local tr = table.remove(todo)
			if not seen[tr] then
				seen[tr] = true
				if tr ~= lead then out[#out + 1] = tr end
				local idx = math.floor(reaper.GetMediaTrackInfo_Value(tr, "IP_TRACKNUMBER")) - 1
				if reaper.GetMediaTrackInfo_Value(tr, "I_FOLDERDEPTH") == 1 then
					local depth = 1
					for j = idx + 1, nTr - 1 do
						local c = reaper.GetTrack(LSnapP, j)
						add(c)
						depth = depth + reaper.GetMediaTrackInfo_Value(c, "I_FOLDERDEPTH")
						if depth <= 0 then break end
					end
				end
				for r = 0, reaper.GetTrackNumSends(tr, -1) - 1 do
					add(reaper.GetTrackSendInfo_Value(tr, -1, r, "P_SRCTRACK"))
				end
				for _, g in ipairs({ "MUTE", "SOLO", "VOLUME" }) do
					local lf = reaper.GetSetTrackGroupMembership(tr, g .. "_LEAD", 0, 0)
					if lf ~= 0 then
						for j = 0, nTr - 1 do
							local o = reaper.GetTrack(LSnapP, j)
							if o ~= tr and (reaper.GetSetTrackGroupMembership(o, g .. "_FOLLOW", 0, 0) & lf) ~= 0 then add(o) end
						end
					end
				end
			end
		end
		return out
	end
	local keep = {}
	for i = 0, nTr - 1 do
		local tr = reaper.GetTrack(LSnapP, i)
		if isBus(tr) then
			local any = reaper.CountTrackMediaItems(tr) > 0
			for _, d in ipairs(dependents(tr)) do
				if reaper.CountTrackMediaItems(d) > 0 then
					if not busesOnly then keep[d] = true end
					any = true
				end
			end
			-- un bus muté ou en solo reste visible même sans contenu (on doit pouvoir le réactiver)
			local active = reaper.GetMediaTrackInfo_Value(tr, "B_MUTE") == 1 or reaper.GetMediaTrackInfo_Value(tr, "I_SOLO") > 0
			if any or active then keep[tr] = true end
		end
	end
	return keep
end

function SnapsViewLive()  -- couleur des MuteFolderTree et SoloFolderTree  fonctionnels boutons tout plier tout deplier et volume level
	Theme.setTips({ ["New.png"] = "Nouveau snapshot", ["QSave.png"] = "Enregistrer le snapshot", ["Qsave.png"] = "Enregistrer le snapshot", ["Delete.png"] = "Supprimer le snapshot" }) -- bulles d'aide propres à cette fenêtre

	-- bouton bascule : relancée (Main toolbar) alors qu'elle tourne déjà, la fenêtre se ferme
	if reaper.set_action_options then reaper.set_action_options(1) end
	SnapExit = nil
	-- ouverte depuis Live : la fenêtre vise le morceau (onglet d'arrière-plan), Player reste affiché
	LSnapP = 0
	local tgt = reaper.GetExtState(SnapWindow, "Target")
	reaper.SetExtState(SnapWindow, "Target", "", false)
	if LSnapAlive() then -- une fenêtre est déjà ouverte : on lui passe la demande et on s'arrête
		reaper.SetExtState(SnapWindow, "Retarget", tgt ~= "" and tgt or "@", false)
		return
	end
	reaper.SetExtState(SnapWindow, "Retarget", "", false)
	reaper.SetExtState(SnapWindow, "CloseReq", "", false)
	-- lancée depuis la Main toolbar : le morceau choisi dans CC s'il est ouvert, sinon l'onglet affiché
	if tgt == "" then tgt = LSnapCCTarget() end
	LSnapCCT = LSnapCCTarget()
	if tgt ~= "" then LSnapP = LSnapFind(tgt) or 0 end
	-- (04/12/2026) jamais les snapshots de Player (il n'en a pas) : pas de morceau, pas de fenêtre
	if LSnapIsPlayer(LSnapP) then return end
	local ProjectName = reaper.GetProjectName(LSnapP) if ProjectName == "" then return end
    -- Variables pour les snapshots
    ----------------------------------------------------------------------------------
    local snapshots = {}
    local Window_Name = SnapWindow -- mêmes données que la fenêtre d'origine
    local windowX, windowY = LoadWindowPos(Window_Name)
    local SnapsWidth = 250
    local SnapBtnWidth, SnapBtnHeight, SnapBtnFnt = SnapsWidth-20, 40, 23
    local btnSpacing = 3
    local CurrentSnap = tonumber(reaper.GetExtState(SnapWindow, "CurrSnap"..ProjectName))
    local NeedRedraw = false

    ----------------------------------------------------------------------------------
    -- Variables pour les tracks
    ----------------------------------------------------------------------------------
    local ButBgMute = rouge     -- Couleur pour Mute
    local ButBgSolo = jaune_clair       -- Couleur pour Solo
    local TrackBtnH = 40
    local spacing = 1
    local track_width = 200
    local status_width = 40    -- Largeur de la 2ème colonne
    local mute_width = 40  -- Largeur de la 3ème colonne
    local solo_width = 40  -- Largeur de la 4ème colonne
    local TrackBtnFntSize = 30
    local last_track_count = 0
    local TrackBtns = {}  -- Tableau unique pour tous les boutons
    local TotalWidth = SnapsWidth
    local window_height = 0
    local showTracks = false -- Variable pour contrôler l'affichage des tracks
    -- filtre bus : par défaut seulement les bus dont des pistes rattachées sont non vides ; filtre désactivé = toutes les pistes
    local busOnly = reaper.GetExtState(SnapWindow, "BusOnly") ~= "false"
    local FilterBtn, FoldBtn, PanelBtn, EditorBtn = nil, nil, nil, nil
    local TopBtns = {} -- boutons de la barre du haut actuellement affichés
    local trackPanelWidth = 0 -- Largeur du panneau des tracks
    local SnapBtns = {} -- Tableau pour les boutons de snapshot
    local bottom_buttons = {} -- Tableau pour les boutons du bas

	-- Couleurs pour les états spéciaux
	-- dossiers dont un ENFANT est en mute / solo : teinte nettement atténuée, pour ne pas
	-- confondre avec un dossier lui-même en mute (rouge plein, « M ») ou en solo (jaune plein, « S »)
	local MutedChildColor = Theme.mix(rouge, gris_clair, 0.7)
	local SoloedChildColor = Theme.mix(jaune_clair, gris_clair, 0.7)

	local _, _, sectionID, cmdID = reaper.get_action_context()
	-- (04/12/2026) bouton Snapshots des barres CC : son état dit « un morceau est choisi » (c'est CC qui le
	-- règle) ; la fenêtre n'y touche donc pas. Autres boutons : allumé tant que la fenêtre est ouverte.
	local snapTB = StageTBScriptCmd and cmdID == StageTBScriptCmd("Snapshots")
	if snapTB then sectionID, cmdID = 0, 0 end
	if cmdID ~= 0 then
		reaper.SetToggleCommandState(sectionID, cmdID, 1)
		reaper.RefreshToolbar2(sectionID, cmdID)
	end
	-- quelle que soit la façon dont le script s'arrête, le bouton de la barre d'outils s'éteint
	reaper.atexit(function()
		if SnapExit then pcall(SnapExit) end
		if cmdID ~= 0 then
			reaper.SetToggleCommandState(sectionID, cmdID, 0)
			reaper.RefreshToolbar2(sectionID, cmdID)
		end
	end)

	local Quit		 = LoadIcn("Quit.png",0)
	local New		 = LoadIcn("New.png",1)
	local Del		 = LoadIcn("Delete.png",2)
	local Qsave		 = LoadIcn("Qsave.png",3)
	-- barre du haut (Material) : panneau des pistes, plier / déplier, filtre bus, éditeur SWS
	local IcPanel	 = LoadIcn("SnapPanel.png",4)
	local IcFold	 = LoadIcn("SnapFold.png",5)
	local IcUnfold	 = LoadIcn("SnapUnfold.png",6)
	local IcFilter	 = LoadIcn("SnapFilter.png",7)
	local IcEditor	 = LoadIcn("SnapEditor.png",8)

	local MustQuit = false

    ----------------------------------------------------------------------------------
    -- Fonctions utilitaires locales
    ----------------------------------------------------------------------------------

	local function SaveIt()
		-- Mémoriser l'état actuel
		local current_cursor_pos = reaper.GetCursorPositionEx(LSnapP)
		local start_time, end_time = reaper.GetSet_LoopTimeRange2(LSnapP, false, false, 0, 0, false)
		local has_time_selection = (start_time ~= end_time)

		-- Placer le curseur en début de morceau (position 0) sans seekplay afin de ne pas bouger la vue
		reaper.SetEditCurPos2(LSnapP, 0, false, false)

		-- Supprimer toute sélection temporelle
		reaper.GetSet_LoopTimeRange2(LSnapP, true, false, 0, 0, false)

		-- Sauvegarder le projet
		reaper.Main_SaveProject(LSnapP, false)
		reaper.SetExtState(SnapWindow, "Dirty" .. ProjectName, "", false) -- fichier à jour

		-- Restaurer l'état précédent sans seekplay puisque la vue n'a pas bougé
		reaper.SetEditCurPos2(LSnapP, current_cursor_pos, false, false)

		-- Restaurer la sélection temporelle si elle existait
		if has_time_selection then
			reaper.GetSet_LoopTimeRange2(LSnapP, true, false, start_time, end_time, false)
		end
	end

	local function checkFolderChildren(TrackId)
		local hasMutedChild = false
		local hasSoloChild = false
		local folderTrack = reaper.GetTrack(LSnapP,TrackId)
		local folderIndex = reaper.GetMediaTrackInfo_Value(folderTrack, "IP_TRACKNUMBER") - 1
		local folderDepth = 1  -- Commence à 1 pour le dossier parent

		-- Parcourir toutes les pistes après celle-ci
		for i = folderIndex + 1,  reaper.CountTracks(LSnapP) - 1 do
			local childTrack = reaper.GetTrack(LSnapP, i)
			local childDepth = reaper.GetMediaTrackInfo_Value(childTrack, "I_FOLDERDEPTH")

			-- Vérifier si l'enfant est mute ou solo (faire cela AVANT d'ajuster la profondeur)
			local childMute = reaper.GetMediaTrackInfo_Value(childTrack, "B_MUTE")
			local childSolo = reaper.GetMediaTrackInfo_Value(childTrack, "I_SOLO")

			if childMute == 1 then
				hasMutedChild = true
			end

			if childSolo > 0 then  -- 0=not soloed, 1,2,5,6=variations de solo
				hasSoloChild = true
			end

			-- Ajuster la profondeur du dossier APRÈS avoir vérifié la piste actuelle
			folderDepth = folderDepth + childDepth

			-- Si on est sorti du dossier ou les deux sont trouvés, on peut arrêter la recherche
			if folderDepth <= 0 or (hasMutedChild and hasSoloChild) then
				break
			end
		end

		return hasMutedChild, hasSoloChild
	end

	-- Fonction qui capture le nom du snapshot qui vient d'être créé
    local function GetSelectedText()
        local hwnd = reaper.JS_Window_GetForeground()
        if not hwnd then
            reaper.ShowConsoleMsg("Aucune fenêtre active détectée.\n")
            return false
        end

        local focus_control = reaper.JS_Window_GetFocus()
        if not focus_control then
            reaper.ShowConsoleMsg("Aucun contrôle en focus.\n")
            return false
        end

        local selected_text = reaper.JS_Window_GetTitle(focus_control)
        return selected_text
    end

    -- Basculer l'état replié d'un dossier
    local function toggleFolderState(track)
        local folderCompact = reaper.GetMediaTrackInfo_Value(track, "I_FOLDERCOMPACT")

        -- Basculer entre replié (2) et déplié (0)
        local newState = (folderCompact == 0) and 2 or 0
        reaper.SetMediaTrackInfo_Value(track, "I_FOLDERCOMPACT", newState)

        reaper.TrackList_AdjustWindows(false)
        reaper.UpdateArrange()
    end


	---- Fonction pour vérifier l'état des enfants d'un dossier
	local function RefreshMuteTree(self)
		local FolderBgDefault = self.isFolder and gris_clair or WdwBgDefault

		if self.depth >0 then
			for j = self.Idx-1,1,-1 do
				local upbtn = TrackBtns[j]
				-- trouve les folders supérieurs et verifie si ils ont des enfants muted
				if upbtn.type == "Mute" and upbtn.isFolder then
					if not upbtn.isMuted then
						local Uptrack = reaper.GetTrack(LSnapP, upbtn.TrackId)
						local UpHasMutedChild, _ = checkFolderChildren(upbtn.TrackId)
						local FolderBgDefault = upbtn.isFolder and gris_clair or WdwBgDefault
						upbtn.BgColor = UpHasMutedChild and MutedChildColor or (upbtn.isMuted and ButBgMute or FolderBgDefault )
						upbtn:draw()
					end
					if upbtn.depth == 0 then break end		-- s'arrete quand on est remonté au niveau 0
				end
			end
		end
	end

	local function RefreshSoloTree(self)
		local FolderBgDefault = self.isFolder and gris_clair or WdwBgDefault
		if self.depth >0 then
			for j = self.Idx-1,1,-1 do
				local upbtn = TrackBtns[j]
				-- trouve les folders supérieurs et verifie si ils ont des enfants Soloed
				if upbtn.type == "Solo" and upbtn.isFolder then
					--if not upbtn.isMuted then
						local Uptrack = reaper.GetTrack(LSnapP, upbtn.TrackId)
						local _, UpHasSoloedChild = checkFolderChildren(upbtn.TrackId)
						local FolderBgDefault = upbtn.isFolder and gris_clair or WdwBgDefault
						upbtn.BgColor = upbtn.isSolo and ButBgSolo or (UpHasSoloedChild and SoloedChildColor or FolderBgDefault) -- (avant : testait isMuted)
						upbtn:draw()
					--end
					if upbtn.depth == 0 then break end		-- s'arrete quand on est remonté au niveau 0
				end
			end
		end

	end
	--------------------------------------------------------------------------------------------------------------------- Création des boutons de tracks
    local function createTrackButtons()
        TrackBtns = {}  -- Réinitialiser le tableau de boutons
        local width = 0
        local columns = 1
        local y_start = 60 -- sous la barre de boutons du haut (50 px)
        local y_pos = y_start
        local x_pos = SnapsWidth + spacing
        local totalTracksVisible = 0
        local trackCount = reaper.CountTracks(LSnapP)

   ------------------------------------------------------------------------------------------------------------------------- Création des boutons de pistes

		local BtnIndex = 1
		local keep = busOnly and LStageBusTracks(true) or nil -- mode réduit : seulement les bus non vides
        for i = 0, trackCount - 1 do
            local track = reaper.GetTrack(LSnapP, i)

            -- Déterminer si la piste est visible en fonction des états de repli des dossiers parents
            local isVisible = not keep or keep[track] == true
            local parent = (not keep) and reaper.GetParentTrack(track) or nil -- mode réduit : on ignore le repli des dossiers
            while parent do
                local folderCompact = reaper.GetMediaTrackInfo_Value(parent, "I_FOLDERCOMPACT")
                if folderCompact == 2 then  -- 2 = replié
                    isVisible = false
                    break
                end
                parent = reaper.GetParentTrack(parent)
            end

            if isVisible then
                totalTracksVisible = totalTracksVisible + 1

                -- Obtenir les informations de la piste
                local _, name = reaper.GetTrackName(track)
                local depth = reaper.GetMediaTrackInfo_Value(track, "I_FOLDERDEPTH")
                local isFolder = (depth == 1)
                local folderCompact = reaper.GetMediaTrackInfo_Value(track, "I_FOLDERCOMPACT")
                local isMuted = reaper.GetMediaTrackInfo_Value(track, "B_MUTE") == 1
                local isSolo = reaper.GetMediaTrackInfo_Value(track, "I_SOLO") >  0   -- 0=not soloed, 1=soloed, 2=soloed in place, 5=safe soloed, 6=safe soloed in place
                local currentDepth = 0
                local btn = nil

				-- Vérifier si le dossier a des enfants en mute ou solo
				local hasMutedChild = false
				local hasSoloChild = false
				if isFolder then
					--hasMutedChild, hasSoloChild = checkFolderChildren(track)
					hasMutedChild, hasSoloChild = checkFolderChildren(i)
				end

				local FolderBgDefault = isFolder and gris_clair or WdwBgDefault

                -- Si on déborde, on passe à la colonne suivante
                if y_pos > window_height - TrackBtnH - spacing then
                    columns = columns + 1
                    y_pos = y_start
                    x_pos = x_pos + track_width + spacing + status_width + spacing + mute_width + spacing + solo_width + 5
                end
                -- Calculer l'indentation correcte
                local parent = track
                while reaper.GetParentTrack(parent) do
                    parent = reaper.GetParentTrack(parent)
                    currentDepth = currentDepth + 1
                end

                --------------------------------------------------------------------------------------------------------------------------- Création bouton nom de piste
                local displayName = name ~= "" and name or "Sans nom" -- indentation dessinée (lignes de niveau) dans le slider

				-- piste sans +/- (pas un dossier, ou mode réduit) : le nom/volume prend aussi la place de la colonne +/-
				local noFold = not (isFolder and not keep)
				local sliderW = noFold and (track_width + spacing + status_width) or track_width
				btn = LCreateVolSlider(i, x_pos, y_pos,sliderW,TrackBtnH,TrackBtnFntSize*(1-(currentDepth*0.2)),displayName,FolderBgDefault)
                btn.TrackId = i
				btn.Idx = BtnIndex
				btn.isFolder = isFolder
				btn.depth = currentDepth
				btn.indent = currentDepth
				btn.type = "SliderVol"
                table.insert(TrackBtns, btn)
				BtnIndex = BtnIndex + 1

                --------------------------------------------------------------------------------------------------------------------------- Création Bouton dossier (+ ou -)
                local statusText = ""
                if isFolder and not keep then -- pas de +/- en mode réduit (les pistes du bus n'y sont pas)
                    statusText = (folderCompact == 2) and "+" or "-"
                end

                btn = createButton(
                    x_pos + track_width + spacing, y_pos, status_width, TrackBtnH,
                    statusText, FolderBgDefault, ButTxtCol, TrackBtnFntSize*1.5, FlagHVCent,
                    function()
                        if isFolder then
                            toggleFolderState(track)
                        end
                        if statusText ~= "" then
                            SaveWindowPos(Window_Name)
                            NeedRedraw = true
                        end
                    end
                )
                btn.TrackId = i
				btn.Idx = BtnIndex
				btn.isFolder = isFolder
				btn.depth = currentDepth
				btn.type = "folder"
				btn.hidden = noFold -- colonne +/- inutile : ni dessinée ni cliquable (le bouton reste pour garder l'ordre)
                table.insert(TrackBtns, btn)
  				BtnIndex = BtnIndex+1
				--------------------------------------------------------------------------------------------------------------------------- Création Bouton Mute

				btn = createButton(
                    x_pos + track_width + status_width + 2*(spacing), y_pos, mute_width, TrackBtnH,
                    "", isFolder and FolderBgDefault or ButBgDefault, ButTxtCol, TrackBtnFntSize, FlagHCenter | FlagVCenter, -- case visible dans tous les styles (épuré : pas de contour)
                    function(self)
						local track = reaper.GetTrack(LSnapP,self.TrackId)
						local MuteState = reaper.GetMediaTrackInfo_Value(track, "B_MUTE") == 0
						-- mute qui respecte les groupes de mute (comme les boutons musiciens de Structure) :
						-- les pistes suiveuses du bus sont mutées avec lui
						if reaper.CSurf_OnMuteChangeEx then
							reaper.CSurf_OnMuteChangeEx(track, MuteState and 1 or 0, true)
						else
							reaper.CSurf_OnMuteChange(track, MuteState and 1 or 0)
						end
						RefreshMuteTree(self)
						SnapCheckT = 0 -- (05/12/2026) M affiché tout de suite
                    end
                )
				if isMuted then  btn.label = "M"  btn.BgColor = ButBgMute  end
				if isFolder and hasMutedChild and not isMuted then	btn.BgColor = MutedChildColor	end
                btn.TrackId = i
				btn.Idx = BtnIndex
				btn.isFolder = isFolder
				btn.depth = currentDepth
				btn.isMuted = isMuted
				btn.type = "Mute"
				btn.hasMutedChild = hasMutedChild
                table.insert(TrackBtns, btn)
				BtnIndex = BtnIndex+1

                --------------------------------------------------------------------------------------------------------------------------- Création Bouton solo

                btn = createButton(
                    x_pos + track_width + status_width + mute_width + 4*(spacing), y_pos, solo_width, TrackBtnH,
                    "", isFolder and FolderBgDefault or ButBgDefault, ButTxtCol, TrackBtnFntSize, FlagHCenter | FlagVCenter, -- case visible dans tous les styles (épuré : pas de contour)
                    function(self)
                        -- comme un clic dans REAPER (groupes de solo et mode de solo des préférences)
                        local on = reaper.GetMediaTrackInfo_Value(track, "I_SOLO") > 0
                        if reaper.CSurf_OnSoloChangeEx then
                            reaper.CSurf_OnSoloChangeEx(track, on and 0 or 1, true)
                        else
                            reaper.CSurf_OnSoloChange(track, on and 0 or 1)
                        end
						RefreshSoloTree(self)
						SnapCheckT = 0 -- (05/12/2026) S affiché tout de suite
                    end
                )
				if isSolo then  btn.label = "S"  btn.BgColor = ButBgSolo  end
				if isFolder and hasSoloChild and not isSolo then	btn.BgColor = SoloedChildColor	end
                btn.TrackId = i
				btn.Idx = BtnIndex
				btn.isFolder = isFolder
				btn.depth = currentDepth
				btn.isSolo = isSolo
				btn.type = "Solo"
				btn.hasSoloChild = hasSoloChild
                table.insert(TrackBtns, btn)
				BtnIndex = BtnIndex+1

                -- Mise à jour de la position pour le prochain bouton
                y_pos = y_pos + TrackBtnH + spacing

            end
        end
        width = (columns) * (track_width + spacing + status_width + spacing + mute_width + spacing + solo_width + 5)
        trackPanelWidth = width
        return width, totalTracksVisible
    end
    -- Vérifier si une mise à jour de l'interface est nécessaire
    local function checkForUpdates()
        local current_track_count = reaper.CountTracks(LSnapP)
        local track_state_changed = false
        -- Vérifier si des statuts de pistes ont changé
        for i = 0, current_track_count - 1 do

            local track = reaper.GetTrack(LSnapP, i)
			local _,TrackName = reaper.GetTrackName(track)

            local depth = reaper.GetMediaTrackInfo_Value(track, "I_FOLDERDEPTH")
			local isFolder = (depth == 1)
            local isMuted = reaper.GetMediaTrackInfo_Value(track, "B_MUTE") == 1 -- and "1" or "0"
            local isSolo = reaper.GetMediaTrackInfo_Value(track, "I_SOLO") > 0 -- and "1" or "0"
            local old_status = reaper.GetExtState("TrackControlPanel", "TrackStatus" .. i)
            local old_name,old_depth, old_muted, old_solo = string.match(old_status, "([^_]+)_([^_]+)_([^_]+)_([^_]+)")
			old_fold, old_muted, old_solo =  tonumber(old_depth), old_muted == 'true', old_solo=='true'

            -- si l'arborescence des fichiers a changé il faut tout redessiner
            if old_fold ~= depth then
                track_state_changed = true
            end
            if old_name ~= TrackName then
                track_state_changed = true
            end

            -- sinon trouver quel bouton a changé grace au trackid enregistré lors de createButton
            -- et ne change que celui là
            local ChangeIt = false
            if (old_muted ~= isMuted) then
                for j = 1, #TrackBtns do
                    if TrackBtns[j].TrackId == i then
                        local ChangeIdx = j+2
                        ChangeIt = TrackBtns[ChangeIdx]
                        break
                    end
                end
				if ChangeIt then
                    ChangeIt.BgColor = isMuted  and ButBgMute or ChangeIt.BgDefault
                    ChangeIt.label = isMuted  and "M" or ""
                    ChangeIt:draw()
					RefreshMuteTree(ChangeIt)
                end
            end
			ChangeIt = false
            if (old_solo ~= isSolo)  then
                for j = 1, #TrackBtns do
                    if TrackBtns[j].TrackId == i then
                        local ChangeIdx = j+3
                        ChangeIt = TrackBtns[ChangeIdx]
                        break
                    end
                end
				if ChangeIt then
                    ChangeIt.BgColor = isSolo  and ButBgSolo or ChangeIt.BgDefault
                    ChangeIt.label = isSolo  and "S" or ""
                    ChangeIt:draw()
					RefreshSoloTree(ChangeIt)
                end
            end

            local StatusTable = TrackName .. "_" ..depth.. "_" .. (isMuted and "true" or "false") .. "_" .. (isSolo and "true" or "false")
            reaper.SetExtState("TrackControlPanel", "TrackStatus" .. i, StatusTable, false)
        end

        return current_track_count ~= last_track_count or track_state_changed
    end

	local function QuitSnap()
		local retval = nil
		if LDifferSnaps(snapshots) then
			local retval = reaper.ShowMessageBox("Enregistrer le projet ?","Snapshots non sauvegardés",3)
			if retval == 2 then return end -- Annuler
			if retval == 6 then	SaveIt() end-- sauver avec le nom actuel -- sauver avec le nom actuel
		end

		SaveWindowPos(Window_Name)
		reaper.SetExtState(SnapWindow, "Alive", "", false)
		if cmdID ~= 0 then
			reaper.SetToggleCommandState(sectionID, cmdID, 0)        -- auto toggle l'action snapshost
			reaper.RefreshToolbar2(sectionID, cmdID)
		end
		gfx.quit()
		MustQuit = true
		return

	end
	-- fermée par un nouvel appui sur le bouton de la Main toolbar (REAPER arrête le script) :
	-- même rangement que la croix ; pas d'« Annuler » possible, le script est déjà en train de s'arrêter
	SnapExit = function()
		if MustQuit then return end
		MustQuit = true
		if LDifferSnaps(snapshots) then
			if reaper.ShowMessageBox("Enregistrer le projet ?", "Snapshots non sauvegardés", 4) == 6 then SaveIt() end
		end
		SaveWindowPos(Window_Name)
		reaper.SetExtState(SnapWindow, "Alive", "", false)
	end
    -- Création de tous les boutons
    local function CreateAllButtons()

    ---------------------------------------------------------------------------------------------------------------------- Création des boutons de Snapshot
        SnapBtns = {}
		for i, snapshot in ipairs(snapshots) do
			local y_pos = 60 + (i - 1) * (SnapBtnHeight + btnSpacing)

			local btnColor = randomPastelColor(i)

			table.insert(SnapBtns, createButton(
				20, y_pos, SnapBtnWidth - 20, SnapBtnHeight,
				snapshot.title,
				btnColor, BestTextCol(btnColor), SnapBtnFnt, FlagHVCent,
				function()
					if CurrentSnap == i then
						BlinkButton(SnapBtns[i])
						LSnapRun(function() reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_SAVE"), 0) end)
						LSnapMarkDirty(ProjectName)
					end

					CurrentSnap = i
					reaper.SetExtState(SnapWindow, "CurrSnap"..ProjectName, i, false)

					-- morceau en arrière-plan : rappel direct sur ses pistes, sans quitter Player
					if LSnapIsBg() and LSnapRecallBg(snapshot.title) then return end
					LSnapRun(function()
					if i <= 12 then
						reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_GET1") + i - 1, 0)
					else
						-- Charge le 12e snapshot
						reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_GET12"), 0)
						-- Ensuite NEXT jusqu’au snapshot ciblé
						for j = 13, i do
							reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_GET_NEXT"), 0)
						end
					end
					end)
				end
			))
		end
        ------------------------------------------------------------------------------------------------------------------------- Barre du haut (boutons Material 50 px)
        -- colonne des snapshots : éditeur SWS à gauche, panneau des pistes à droite (contre le panneau)
        -- au-dessus du panneau des pistes : filtre bus, puis plier / déplier (hors filtre : le filtre ignore le repli)
        local TB = 50
        EditorBtn = createButton(20, 5, TB, TB, {Icon=IcEditor.Icon,frames=3}, gris_clair, ButTxtCol, 30, FlagHVCent,
            function()
				LSnapRun(function() reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_OPEN"), 0) end)
            end
        )
        PanelBtn = createButton(SnapBtnWidth - TB, 5, TB, TB, {Icon=IcPanel.Icon,frames=3}, gris_clair, ButTxtCol, 30, FlagHVCent,
            function()
                showTracks = not showTracks
                reaper.SetExtState(Window_Name, "ShowTracks", showTracks and "true" or "false", false)
                SaveWindowPos(Window_Name)
                NeedRedraw = true
            end
        )
        PanelBtn.active = function() return showTracks end
        TopBtns = {EditorBtn, PanelBtn}
        if showTracks then
            FilterBtn = createButton(SnapsWidth + spacing, 5, TB, TB, {Icon=IcFilter.Icon,frames=3}, gris_clair, ButTxtCol, 30, FlagHVCent,
                function()
                    busOnly = not busOnly
                    reaper.SetExtState(SnapWindow, "BusOnly", busOnly and "true" or "false", true)
                    SaveWindowPos(Window_Name)
                    NeedRedraw = true
                end
            )
            FilterBtn.active = function() return busOnly end
            TopBtns[#TopBtns + 1] = FilterBtn
            if not busOnly then
                -- un seul bouton : s'il reste un dossier replié on déplie tout, sinon on replie tout
                local anyFolded = false
                for i = 0, reaper.CountTracks(LSnapP) - 1 do
                    local tr = reaper.GetTrack(LSnapP, i)
                    if reaper.GetMediaTrackInfo_Value(tr, "I_FOLDERDEPTH") == 1
                       and reaper.GetMediaTrackInfo_Value(tr, "I_FOLDERCOMPACT") == 2 then anyFolded = true break end
                end
                FoldBtn = createButton(SnapsWidth + spacing + TB + 6, 5, TB, TB,
                    {Icon=(anyFolded and IcUnfold or IcFold).Icon,frames=3}, gris_clair, ButTxtCol, 30, FlagHVCent,
                    function()
                        local v = anyFolded and 0 or 2 -- 0 = déplié, 2 = complètement replié
                        for i = 0, reaper.CountTracks(LSnapP) - 1 do
                            local tr = reaper.GetTrack(LSnapP, i)
                            if reaper.GetMediaTrackInfo_Value(tr, "I_FOLDERDEPTH") == 1 then
                                reaper.SetMediaTrackInfo_Value(tr, "I_FOLDERCOMPACT", v)
                            end
                        end
                        SaveWindowPos(Window_Name)
                        NeedRedraw = true
                    end
                )
                TopBtns[#TopBtns + 1] = FoldBtn
            end
        end
        ------------------------------------------------------------------------------------------------------------------------- Creation des boutons du bas
        local BotBtnWidth,BotBtnHeight = 50,50

		local NewBtn = createButton(
            SpreadBtn(1,3,BotBtnWidth,SnapsWidth), window_height - BotBtnHeight - 10,
            BotBtnWidth, BotBtnHeight, {Icon=New.Icon,frames=3}, vert_clair, ButTxtCol, 30, FlagHVCent,
            function()

                local title = nil
                LSnapRun(function()
                reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_NEWEDIT"), 0)
                -- capturer le nom qui vient d'etre entré
                title = GetSelectedText()
                --fermer la fenetre si est s est ouverte parceque prompt for name esrt decoché
				if  reaper.GetToggleCommandState((reaper.NamedCommandLookup("_SWSSNAPSHOT_OPEN"))) == 1 then
					reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_OPEN"), 0) -- fermer la fenetre snapshot
					if string.sub(title, 1, 4) == "Mix " then
						local retval = reaper.ShowMessageBox("Ce nom est il correct ? : "..title ,"Choix du nom",4)
						if retval == 7 then
							reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_DELCUR"), 0) -- delete du snap cree avec le mauvaois nom
							reaper.ShowMessageBox("Cochez la case 'Prompt for name' \n et recommencez ","Choix du nom",0)
							reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_OPEN"), 0) -- fermer la fenetre snapshot
							title = ""
						end
					end
				end
                end)
				if title and title ~= "" then
					LSnapMarkDirty(ProjectName)
					table.insert(snapshots, { title = title })
					CurrentSnap = #snapshots
					SaveWindowPos(Window_Name)
					reaper.SetExtState(SnapWindow, "CurrSnap"..ProjectName, CurrentSnap, false)
					reaper.SetExtState(Window_Name, "Snap"..ProjectName, LSerializeSnaps(snapshots), false)
					NeedRedraw = true
				end
            end
        )

        local QsaveBtn = createButton(
            SpreadBtn(2,3,BotBtnWidth,SnapsWidth), window_height - BotBtnHeight - 10,
            BotBtnWidth, BotBtnHeight, {Icon=Qsave.Icon,frames=3}, rouge_clair, ButTxtCol, 30, FlagHVCent,
            function()
				if SnapBtns[CurrentSnap] then BlinkButton(SnapBtns[CurrentSnap]) end
				LSnapRun(function() reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_SAVE"), 0) end)
				LSnapMarkDirty(ProjectName)
            end
        )

        local DelBtn = createButton(
            SpreadBtn(3,3,BotBtnWidth,SnapsWidth), window_height - BotBtnHeight - 10,
            BotBtnWidth, BotBtnHeight, {Icon=Del.Icon,frames=3}, jaune_clair, ButTxtCol, 30, FlagHVCent,
            function()
                if CurrentSnap then
                    -- reval = 1 pour ok 2 pour cancel
                    local retval = reaper.ShowMessageBox("Supprimer " .. SnapBtns[CurrentSnap].label, "Suppression", 1)
                    if retval == 1 then
                        LSnapRun(function() reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_DELCUR"), 0) end)
                        LSnapMarkDirty(ProjectName)
                        table.remove(snapshots, CurrentSnap)
                        SaveWindowPos(Window_Name)
                        reaper.SetExtState(Window_Name, "Snap"..ProjectName, LSerializeSnaps(snapshots), false)
                        CurrentSnap = nil
						reaper.SetExtState(SnapWindow, "CurrSnap"..ProjectName, "nil", false)
                        NeedRedraw = true
                    end
                end
            end
        )

        -- (plus de bouton Quitter : la croix de la barre de titre ferme Snapshots, via QuitSnap)
        bottom_buttons = {NewBtn,QsaveBtn, DelBtn}
    end

    ------------------------------------------------------------------------------------------------------------------------- Fonction de dessin de l'interface
    local function DrawInterface()

        -- Affichage du titre
        -- (ancien titre texte en haut à gauche supprimé : il chevauchait le bouton + et n'apparaissait
        -- qu'un instant, dans une couleur héritée du dessin précédent, à chaque changement de snapshot)

		-- barre du haut : enfoncé (cadre 3) quand l'état est actif, éclairci au survol
		for _, btn in ipairs(TopBtns) do
			if btn.active then btn.toggle = btn.active() and true or false end -- (bascule : clair + cadre si actif)
			btn.offset = IsHovered(btn) and 2 or 1
			btn:draw()
		end

        -- Dessin boutons des snapshots
        for i, btn in ipairs(SnapBtns) do
            if not btn.Blinking then
                btn.BgColor = CurrentSnap == i and ButHighlight or btn.BgDefault
            end
            btn:draw()
        end

        -- Dessin boutons du bas
        for _, btn in ipairs(bottom_buttons) do
            if btn ~= DelBtn or CurrentSnap then
				btn.offset = IsHovered(btn) 	and 2 or 1
                btn:draw()
            end
        end

        -- Afficher les tracks seulement si showTracks est vrai
        if showTracks then
            for _, btn in ipairs(TrackBtns) do
			if btn.type == "SliderVol" then btn:Update() end
                if not btn.hidden then btn:draw() end
            end
        end
    end

    ------------------------------------------------------------------------------------------------------------------------- Initialisation de la fenêtre
    local function Init()
        window_height = math.max((TrackBtnH*15)+40, (#snapshots * (SnapBtnHeight + btnSpacing)) + (20+BotBtnHeight + 20)+ 60)
        local new_width, visible_tracks = createTrackButtons()
        trackPanelWidth = new_width
        -- état des pistes mémorisé dès la création : sinon le 1er tour de boucle croit à un changement
        -- et recrée la fenêtre aussitôt (fenêtre blanche fugitive à l'ouverture)
        checkForUpdates()
        last_track_count = reaper.CountTracks(LSnapP)
        TotalWidth = showTracks and (SnapsWidth + new_width + 20) or SnapsWidth
        -- Création des boutons une seule fois
        CreateAllButtons()
        -- Initialisation unique de la fenêtre
        -- couleur de fond donnée AVANT la création (comme CC) : la fenêtre naît dans sa couleur, pas en blanc
        gfx.clear = rgbToHex(WdwBgDefault)
        gfx.init("Snapshots Selector", TotalWidth, window_height, 0, windowX, windowY)
        -- comme CC : glisser depuis n'importe quelle zone vide déplace la fenêtre
        Theme.setBodyDrag(function(mx, my)
            local function hit(list)
                for _, b in ipairs(list) do
                    if not b.hidden and mx >= b.x and mx < b.x + b.width and my >= b.y and my < b.y + b.height then return true end
                end
                return false
            end
            if hit(TopBtns) or hit(SnapBtns) or hit(bottom_buttons) then return false end
            if showTracks and hit(TrackBtns) then return false end
            return true
        end)
		reaper.SetExtState(Window_Name, "IsOpen", "Opened", false)
        -- (Snapshots garde le clavier : Échap la ferme ; la barre d'espace est relayée plus bas)
        -- premier dessin immédiat : pas d'image vide entre la création et le premier tour de boucle
        DrawInterface()
        gfx.update()
    end

    ------------------------------------------------------------------------------------------------------------------------- Boucle principale (gestion des événements)
    local function mainLoop()
        ------------------------------------------------------------------------------------------------------------------------- Gestion des clics sur le bouton d'affichage des tracks
		for _, btn in ipairs(TopBtns) do
			if btn:Clicked() then btn.action() end
		end

        ------------------------------------------------------------------------------------------------------------------------- Gestion des clics sur les boutons de snapshots
        for i, btn in ipairs(SnapBtns) do
            if btn:Clicked() then
                btn.action()
                btn:draw()
            end
        end

        ------------------------------------------------------------------------------------------------------------------------- Gestion des clics sur les boutons du bas
        for _, btn in ipairs(bottom_buttons) do
            if btn:Clicked() then
                btn.action()
            end
        end

        ------------------------------------------------------------------------------------------------------------------------- Gestion des clics sur les boutons de tracks
        if showTracks then
            for _, btn in ipairs(TrackBtns) do
                if not btn.hidden and btn:Clicked() then
                    btn.action(btn)
                end
            end
        end

        ------------------------------------------------------------------------------------------------------------------------- Gestion des caractères clavier
        local char = gfx.getchar()
        if char == 27 or char == -1 then
			if not MustQuit then QuitSnap() end
            return
		elseif char == 32 then
			if (reaper.GetPlayStateEx(LSnapP) & 1) == 1 then reaper.OnStopButtonEx(LSnapP) else reaper.OnPlayButtonEx(LSnapP) end
        end

        ------------------------------------------------------------------------------------------------------------------------- Redessiner si nécessaire
        if LSnapP ~= 0 and not reaper.ValidatePtr(LSnapP, "ReaProject*") then -- morceau fermé
			if not MustQuit then QuitSnap() end
			return
		end
        reaper.SetExtState(SnapWindow, "Alive", tostring(reaper.time_precise()), false)
        -- fermeture demandée par le bouton de Regions
        if reaper.GetExtState(SnapWindow, "CloseReq") ~= "" then
			reaper.SetExtState(SnapWindow, "CloseReq", "", false)
			if not MustQuit then QuitSnap() end
			if MustQuit then return end
		end
        -- nouvelle demande d'ouverture (CC, Regions) : on change de morceau visé dans cette même fenêtre
        local rt = reaper.GetExtState(SnapWindow, "Retarget")
        -- morceau choisi dans CC changé : Snapshots le suit
        local ccT = LSnapCCTarget()
        if ccT ~= LSnapCCT then
			if LSnapCCT ~= nil and ccT ~= "" and rt == "" then rt = ccT end
			LSnapCCT = ccT
		end
        if rt ~= "" then
			reaper.SetExtState(SnapWindow, "Retarget", "", false)
			local np = (rt == "@") and 0 or (LSnapFind(rt) or 0)
			if np ~= LSnapP and not LSnapIsPlayer(np) then
				SaveWindowPos(Window_Name)
				LSnapP = np
				ProjectName = reaper.GetProjectName(LSnapP)
				CurrentSnap = tonumber(reaper.GetExtState(SnapWindow, "CurrSnap"..ProjectName))
				Start()
				NeedRedraw = true
			end
		end
        -- projet en lecture : c'est lui que Snapshots analyse (pistes et vumètres via GetTrack(projet, n)),
        -- même s'il est en arrière-plan. Un morceau qui joue passe avant Player ; rien ne joue : on ne change rien.
        do
			local now = reaper.time_precise()
			if not LSnapPlayT or now - LSnapPlayT > 0.3 then
				LSnapPlayT = now
				local playing, player
				local i = 0
				while true do
					local q, fn = reaper.EnumProjects(i)
					if not q then break end
					if (reaper.GetPlayStateEx(q) & 1) == 1 then
						if (fn or ""):lower():match("player%.rpp$") then player = player or q
						else playing = playing or q end
					end
					i = i + 1
				end
				playing = playing or player
				local cur = (LSnapP == 0) and reaper.EnumProjects(-1) or LSnapP
				if playing and playing ~= cur then
					SaveWindowPos(Window_Name)
					LSnapP = playing -- pointeur réel du projet (jamais 0)
					ProjectName = reaper.GetProjectName(LSnapP)
					CurrentSnap = tonumber(reaper.GetExtState(SnapWindow, "CurrSnap"..ProjectName))
					Start()
					NeedRedraw = true
				end
			end
		end
        if LSnapP == 0 and ProjectName ~= reaper.GetProjectName(0) then
			SaveWindowPos(Window_Name)
			NeedRedraw = true
			ProjectName = reaper.GetProjectName(LSnapP)
			CurrentSnap = tonumber(reaper.GetExtState(SnapWindow, "CurrSnap"..ProjectName))
			Start()
		end
		if NeedRedraw then
            NeedRedraw = false
            gfx.quit()
			windowX, windowY = LoadWindowPos(Window_Name)
			Init()
			DrawInterface()
			mainLoop()
        else
            CurrentSnap = tonumber(reaper.GetExtState(Window_Name, "CurrSnap"..ProjectName))

            -- REFRESH DES TRACKS
            -- Vérifier si une mise à jour est nécessaire
            -- (05/12/2026) pistes scrutées 4 fois par seconde (et non à chaque image)
            local nowU = reaper.time_precise()
            local doCheck = nowU - (SnapCheckT or 0) >= 0.25
            if doCheck then SnapCheckT = nowU end
            if doCheck and checkForUpdates() then
                last_track_count = reaper.CountTracks(LSnapP)
                createTrackButtons()
                NeedRedraw = true
            end

            -- Appel différé optimisé
			 DrawInterface()
			 SaveWindowPos(Window_Name)
            reaper.defer(mainLoop)
        end
    end

    ----------------------------------------------------------------------------------
    -- Code principal d'exécution
    ----------------------------------------------------------------------------------
	function Start()
		-- Charge les snapshots existants dans le rpp si pas déjà fait et le met en ExtState
		if reaper.HasExtState(Window_Name, "Snap"..ProjectName) then
			snapshots = LDeserializeSnaps(reaper.GetExtState(Window_Name, "Snap"..ProjectName))

		else
			snapshots = LextractSnapshots()
			reaper.SetExtState(Window_Name, "Snap"..ProjectName, LSerializeSnaps(snapshots), false)
		end

		-- Récupérer l'état d'affichage des tracks depuis ExtState
		if reaper.HasExtState(Window_Name, "ShowTracks") then
			showTracks = reaper.GetExtState(Window_Name, "ShowTracks") == "true"
		end
	end
    -- Lancer l'interface
	Start()
	Init()
	mainLoop()
end
end

-------------------------------------------------------------------------------------------------------------
------------------------------------------------------------REGIONS------------------------------------------
-------------------------------------------------------------------------------------------------------------

function MoveXmeasure(pos, Offset)
	-- Récupérer la signature rythmique à cette position
	local _, num, denom = reaper.TimeMap_GetTimeSigAtTime(0, pos)  -- Correction 1: underscore au bon endroit
	local CurrentQN = reaper.TimeMap2_timeToQN(0, pos)
	local NewQN = CurrentQN + (Offset * num)

	-- Permettre les positions négatives (commentaires supprimés)
	local new_pos = reaper.TimeMap2_QNToTime(0, NewQN)

	return new_pos
end

function DoCountIn(DisableMetAfter)
	local function GetMarkDataAtPos(position)
		tolerance = tolerance or 0.001

		-- Compter le nombre de marqueurs de signature temporelle
		local num_timesig = reaper.CountTempoTimeSigMarkers(0)

		for i = 0, num_timesig - 1 do
			local retval, timepos, measurepos, beatpos, bpm, timesig_num, timesig_denom, lineartempo = reaper.GetTempoTimeSigMarker(0, i)

			if retval and math.abs(timepos - position) <= tolerance then
				return {
					index = i,
					timepos = timepos,
					measurepos = measurepos,
					beatpos = beatpos,
					bpm = bpm,
					timesig_num = timesig_num,
					timesig_denom = timesig_denom,
					lineartempo = lineartempo
				}
			end
		end

		return nil -- Aucun marqueur trouvé à cette position
	end

	-- Vérification si SWS est installé
	if not SWSInstalled() then
		reaper.ShowConsoleMsg("Sws not installed some functions may not be available\n")
	end

	local project = 0
	local origine = reaper.GetCursorPosition()
	local master = reaper.GetMasterTrack(0)
	local Measure2 = MoveXmeasure(0,2)
	local Met_State = reaper.GetToggleCommandState(40364) -- Métronome toggle

	-- Vérifier l'état du métronome
	reaper.Main_OnCommand(41745, 0) -- Activer le métronome

	-- Vérifier l'état du Count-in
	local CountIn_State = reaper.GetToggleCommandState(reaper.NamedCommandLookup("_SWS_AWCOUNTPLAYTOG")) -- Count-in toggle
	reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWS_AWCOUNTPLAYOFF"),0) --désactiver Count-in

	-- Vérifier l'état du Pre-roll
	local PreRoll_State = reaper.GetToggleCommandState(41818) -- Pre-roll toggle
	if PreRoll_State == 1 then reaper.Main_OnCommand(41818, 0) end -- Désactiver Pre-roll

	-- Vérifier l'état du metronome speed
	local MetSpeedx1_State = reaper.GetToggleCommandState(42456) -- speed x1
	local MetSpeedx2_State = reaper.GetToggleCommandState(42457) -- speed x2
	local MetSpeedx4_State = reaper.GetToggleCommandState(42458) -- speed x4
	if MetSpeedx1_State == 0 then reaper.Main_OnCommand(42456,0) end -- activer le speed 1x

	-- Ajouter Muter pendant le decompte
	reaper.SetMediaTrackInfo_Value(master, "B_MUTE", 1)

	play_start = origine

	reaper.SetEditCurPos(play_start, true, false)
	local play_mid = MoveXmeasure(play_start,1)
	local play_end = MoveXmeasure(play_mid,1)
	local BpmStart = reaper.TimeMap_GetDividedBpmAtTime(play_start)
	local BpmMid  =  reaper.TimeMap_GetDividedBpmAtTime(play_mid)

	-- SAUVEGARDE des motifs de clic (ABBB…) : le décompte les remplace et la remise des marqueurs ne les
	-- rétablit pas (bug corrigé le 28/11/2026). « EXTENDED » : notation ABCD (sinon REAPER rend « 1222 »,
	-- que SET ne comprend pas et transforme en « .... »)
	local _, patStart = reaper.TimeMap_GetMetronomePattern(0, play_start, "EXTENDED")
	local _, patMid = reaper.TimeMap_GetMetronomePattern(0, play_mid, "EXTENDED")
	-- SAUVEGARDE des marqueurs existants
	local saved_start_marker = GetMarkDataAtPos(play_start)
	local saved_mid_marker = GetMarkDataAtPos(play_mid)

	-- Supprimer les marqueurs existants s'ils existent (pour éviter les conflits)
	if saved_start_marker then
		reaper.DeleteTempoTimeSigMarker(0, saved_start_marker.index)
	end
	-- Recalculer l'index du marqueur mid après suppression éventuelle du marqueur start
	if saved_mid_marker then
		local updated_mid_marker = GetMarkDataAtPos(play_mid)
		if updated_mid_marker then
			reaper.DeleteTempoTimeSigMarker(0, updated_mid_marker.index)
		end
	end

	-- Créer les nouveaux marqueurs temporaires pour le décompte
	retval = reaper.SetTempoTimeSigMarker(0, -1, play_start, -1, -1, BpmStart, 0, 0, false)
	retval = reaper.SetTempoTimeSigMarker(0, -1, play_mid, -1, -1, BpmMid, 0, 0, false)
	reaper.TimeMap_GetMetronomePattern(0, play_start, "SET:C,C,")
	reaper.TimeMap_GetMetronomePattern(0, play_mid, "SET:CCCC")

	-- PLAY les 2 mesures
	reaper.Main_OnCommand(1007, 0) -- Play

	local function CleanUp(reason)
		-- De-muter à la fin du décompte
		reaper.SetMediaTrackInfo_Value(master, "B_MUTE", 0)

		-- Restaurer les paramètres d'origine pour remettre les markers à leur etat initial et demuter
		-- Restaurer le métronome car il n'est pas géré par undo
		if Met_State == 0 or DisableMetAfter then
			reaper.Main_OnCommand(41746, 0)  -- Réactiver Métronome pendant la lecture
		else
			reaper.Main_OnCommand(41745, 0)  -- Désactiver Métronome pendant la lecture
		end
		-- Restaurer Count-in
		if CountIn_State == 0 then
			reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWS_AWCOUNTPLAYOFF"),0) --désactiver Count-in
		end
		-- Restaurer Pre-roll
		if PreRoll_State == 1 then
			reaper.Main_OnCommand(41818, 0)  -- Réactiver Pre-roll avant la lecture
		end
		-- Restaurer Metronome speed 2x
		if MetSpeedx2_State == 1 then
			reaper.Main_OnCommand(42457, 0)  -- Réactiver Metronoeme speed2
		end
		-- Restaurer Metronome speed 4x
		if MetSpeedx4_State == 1 then
			reaper.Main_OnCommand(42458, 0)  -- Réactiver Metronoeme speed4
		end

		reaper.SetEditCurPos(origine, false, true)
		reaper.OnPlayButton()
	end

	-- Attente fin lecture
	function WaitCountIn()
		local reason = nil

		if reaper.GetPlayState() == 0 then
		  reason = "interrupted"
		elseif reaper.GetPlayPosition() > play_end - 0.1 then
		  reason = "finished"
		end

		if reason then
			-- Supprimer les marqueurs temporaires créés pour le décompte
			local play_mid_data = GetMarkDataAtPos(play_mid)
			-- Attention respecter l'ordre de delete !
			if play_mid_data then
				reaper.DeleteTempoTimeSigMarker(0, play_mid_data.index)
			end
			local play_start_data = GetMarkDataAtPos(play_start)
			if play_start_data then
				reaper.DeleteTempoTimeSigMarker(0, play_start_data.index)
			end

			-- RESTAURATION des marqueurs originaux s'ils existaient
			if saved_start_marker then
				reaper.SetTempoTimeSigMarker(0, -1,
					saved_start_marker.timepos,
					saved_start_marker.measurepos,
					saved_start_marker.beatpos,
					saved_start_marker.bpm,
					saved_start_marker.timesig_num,
					saved_start_marker.timesig_denom,
					saved_start_marker.lineartempo)
			end

			if saved_mid_marker then
				reaper.SetTempoTimeSigMarker(0, -1,
					saved_mid_marker.timepos,
					saved_mid_marker.measurepos,
					saved_mid_marker.beatpos,
					saved_mid_marker.bpm,
					saved_mid_marker.timesig_num,
					saved_mid_marker.timesig_denom,
					saved_mid_marker.lineartempo)
			end
			-- RESTAURATION des motifs de clic d'origine
			if patMid and patMid ~= "" then reaper.TimeMap_GetMetronomePattern(0, play_mid, "SET:" .. patMid) end
			if patStart and patStart ~= "" then reaper.TimeMap_GetMetronomePattern(0, play_start, "SET:" .. patStart) end

			CleanUp(reason)
			return
		end

		reaper.defer(WaitCountIn)
	end

	WaitCountIn()
end


-------------------------------------------------------------------------------------------------------------
------------------------------------------------------------SHOW RECENT FILES-------------------------------
-------------------------------------------------------------------------------------------------------------

function ShowRecent()

	-- Affichage des fichiers récents de REAPER avec onglets par ordinateur
	-- Ce script lit les fichiers récents du fichier reaper.ini et les affiche sous forme de boutons organisés par onglets
	-- Clic        : ouvre le projet à la place du projet actuel
	-- Maj + clic  : ouvre le projet dans un nouvel onglet
	-- Ctrl + clic : retire le projet de la liste (et de reaper.ini, qui est renuméroté)
	local buttons = {}
	local tabButtons = {}
	local BtnFntSize = 25
	local TabFntSize = 18
	local Window_Name = "Recents"
	local windowX, windowY = LoadWindowPos(Window_Name)
	local currentTab = 1  -- Onglet actuel (1 = Local, 2+ = ordinateurs réseau)
	local autoSwitchTab = true  -- Pour contrôler le changement automatique d'onglet
	local margin = 20
	local tabs = {}  -- Liste des onglets {name, files}
	local tab_height = 40 -- hauteur des onglets
	local SortBarH = 34 -- hauteur de la barre de tri
	local SortY = 8 -- position verticale de la barre de tri
	local SortFntSize = 15 -- police de la barre de tri
	local StartY = SortY + SortBarH + 4 -- depart des onglets / boutons de files (sous la barre de tri)
	local TabGap = 3 -- ecart onglets / files

	-- Tri : mémorisé d'une fois sur l'autre ("recent" = ordre du fichier ini, "name" = alphabétique)
	local SortSection = Window_Name .. "_Tri"
	local SortMode = reaper.GetExtState(SortSection, "mode")
	if SortMode ~= "name" then SortMode = "recent" end
	local SortPress = nil -- mode sur lequel un appui souris a commencé
	local SortMouseDown = false

	local iniEntries = {} -- toutes les entrées recentNN du ini (ordre = numérotation), y compris les réseaux absents
	local colorCache = {} -- garde la même couleur par fichier quand on retrie ou supprime
	local pendingRemove = nil -- chemin à retirer (Ctrl + clic), traité après la boucle des boutons
	RecentScroll = { scroll = 0 } -- défilement de la liste (molette / doigt)
	local lastW, lastH = nil, nil

	-- Fonction pour comparer des chemins (insensible à la casse et au type de séparateur)
	function NormPath(path)
		return ((path or ""):gsub("/", "\\"):lower())
	end

	-- Réécrit la section [Recent] de reaper.ini avec la liste fournie, renumérotée sans trou (recent01, recent02...)
	-- Le reste du fichier est conservé octet pour octet (fins de ligne comprises)
	function WriteRecentFiles(list)
		local iniPath = reaper.get_ini_file()
		local f = io.open(iniPath, "rb")
		if not f then
			reaper.ShowMessageBox("Impossible de lire le fichier reaper.ini", "Erreur", 0)
			return false
		end
		local content = f:read("*a")
		f:close()

		local eol = content:find("\r\n", 1, true) and "\r\n" or "\n"
		local lines = {}
		for line in (content .. "\n"):gmatch("(.-)\r?\n") do
			table.insert(lines, line)
		end

		-- Bornes de la section [Recent]
		local header, tail
		for i, line in ipairs(lines) do
			local sec = line:match("^%[(.*)%]%s*$")
			if sec then
				if header then
					tail = i - 1
					break
				end
				if sec:upper() == "RECENT" then header = i end
			end
		end
		if header and not tail then tail = #lines end

		local newLines = {}
		for i, e in ipairs(list) do
			newLines[i] = string.format("recent%02d=%s", i, e.path)
		end

		local out = {}
		if header then
			-- les nouvelles lignes remplacent les anciennes recentNN, au même endroit
			local insertAt = header + 1
			for i = header + 1, tail do
				if lines[i]:match("^recent%d+=") then
					insertAt = i
					break
				end
			end
			for i = 1, #lines + 1 do
				if i == insertAt then
					for _, nl in ipairs(newLines) do table.insert(out, nl) end
				end
				local line = lines[i]
				if line and not (i > header and i <= tail and line:match("^recent%d+=")) then
					table.insert(out, line)
				end
			end
		else
			if #newLines == 0 then return true end
			out = lines
			if out[#out] == "" then table.remove(out) end
			table.insert(out, "[Recent]")
			for _, nl in ipairs(newLines) do table.insert(out, nl) end
			table.insert(out, "")
		end

		local w = io.open(iniPath, "wb")
		if not w then
			reaper.ShowMessageBox("Impossible d'écrire le fichier reaper.ini", "Erreur", 0)
			return false
		end
		w:write(table.concat(out, eol))
		w:close()
		return true
	end

	-- Cherche un fichier disparu : dans son dossier, son parent, son grand-parent, puis leurs sous-dossiers (3 niveaux max)
	-- Retourne le nouveau chemin, ou nil si introuvable
	function FindMovedFile(path)
		local name = path:match("([^\\/]+)$")
		local dir = path:match("^(.*)[\\/][^\\/]+$")
		if not name or not dir then return nil end
		local sep = path:find("\\", 1, true) and "\\" or "/"
		local visited, scanned = {}, 0
		local maxDepth, maxDirs = 3, 400 -- limites pour ne pas scanner un disque entier

		local function scan(folder, depth)
			local key = NormPath(folder)
			if visited[key] or scanned >= maxDirs then return nil end
			visited[key] = true
			scanned = scanned + 1
			local candidate = folder .. sep .. name
			if reaper.file_exists(candidate) then return candidate end
			if depth >= maxDepth then return nil end
			local i = 0
			while true do
				local sub = reaper.EnumerateSubdirectories(folder, i)
				if not sub then break end
				local found = scan(folder .. sep .. sub, depth + 1)
				if found then return found end
				i = i + 1
			end
			return nil
		end

		local folder = dir
		for level = 1, 3 do  -- dossier, parent, grand-parent
			if not folder then break end
			-- racine de disque : on regarde le fichier mais on ne descend pas
			local isRoot = (folder:match("^%a:$") ~= nil) or folder == ""
			local found = scan(folder, isRoot and maxDepth or 0)
			if found then return found end
			folder = folder:match("^(.*)[\\/][^\\/]+$")
		end
		return nil
	end

	function GetRecentFiles()
		local iniPath = reaper.get_ini_file()
		local file = io.open(iniPath, "r")
		if not file then
			reaper.ShowMessageBox("Impossible d'ouvrir le fichier reaper.ini", "Erreur", 0)
			return nil, {}
		end

		local maxrecent = nil
		local entries = {}  -- toutes les lignes recentNN du ini : {index, path}
		local section = ""

		for rawline in file:lines() do
			local line = rawline:gsub("\r$", "")
			local sec = line:match("^%[(.*)%]%s*$")
			if sec then
				section = sec:upper()
			elseif section == "RECENT" then
				local index, path = line:match("^recent(%d+)=(.+)$")
				if index and path then
					table.insert(entries, {index = tonumber(index), path = path})
				end
			elseif not maxrecent then
				local maxr = line:match("^maxrecent=(%d+)")
				if maxr then maxrecent = tonumber(maxr) end
			end
		end

		file:close()

		-- recent01 = le plus ancien, le dernier numéro = le plus récent (REAPER ajoute à la fin, 02/12/2026) :
		-- on travaille dans l'ordre de la numérotation
		table.sort(entries, function(a, b) return a.index < b.index end)

		-- Nettoyage : fichiers disparus (retrouvés ou supprimés) et doublons.
		-- Les chemins réseau ne sont jamais supprimés (le lecteur peut simplement être débranché)
		local changed = false
		local clean, seen = {}, {}
		for _, e in ipairs(entries) do
			local path = e.path
			local keep = true
			if not IsNetworkPath(path) and not reaper.file_exists(path) then
				local found = FindMovedFile(path)
				if found then path = found else keep = false end
				changed = true
			end
			if keep then
				local key = NormPath(path)
				if seen[key] then
					changed = true  -- doublon
				else
					seen[key] = true
					table.insert(clean, {index = e.index, path = path})
				end
			end
		end

		-- Numérotation avec des trous : on renumérote aussi
		for i, e in ipairs(clean) do
			if e.index ~= i then changed = true end
		end

		iniEntries = clean
		if changed then WriteRecentFiles(clean) end

		-- Liste affichée : les fichiers locaux existent forcément ici.
		-- Les fichiers réseau ne sont PAS testés ici : un lecteur réseau absent bloque REAPER
		-- pendant le délai réseau de Windows (plusieurs secondes). Ils sont mis en attente
		-- et vérifiés en arrière-plan (StartNetCheck) ; leurs onglets apparaissent ensuite.
		local recentFiles = {}
		NetPending = {}
		for i, e in ipairs(clean) do
			local name = e.path:match("([^\\/]+)$") or e.path
			name = name:gsub("%.[Rr][Pp][Pp]$", "")
			local f = { index = i, path = e.path, name = name }
			if IsNetworkPath(e.path) then
				table.insert(NetPending, f)
			else
				table.insert(recentFiles, f)
			end
		end
		-- au-delà de maxrecent : on garde les plus récents (les derniers numéros)
		while maxrecent and #recentFiles > maxrecent do table.remove(recentFiles, 1) end

		return maxrecent, recentFiles
	end

	-- Vérification des fichiers réseau SANS bloquer REAPER :
	-- un petit .bat lancé en arrière-plan teste chaque fichier et écrit dans un fichier texte
	-- les numéros des fichiers trouvés, puis "fin". La fenêtre lit ce résultat quand il est prêt.
	NetCheck = nil
	function StartNetCheck(files)
		if not files or #files == 0 then return end
		local tmp = StageTempDir() -- (05/12/2026) dossier temp de Stage
		local id = string.format("%d", math.floor(reaper.time_precise() * 1000))
		local bat = tmp .. "\\Stage_recents_" .. id .. ".bat"
		local out = tmp .. "\\Stage_recents_" .. id .. ".txt"
		local lines = { "@echo off", "chcp 65001 >nul", 'type nul > "' .. out .. '"' }
		for i, f in ipairs(files) do
			lines[#lines + 1] = 'if exist "' .. f.path .. '" (echo ' .. i .. ')>>"' .. out .. '"'
		end
		lines[#lines + 1] = '(echo fin)>>"' .. out .. '"'
		local h = io.open(bat, "wb")
		if not h then return end
		h:write(table.concat(lines, "\r\n") .. "\r\n")
		h:close()
		NetCheck = { files = files, bat = bat, out = out, done = false, last = 0 }
		-- lancé sans fenêtre (RunHidden, défini avec la Synchro)
		if RunHidden then RunHidden(bat) else reaper.ExecProcess('cmd.exe /C "' .. bat .. '"', -2) end
	end

	-- Retourne la liste des fichiers réseau trouvés quand la vérification est finie, sinon nil
	function PollNetCheck()
		local nc = NetCheck
		if not nc or nc.done then return nil end
		local now = reaper.time_precise()
		if now - nc.last < 0.25 then return nil end
		nc.last = now
		local h = io.open(nc.out, "rb")
		if not h then return nil end
		local content = h:read("*a") or ""
		h:close()
		if not content:find("fin") then return nil end
		nc.done = true
		local found = {}
		for n in content:gmatch("(%d+)") do
			local f = nc.files[tonumber(n)]
			if f then table.insert(found, f) end
		end
		os.remove(nc.bat)
		os.remove(nc.out)
		return found
	end

	-- Fonction pour déterminer si un chemin est local ou réseau
	function IsNetworkPath(path)
		-- Chemins UNC (\\serveur\partage)
		if path:match("^\\\\") then
			return true
		end
		-- Chemins réseau mappés (vérifier si c'est un lecteur réseau)
		-- On considère que les lecteurs A: et B: sont des disquettes, C: généralement local
		-- Les lecteurs à partir de D: peuvent être réseau selon le contexte
		local drive = path:match("^([A-Za-z]):")
		if drive then
			drive = drive:upper()
			-- Utiliser une heuristique simple : les lecteurs réseau commencent souvent à partir de F:
			-- ou vérifier via reaper si possible
			return drive >= "F"  -- Ajustez selon votre configuration
		end
		return false
	end

	-- Fonction pour extraire le nom de l'ordinateur réseau du chemin
	function GetNetworkComputerName(path)
		-- Pour les chemins UNC \\ordinateur\partage
		local computerName = path:match("^\\\\([^\\]+)")
		if computerName then
			return computerName
		end
		-- Pour les lecteurs mappés, on ne peut pas facilement déterminer le nom
		-- On retourne le lecteur
		local drive = path:match("^([A-Za-z]):")
		if drive then
			return "Lecteur " .. drive:upper()
		end
		return "Réseau"
	end

	-- Fonction pour déterminer l'onglet du fichier actuellement ouvert
	function GetCurrentFileTab(current_path)
		if not current_path or current_path == "" then
			return 1  -- Par défaut, onglet Local
		end

		-- Vérifier dans quel onglet se trouve le fichier actuel
		for i, tab in ipairs(tabs) do
			for _, file in ipairs(tab.files) do
				if file.path == current_path then
					return i
				end
			end
		end

		-- Si le fichier actuel n'est pas dans les récents, déterminer selon son emplacement
		if IsNetworkPath(current_path) then
			local computerName = GetNetworkComputerName(current_path)
			for i, tab in ipairs(tabs) do
				if tab.label == computerName then
					return i
				end
			end
		end

		return 1  -- Par défaut, onglet Local
	end

	function CreateTabsData(recentFiles)
		local localFiles = {}
		local networkComputers = {}

		-- Séparer les fichiers locaux et réseau
		for _, file in ipairs(recentFiles) do
			if IsNetworkPath(file.path) then
				local computerName = GetNetworkComputerName(file.path)
				file.computerName = computerName

				if not networkComputers[computerName] then
					networkComputers[computerName] = {}
				end
				table.insert(networkComputers[computerName], file)
			else
				table.insert(localFiles, file)
			end
		end

		-- Créer la liste des onglets
		tabs = {}

		-- Ajouter l'onglet Local en premier
		if #localFiles > 0 then
			table.insert(tabs, {label = "Local", files = localFiles})
		end

		-- Ajouter les onglets pour chaque ordinateur réseau
		for computerName, files in pairs(networkComputers) do
			table.insert(tabs, {label = computerName, files = files})
		end

		return tabs
	end

	-- Barre de tri : "Trier : [Récents] [Nom]" + rappel des touches, dessinée en gfx pur
	-- DrawSortBar(true) retourne seulement la largeur de fenêtre nécessaire.
	-- Sinon dessine la barre et retourne le mode cliqué ("recent" / "name") ou nil
	function DrawSortBar(measureOnly)
		local modes = {{"recent", "Récents"}, {"name", "Nom"}}
		local hint = "Maj : nouvel onglet  ·  Ctrl : supprimer"
		local padX, gap = 12, 10
		local barH = SortBarH - 8
		local by = SortY + 4

		gfx.setfont(3, Theme.font, SortFntSize)
		local titleW, titleH = gfx.measurestr("Trier :")
		local segW, segTotal = {}, 0
		for i, m in ipairs(modes) do
			segW[i] = gfx.measurestr(m[2]) + 2 * padX
			segTotal = segTotal + segW[i]
		end
		local hintW = gfx.measurestr(hint)

		if measureOnly then
			return 2 * margin + titleW + gap + segTotal + 2 * gap + hintW
		end

		-- Couleur du texte selon la luminosité du fond de la fenêtre
		local tr = 1
		local bg = math.floor(gfx.clear or -1)
		if bg >= 0 then
			local lum = ((bg & 255) * 0.299 + ((bg >> 8) & 255) * 0.587 + ((bg >> 16) & 255) * 0.114) / 255
			if lum > 0.5 then tr = 0 end
		end

		-- Titre
		gfx.set(tr, tr, tr, 0.8)
		gfx.x, gfx.y = margin, SortY + (SortBarH - titleH) / 2
		gfx.drawstr("Trier :")

		-- Choix du tri (clic validé au relâchement, comme IsClicked)
		local hi = ButHighlight or {1, 1, 0.5}
		local mx, my, lb = gfx.mouse_x, gfx.mouse_y, gfx.mouse_cap & 1
		local clicked = nil
		local x = margin + titleW + gap
		for i, m in ipairs(modes) do
			local active = (SortMode == m[1])
			local hov = mx >= x and mx < x + segW[i] and my >= by and my < by + barH
			if lb == 1 and hov and not SortMouseDown then SortPress = m[1] end
			if lb == 0 and SortPress == m[1] and hov then clicked = m[1] end

			local c = active and hi or (ButBgDefault or {0.3, 0.3, 0.3})
			local k = (hov and not active) and 0.10 or 0
			gfx.set(c[1] + k, c[2] + k, c[3] + k, 1)
			gfx.rect(x, by, segW[i], barH, 1)

			local tc = BestTextCol(c)
			gfx.set(tc[1], tc[2], tc[3], 1)
			local tw, th = gfx.measurestr(m[2])
			gfx.x, gfx.y = x + (segW[i] - tw) / 2, by + (barH - th) / 2
			gfx.drawstr(m[2])
			x = x + segW[i]
		end
		if lb == 0 then SortPress = nil end
		SortMouseDown = (lb == 1)

		-- Rappel des touches, à droite (s'il y a la place)
		local hx = gfx.w - margin - hintW
		if hx > x + gap then
			gfx.set(tr, tr, tr, 0.55)
			gfx.x, gfx.y = hx, SortY + (SortBarH - titleH) / 2
			gfx.drawstr(hint)
		end

		return clicked
	end

	-- Fonction pour calculer la largeur maximale nécessaire pour les boutons
	function CalculateMaxWidth(allFiles)
		local max_width = 200  -- Largeur minimale
		gfx.setfont(1, Theme.font, BtnFntSize)

		-- Vérifier la largeur des noms de fichiers
		for _, file in ipairs(allFiles) do
			local width = gfx.measurestr(file.name)
			if width > max_width then
				max_width = width
			end
		end

		-- Vérifier la largeur des onglets
		gfx.setfont(2, Theme.font, TabFntSize)
		for _, tab in ipairs(tabs) do
			local width = gfx.measurestr(tab.label)
			if width + 2*margin > max_width then  -- +2*margin pour les marges de l'onglet
				max_width = width + 2*margin
			end
		end

		-- La barre de tri (titre + choix + rappel des touches) doit aussi tenir dans la fenêtre
		-- (largeur de fenêtre = max_width + 4*margin)
		local sortNeed = DrawSortBar(true)
		if sortNeed - 4*margin > max_width then
			max_width = sortNeed - 4*margin
		end

		return max_width + 2*margin
	end

	-- Fonction pour créer les boutons de fichiers pour l'onglet actuel
	function CreateFileButtons(start_y)
		-- Vider les anciens boutons de fichiers
		buttons = {}
		if not tabs[currentTab] then return end

		-- Copie de la liste de l'onglet, triée selon le mode choisi
		local files = {}
		for i, f in ipairs(tabs[currentTab].files) do files[i] = f end
		table.sort(files, function(a, b)
			if SortMode == "name" then
				local na, nb = a.name:lower(), b.name:lower()
				if na ~= nb then return na < nb end
			end
			return a.index > b.index  -- "Récents" : le plus récent (dernier numéro) en premier
		end)

		local margin = 20
		local button_height = 50
		local spacing = 5
		start_y = (#tabButtons > 1) and start_y or StartY

		-- Grille qui suit la taille de la fenêtre : autant de colonnes que la largeur le permet
		-- (largeur mini d'un bouton = nom le plus long), défilement si ça dépasse en hauteur
		local window_width = gfx.w or 600
		local avail = window_width - (margin * 2)
		local minW = math.min(RecentColW or avail, avail)
		local ncol = math.max(1, math.floor((avail + spacing) / (minW + spacing)))
		local button_width = (avail - (ncol - 1) * spacing) / ncol
		RecentListTop = start_y
		RecentContentH = math.ceil(#files / ncol) * (button_height + spacing) + margin

		-- Créer les boutons pour les fichiers de l'onglet actuel
		for i, file in ipairs(files) do
			local btnColor = colorCache[file.path] or randomPastelColor(file.path)
			colorCache[file.path] = btnColor
			local col, row = (i - 1) % ncol, math.floor((i - 1) / ncol)
			local y_pos = start_y + row * (button_height + spacing) - (RecentScroll.scroll or 0)

			local button = createButton(
				margin + col * (button_width + spacing),
				y_pos,
				button_width,
				button_height,
				file.name,
				btnColor,
				BestTextCol(btnColor),
				BtnFntSize,
				FlagHVCent,
				function()
					-- Touches lues au moment du clic validé
					local cap = gfx.mouse_cap
					local ctrl = (cap & 4) ~= 0
					local shift = (cap & 8) ~= 0

					-- Ctrl + clic : retrait de la liste (traité dans UpdateUI, après la boucle des boutons)
					if ctrl and not shift then
						pendingRemove = file.path
						return
					end

					-- Projet déjà ouvert dans un onglet : on se contente de basculer dessus
					local key = NormPath(file.path)
					local p = 0
					while true do
						local proj, projfn = reaper.EnumProjects(p, "")
						if not proj then break end
						if NormPath(projfn) == key then
							reaper.SelectProjectInstance(proj)
							gfx.quit()
							return
						end
						p = p + 1
					end

					-- Maj + clic : nouvel onglet vide, sans charger de template. Clic seul : on remplace le projet actuel
					if shift and not ctrl then
						reaper.Main_OnCommand(41929, 0)
					end
					reaper.Main_openProject(file.path)
					-- (03/12/2026) plus de changement de screenset : le projet s'ouvre dans la disposition du moment
					gfx.quit()
					return
				end
			)
			button.path = file.path
			button.originalBgColor = btnColor  -- Sauvegarder la couleur originale
			table.insert(buttons, button)
		end
	end

	-- Fonction principale
	function Main()

		local maxrecent, recentFiles = GetRecentFiles()
		if #recentFiles == 0 and #NetPending == 0 then
			reaper.ShowMessageBox("Aucun fichier récent trouvé", "Information", 0)
			return
		end
		ShownFiles = recentFiles

		-- Taille de la fenêtre prévue pour tous les fichiers, y compris réseau à venir
		local allFiles = {}
		for _, f in ipairs(recentFiles) do allFiles[#allFiles + 1] = f end
		for _, f in ipairs(NetPending) do allFiles[#allFiles + 1] = f end
		CreateTabsData(allFiles)
		local maxFilesAll = 0
		for _, tab in ipairs(tabs) do
			if #tab.files > maxFilesAll then maxFilesAll = #tab.files end
		end

		-- Onglets affichés au départ : fichiers locaux seulement
		CreateTabsData(recentFiles)
		StartNetCheck(NetPending)

		-- Déterminer l'onglet initial basé sur le fichier actuellement ouvert (-1 = onglet de projet actif)
		local _, current_path = reaper.EnumProjects(-1, "")
		currentTab = GetCurrentFileTab(current_path)

		-- Calculer les dimensions de la fenêtre
		local button_width = CalculateMaxWidth(allFiles)
		RecentColW = button_width
		local window_width = button_width + (margin * 2)
		local button_height = 50
		local spacing = 5

		-- Calculer la hauteur maximale nécessaire (basée sur l'onglet avec le plus de fichiers)
		local maxFiles = math.max(maxFilesAll, 1)

		local window_height = StartY + tab_height + TabGap + (maxFiles * (button_height + spacing)) + margin

		-- Taille choisie par l'utilisateur (fenêtre redimensionnable), sinon taille calculée
		local sw, sh = Theme.savedSize("Fichiers récents")
		if sw then window_width, window_height = sw, sh end

		-- Initialiser la fenêtre gfx
		gfx.init("Fichiers récents", window_width, window_height, 0, windowX, windowY)
		Theme.resizable("Fichiers récents", 260, 160)
		gfx.clear = rgbToHex(WdwBgDefault)

		if #tabs > 1 then
			-- Créer les boutons d'onglets avec la fonction externe CreateTabs
			tabButtons = CreateTabs(tabs, margin, StartY, window_width - 2*margin, tab_height)
			-- Activer l'onglet courant
			for i, tab in ipairs(tabButtons) do
				tab.active = (i == currentTab)
			end
		end

		-- Créer les boutons de fichiers pour l'onglet actuel
		CreateFileButtons(StartY+tab_height+TabGap)
	end

	function UpdateUI()
		-- limite le rafraichissement a 50 FPS
		local now = reaper.time_precise()
		if last_update_time and (now - last_update_time) < 0.02 then  -- 50 fps = 1/50 = 0.02s
		  reaper.defer(UpdateUI)
		  return
		end
		last_update_time = now

		local _, full_path = reaper.EnumProjects(-1, "")

		-- Déterminer l'onglet actuel basé sur le fichier ouvert (seulement au début)
		if autoSwitchTab then
			local correctTab = GetCurrentFileTab(full_path)
			if correctTab ~= currentTab then
				currentTab = correctTab
				-- Mettre à jour l'état actif des onglets
				for i, tab in ipairs(tabButtons) do
					tab.active = (i == currentTab)
				end
				CreateFileButtons(StartY+tab_height+TabGap)  -- Recréer les boutons si l'onglet a changé
			end
		end

		-- Résultat de la vérification réseau : on ajoute les fichiers trouvés et leurs onglets
		local netFound = PollNetCheck()
		if netFound and #netFound > 0 then
			local curLabel = tabs[currentTab] and tabs[currentTab].label
			local files = {}
			for _, f in ipairs(ShownFiles) do files[#files + 1] = f end
			for _, f in ipairs(netFound) do files[#files + 1] = f end
			ShownFiles = files
			CreateTabsData(files)
			currentTab = 1
			for i, tab in ipairs(tabs) do
				if tab.label == curLabel then currentTab = i end
			end
			if #tabs > 1 then
				tabButtons = CreateTabs(tabs, margin, StartY, gfx.w - 2*margin, tab_height)
				for i, tab in ipairs(tabButtons) do tab.active = (i == currentTab) end
			else
				tabButtons = {}
			end
			CreateFileButtons(StartY+tab_height+TabGap)
		end

		-- Rien à afficher (tous les fichiers sont sur le réseau) : on attend la vérification
		if #tabs == 0 then
			local msg = (NetCheck and not NetCheck.done) and "Vérification du réseau…" or "Lecteur réseau absent"
			DrawCenter(msg, 20)
		end

		-- Vérifier si la fenêtre est fermée
		local char = gfx.getchar()
		if char == 27 or char == -1 then
			gfx.quit()
			return
		end

		-- Taille de la fenêtre changée (redimensionnement) : on réorganise onglets et boutons
		if gfx.w ~= lastW or gfx.h ~= lastH then
			lastW, lastH = gfx.w, gfx.h
			if #tabs > 1 then
				tabButtons = CreateTabs(tabs, margin, StartY, gfx.w - 2*margin, tab_height)
				for i, tab in ipairs(tabButtons) do tab.active = (i == currentTab) end
			end
			CreateFileButtons(StartY+tab_height+TabGap)
		end
		-- Défilement de la liste (molette, ou glisser du doigt)
		if RecentListTop and ScrollArea(RecentScroll, RecentListTop, gfx.h, RecentContentH or 0) then
			CreateFileButtons(StartY+tab_height+TabGap)
		end

		-- Afficher et gérer les boutons de fichiers
		for _, button in ipairs(buttons) do
			-- Remettre la couleur originale par défaut
			button.BgColor = button.originalBgColor

			-- Mettre en surbrillance le projet actuellement ouvert
			if button.path == full_path then
				button.BgColor = ButHighlight or {1, 1, 0.5}
			end

			-- Renseigne le champ lu par createButton pour l'animation de survol
			button.IsHovered = IsHovered(button)

			-- Au survol : rouge avec Ctrl (retirer), bleu avec Maj (nouvel onglet)
			if button.IsHovered then
				local cap = gfx.mouse_cap
				local ctrl, shift = (cap & 4) ~= 0, (cap & 8) ~= 0
				if ctrl and not shift then
					button.BgColor = rouge--{0.85, 0.12, 0.12}  -- sombre : createButton éclaircit de 0.12 au survol
				elseif shift and not ctrl then
					button.BgColor = vert --{0.2, 0.5, 0.9}
				end
			end

			button:draw()

			if button:Clicked() then
				button.action()
			end
		end

		-- En-tête (barre de tri + onglets) dessiné APRÈS la liste, pour la recouvrir quand elle défile
		if RecentListTop then
			gfx.set(WdwBgDefault[1], WdwBgDefault[2], WdwBgDefault[3], 1)
			gfx.rect(0, 0, gfx.w, RecentListTop - 2, 1)
		end
		-- Barre de tri
		local newSort = DrawSortBar()
		if newSort and newSort ~= SortMode then
			SortMode = newSort
			reaper.SetExtState(SortSection, "mode", SortMode, true)  -- mémorisé d'une fois sur l'autre
			CreateFileButtons(StartY+tab_height+TabGap)
		end

		-- Afficher et gérer les onglets
		for i, tabButton in ipairs(tabButtons) do
			tabButton:draw()
			if tabButton:Clicked() then
				tabButton:action()
				currentTab = i
				autoSwitchTab = false  -- Désactiver le changement automatique après un clic manuel
				CreateFileButtons(StartY+tab_height+TabGap)  -- Recréer les boutons de fichiers pour le nouvel onglet
			end
		end

		if RecentListTop then DrawScrollHint(RecentScroll, RecentListTop, gfx.h, RecentContentH or 0) end

		-- Ctrl + clic : retire le fichier de reaper.ini (renumérotation) et de l'affichage, sans ouvrir le projet
		if pendingRemove then
			local key = NormPath(pendingRemove)
			pendingRemove = nil

			for i = #iniEntries, 1, -1 do
				if NormPath(iniEntries[i].path) == key then table.remove(iniEntries, i) end
			end
			WriteRecentFiles(iniEntries)

			for t = #tabs, 1, -1 do
				for i = #tabs[t].files, 1, -1 do
					if NormPath(tabs[t].files[i].path) == key then table.remove(tabs[t].files, i) end
				end
				if #tabs[t].files == 0 then table.remove(tabs, t) end  -- onglet vide : on le retire
			end

			if #tabs == 0 then
				gfx.quit()
				return
			end
			if currentTab > #tabs then currentTab = #tabs end

			if #tabs > 1 then
				tabButtons = CreateTabs(tabs, margin, StartY, gfx.w - 2*margin, tab_height)
				for i, tab in ipairs(tabButtons) do
					tab.active = (i == currentTab)
				end
			else
				tabButtons = {}
			end
			CreateFileButtons(StartY+tab_height+TabGap)
		end

		SaveWindowPos(Window_Name)
		gfx.update()
		reaper.defer(UpdateUI)
	end

	-- Lancer le script
	Main()
	UpdateUI()

end

-------------------------------------------------------------------------------------------------------------
------------------------------------------------------------CHECK RECENT FILES-------------------------------
-------------------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------------------
------------------------------------------------------------SHOW INTRUMENTS----------------------------------
-------------------------------------------------------------------------------------------------------------

function GetPresetTable()

    function Make_Preset_Table(Dump_Ini_File, instrument, start_index, instnum)
        local PresetTable = {}
        local index = start_index
        local names = {}

        for _, name in string.gmatch(Dump_Ini_File, '%[Preset(%d+)%].-Name=([^\r\n]+)') do
            table.insert(names, name)
        end

        -- Trouver les racines avec dérivés (ex : "Piano" si "Piano-Bright" existe)
        local has_children = {}
        for _, name in ipairs(names) do
            local root = name:match("^(.-)%-.+")
            if root then
                has_children[root] = true
            end
        end

        for _, name in ipairs(names) do
            local has_dash = name:find("%-")
            local chapitre, short
            local is_default = false

            if not has_dash then
                if has_children[name] then
                    -- C'est un preset par défaut (racine avec dérivés)
                    chapitre = name
                    short = "Default"
                    is_default = true
                else
                    -- C'est un preset isolé
                    chapitre = "Autres"
                    short = name
                end
            else
                chapitre = name:match("^(.-)%-.+")
                short = name:match("^.-%-(.+)")
            end

            table.insert(PresetTable, {
                index = index,
                instnum = instnum,
                instrument = instrument,
                chapitre = chapitre,
                short = short,
                preset = name,
                is_default = is_default
            })
            index = index + 1
        end

        return PresetTable, index
    end

    local retval, proj_path = reaper.EnumProjects(-1, "")

    local track_found = reaper.GetTrack(StagePlayerProj() or 0, 0) -- piste instrument de Player (1re piste)
    if not track_found then return {} end

    local fx_count = reaper.TrackFX_GetCount(track_found)
    local raw = {}
    local index = 1

    for fx_index = 0, fx_count - 1 do
        local _, fx_name = reaper.TrackFX_GetFXName(track_found, fx_index, "")
        if fx_name:match("^Inst ") then
            local instrument = fx_name:match("^Inst%s*(.*)") or fx_name
            local ini_data = read_ini(track_found, fx_index)
            local flat, new_index = Make_Preset_Table(ini_data, instrument, index, fx_index + 1)
            for _, entry in ipairs(flat) do
                table.insert(raw, entry)
            end
            index = new_index
        end
    end

    -- Grouper
    local grouped = {}
    for _, entry in ipairs(raw) do
        local inst = entry.instnum
        local ch = entry.chapitre
        grouped[inst] = grouped[inst] or {}
        grouped[inst][ch] = grouped[inst][ch] or {}
        table.insert(grouped[inst][ch], entry)
    end

    local final = {}
    local instnums = {}
    for instnum in pairs(grouped) do table.insert(instnums, instnum) end
    table.sort(instnums)

    for _, instnum in ipairs(instnums) do
        local chapitres = grouped[instnum]
        local normal_chaps = {}
        local autres = {}

        for ch, presets in pairs(chapitres) do
            if ch == "Autres" then
                autres = presets
            else
                table.insert(normal_chaps, { name = ch, presets = presets })
            end
        end

        table.sort(normal_chaps, function(a, b)
            return a.name:lower() < b.name:lower()
        end)

        for _, chap in ipairs(normal_chaps) do
            table.sort(chap.presets, function(a, b)
                if a.is_default ~= b.is_default then
                    return a.is_default
                else
                    return a.short:lower() < b.short:lower()
                end
            end)
            for _, p in ipairs(chap.presets) do
                table.insert(final, p)
            end
        end

        if #autres > 0 then
            table.sort(autres, function(a, b)
                if a.is_default ~= b.is_default then
                    return a.is_default
                else
                    return a.short:lower() < b.short:lower()
                end
            end)
            for _, p in ipairs(autres) do
                table.insert(final, p)
            end
        end
    end

    return final
end

-- Fonction CreateTabs modifiée (sans gestion des icônes)
function CreateTabs(TabTable, x, y, width, height)
    local tab_margin = 2
    -- Largeurs en pixels entiers (sinon les morceaux de l'onglet arrondi laissent des traits sombres)
    local nb = math.max(#TabTable, 1)
    local avail = math.floor(width) - (nb - 1) * tab_margin
    local base_w = math.floor(avail / nb)
    local extra_px = avail - base_w * nb -- pixels restants, répartis sur les premiers onglets
    local TabButtons = {} -- liste des objets onglets

    local function arc_quarter_cw(cx, cy, r, a_start, a_end, segments)
        for i = 0, segments - 1 do
            local a1 = a_start + i * (a_end - a_start) / segments
            local a2 = a_start + (i + 1) * (a_end - a_start) / segments
            local x1 = cx + math.cos(a1) * r
            local y1 = cy + math.sin(a1) * r
            local x2 = cx + math.cos(a2) * r
            local y2 = cy + math.sin(a2) * r
            gfx.triangle(cx, cy, x1, y1, x2, y2)
        end
    end

    local function draw_rounded_tab(tab)
        local x, y = math.floor(tab.x), math.floor(tab.y)
        local w, h = math.floor(tab.width), math.floor(tab.height)
        -- rayon réduit si l'onglet est étroit (beaucoup d'onglets)
        local radius = math.max(2, math.min(15, math.floor(w / 4), math.floor(h / 2)))
        local segments = 6
        gfx.a = 1
        if tab.active then
            -- onglet choisi (style Material) : fond à peine relevé ; la sélection est marquée
            -- par le trait d'accent sous l'onglet (dessiné dans draw)
            gfx.set(table.unpack(Theme.mix(ButBgDefault, Theme.C.text, 0.10)))
        else
            gfx.set(table.unpack(ButBgDefault))
        end
        -- bande du haut entre les deux coins, puis tout le corps d'un seul rectangle (aucune jointure)
        gfx.rect(x + radius, y, w - 2 * radius, radius + 1)
        gfx.rect(x, y + radius, w, h - radius)
        arc_quarter_cw(x + radius, y + radius, radius, math.pi, 1.5 * math.pi, segments)
        arc_quarter_cw(x + w - radius, y + radius, radius, 1.5 * math.pi, 2 * math.pi, segments)
    end

    local function Clicked(self)
        return IsClicked(self)
    end

    local function action(self)
        for _, tab in ipairs(TabButtons) do
            tab.active = (self == tab)
        end
    end

    local function draw(self)
        local gap = 6

        draw_rounded_tab(self)

        local frame = 0
        if self.active then
            frame = 2
        elseif self.hovered then
            frame = 1
        else
            frame = 0
        end

        if self.icon then
            gfx.a = 1

            -- Obtenir les dimensions de l'image chargée
            local img_w, img_h = gfx.getimgdim(self.icon)
            if img_w > 0 and img_h > 0 then
                -- largeur d'une frame : bande de 3 images (paquet) ou image simple (choisie par l'utilisateur)
                local nfr = self.frames or 3
                if nfr == 1 then frame = 0 end
                local icon_frame_width = img_w / nfr
                local icon_frame_height = img_h

                local max_w = self.width - 2 * gap
                local max_h = self.height - 2 * gap
                local scale_w = max_w / icon_frame_width
                local scale_h = max_h / icon_frame_height
                local scale = math.min(scale_w, scale_h)

                local disp_w = icon_frame_width * scale
                local disp_h = icon_frame_height * scale

                local dest_x = self.x + (self.width - disp_w) / 2
                local dest_y = self.y + (self.height - disp_h) / 2

                gfx.a = self.active and 1 or (self.hovered and 0.9 or 0.72) -- onglets non choisis un peu estompés
                gfx.blit(
                  self.icon,
                  1, 0,
                  frame * icon_frame_width, 0, icon_frame_width, icon_frame_height,
                  dest_x, dest_y, disp_w, disp_h
                )
                gfx.a = 1
            end
        else
            local default_fontsize = 25
            local max_width = self.width - 2 * gap

            gfx.setfont(1, Theme.font, default_fontsize)
            local tw, th = gfx.measurestr(self.label)
            local fontsize = default_fontsize

            while tw > max_width and fontsize > 8 do
                fontsize = fontsize - 1
                gfx.setfont(1, Theme.font, fontsize)
                tw, th = gfx.measurestr(self.label)
            end

            gfx.set(table.unpack(Theme.textOn(self.active and Theme.mix(ButBgDefault, Theme.C.text, 0.10) or ButBgDefault)))
            gfx.x = self.x + (self.width - tw) / 2
            gfx.y = self.y + (self.height - th) / 2
            gfx.drawstr(self.label)
        end
        -- trait sous les tabs
        gfx.set(table.unpack(Theme.C.line2))
        gfx.line(self.x, self.y + self.height, self.x + self.width, self.y + self.height)
        if self.active then
            -- indicateur Material : barre d'accent arrondie en bas de l'onglet choisi
            local bh = math.max(3, math.floor(self.height / 15))
            local bx, bw = self.x + gap, self.width - 2 * gap
            local by = self.y + self.height - bh
            gfx.set(table.unpack(ButHighlight))
            gfx.rect(bx + bh / 2, by, bw - bh, bh, 1)
            gfx.circle(bx + bh / 2, by + bh / 2, bh / 2, 1, 1)
            gfx.circle(bx + bw - bh / 2, by + bh / 2, bh / 2, 1, 1)
        end
    end

    local offset_x = math.floor(x)
    for i = 1, #TabTable do
        local tab = {}
        local tab_width = base_w + ((i <= extra_px) and 1 or 0)

        tab.x = offset_x
        tab.y = y
        tab.width = tab_width
        offset_x = offset_x + tab_width + tab_margin
        tab.height = height
        tab.label = TabTable[i].label
        tab.BgColor = ButBgDefault
        tab.BgDefault = ButBgDefault
        tab.FtColor = BestTextCol(tab.BgColor)
        tab.index = i
        tab.icon = TabTable[i].icon or nil  -- Utilise l'icône fournie dans TabTable
        tab.frames = TabTable[i].frames or 3 -- (06/12/2026) 3 = bande normal/survol/actif ; 1 = image simple

        tab.draw = draw
        tab.action = action
        tab.Clicked = Clicked
        tab.active = false
        tab.hovered = false

        table.insert(TabButtons, tab)
    end

    return TabButtons
end

-- Fonction pour afficher tous les instruments et leur preset
function ShowInstruments(max_columns)
	Theme.setTips({ ["New.png"] = "Nouveau preset", ["QSave.png"] = "Enregistrer le preset", ["Qsave.png"] = "Enregistrer le preset", ["Delete.png"] = "Supprimer le preset" }) -- bulles d'aide propres à cette fenêtre
    max_columns = max_columns or 3
    local Window_Name = "ChooseInstrument"
    local windowX, windowY = LoadWindowPos(Window_Name)
    local active_preset = nil
	local lastUnknownInst = nil
    local track_found = nil

	local Quit		 = LoadIcn("Quit.png",0)
	local New		 = LoadIcn("New.png",1)
	local Del		 = LoadIcn("Delete.png",2)
	local Qsave		 = LoadIcn("Qsave.png",3)
	local NewBtn,QsaveBtn,DelBtn,QuitBtn = {},{},{},{}
	local is_audio   = false
    -- Compteur global pour les slots d'icônes
    local slot_counter = 4

    -- Fonction pour obtenir le répertoire du script
    local function get_script_dir()
        local info = debug.getinfo(1, "S")
        local source = info.source:sub(2)
        return source:match("^(.*)[/\\]")
    end

    local script_dir = get_script_dir()
    local icon_path_base = StageIconsDir() .. "tabicons/"
	local BotBtnSize = 50
    -- Fonction pour charger une icône
    local function load_icon(filename)
        local fullpath = icon_path_base .. filename
        local slot = gfx.loadimg(slot_counter, fullpath)

		if slot == -1 then  return nil   end

		slot_counter = slot_counter + 1

		return slot
    end

	-- (06/12/2026) icône d'un onglet : d'abord celle de l'utilisateur (Documents\StageCC\Icones, image simple),
	-- sinon celle du paquet (icons\tabicons, bande de 3 images : normal, survol, actif), sinon rien (nom en texte).
	-- Un même nom garde le même emplacement d'image (remplacé sur place quand l'utilisateur change l'icône).
	local USER_EXT = { ".png", ".jpg", ".jpeg" }
	local tabIconSlot = {}
	local function userIconPath(name)
		local base = StageUserIconsDir() .. StageIconFileName(name)
		for _, e in ipairs(USER_EXT) do
			if reaper.file_exists(base .. e) then return base .. e end
		end
	end
	local function load_tab_icon(name)
		local slot = tabIconSlot[name]
		if not slot then slot = slot_counter slot_counter = slot_counter + 1 tabIconSlot[name] = slot end
		local up = userIconPath(name)
		if up and gfx.loadimg(slot, up) >= 0 then
			local w, h = gfx.getimgdim(slot)
			return slot, (h > 0 and w >= 6 * h) and 3 or 1, true -- très large : bande de 3 images faite à la main
		end
		if gfx.loadimg(slot, icon_path_base .. name .. ".png") >= 0 then return slot, 3, false end
		return nil, 3, false
	end

	-- piste instrument : la 1re piste de Player (05/12/2026 : même s'il n'est pas l'onglet affiché).
	-- (l'ancienne simulation du Player dans un morceau, LoadPlayer + piste « PlayerLoaded », est retirée :
	--  c'est désormais Player, piloté par CC, qui pilote les morceaux)
	track_found = reaper.GetTrack(StagePlayerProj() or 0, 0)
    local presets = GetPresetTable()
	  -- Fonction pour déterminer le preset actif sur le track
    local rebuiltKey, rebuiltT = nil, 0 -- (05/12/2026) table des presets relue au plus toutes les 2 s pour un preset inconnu
    local function getActivePreset(track)
        if not track then return nil end

        local fx_count = reaper.TrackFX_GetCount(track)
        local active_fx_idx = nil
        local active_instrument = nil

        -- Trouver l'instrument FX actif (non bypassé)
        for fx_idx = 0, fx_count - 1 do
            local enabled = reaper.TrackFX_GetEnabled(track, fx_idx)
            if enabled then
                local retval, fx_name = reaper.TrackFX_GetFXName(track, fx_idx)
                if retval then
                    -- Vérifier si c'est un instrument parmi nos presets
                    for _, preset in ipairs(presets) do
                        if string.find(fx_name, preset.instrument, 1, true) then
                            active_fx_idx = fx_idx
                            active_instrument = preset.instrument
                            break
                        end
                    end
                    if active_fx_idx then break end
                end
            end
        end

        if not active_fx_idx or not active_instrument then return nil end

        -- Essayer de déterminer le preset actuel en comparant les paramètres
        -- ou en utilisant le nom du preset s'il est stocké
        local retval, current_preset_name = reaper.TrackFX_GetPreset(track, active_fx_idx)
        if not retval then current_preset_name = "" end

        -- Chercher le preset correspondant
        for _, preset in ipairs(presets) do
            if preset.instrument == active_instrument then
                if current_preset_name == preset.preset then --or
                   --current_preset_name == preset.short or
                   --string.find(current_preset_name, preset.short, 1, true) then

					return preset
                end
            end
        end

			-- is on arrive là c'est qu'un preset n'a pas été trouvé et qu'il faut reconstruire la table presets
			-- (05/12/2026) une seule fois pour ce preset : plus de relecture des fichiers à chaque image
			local rk = active_instrument .. "|" .. (current_preset_name or "")
			local nowRk = reaper.time_precise()
			if rebuiltKey ~= rk or nowRk - (rebuiltT or 0) > 2 then rebuiltKey, rebuiltT = rk, nowRk presets = GetPresetTable() end
        -- Chercher le preset correspondant
        for _, preset in ipairs(presets) do
            if preset.instrument == active_instrument then
                if current_preset_name == preset.preset then --or
                   --current_preset_name == preset.short or
                   --string.find(current_preset_name, preset.short, 1, true) then

					return preset
                end
            end
        end
		-- certains plugins (HALion…) ne gardent pas le nom du preset dans le set : on se sert du nom
		-- noté sur la piste au dernier choix dans cette fenêtre (enregistré avec le set)
		local _, noted = reaper.GetSetMediaTrackInfo_String(track, "P_EXT:StageInstPreset", "", false)
		local nInst, nPreset = (noted or ""):match("^(.-)|(.*)$")
		if nInst == active_instrument then
			for _, preset in ipairs(presets) do
				if preset.instrument == nInst and preset.preset == nPreset then return preset end
			end
		end
		-- preset inconnu : au moins l'instrument actif (pour l'onglet)
		return nil, active_instrument
    end

	local function applyPresetToTrack(track, preset)
	local is_instrument = false
		if not track or not preset then return false end

		local fx_count = reaper.TrackFX_GetCount(track)
		local target_fx_idx = nil

		-- Désactiver tous les instruments FX d'abord
		for fx_idx = 0, fx_count - 1 do
			local retval, fx_name = reaper.TrackFX_GetFXName(track, fx_idx)
			if retval then
				-- Vérifier si c'est un instrument
				for _, p in ipairs(presets) do
					if string.find(fx_name, p.instrument, 1, true) then
						reaper.TrackFX_SetEnabled(track, fx_idx, false)
						break
					end
				end
			end
		end

		-- Chercher ou créer le FX pour l'instrument du preset
		for fx_idx = 0, fx_count - 1 do
		   local retval, fx_name = reaper.TrackFX_GetFXName(track, fx_idx)
			 if retval and string.find(fx_name, preset.instrument, 1, true) then
				target_fx_idx = fx_idx
				break
			end
		end

		-- Si l'instrument n'existe pas, l'ajouter
		if not target_fx_idx then
			target_fx_idx = reaper.TrackFX_AddByName(track, preset.instrument, false, -1)
			if target_fx_idx == -1 then
				reaper.ShowMessageBox("Impossible d'ajouter l'instrument: " .. preset.instrument, "Erreur", 0)
				return false
			end
		end

		-- Vérifier si le FX ajouté est un instrument via l'API REAPER
		local retval, is_instrument_str = reaper.TrackFX_GetNamedConfigParm(track, target_fx_idx, "is_instrument")
		if retval and is_instrument_str == "1" then
			is_instrument = true
		end

		-- Configurer l'input du track selon le type de FX
		if is_instrument then
	  -- Configurer en input MIDI all
			-- Formule: 4096 (MIDI) | (device << 5) | channel
			-- Pour "all MIDI inputs" + "all channels": 4096 | (63 << 5) | 0
			reaper.SetMediaTrackInfo_Value(track, "I_RECINPUT", 4096 | (63 << 5) | 0)
			is_audio  = false

		else
			-- Configurer en input audio (input = 0=left 1=right 2=stéréo)
			reaper.SetMediaTrackInfo_Value(track, "I_RECINPUT", 1)
			is_audio = true
		end

		-- S'assurer que le track peut recevoir un input
		reaper.SetMediaTrackInfo_Value(track, "I_RECARM", 1)
		-- Activer le monitoring input pour les instruments
		reaper.SetMediaTrackInfo_Value(track, "I_RECMON", 1)

		-- Activer le FX
		reaper.TrackFX_SetEnabled(track, target_fx_idx, true)

		-- Appliquer le preset
		local success = reaper.TrackFX_SetPreset(track, target_fx_idx, preset.preset)
		if not success then
			-- Essayer avec le nom court si le nom complet ne fonctionne pas
			success = reaper.TrackFX_SetPreset(track, target_fx_idx, preset.short)
		end

		-- Renommer le track avec le nom du preset
		if success then
			local track_name = preset.preset
			reaper.GetSetMediaTrackInfo_String(track, "P_NAME", track_name, true)
		else
			reaper.ShowMessageBox("Impossible d'appliquer le preset: " .. preset.preset, "Erreur", 0)
		end

		return success
	end

    active_preset = getActivePreset(track_found)

    local instruments = {}
    local instruments_order = {}
    for _, preset in ipairs(presets) do
        if not instruments[preset.instrument] then
            instruments[preset.instrument] = true
            table.insert(instruments_order, preset.instrument)
        end
    end

    local window_width = 440
	-- largeur choisie par l'utilisateur (redimensionnable en largeur ; la hauteur suit le contenu)
	local savedIW, savedIH = Theme.savedSize("Instruments")
	if savedIW then window_width = savedIW end
	local MINW = 125 -- largeur mini d'un bouton de preset : le nombre de colonnes en découle
    local window_height = 0
	local TitleBarHeight = 0
	local hwnd = nil
    local margin = 10
    local title_height = 100
    local tab_height1 = 60
    local tab_height2 = 60
    local BtnFontSize = 30
    local button_height = 60
    local button_margin = 5
	local titleGap = 50
	local InstGap = 10

    local current_instrument = instruments_order[1]
    local current_chapter = nil

	-- charger l'icone de l'afficheur
	local AffichSlot = load_icon("Afficheur.png")
	local DiapasonSlot = load_icon("Diapason.png")

    -- Préparer les données des onglets d'instruments avec leurs icônes
    local instrument_tabs_data = {}
    for i, instrument in ipairs(instruments_order) do
        local icon_slot, icon_frames, icon_user = load_tab_icon(instrument)
        table.insert(instrument_tabs_data, {
            label = instrument,
            icon = icon_slot,
            frames = icon_frames,
            user = icon_user
        })
    end

    local NextDisplay = title_height + titleGap

    -- Créer les onglets d'instruments UNE SEULE FOIS
    local instrument_tabs = CreateTabs(
        instrument_tabs_data,
        margin,
        NextDisplay,
        window_width - 2 * margin,
        tab_height1
    )
    NextDisplay = NextDisplay + tab_height1 + InstGap

    if active_preset then
        for i, tab in ipairs(instrument_tabs) do
            if instruments_order[i] == active_preset.instrument then
                tab.active = true
                current_instrument = active_preset.instrument
                break
            end
        end
    else
        instrument_tabs[1].active = true
    end

    local function getChaptersForInstrument(instrument)
        local chapters = {}
        local chapters_order = {}
        for _, preset in ipairs(presets) do
            if preset.instrument == instrument then
                if not chapters[preset.chapitre] then
                    chapters[preset.chapitre] = true
                    table.insert(chapters_order, preset.chapitre)
                end
            end
        end
        return chapters_order
    end

    local function getPresetsForInstrumentAndChapter(instrument, chapter)
        local filtered_presets = {}
        for _, preset in ipairs(presets) do
            if preset.instrument == instrument and preset.chapitre == chapter then
                table.insert(filtered_presets, preset)
            end
        end
        return filtered_presets
    end

    local chapter_tabs = nil
    local preset_buttons = {}

    -- Créer TOUS les onglets de chapitres une seule fois au début
    local all_chapter_tabs = {}
	local all_chapter_data = {}
	local ChapY = NextDisplay
    for _, instrument in ipairs(instruments_order) do
        local chapters = getChaptersForInstrument(instrument)
        if #chapters > 1 then
            local chapter_tabs_data = {}
            for _, chapter in ipairs(chapters) do
                local icon_slot, icon_frames, icon_user = load_tab_icon(chapter)
                table.insert(chapter_tabs_data, {
                    label = chapter,
                    icon = icon_slot,
                    frames = icon_frames,
                    user = icon_user
                })
            end

            all_chapter_data[instrument] = chapter_tabs_data
            all_chapter_tabs[instrument] = CreateTabs(
                chapter_tabs_data,
                margin,
                NextDisplay,
                window_width - 2 * margin,
                tab_height2
            )
        end
    end

	local function SavePreset(NewNeeded)
		--[[
		   * ReaScript Name: Save_FX_Preset (Replace preset by index)
		   * Lua script for Cockos REAPER
		   * Author: EUGEN27771 (modifié)
		   * Licence: GPL v3
		   * Version: 1.03 modifié
		]]

		--------------------------------------------------------------------------------
		-- Base64_to_Hex(modded from lua.org functions)  -------------------------------
		--------------------------------------------------------------------------------

		function B64_to_HEX(data)
		  local retval, decoded = reaper.NF_Base64_Decode(data)
		  if not retval then return "" end
		  local bytes = {decoded:byte(1, -1)}
		  local fmt = string.rep("%02X", #bytes)
		  return string.format(fmt, table.unpack(bytes))
		end
		function String_to_HEX(str)
		  local bytes = {str:byte(1, -1)}
		  return string.format(string.rep("%02X", #bytes), table.unpack(bytes))
		end

		--------------------------------------------------------------------------------
		-- FX_Chunk_to_HEX -------------------------------------------------------------
		--------------------------------------------------------------------------------
		function FX_Chunk_to_HEX(FX_Type, FX_Chunk, Preset_Name)
		  local Preset_Chunk = FX_Chunk:match("\n.*\n")        -- extract preset(simple var)

		  if FX_Type=="JS" then
			 Preset_Chunk = Preset_Chunk:gsub("\n", "")      -- del "\n"
			 return String_to_HEX(Preset_Chunk..Preset_Name)
		  end

		  local Hex_TB = {}
		  local init = 1
		  for i=1, math.huge do
			  line = Preset_Chunk:match("\n.-\n", init)
			  if not line then
				 Hex_TB[i-1] = "00"..String_to_HEX(Preset_Name).."0010000000"
				 break
			  end
			  init = init + #line - 1
			  line = line:gsub("\n","")
			  Hex_TB[i] = B64_to_HEX(line)
		  end
		  return table.concat(Hex_TB)
		end

		--------------------------------------------------------------------------------
		-- Get_CtrlSum -----------------------------------------------------------------
		--------------------------------------------------------------------------------
		function Get_CtrlSum(HEX)
			local Sum = 0
			for i=1, #HEX, 2 do  Sum = Sum + tonumber( HEX:sub(i,i+1), 16) end
			return string.sub( string.format("%X", Sum), -2, -1 )
		end

		--------------------------------------------------------------------------------
		-- Write preset to PresetFile (replace at index) -------------------------------
		--------------------------------------------------------------------------------
		function Write_to_File(PresetFile, Preset_HEX, Preset_Name, PresetIndex)
			-- Lire tout le contenu du fichier dans une variable
			local file = io.open(PresetFile, "r")
			if not file then return end
			local content = file:read("*a")
			file:close()

			-- Chercher la section complète [PresetX]
			local pattern = "%[Preset"..PresetIndex.."%].-()%[Preset%d+%]"
			local s, e = content:find(pattern)
			if not s then
			-- Si c’est le dernier preset, il n’y a pas de section suivante, on cherche fin du fichier
			s, e = content:find("%[Preset"..PresetIndex.."%].*")
			if not s then
				reaper.ShowConsoleMsg("Preset index "..PresetIndex.." not found.\n")
				return
			else
				e = #content + 1
			end
		end

		  -- Extraire la section actuelle
		  local current_section_pattern = "%[Preset"..PresetIndex.."%].-\n\n"
		  local section_start, section_end = content:find(current_section_pattern)
		  if not section_start then
			-- Peut arriver si fin de fichier sans double saut ligne
			-- On remplace de s à e-1
			section_start, section_end = s, e - 1
		  end

		  -- Construire la nouvelle section preset
		  local new_section = "[Preset"..PresetIndex.."]\n"
		  local Len = #Preset_HEX
		  local s_data = 1
		  for i=1, math.ceil(Len/32768) do
			local DataTag = (i == 1) and "Data=" or ("Data_"..(i-1).."=")
			local Data = Preset_HEX:sub(s_data, s_data + 32767)
			local Sum = Get_CtrlSum(Data)
			new_section = new_section .. DataTag .. Data .. Sum .. "\n"
			s_data = s_data + 32768
		  end
		  new_section = new_section .. "Name=" .. Preset_Name .. "\nLen=" .. (Len // 2) .. "\n\n"

		  -- Remplacer la section dans content
		  local before = content:sub(1, section_start - 1)
		  local after = content:sub(section_end + 1)

		  local new_content = before .. new_section .. after

		  -- Réécrire le fichier
		  file = io.open(PresetFile, "w")
		  if not file then return end
		  file:write(new_content)
		  file:close()
		end

		function Write_New_to_File(PresetFile, Preset_HEX, Preset_Name)
			local file, Presets_ini, Nprsts
			----------------------------------------------------------
			-- Rewrite header(or create) -----------------------------
			----------------------------------------------------------
			local ret_r, ret_w
			if reaper.file_exists(PresetFile) then
				-- BR function works faster than lua r,w --
				ret_r, Nprsts =  reaper.BR_Win32_GetPrivateProfileString("General", "NbPresets", "", PresetFile)
				Nprsts = math.tointeger(Nprsts)
				------------------
				ret_w = reaper.BR_Win32_WritePrivateProfileString("General", "NbPresets", math.tointeger(Nprsts+1), PresetFile)
			else Nprsts = 0
				 Presets_ini = "[General]\nNbPresets="..Nprsts+1
				 file = io.open(PresetFile, "w")
				 file:write(Presets_ini)
				 file:close()
			end
			----------------------------------------------------------
			-- Write preset data to file -----------------------------
			----------------------------------------------------------
			file = io.open(PresetFile, "r+")
			file:seek("end")                        -- to end of file
			------------------
			file:write("\n[Preset"..Nprsts.."]")    -- preset number(0-based)
			--------------------------------------
			--------------------------------------
			local Len = #Preset_HEX                 -- Data Lenght
			local s = 1
			local Ndata = 0
			for i=1, math.ceil(Len/32768) do
			  if i==1 then Ndata = "\nData=" else Ndata = "\nData_".. i-1 .."=" end
			  local Data = Preset_HEX:sub(s, s+32767)
			  local Sum = Get_CtrlSum(Data)
			  file:write(Ndata, Data, Sum)
			  s = s+32768
			end
			--------------------------------------
			--- Preset_Name, Data Lenght ---------
			--------------------------------------
			file:write("\nName=".. Preset_Name .."\nLen=".. Len//2 .."\n")
			-------------------
			file:close()

		end

		--------------------------------------------------------------------------------
		-- Get FX_Chunk and PresetFile  ------------------------------------------------
		--------------------------------------------------------------------------------
		function Get_FX_Data(track, fxnum)
			local fx_cnt = reaper.TrackFX_GetCount(track)
			if fx_cnt==0 or fxnum>fx_cnt-1 then return end
			local ret, Track_Chunk =  reaper.GetTrackStateChunk(track,"",false)

			local s, e = Track_Chunk:find("<FXCHAIN")
			for i=1, fxnum+1 do
				s, e = Track_Chunk:find("<%u+%s.->", e)
			end

			local FX_Type = string.match(Track_Chunk:sub(s+1,s+3), "%u+")
			if not(FX_Type=="VST" or FX_Type=="JS") then return end

			local FX_Chunk = Track_Chunk:match("%b<>", s)
			local PresetFile = reaper.TrackFX_GetUserPresetFilename(track, fxnum, "")
			return FX_Type, FX_Chunk, PresetFile
		end

		--------------------------------------------------------------------------------
		-- Main function  --------------------------------------------------------------
		--------------------------------------------------------------------------------
		function Save_VST_Preset(track, fxnum, Preset_Name)
			if not (track and fxnum and Preset_Name) then return end
			-- (06/12/2026) fonctions de SWS indispensables : message au lieu d'une erreur de script
			if not (reaper.NF_Base64_Decode and reaper.BR_Win32_GetPrivateProfileString and reaper.BR_Win32_WritePrivateProfileString) then
				reaper.ShowMessageBox("L'enregistrement des presets d'instrument a besoin de l'extension SWS.\n\n"
					.. "Pour l'installer : Extensions > ReaPack > Browse packages, chercher « SWS », Installer, puis redémarrer REAPER.",
					"Stage", 0)
				return
			end
				local FX_Type, FX_Chunk, PresetFile = Get_FX_Data(track, fxnum)
				if FX_Chunk and PresetFile then
				 local Preset_HEX = FX_Chunk_to_HEX(FX_Type, FX_Chunk, Preset_Name)
					 local idx, _ = reaper.TrackFX_GetPresetIndex(track, fxnum)

					 if not idx then idx = 0 end

					 if NewNeeded then
						local ok, PresetTitle = reaper.GetUserInputs("Nom du preset\n dans "..active_preset.chapitre, 1, "Entrer un nom:", "")
						if ok then
							local Preset_Name = active_preset.chapitre.."-"..PresetTitle
							Write_New_to_File(PresetFile, Preset_HEX, Preset_Name)
							presets = GetPresetTable()

							for _, preset in ipairs(presets) do
									if Preset_Name == preset.preset then
										reaper.TrackFX_SetPreset(track, preset.instnum-1, preset.preset)
										reaper.GetSetMediaTrackInfo_String(track, "P_NAME", preset.preset, true)
									end
							end

						end
					else
						Write_to_File(PresetFile, Preset_HEX, Preset_Name, idx)
					end

				end
			end

		--------------------------------------------------------------------------------
		-- Start  ----------------------------------------------------------------------
		--------------------------------------------------------------------------------
		-- Mettre à jour l'affichage

		local fxnum = active_preset.instnum-1
		local Preset_Name = active_preset.preset
		Save_VST_Preset(track_found, fxnum, Preset_Name)

	end

    local function updateChapters()
        local chapters = getChaptersForInstrument(current_instrument)

        if #chapters > 1 then
            chapter_tabs = all_chapter_tabs[current_instrument]

			for i, tab in ipairs(chapter_tabs) do
				tab.active=false
			end

            current_chapter = chapters[1]
            if active_preset and active_preset.instrument == current_instrument then
                for i, tab in ipairs(chapter_tabs) do
                    if chapters[i] == active_preset.chapitre then
                        tab.active = true
                        current_chapter = active_preset.chapitre
                        break
                    end
                end
            end
        else
            chapter_tabs = nil
            current_chapter = chapters[1]
        end
    end

    local start_y = NextDisplay
    local function updatePresetButtons()
        preset_buttons = {}
        local filtered_presets = getPresetsForInstrumentAndChapter(current_instrument, current_chapter)

        start_y = NextDisplay
        if chapter_tabs then
            start_y = start_y + tab_height2+5
        end

        -- autant de colonnes que la largeur le permet
        max_columns = math.max(1, math.floor((window_width - 2 * margin + button_margin) / (MINW + button_margin)))
        local button_width = (window_width - 2 * margin - (max_columns - 1) * button_margin) / max_columns
        local row = 0
        local col = 0
		local y   = 0

        for _, preset in ipairs(filtered_presets) do
            local x = margin + col * (button_width + button_margin)
                  y = start_y + row * (button_height + button_margin)

            local button = createButton(
                x, y, button_width, button_height,
                preset.short,
                ButBgDefault,
                BestTextCol(ButBgDefault),
                BtnFontSize,
                FlagHVCent,
                function(self)
                    if track_found then
                        if self.IsSelected then
							SavePreset(false)
							BlinkButton(self)
						else
						if active_preset and active_preset.instrument ~= preset.instrument then CloseAllFXWindows() end
							local success = applyPresetToTrack(track_found, preset)
							if success then
								active_preset = preset
								reaper.GetSetMediaTrackInfo_String(track_found, "P_EXT:StageInstPreset", preset.instrument .. "|" .. preset.preset, true)
							end
						end
                    else
                        reaper.ShowMessageBox("Piste instrument introuvable : ouvrez Instruments depuis CC, sur Player.", "Instruments", 0)
                    end
                end
            )

            if active_preset and preset.instrument == active_preset.instrument and
               preset.chapitre == active_preset.chapitre and preset.short == active_preset.short then
                button.IsSelected = true
            end

            table.insert(preset_buttons, button)

            col = col + 1
            if col >= max_columns then
                col = 0
                row = row + 1
            end
        end
		return y + button_height + BotBtnSize + margin+margin
    end
    updateChapters()
    window_height = updatePresetButtons()

	local function resizetabs()
		local new_height = updatePresetButtons()
		-- la fenêtre garde la taille choisie : le contenu défile s'il dépasse
		Theme.setContentHeight(new_height)

	end

	local function DeletePreset()

		-- (05/12/2026) instrument actif de Player (et non le dernier FX touché, qui peut être dans le morceau)
		local track = reaper.GetTrack(StagePlayerProj() or 0, 0)
		if not track then
			reaper.ShowMessageBox("Track introuvable", "Erreur", 0)
			return
		end
		local _, fxnum = ActiveInst(track)
		if not fxnum then
			reaper.ShowMessageBox("Aucun instrument actif", "Erreur", 0)
			return
		end

		-- Obtenir les informations du preset actuel
		local retval, preset_name = reaper.TrackFX_GetPreset(track, fxnum)
		local preset_idx = reaper.TrackFX_GetPresetIndex(track, fxnum)

		if not retval or preset_name == "" or preset_idx < 0 then
			reaper.ShowMessageBox("Aucun preset actif à supprimer", "Erreur", 0)
			return
		end

		-- Obtenir le fichier de presets
		local PresetFile = reaper.TrackFX_GetUserPresetFilename(track, fxnum, "")
		if not PresetFile or PresetFile == "" then
			reaper.ShowMessageBox("Fichier de presets introuvable", "Erreur", 0)
			return
		end

		-- Confirmation de suppression
		local result = reaper.ShowMessageBox(
			"Supprimer le preset " .. preset_name .."?",
			"",
			4 -- Yes/No
		)

		if result ~= 6 then -- 6 = Yes
			return
		end

		-- Lire le contenu du fichier
		local file = io.open(PresetFile, "r")
		if not file then
			reaper.ShowMessageBox("Impossible d'ouvrir le fichier de presets", "Erreur", 0)
			return
		end

		local content = file:read("*a")
		file:close()

		-- Trouver et supprimer la section du preset
		local pattern = "%[Preset" .. preset_idx .. "%].-\n\n"
		local start_pos, end_pos = content:find(pattern)

		if not start_pos then
			-- Cas où le preset est le dernier sans double saut de ligne
			pattern = "%[Preset" .. preset_idx .. "%].*"
			start_pos, end_pos = content:find(pattern)
			if not start_pos then
				reaper.ShowMessageBox("Preset " .. preset_idx .. " introuvable dans le fichier", "Erreur", 0)
				return
			end
			end_pos = #content
		end

		-- Supprimer la section du preset
		local new_content = content:sub(1, start_pos - 1) .. content:sub(end_pos + 1)

		-- Réindexer tous les presets suivants
		local preset_counter = preset_idx
		while true do
			local next_preset_pattern = "%[Preset" .. (preset_counter + 1) .. "%]"
			local replace_pattern = "[Preset" .. preset_counter .. "]"

			if not string.find(new_content, next_preset_pattern) then
				break
			end

			new_content = string.gsub(new_content, next_preset_pattern, replace_pattern)
			preset_counter = preset_counter + 1
		end

		-- Mettre à jour le nombre total de presets
		local current_nb_presets = string.match(new_content, "NbPresets=(%d+)")
		if current_nb_presets then
			local new_nb_presets = tonumber(current_nb_presets) - 1
			new_content = string.gsub(new_content, "NbPresets=%d+", "NbPresets=" .. new_nb_presets)
		end

		-- Réécrire le fichier
		file = io.open(PresetFile, "w")
		if not file then
			reaper.ShowMessageBox("Impossible d'écrire dans le fichier de presets", "Erreur", 0)
			return
		end

		file:write(new_content)
		file:close()

		-- Succès - mettre à jour l'interface
		--reaper.ShowMessageBox("Preset '" .. preset_name .. "' supprimé avec succès", "Suppression réussie", 0)

		-- Régénérer la table des presets
		presets = GetPresetTable(presets)

		-- trouver et activer le 1er preset de cette section
		for _,preset  in ipairs(presets) do
			if active_preset and preset.instnum == active_preset.instnum  and preset.chapitre  == active_preset.chapitre
			then
				active_preset = preset
				reaper.TrackFX_SetPreset(track, preset.instnum-1, preset.preset)
				reaper.GetSetMediaTrackInfo_String(track, "P_NAME", preset.preset, true)
				break
			end
		end

		-- Mettre à jour l'affichage
		updateChapters()
		resizetabs()

	end

	local CurrentPreset = nil

	function Refreshtabs()
		if not active_preset then return end
		current_chapter = active_preset.chapitre
		current_instrument = active_preset.instrument
		for i, tab in ipairs(instrument_tabs) do
			tab.active = false
			if tab.label == active_preset.instrument then
				tab.action(tab)
				updateChapters()
				resizetabs()
			end
		end
	end

	-- (06/12/2026) icône d'onglet choisie par l'utilisateur (clic droit sur un onglet d'instrument ou de chapitre)
	local rmbWasDown = false
	local function refreshTabIcon(name)
		local slot, frames, user = load_tab_icon(name)
		local function upd(list)
			for _, t in ipairs(list or {}) do
				if t.label == name then t.icon, t.frames, t.user = slot, frames, user end
			end
		end
		upd(instrument_tabs_data) upd(instrument_tabs)
		for k, d in pairs(all_chapter_data) do upd(d) upd(all_chapter_tabs[k]) end
		return user
	end
	local function openIconsFolder()
		local dir = StageUserIconsDir()
		reaper.RecursiveCreateDirectory(dir, 0)
		if reaper.CF_ShellExecute then reaper.CF_ShellExecute(dir)
		else reaper.ExecProcess('explorer.exe "' .. dir .. '"', -2) end
	end
	local function iconHelp()
		reaper.ShowMessageBox(TR(
			"Chaque onglet (instrument ou chapitre) peut afficher une image à la place de son nom.\n\n" ..
			"• Clic droit sur l'onglet, puis « Choisir une icône… » : choisissez une image PNG ou JPG, " ..
			"StageCC la range lui-même.\n\n" ..
			"• Ou copiez vous-même vos images dans ce dossier :\n   " .. StageUserIconsDir() .. "\n" ..
			"   en leur donnant le nom de l'onglet, par exemple « Piano.png ».\n" ..
			"   Instrument : nom de l'effet sans « Inst ». Chapitre : début du nom du preset, avant le tiret.\n\n" ..
			"Vos images passent avant celles livrées avec StageCC, et les mises à jour ne les touchent pas.",
			"Each tab (instrument or chapter) can show a picture instead of its name.\n\n" ..
			"• Right-click the tab, then \"Choose an icon…\": pick a PNG or JPG picture, StageCC stores it for you.\n\n" ..
			"• Or copy your pictures yourself into this folder:\n   " .. StageUserIconsDir() .. "\n" ..
			"   named after the tab, for example \"Piano.png\".\n" ..
			"   Instrument: effect name without \"Inst\". Chapter: start of the preset name, before the dash.\n\n" ..
			"Your pictures take priority over the ones shipped with StageCC, and updates never touch them."),
			TR("Icônes des onglets", "Tab icons"), 0)
	end
	local function chooseTabIcon(name)
		local ok, file
		local title = TR("Icône pour « ", "Icon for \"") .. name .. TR(" »", "\"")
		if reaper.JS_Dialog_BrowseForOpenFiles then
			local r, f = reaper.JS_Dialog_BrowseForOpenFiles(title, "", "", TR("Images (PNG, JPG)", "Pictures (PNG, JPG)") .. "\0*.png;*.jpg;*.jpeg\0", false)
			ok, file = (r == 1), f
		else
			ok, file = reaper.GetUserFileNameForRead("", title .. TR(" (PNG ou JPG)", " (PNG or JPG)"), "png")
		end
		if not ok or not file or file == "" then return end
		local ext = (file:match("%.[^%.\\/]+$") or ""):lower()
		if ext ~= ".png" and ext ~= ".jpg" and ext ~= ".jpeg" then
			reaper.ShowMessageBox(TR("Choisissez une image PNG ou JPG.", "Please choose a PNG or JPG picture."), title, 0) return
		end
		local fi = io.open(file, "rb")
		if not fi then reaper.ShowMessageBox(TR("Impossible de lire cette image.", "This picture cannot be read."), title, 0) return end
		local data = fi:read("*a") fi:close()
		local dir = StageUserIconsDir()
		reaper.RecursiveCreateDirectory(dir, 0)
		local base = dir .. StageIconFileName(name)
		for _, e in ipairs(USER_EXT) do os.remove(base .. e) end -- une seule image par onglet
		local fo = io.open(base .. ext, "wb")
		if not fo then reaper.ShowMessageBox(TR("Impossible d'écrire dans ", "Cannot write to ") .. dir, title, 0) return end
		fo:write(data) fo:close()
		if not refreshTabIcon(name) then -- image que REAPER ne sait pas afficher
			os.remove(base .. ext)
			refreshTabIcon(name)
			reaper.ShowMessageBox(TR("Cette image ne peut pas être affichée. Essayez une image PNG.", "This picture cannot be displayed. Try a PNG picture."), title, 0)
		end
	end
	local function TabIconMenu(name)
		local shown = name:gsub("[|&]", "")
		local has = userIconPath(name) ~= nil
		gfx.x, gfx.y = gfx.mouse_x, gfx.mouse_y
		local c = gfx.showmenu(TR("Choisir une icône pour « " .. shown .. " »…|", "Choose an icon for \"" .. shown .. "\"…|") .. (has and "" or "#") ..
			TR("Retirer mon icône||Ouvrir mon dossier d'icônes|Comment ça marche ?", "Remove my icon||Open my icons folder|How does it work?"))
		if c == 1 then chooseTabIcon(name)
		elseif c == 2 then
			local base = StageUserIconsDir() .. StageIconFileName(name)
			for _, e in ipairs(USER_EXT) do os.remove(base .. e) end
			refreshTabIcon(name) -- l'icône livrée avec StageCC revient s'il y en a une, sinon le nom
		elseif c == 3 then openIconsFolder()
		elseif c == 4 then iconHelp() end
	end

	-- largeur changée à la main : on reconstruit onglets et boutons (sans changer de preset)
	local function RelayoutInstruments()
		window_width = gfx.w
		local function activeIdx(tabs)
			for i, t in ipairs(tabs or {}) do if t.active then return i end end
		end
		local ai = activeIdx(instrument_tabs)
		instrument_tabs = CreateTabs(instrument_tabs_data, margin, title_height + titleGap, window_width - 2 * margin, tab_height1)
		if ai and instrument_tabs[ai] then instrument_tabs[ai].active = true end
		for instr, data in pairs(all_chapter_data) do
			local ci = activeIdx(all_chapter_tabs[instr])
			all_chapter_tabs[instr] = CreateTabs(data, margin, ChapY, window_width - 2 * margin, tab_height2)
			if ci and all_chapter_tabs[instr][ci] then all_chapter_tabs[instr][ci].active = true end
		end
		if chapter_tabs then chapter_tabs = all_chapter_tabs[current_instrument] end
		for k = 1, 3 do
			local b = bottom_buttons and bottom_buttons[k]
			if b then b.x = SpreadBtn(k, 3, BotBtnSize, window_width) end
		end
		resizetabs()
	end

    local function DrawUi()
        gfx.init(Window_Name, window_width, savedIH or window_height,0,windowX, windowY)
		Theme.resizable("Instruments", 300, 150)
		Theme.setContentHeight(window_height)
		hwnd = reaper.JS_Window_Find(Window_Name, true)
		local ok, left, top, right, bottom = reaper.JS_Window_GetRect(hwnd)
		TitleBarHeight = bottom - top - window_height
        gfx.clear = rgbToHex(WdwBgDefault)

        local fps = 50
        local frame_interval = 1 / fps
        local last_time = reaper.time_precise()
        local instPollT = 0 -- (05/12/2026) dernière lecture du preset actif

		local Diapason = {
			x = 0,
			y = 0,
			width = 38,
			height = 38,
			ClicStarted = false,
			action = function()
				-- Récupérer la première piste (index 0)
				local track = reaper.GetTrack(StagePlayerProj() or 0, 0)
				local fx_index = -1
				local fx_count = reaper.TrackFX_GetCount(track)

				-- Rechercher si GTune est déjà chargé
				for i = 0, fx_count-1 do
					local _, fx_name = reaper.TrackFX_GetFXName(track, i, "")
					if fx_name:find("GTune") then
						fx_index = i
						break
					end
				end

				if fx_index == -1 then
					-- GTune pas trouvé → l'ajouter
					fx_index = reaper.TrackFX_AddByName(track, "GTune (GVST)", false, -1)
					if fx_index >= 0 then
						reaper.TrackFX_Show(track, fx_index, 3) -- ouvrir en floating
					else
						reaper.ShowMessageBox("Impossible de charger GTune (GVST).", "Erreur", 0)
					end
				else
					-- GTune trouvé → toggle fenêtre
					local is_open = reaper.TrackFX_GetOpen(track, fx_index)
					if is_open then
						reaper.TrackFX_Show(track, fx_index, 2) -- fermer
					else
						reaper.TrackFX_Show(track, fx_index, 3) -- ouvrir
					end
				end
			end
		}
		local Afficheur = {
			x = 0,
			y = 0,
			width = 0,
			height = 0,
			ClicStarted = false,
			action = function()
				local track = reaper.GetTrack(StagePlayerProj() or 0, 0)
				local _,Fx_index,_ = ActiveInst(track) -- recupere le numero de fx actif
				fx_window_opened = reaper.TrackFX_GetOpen(track, Fx_index)

				-- Open the FX window for the first track
				if fx_window_opened then
				  reaper.TrackFX_Show(track, Fx_index, 2) -- 3 means floating window
				else
				  reaper.TrackFX_Show(track, Fx_index, 3) -- 3 means closed
				end
			end
		}
		bottom_buttons = {}
		local bottomY = gfx.h-BotBtnSize-margin

		-- Création des 4 boutons du bas individuellement
		NewBtn = createButton(
			SpreadBtn(1, 3, BotBtnSize),
			bottomY,
			BotBtnSize, BotBtnSize,
			{Icon=New.Icon,frames=3}, vert_clair, ButTxtCol, 30, FlagHVCent,
			function()
				Refreshtabs()
				SaveAsked = 0
			end
		)
		table.insert(bottom_buttons, NewBtn)

		QsaveBtn = createButton(
			SpreadBtn(2, 3, BotBtnSize),
			bottomY,
			BotBtnSize, BotBtnSize,
			{Icon=Qsave.Icon,frames=3}, bleu_clair, ButTxtCol, 30, FlagHVCent,
			function()
				Refreshtabs()
				for _, button in ipairs(preset_buttons) do
					if button.IsSelected == true then
						button.BgColor = ButHighlight
						button.action(button)
					end
				end
			end
		)
		table.insert(bottom_buttons, QsaveBtn)

		DelBtn = createButton(
			SpreadBtn(3, 3, BotBtnSize),
			bottomY,
			BotBtnSize, BotBtnSize,
			{Icon=Del.Icon,frames=3}, jaune_clair, ButTxtCol, 30, FlagHVCent,
			function(button)
				Refreshtabs()
				DelAsked = 0
			end
		)
		table.insert(bottom_buttons, DelBtn)

		-- (05/12/2026) 4e icône, seulement si le preset actif de CC est modifié : l'enregistre dans CC
		local CCSaveBtn = createButton(SpreadBtn(4, 4, BotBtnSize), bottomY, BotBtnSize, BotBtnSize, "",
			{0.91, 0.93, 0.96, 1}, ButTxtCol, 30, FlagHVCent,
			function() reaper.SetExtState("StageLive", "TB", "savepreset", false) end)
		local ccDirtyName, ccDirtyT = "", 0
		local closeNow = false -- (05/12/2026) mise à jour du preset : la fenêtre se ferme
		local function CCDirty(fresh)
			local now = reaper.time_precise()
			if fresh or now - ccDirtyT > 0.2 then
				ccDirtyT = now
				local run = tonumber(reaper.GetExtState("StageLive", "Running"))
				ccDirtyName = (run and reaper.time_precise() - run < 2) and reaper.GetExtState("StageLive", "PresetDirty") or ""
			end
			return ccDirtyName ~= "" and ccDirtyName or nil
		end
		local function DrawCCSave(b)
			local x, y, w = b.x, b.y, b.width
			local q, g = 12, 4
			local x0, y0 = x + (w - 2 * q - g) / 2, y + (b.height - 2 * q - g) / 2
			gfx.set(0.05, 0.27, 0.49, 1)
			for i = 0, 1 do for j = 0, 1 do gfx.rect(x0 + i * (q + g), y0 + j * (q + g), q, q, 1) end end
			gfx.set(0.91, 0.93, 0.96, 1) gfx.circle(x + w - 9, y + 9, 7, 1, 1)
			gfx.set(0.88, 0.31, 0.25, 1) gfx.circle(x + w - 9, y + 9, 5, 1, 1)
		end

		-- (plus de bouton Quitter : la croix de la barre de titre ferme Instruments, voir plus bas)

        local function RefreshUi()
			if not Theme.resizing() and gfx.w and gfx.w > 0 and math.abs(gfx.w - window_width) > 2 then
				RelayoutInstruments()
			end
			local track = reaper.GetTrack(StagePlayerProj() or 0, 0)
			local is_audio = reaper.GetMediaTrackInfo_Value(track, "I_RECINPUT")
			is_audio = is_audio == 1 or is_audio == 0
			local now = reaper.time_precise()
            if now - last_time < frame_interval then gfx.update() reaper.defer(RefreshUi) return end
            last_time = now

			-- (plus aucune recherche : on garde la piste choisie à l'ouverture, tant qu'elle existe)
			if track_found and not reaper.ValidatePtr2(StagePlayerProj() or 0, track_found, "MediaTrack*") then track_found = nil end

			local unknownInst
			-- (05/12/2026) preset actif lu 4 fois par seconde (l'œil n'en demande pas plus) ; entre deux
			-- lectures, rien ne change (le preset choisi ici est déjà affiché par son toucher)
			if now - (instPollT or 0) >= 0.25 then
				instPollT = now
				CurrentPreset, unknownInst = getActivePreset(track_found)
			else
				CurrentPreset, unknownInst = active_preset, nil
			end
			-- preset non reconnu (nom absent du set) : on suit au moins l'instrument
			if not CurrentPreset and unknownInst and (unknownInst ~= lastUnknownInst or active_preset) then
				if unknownInst ~= current_instrument then CloseAllFXWindows() end
				lastUnknownInst = unknownInst
				active_preset = nil -- aucun preset allumé : on ne sait pas lequel c'est
				for i, tab in ipairs(instrument_tabs) do
					tab.active = (instruments_order[i] == unknownInst)
					if tab.active then current_instrument = instruments_order[i] end
				end
				updateChapters()
				if chapter_tabs and chapter_tabs[1] then chapter_tabs[1].active = true end
				resizetabs()
			end
			if CurrentPreset then lastUnknownInst = nil end

			-- changement de preset par l'exterieur
			if CurrentPreset and CurrentPreset ~= active_preset then
				if 	not active_preset or CurrentPreset.instrument ~=	active_preset.instrument then CloseAllFXWindows() end
				active_preset = CurrentPreset
				-- Mettre à jour l'onglet d'instrument actif
				for i, tab in ipairs(instrument_tabs) do
					tab.active = (instruments_order[i] == active_preset.instrument)
					if tab.active then
						current_instrument = instruments_order[i]
					end
				end

				-- Mettre à jour les onglets de chapitres
				updateChapters()

				-- Réinitialiser les onglets de chapitres actifs
				if chapter_tabs then
					local chapters = getChaptersForInstrument(current_instrument)
					for i, tab in ipairs(chapter_tabs) do
						tab.active = (chapters[i] == active_preset.chapitre)
						if tab.active then
							current_chapter = chapters[i]
						end
					end
				end

				-- Mettre à jour les boutons de presets
				resizetabs()
			end

			-- Affichage de l'icone de l'afficheur LCD display
			local img_w, img_h = gfx.getimgdim(AffichSlot)
			local max_width = window_width - 40 -- marges latérales de 20 px
			-- l'afficheur ne doit pas descendre sous le haut des onglets d'instruments
			local max_height = title_height + titleGap - 10 - 6
			local scale = math.min(1, max_width / img_w, max_height / img_h)
			local draw_w = img_w * scale
			local draw_h = img_h * scale
			local draw_x = (window_width - draw_w) / 2
			local draw_y = 10

			Afficheur.x = draw_x
			Afficheur.y = draw_y
			Afficheur.width = draw_w
			Afficheur.height = draw_h

			gfx.blit(AffichSlot, 1, 0, 0, 0, img_w, img_h, draw_x, draw_y, draw_w, draw_h)
			-- couleur du texte lisible sur l'afficheur : on lit la couleur de l'écran juste dessiné
			gfx.x, gfx.y = draw_x + draw_w * 0.12, draw_y + draw_h * 0.55
			local lr, lg, lb = gfx.getpixel()
			local lcdText = BestTextCol(WdwBgDefault)
			if lr and draw_w > 0 then -- écran clair : texte presque noir ; écran sombre : blanc
				lcdText = Theme.lum({ lr, lg, lb }) > 0.22 and { 0.08, 0.09, 0.12, 1 } or { 1, 1, 1, 1 }
			end

			local img_w, img_h = gfx.getimgdim(DiapasonSlot)
			Diapason.x = draw_x+draw_w-2*img_w
			Diapason.y = draw_y+50
			Diapason.width = img_w
			Diapason.height = img_h
			if is_audio then
				gfx.blit(DiapasonSlot, 1, 0, 0, 0, img_w, img_h, Diapason.x , Diapason.y, img_w, img_h)
			end

            gfx.setfont(1, Theme.font, 35)
            gfx.set(table.unpack(lcdText))
            local title = "Instruments"
			local PresetInst = "None"
            if active_preset then
                title = active_preset.preset
				PresetInst = "("..active_preset.instrument..")"
            end
            local tw, th = gfx.measurestr(title)
            gfx.x = (gfx.w - tw) / 2
            gfx.y = 40
            gfx.drawstr(title)

			 gfx.setfont(1, Theme.font, 25,105) -- italique
			 gfx.y =  gfx.y + th +5
			 tw, th = gfx.measurestr(PresetInst)
            gfx.x = (gfx.w - tw) / 2
            gfx.drawstr(PresetInst)

			-- (06/12/2026) clic droit (relâché) sur un onglet : menu de son icône
			local rmbDown = (gfx.mouse_cap & 2) == 2
			local rmbUp = rmbWasDown and not rmbDown
			rmbWasDown = rmbDown
			local menuTabName
            for i, tab in ipairs(instrument_tabs) do
				if rmbUp and IsHovered(tab) then menuTabName = tab.label end
                if tab:Clicked() then
                    tab:action()
                    current_instrument = instruments_order[i]
                    NextDisplay = title_height + titleGap + tab_height1 + InstGap
                    updateChapters()
					resizetabs()
                end
                tab.IsHovered = IsHovered(tab)
                tab:draw()
            end

            if chapter_tabs then
                local chapters = getChaptersForInstrument(current_instrument)
                for i, tab in ipairs(chapter_tabs) do
					if rmbUp and IsHovered(tab) then menuTabName = tab.label end
                    if tab:Clicked() then
                        tab:action()
                        current_chapter = chapters[i]
						resizetabs()
                    end
                    tab.IsHovered = IsHovered(tab)
                    tab:draw()
                end
            end
			if menuTabName then TabIconMenu(menuTabName) end

            for _, button in ipairs(preset_buttons) do
					if button:Clicked() then
			local track = reaper.GetTrack(StagePlayerProj() or 0, 0)
					for _, other_button in ipairs(preset_buttons) do
							if other_button ~= button then
								other_button.IsSelected = false
								other_button.BgColor = other_button.BgDefault
							end
						end
						button.action(button)
						button.IsSelected = true
						button.BgColor = ButHighlight
					end

					button.IsHovered = IsHovered(button)
					button:draw()
            end

			if IsClicked(Diapason) then
				Afficheur.ClicStarted = false
				Diapason.action()
			end

			if IsClicked(Afficheur) then Afficheur.action() end

			local ccName = CCDirty()
			local nb = ccName and 4 or 3
			for i,BotBtn in ipairs(bottom_buttons) do
				BotBtn.x = SpreadBtn(i, nb, BotBtnSize, gfx.w)
				BotBtn.y = gfx.h-50-margin
				BotBtn.offset = IsHovered(BotBtn) 	and 2 or 1
				BotBtn:draw()
				if BotBtn:Clicked() then
					BotBtn.action(button)
				end
			end
			if ccName then
				CCSaveBtn.x = SpreadBtn(4, 4, BotBtnSize, gfx.w)
				CCSaveBtn.y = gfx.h-50-margin
				CCSaveBtn.tip = "Enregistrer le preset « " .. ccName .. " » (CC)"
				CCSaveBtn.IsHovered = IsHovered(CCSaveBtn)
				CCSaveBtn:draw()
				DrawCCSave(CCSaveBtn)
				if CCSaveBtn:Clicked() then CCSaveBtn.action() closeNow = true end
			end

			SaveWindowPos(Window_Name)

			if 	DelAsked then               -- le rafraichissement ne se fait qu'au 2eme passage ??????
				if DelAsked > 1  then
					DelAsked = nil
					DeletePreset()
				else
					DelAsked = DelAsked + 1
				end

			end
			if 	SaveAsked then             -- le rafraichissement ne se fait qu'au 2eme passage ??????
				if SaveAsked > 1  then
					SaveAsked = nil
					SavePreset(true)
				else
					SaveAsked = SaveAsked + 1
				end
			end

            if gfx.getchar() >= 0 and not closeNow then
                reaper.defer(RefreshUi)
            else
                -- croix : comme l'ancien bouton Quitter (position mémorisée, fenêtres d'effets fermées)
                -- (05/12/2026) croix sans mise à jour d'un preset modifié : CC recharge le preset enregistré
                if not closeNow and CCDirty(true) then reaper.SetExtState("StageLive", "TB", "revertpreset", false) end
                SaveWindowPos(Window_Name)
                CloseAllFXWindows()
                gfx.quit()
            end

        end

        RefreshUi()
    end

    DrawUi()
end

------------------------------------------------------------------------------------------------
-- Menu des thèmes (ancien Stage-Theme-Choix.lua) : style d'affichage, couleurs, barre de titre,
-- sans passer par une fenêtre Stage. Toutes les fenêtres Stage ouvertes suivent le choix.
------------------------------------------------------------------------------------------------

------------------------------------------------------------------------------------------------
-- SYNCHRO (fenêtre « Stage – Synchro ») : remplace l'ancien Stage-Synchro.lua
--  Partie REAPER  : le PC maître (pcgame2) l'emporte ; chunks et presets : le plus récent.
--  Partie Projets : titres de B (xchange) <-> leurs clones dans A (Atelier Funk).
--    Titre = couple (nom du dossier, nom d'un .rpp qu'il contient), sous-dossiers compris.
--    Sens proposé : B si au moins un fichier de B est plus récent ou absent de A, sinon A.
--  Fichiers différents = contenu différent (même taille + dates différentes : relus et comparés).
--  Le côté d'où part la flèche a raison : un fichier absent de ce côté est effacé de l'autre
--  (corbeille Windows ; sur un partage réseau Windows l'efface directement). Titres : vers B toujours ; vers A seulement si le
--  sens a été choisi à la main. Les fichiers remplacés ne sont pas sauvegardés.
--  Les copies sont faites par un .bat (robocopy) lancé en arrière-plan ; si des presets ou
--  des réglages de ce PC doivent être remplacés, REAPER se ferme puis redémarre tout seul.
------------------------------------------------------------------------------------------------
-- Lance un .bat SANS fenêtre (ni console, ni bouton dans la barre des tâches) via un petit .vbs
function RunHidden(bat)
	local vbs = bat .. ".vbs"
	local f = io.open(vbs, "wb")
	if f then
		f:write('CreateObject("WScript.Shell").Run """' .. bat .. '""", 0, False\r\n'
			.. 'CreateObject("Scripting.FileSystemObject").DeleteFile WScript.ScriptFullName\r\n')
		f:close()
		reaper.ExecProcess('wscript.exe //nologo "' .. vbs .. '"', -2)
		return
	end
	reaper.ExecProcess('cmd.exe /C "' .. bat .. '"', -2)
end

-- clavier tactile de Windows (tablette, ex. GalaxyPro) : les cases de saisie de Stage sont dessinées,
-- Windows ne l'ouvre donc pas tout seul. On le lance (TabTip), ou on le fait apparaître s'il tourne déjà
-- (interface COM ITipInvocation), via PowerShell caché. Seulement sur un PC à écran tactile (pas sur
-- un PC sans tactile, ex. PC de jeu). Réglage : [CC] clavier_tactile = 0 pour ne plus le faire du tout.
local STAGE_TIP_PS = "JABFAHIAcgBvAHIAQQBjAHQAaQBvAG4AUAByAGUAZgBlAHIAZQBuAGMAZQA9ACcAUwBpAGwAZQBuAHQAbAB5AEMAbwBuAHQAaQBuAHUAZQAnAAoAJABjAG8AZABlAD0AQAAiAAoAdQBzAGkAbgBnACAAUwB5AHMAdABlAG0AOwB1AHMAaQBuAGcAIABTAHkAcwB0AGUAbQAuAFIAdQBuAHQAaQBtAGUALgBJAG4AdABlAHIAbwBwAFMAZQByAHYAaQBjAGUAcwA7AAoAWwBDAG8AbQBJAG0AcABvAHIAdAAsACAARwB1AGkAZAAoACIAMwA3AGMAOQA5ADQAZQA3AC0ANAAzADIAYgAtADQAOAAzADQALQBhADIAZgA3AC0AZABjAGUAMQBmADEAMwBiADgAMwA0AGIAIgApACwAIABJAG4AdABlAHIAZgBhAGMAZQBUAHkAcABlACgAQwBvAG0ASQBuAHQAZQByAGYAYQBjAGUAVAB5AHAAZQAuAEkAbgB0AGUAcgBmAGEAYwBlAEkAcwBJAFUAbgBrAG4AbwB3AG4AKQBdAAoAcAB1AGIAbABpAGMAIABpAG4AdABlAHIAZgBhAGMAZQAgAEkAVABpAHAASQBuAHYAbwBjAGEAdABpAG8AbgAgAHsAIAB2AG8AaQBkACAAVABvAGcAZwBsAGUAKABJAG4AdABQAHQAcgAgAGgAdwBuAGQAKQA7ACAAfQAKAHAAdQBiAGwAaQBjACAAcwB0AGEAdABpAGMAIABjAGwAYQBzAHMAIABTAHQAYQBnAGUAVABpAHAAIAB7AAoAIABbAEQAbABsAEkAbQBwAG8AcgB0ACgAIgB1AHMAZQByADMAMgAuAGQAbABsACIAKQBdACAAcwB0AGEAdABpAGMAIABlAHgAdABlAHIAbgAgAEkAbgB0AFAAdAByACAARwBlAHQARABlAHMAawB0AG8AcABXAGkAbgBkAG8AdwAoACkAOwAKACAAWwBEAGwAbABJAG0AcABvAHIAdAAoACIAdQBzAGUAcgAzADIALgBkAGwAbAAiACkAXQAgAHMAdABhAHQAaQBjACAAZQB4AHQAZQByAG4AIABJAG4AdABQAHQAcgAgAEYAaQBuAGQAVwBpAG4AZABvAHcAKABzAHQAcgBpAG4AZwAgAGMALAAgAHMAdAByAGkAbgBnACAAbgApADsACgAgAFsARABsAGwASQBtAHAAbwByAHQAKAAiAHUAcwBlAHIAMwAyAC4AZABsAGwAIgApAF0AIABzAHQAYQB0AGkAYwAgAGUAeAB0AGUAcgBuACAAaQBuAHQAIABHAGUAdABXAGkAbgBkAG8AdwBMAG8AbgBnACgASQBuAHQAUAB0AHIAIABoACwAIABpAG4AdAAgAGkAKQA7AAoAIABbAEQAbABsAEkAbQBwAG8AcgB0ACgAIgB1AHMAZQByADMAMgAuAGQAbABsACIAKQBdACAAcwB0AGEAdABpAGMAIABlAHgAdABlAHIAbgAgAGkAbgB0ACAARwBlAHQAUwB5AHMAdABlAG0ATQBlAHQAcgBpAGMAcwAoAGkAbgB0ACAAaQApADsACgAgAHAAdQBiAGwAaQBjACAAcwB0AGEAdABpAGMAIABiAG8AbwBsACAAVABvAHUAYwBoACgAKQB7ACAAaQBuAHQAIAB2AD0ARwBlAHQAUwB5AHMAdABlAG0ATQBlAHQAcgBpAGMAcwAoADkANAApADsAIAByAGUAdAB1AHIAbgAgACgAdgAgACYAIAAwAHgAOAAwACkAIQA9ADAAIAAmACYAIAAoAHYAIAAmACAAMAB4ADAAMwApACEAPQAwADsAIAB9AAoAIABwAHUAYgBsAGkAYwAgAHMAdABhAHQAaQBjACAAYgBvAG8AbAAgAFYAaQBzAGkAYgBsAGUAKAApAHsAIABJAG4AdABQAHQAcgAgAGgAPQBGAGkAbgBkAFcAaQBuAGQAbwB3ACgAIgBJAFAAVABpAHAAXwBNAGEAaQBuAF8AVwBpAG4AZABvAHcAIgAsAG4AdQBsAGwAKQA7ACAAaQBmACgAaAA9AD0ASQBuAHQAUAB0AHIALgBaAGUAcgBvACkAIAByAGUAdAB1AHIAbgAgAGYAYQBsAHMAZQA7ACAAaQBuAHQAIABzAD0ARwBlAHQAVwBpAG4AZABvAHcATABvAG4AZwAoAGgALAAtADEANgApADsAIAByAGUAdAB1AHIAbgAgACgAcwAgACYAIAAwAHgAMQAwADAAMAAwADAAMAAwACkAIQA9ADAAIAAmACYAIAAoAHMAIAAmACAAMAB4ADAAOAAwADAAMAAwADAAMAApAD0APQAwADsAIAB9AAoAIABwAHUAYgBsAGkAYwAgAHMAdABhAHQAaQBjACAAdgBvAGkAZAAgAFQAbwBnAGcAbABlACgAKQB7ACAAdgBhAHIAIAB0AD0AVAB5AHAAZQAuAEcAZQB0AFQAeQBwAGUARgByAG8AbQBDAEwAUwBJAEQAKABuAGUAdwAgAEcAdQBpAGQAKAAiADQAYwBlADUANwA2AGYAYQAtADgAMwBkAGMALQA0AEYAOAA4AC0AOQA1ADEAYwAtADkAZAAwADcAOAAyAGIANABlADMANwA2ACIAKQApADsAIAB2AGEAcgAgAG8APQAoAEkAVABpAHAASQBuAHYAbwBjAGEAdABpAG8AbgApAEEAYwB0AGkAdgBhAHQAbwByAC4AQwByAGUAYQB0AGUASQBuAHMAdABhAG4AYwBlACgAdAApADsAIABvAC4AVABvAGcAZwBsAGUAKABHAGUAdABEAGUAcwBrAHQAbwBwAFcAaQBuAGQAbwB3ACgAKQApADsAIAB9AAoAfQAKACIAQAAKAEEAZABkAC0AVAB5AHAAZQAgAC0AVAB5AHAAZQBEAGUAZgBpAG4AaQB0AGkAbwBuACAAJABjAG8AZABlAAoAaQBmACgALQBuAG8AdAAgAFsAUwB0AGEAZwBlAFQAaQBwAF0AOgA6AFQAbwB1AGMAaAAoACkAKQB7ACAAZQB4AGkAdAAgAH0ACgBpAGYAKAAtAG4AbwB0ACAAKABHAGUAdAAtAFAAcgBvAGMAZQBzAHMAIABUAGEAYgBUAGkAcAApACkAewAgAFMAdABhAHIAdAAtAFAAcgBvAGMAZQBzAHMAIAAiACQAZQBuAHYAOgBDAG8AbQBtAG8AbgBQAHIAbwBnAHIAYQBtAEYAaQBsAGUAcwBcAG0AaQBjAHIAbwBzAG8AZgB0ACAAcwBoAGEAcgBlAGQAXABpAG4AawBcAFQAYQBiAFQAaQBwAC4AZQB4AGUAIgA7ACAAZQB4AGkAdAAgAH0ACgBpAGYAKAAtAG4AbwB0ACAAWwBTAHQAYQBnAGUAVABpAHAAXQA6ADoAVgBpAHMAaQBiAGwAZQAoACkAKQB7ACAAWwBTAHQAYQBnAGUAVABpAHAAXQA6ADoAVABvAGcAZwBsAGUAKAApACAAfQAKAA=="
function ShowTouchKeyboard()
	if not reaper.GetOS():match("Win") then return end
	if StageIni and StageIni.Get and StageIni.Get("CC", "clavier_tactile") == "0" then return end
	local tmp = StageTempDir() -- (05/12/2026) dossier temp de Stage
	local vbs = tmp .. "\\StageClavier.vbs"
	local f = io.open(vbs, "wb")
	if not f then return end
	f:write('CreateObject("WScript.Shell").Run "powershell.exe -NoProfile -NonInteractive -WindowStyle Hidden -EncodedCommand '
		.. STAGE_TIP_PS .. '", 0, False\r\n'
		.. 'CreateObject("Scripting.FileSystemObject").DeleteFile WScript.ScriptFullName\r\n')
	f:close()
	reaper.ExecProcess('wscript.exe //nologo "' .. vbs .. '"', -2)
end

-- réglage renommé dans Stage.ini : lit la nouvelle clé, sinon reprend l'ancienne (et la renomme)
function StageIniMove(sec, old, new)
	local v = StageIni.Get(sec, new)
	if v == nil then
		v = StageIni.Get(sec, old)
		if v ~= nil then StageIni.Set(sec, new, v) StageIni.Del(sec, old) end
	end
	return v
end

-- (05/12/2026) icônes Material dessinées (Réglages, Synchro) : name, centre, demi-taille s, couleur fg,
-- couleur du fond bg (pour détourer la loupe). Noms : folder-search, world-search, file-search, crown,
-- desktop, laptop
-- (05/12/2026) icônes Material Symbols Rounded (Google, Apache 2.0) : PNG blancs dans icons\md\
-- (<nom>_48.png, <nom>_96.png), teintés à la couleur demandée au chargement (gfx.muladdrect).
-- Emplacements d'image 1001 à 1021 (1022 et 1023 : tampons du thème ; 200 à 1000 : vignettes de la Synchro).
local MD_FIRST, MD_LAST = 1001, 1021
local mdCache, mdNext = {}, MD_FIRST
function StageMd(name, cx, cy, size, col)
	if not col then return false end
	local px = (size > 48) and 96 or 48
	local key = string.format("%s%d|%.3f|%.3f|%.3f", name, px, col[1], col[2], col[3])
	local slot = mdCache[key]
	if slot == nil then
		if mdNext > MD_LAST then mdCache, mdNext = {}, MD_FIRST end -- plein : on recommence
		slot = mdNext
		if gfx.loadimg(slot, StageIconsDir() .. "md/" .. name .. "_" .. px .. ".png") < 0 then
			mdCache[key] = false
			return false
		end
		mdNext = mdNext + 1
		local w, h = gfx.getimgdim(slot)
		local dest = gfx.dest
		gfx.dest = slot
		gfx.muladdrect(0, 0, w, h, col[1], col[2], col[3], 1)
		gfx.dest = dest
		mdCache[key] = slot
	end
	if not slot then return false end
	local w, h = gfx.getimgdim(slot)
	local a, mode = gfx.a, gfx.mode
	gfx.a, gfx.mode = 1, 0
	gfx.blit(slot, 1, 0, 0, 0, w, h, math.floor(cx - size / 2 + 0.5), math.floor(cy - size / 2 + 0.5), size, size)
	gfx.a, gfx.mode = a, mode
	return true
end
local MD_NAME = {
	["folder-search"] = "folder_open", ["world-search"] = "travel_explore", ["file-search"] = "document_search",
	file = "description", crown = "crown", desktop = "desktop_windows", laptop = "laptop_windows",
	sync = "sync", metronome = "avg_pace", check = "equalizer", toolbar = "toolbar", toggle = "tune",
	music = "library_music", folder = "folder", settings = "settings",
}
function StageIcon(name, cx, cy, s, fg, bg)
	-- icône Material si le PNG est là (taille de la case : 2,5 × s), sinon dessin de secours
	if MD_NAME[name] and StageMd(MD_NAME[name], cx, cy, math.floor(2.5 * s + 0.5), fg) then return end
	local function c(col) gfx.set(col[1], col[2], col[3], 1) end
	local t = math.max(2, math.floor(s / 7 + 0.5))
	local function box(x, y, w, h) -- contour d'épaisseur t
		x, y, w, h = math.floor(x), math.floor(y), math.floor(w), math.floor(h)
		gfx.rect(x, y, w, t, 1) gfx.rect(x, y + h - t, w, t, 1)
		gfx.rect(x, y, t, h, 1) gfx.rect(x + w - t, y, t, h, 1)
	end
	local function ring(x, y, r) for k = 0, t - 1 do gfx.circle(x, y, r - k * 0.7, 0, 1) end end
	local function seg(x1, y1, x2, y2)
		for dx = 0, t - 1 do for dy = 0, t - 1 do gfx.line(x1 + dx - t / 2, y1 + dy - t / 2, x2 + dx - t / 2, y2 + dy - t / 2, 1) end end
	end
	local function loupe(mx, my, r)
		if bg then c(bg) gfx.circle(mx, my, r + t + 2, 1, 1) seg(mx + r * 0.7, my + r * 0.7, mx + r * 1.6, my + r * 1.6) end
		c(fg) ring(mx, my, r)
		seg(mx + r * 0.75, my + r * 0.75, mx + r * 1.55, my + r * 1.55)
	end
	c(fg)
	if name == "folder-search" or name == "folder" then
		local ox, oy = (name == "folder") and 0 or -s * 0.15, (name == "folder") and 0 or -s * 0.15
		local x0, y0, w, h = cx - s + ox, cy - s * 0.55 + oy, 2 * s, s * 1.45
		gfx.rect(math.floor(x0), math.floor(y0 - s * 0.3), math.floor(s * 0.8), math.floor(s * 0.3) + t, 1)
		box(x0, y0, w, h)
		if name == "folder-search" then loupe(cx + s * 0.45, cy + s * 0.4, s * 0.42) end
	elseif name == "world-search" then
		local gx, gy, r = cx - s * 0.15, cy - s * 0.15, s * 0.85
		ring(gx, gy, r)
		gfx.rect(math.floor(gx - r), math.floor(gy - t / 2), math.floor(2 * r), t, 1)
		local px, py
		for k = 0, 24 do
			local a = k / 24 * 2 * math.pi
			local x, y = gx + math.cos(a) * r * 0.42, gy + math.sin(a) * r
			if px then seg(px, py, x, y) end
			px, py = x, y
		end
		loupe(cx + s * 0.5, cy + s * 0.45, s * 0.42)
	elseif name == "music" then -- note
		gfx.circle(cx - s * 0.35, cy + s * 0.55, s * 0.4, 1, 1)
		gfx.rect(math.floor(cx + s * 0.05 - t), math.floor(cy - s * 0.9), t, math.floor(s * 1.45), 1)
		gfx.triangle(cx + s * 0.05 - t, cy - s * 0.9, cx + s * 0.75, cy - s * 0.5, cx + s * 0.05 - t, cy - s * 0.15)
	elseif name == "file-search" or name == "file" then
		local x0, y0, w, h = cx - s * 0.8, cy - s, s * 1.4, s * 1.85
		local f = s * 0.5
		gfx.rect(math.floor(x0), math.floor(y0), math.floor(w - f), t, 1)
		gfx.rect(math.floor(x0), math.floor(y0), t, math.floor(h), 1)
		gfx.rect(math.floor(x0), math.floor(y0 + h - t), math.floor(w), t, 1)
		gfx.rect(math.floor(x0 + w - t), math.floor(y0 + f), t, math.floor(h - f), 1)
		seg(x0 + w - f, y0, x0 + w, y0 + f)
		if name == "file-search" then loupe(cx + s * 0.4, cy + s * 0.4, s * 0.42) end
	elseif name == "crown" then
		local b = cy + s * 0.55
		gfx.triangle(cx - s, b, cx - s, cy - s * 0.6, cx - s * 0.35, b)
		gfx.triangle(cx - s * 0.55, b, cx, cy - s * 0.85, cx + s * 0.55, b)
		gfx.triangle(cx + s, b, cx + s, cy - s * 0.6, cx + s * 0.35, b)
		gfx.rect(math.floor(cx - s), math.floor(b - t / 2), math.floor(2 * s) + 1, math.floor(s * 0.3) + t, 1)
	elseif name == "desktop" then
		box(cx - s, cy - s * 0.75, 2 * s, s * 1.25)
		gfx.rect(math.floor(cx - t / 2), math.floor(cy + s * 0.5), t, math.floor(s * 0.3), 1)
		gfx.rect(math.floor(cx - s * 0.45), math.floor(cy + s * 0.75), math.floor(s * 0.9), t, 1)
	elseif name == "sync" then -- deux arcs fléchés
		local r = s * 0.85
		local function arcA(a1, a2)
			local px, py
			for k = 0, 16 do
				local a = a1 + (a2 - a1) * k / 16
				local x, y = cx + math.sin(a) * r, cy - math.cos(a) * r
				if px then seg(px, py, x, y) end
				px, py = x, y
			end
			local a = a2
			local x, y = cx + math.sin(a) * r, cy - math.cos(a) * r
			local dx, dy, nx, ny, h = math.cos(a), math.sin(a), math.sin(a), -math.cos(a), s * 0.42
			gfx.triangle(x + dx * h, y + dy * h, x + nx * h, y + ny * h, x - nx * h, y - ny * h)
		end
		arcA(-2.5, -0.35) arcA(0.64, 2.79)
	elseif name == "metronome" then
		local tw, bw = s * 0.28, s * 0.8
		seg(cx - tw, cy - s, cx + tw, cy - s)
		seg(cx - tw, cy - s, cx - bw, cy + s)
		seg(cx + tw, cy - s, cx + bw, cy + s)
		seg(cx - bw, cy + s, cx + bw, cy + s)
		seg(cx, cy + s * 0.45, cx + s * 0.75, cy - s * 0.75)
		gfx.circle(cx + s * 0.32, cy - s * 0.12, t + 1.5, 1, 1)
	elseif name == "check" then
		seg(cx - s * 0.75, cy + s * 0.05, cx - s * 0.2, cy + s * 0.6)
		seg(cx - s * 0.2, cy + s * 0.6, cx + s * 0.8, cy - s * 0.5)
	elseif name == "toolbar" then
		box(cx - s, cy - s * 0.8, 2 * s, s * 1.6)
		gfx.rect(math.floor(cx - s), math.floor(cy - s * 0.8), math.floor(2 * s), math.floor(s * 0.55), 1)
	elseif name == "toggle" then
		local h = s * 0.95
		gfx.rect(math.floor(cx - s + h / 2), math.floor(cy - h / 2), math.floor(2 * s - h), math.floor(h), 1)
		gfx.circle(cx - s + h / 2, cy, h / 2, 1, 1) gfx.circle(cx + s - h / 2, cy, h / 2, 1, 1)
		if bg then c(bg) gfx.circle(cx + s - h / 2, cy, h / 2 - t, 1, 1) end
	elseif name == "laptop" then
		box(cx - s * 0.8, cy - s * 0.7, s * 1.6, s * 1.15)
		gfx.rect(math.floor(cx - s), math.floor(cy + s * 0.6), math.floor(2 * s), t + 1, 1)
	end
end
-- bouton rond Material (52 px min.) avec icône ; renvoie vrai si survolé
function StageRoundButton(x, y, d, name, C, hot)
	local r = d / 2
	local fill = hot and (C.hover or C.panel2 or C.panel) or (C.panel2 or C.panel)
	gfx.set(fill[1], fill[2], fill[3], 1) gfx.circle(x + r, y + r, r, 1, 1)
	StageIcon(name, x + r, y + r, math.floor(d * 0.24), C.accent or C.blue, fill)
end

function ShowSynchro()
	local EXTS = "Stage_Synchro"
	local TITLE = "Stage – Synchro"
	local WINPOS = "Synchro"
	local S = { rows = {}, scroll = 0, open = {}, status = "", busy = false }

	if not reaper.JS_File_Stat then
		reaper.ShowMessageBox("La synchro a besoin de l'extension js_ReaScriptAPI (ReaPack).", TITLE, 0)
		return
	end
	if not StageCfg.On("synchro_on", true) then
		reaper.ShowMessageBox("La synchro est désactivée sur ce PC.\n\nPour l'activer : Réglages de Stage, onglet Fonctions.", TITLE, 0)
		return
	end

	--------------------------------------------------------------------------------------------
	-- Réglages
	--------------------------------------------------------------------------------------------
	local function clean(p) return ((p or ""):gsub("/", "\\"):gsub("\\+$", "")) end
	-- (05/12/2026) réglages dans Stage.ini (StageCfg, clés « synchro_… ») : maître commun aux PC, le reste
	-- propre à chaque PC ; reprise unique des anciennes valeurs (ExtState Stage_Synchro)
	local SYNC_COMMON = { maitre = true }
	local function get(k, def)
		local per = not SYNC_COMMON[k]
		local v = StageCfg.Get("synchro_" .. k, nil, per)
		if v == nil then
			local old = reaper.GetExtState(EXTS, k)
			if old ~= "" then StageCfg.Set("synchro_" .. k, old, per) v = old end
		end
		if v == nil or v == "" then return def end
		return v
	end
	local function set(k, v) StageCfg.Set("synchro_" .. k, v or "", not SYNC_COMMON[k]) end

	local me = (os.getenv("COMPUTERNAME") or "?"):upper()
	local cfg = {}
	local function loadCfg()
		cfg.master = get("maitre", me):upper() -- (sans réglage : ce PC est le principal)
		local old = (me == cfg.master) and get("portable", "") or get("principal", "")
		cfg.other = clean(get("autre", old)) -- (plus de nom de PC en dur : à choisir dans les Réglages)
		-- dossier A par défaut, sur le PC principal : parent du dernier Player local
		local baseA = StagePlayerBaseDir and StagePlayerBaseDir() or ""
		cfg.dirA = clean(get("dirA", (me == cfg.master) and baseA or ""))
		cfg.dirB = clean(get("dirB", ""))
		cfg.here = clean(get("ici", reaper.GetResourcePath()))
		cfg.otherName = cfg.other:match("^\\\\([^\\]+)") or "autre PC"
		cfg.localIsMaster = (me == cfg.master)
	end

	loadCfg()

	--------------------------------------------------------------------------------------------
	-- Fichiers
	--------------------------------------------------------------------------------------------
	local function join(a, b) if a == "" then return b end; if b == "" then return a end; return a .. "\\" .. b end

	-- journal de débogage (le précédent devient .old) : dans Essais de la version en cours sur le PC
	-- de développement (C:\ReaperDev), sinon dans REAPER\Scripts\Stage
	local DBG
	local dev = StageDevDir()
	if dev then
		reaper.RecursiveCreateDirectory(dev .. "\\Essais", 0)
		DBG = dev .. "\\Essais\\Synchro-debug.log"
	else
		DBG = StageTempDir() .. "\\Synchro-debug.log" -- (05/12/2026) dans Stage\temp
	end
	local T0 = reaper.time_precise()
	os.remove(DBG .. ".old")
	os.rename(DBG, DBG .. ".old")
	local function dbg(...)
		local t = {}
		for i = 1, select("#", ...) do t[#t + 1] = tostring((select(i, ...))) end
		local f = io.open(DBG, "ab")
		if f then
			f:write(string.format("%s  +%7.2fs  %s\r\n", os.date("%H:%M:%S"), reaper.time_precise() - T0, table.concat(t, " ")))
			f:close()
		end
	end
	local function dbgCfg()
		dbg("cfg  ici=" .. cfg.here, " autre=" .. cfg.other, " A=" .. cfg.dirA, " B=" .. cfg.dirB, " maître=" .. cfg.master)
	end
	dbg("=== Synchro ouverte sur", os.getenv("COMPUTERNAME") or "?", " Stage", STAGE_VERSION, " REAPER", reaper.GetAppVersion and reaper.GetAppVersion() or "?",
		" js_ReaScriptAPI:", reaper.JS_File_Stat and "oui" or "NON")

	local function excludedFile(name)
		local l = name:lower()
		return l:match("%.reapeaks$") or l:match("%.reapindex$") or l:match("%.rpp%-bak$")
			or l == "thumbs.db" or l == "desktop.ini" or l:match("%.bak$") or l:match("%.tmp$")
			or l:match("^_stage_synchro") or l:match("^synchro%-debug%.log")
			or l:match("%.old$") -- ancienne DLL renommée par la synchro (effacée au démarrage de REAPER)
			or l == "stage.ini" -- (05/12/2026) fusionné à part (StageCfg.Merge) : chaque PC garde ses réglages
	end
	local function excludedDir(name)
		local l = name:lower()
		return l:match("^_sauvegarde") or l == "_synchro_sauvegardes" or l == "_synchro_corbeille" or l == ".mscbackup"
			or l == "claude outputs" -- images de travail déposées par l'appli Claude : jamais synchronisées
			or l == "poubelle" -- Scripts\Poubelle, Z:\Poubelle : fichiers mis de côté, jamais synchronisés
	end

	-- date « AAAA.MM.JJ hh:mm:ss » (js_ReaScriptAPI) -> secondes
	local function toSec(t)
		if not t then return nil end
		local n = {}
		for d in tostring(t):gmatch("%d+") do n[#n + 1] = tonumber(d) end
		if #n < 6 then return nil end
		return os.time({ year = n[1], month = n[2], day = n[3], hour = n[4], min = n[5], sec = n[6] })
	end
	local function stat(path)
		local ok, size, _, mtime = reaper.JS_File_Stat(path)
		if size == nil or mtime == nil then return nil end
		return { size = size, t = toSec(mtime) or 0 }
	end
	local function showDate(t)
		if not t or t == 0 then return "" end
		return os.date("%d/%m/%y %H:%M", t)
	end
	-- le .rpp affiché d'un titre (fichier à la racine du dossier)
	local function rppFile(t)
		for _, f in ipairs(t.files or {}) do
			if f.rel:lower() == (t.rpp or ""):lower() then return f end
		end
	end
	-- explication du sens d'une flèche de fichier Settings (bulle au survol)
	-- ligne « date gauche - date droite » de la bulle, la plus récente en vert
	local function dateSegs(fa, fb)
		local ta, tb = fa and fa.t, fb and fb.t
		local ga = ta and (not tb or ta > tb + 2)
		local gb = tb and (not ta or tb > ta + 2)
		return {
			{ ta and showDate(ta) or "Absent", ga and "ok" or "text" },
			{ "  -  ", "muted" },
			{ tb and showDate(tb) or "Absent", gb and "ok" or "text" },
		}
	end
	local function fileWhy(it)
		local nL, nR = me:lower(), (cfg.otherName or "autre PC"):lower()
		local toR = (it.d == "LR") or (it.d == "--" and it.d0 == "LR")
		local src, dst = toR and nL or nR, toR and nR or nL
		local fs, fd = toR and it.a or it.b, toR and it.b or it.a
		local L = {}
		if it.d ~= "--" then
			if fs and fd and (fd.t or 0) > (fs.t or 0) + 2 then
				L[#L + 1] = "Attention : la version de " .. dst .. ", plus récente, sera écrasée"
			elseif fd and not fs then
				L[#L + 1] = "Le fichier sera effacé sur " .. dst
			end
		end
		return L, dateSegs(it.a, it.b)
	end

	-- explication du sens d'une flèche de titre (bulle au survol)
	local function titreWhy(t)
		local nA, nB = me:lower(), (cfg.dirB or ""):match("([^\\]+)\\?$") or "xchange"
		local f = rppFile(t)
		local L = {}
		if t.d ~= "--" and f and f.a and f.b and f.st ~= "=" then
			local toB = (t.d == "AB")
			if ((f.a.t or 0) > (f.b.t or 0)) ~= toB then
				L[#L + 1] = "Attention : le .rpp le plus récent (" .. (toB and nB or nA) .. ") sera écrasé"
			end
		end
		return L, dateSegs(f and f.a, f and f.b)
	end

	-- pause régulière pour garder REAPER fluide pendant l'analyse
	local budgetStart = reaper.time_precise()
	local function breathe()
		if coroutine.isyieldable() and reaper.time_precise() - budgetStart > 0.04 then
			coroutine.yield()
			budgetStart = reaper.time_precise()
		end
	end

	local function listDir(path)
		local files, dirs = {}, {}
		pcall(reaper.EnumerateFiles, path, -1)
		pcall(reaper.EnumerateSubdirectories, path, -1)
		local i = 0
		while true do
			local f = reaper.EnumerateFiles(path, i)
			if not f then break end
			files[#files + 1] = f
			i = i + 1
		end
		i = 0
		while true do
			local d = reaper.EnumerateSubdirectories(path, i)
			if not d then break end
			dirs[#dirs + 1] = d
			i = i + 1
		end
		return files, dirs
	end

	-- dossiers réseau : vérifiés en arrière-plan (comme Fichiers récents) pour ne jamais bloquer REAPER
	local NET = {} -- racine réseau (minuscules) -> true (joignable) / false
	local function netRoot(p)
		if not p or p == "" then return nil end
		local unc = p:match("^(\\\\[^\\]+\\[^\\]+)")
		if unc then return unc end
		local d = p:match("^(%a):")
		if d and d:upper() ~= "C" then return d:upper() .. ":" end
		return nil
	end
	local function dirExists(path)
		if path == "" then return false end
		local r = netRoot(path)
		if r and NET[r:lower()] ~= true then return false end
		pcall(reaper.EnumerateFiles, path, -1)
		pcall(reaper.EnumerateSubdirectories, path, -1)
		return reaper.EnumerateFiles(path, 0) ~= nil or reaper.EnumerateSubdirectories(path, 0) ~= nil
	end

	-- tous les fichiers d'un dossier (récursif) : out[rel:lower()] = {rel, size, t}
	local function scanTree(root, rel, out, skipRel, depth)
		depth = depth or 0
		if depth > 12 then return out end
		local path = join(root, rel)
		local files, dirs = listDir(path)
		for _, f in ipairs(files) do
			if not excludedFile(f) then
				local r = join(rel, f)
				local st = stat(join(root, r))
				if st then out[r:lower()] = { rel = r, size = st.size, t = st.t, p = join(root, r) } end
				breathe()
			end
		end
		for _, d in ipairs(dirs) do
			local r = join(rel, d)
			if not excludedDir(d) and not (skipRel and skipRel[r:lower()]) then
				scanTree(root, r, out, skipRel, depth + 1)
			end
		end
		return out
	end

	-- « ne rien faire » mémorisé d'une fois sur l'autre
	local skipSet = {}
	for k in (get("ignores", "")):gmatch("[^|]+") do skipSet[k] = true end
	-- le fichier _stage_synchro_ignores.txt (essai abandonné) est repris s'il existe, puis supprimé
	do
		local IGNF = StageDir() .. "_stage_synchro_ignores.txt" -- (06/12/2026) dossier de Stage, où qu'il soit
		local f = io.open(IGNF, "r")
		if f then
			for l in f:lines() do l = l:gsub("[\r\n]", "") if l ~= "" then skipSet[l] = true end end
			f:close()
			local t = {}
			for k in pairs(skipSet) do t[#t + 1] = k end
			table.sort(t)
			set("ignores", table.concat(t, "|"))
			os.remove(IGNF)
		end
	end
	local function saveSkips()
		local t = {}
		for k in pairs(skipSet) do t[#t + 1] = k end
		table.sort(t)
		set("ignores", table.concat(t, "|")) -- ExtState permanente (reaper-extstate.ini)
	end
	-- clé « I*… » : élément décoché par défaut (fichier seulement sur le PC non maître) ;
	-- on mémorise alors le fait qu'il a été COCHÉ (inverse des autres)
	local function markSkip(key, ignored)
		if not key then return end
		if key:sub(1, 2) == "I*" then skipSet[key] = (not ignored) or nil
		else skipSet[key] = ignored or nil end
	end
	local function setSkip(key, on)
		if not key then return end
		markSkip(key, on)
		saveSkips()
	end

	-- deux fichiers sont différents seulement si leur CONTENU diffère (la date ne suffit pas)
	local sameCache = {}
	local function contentEqual(pa, pb)
		local fa = io.open(pa, "rb")
		if not fa then return false end
		local fb = io.open(pb, "rb")
		if not fb then fa:close() return false end
		local eq = true
		while true do
			local ca, cb = fa:read(1048576), fb:read(1048576)
			if ca ~= cb then eq = false break end
			if not ca then break end
			breathe()
		end
		fa:close() fb:close()
		return eq
	end
	local function sameFile(a, b)
		if not (a and b) then return false end
		if a.size ~= b.size then return false end
		if math.abs((a.t or 0) - (b.t or 0)) <= 2 then return true end
		if not (a.p and b.p) then return false end
		local k = a.p .. "|" .. b.p .. "|" .. a.t .. "|" .. b.t
		local v = sameCache[k]
		if v == nil then
			local t1 = reaper.time_precise()
			v = contentEqual(a.p, b.p)
			sameCache[k] = v
			dbg("  contenu", v and "identique" or "DIFFÉRENT", string.format("(%.1f Mo, %.2fs)", a.size / 1048576, reaper.time_precise() - t1), a.p)
		end
		return v
	end

	--------------------------------------------------------------------------------------------
	-- Partie REAPER
	--------------------------------------------------------------------------------------------
	-- (06/12/2026) dossier de Stage relatif à REAPER (Scripts\Stage, Scripts\StageCC…), le même sur les deux PC
	local SREL = StageRelDir()
	local srel = SREL:lower()
	local CATS = {
		-- (05/12/2026) structure : presets dans Stage\data\Chunks ; Stage\temp jamais synchronisé
		{ id = "scripts", label = "Scripts", rel = "Scripts", rule = "master", skip = { [srel .. "\\data\\presets"] = true,
			[srel .. "\\data\\chunks"] = true, [srel .. "\\temp"] = true, [srel .. "\\chunks"] = true } },
		{ id = "chunks", label = "Presets (Player)", rel = SREL .. "\\data\\Presets", rule = "recent" },
		{ id = "presets", label = "Presets", rel = "presets", rule = "recent", restart = true },
		{ id = "effects", label = "Effets (JSFX)", rel = "Effects", rule = "master" },
		-- barres d'outils : tout reaper-menu.ini (barres et menus) + les icônes perso (Custom-*.png) ;
		-- REAPER ne relit les barres qu'au démarrage ; les actions des boutons sont enregistrées
		-- sur le PC d'arrivée après la copie (voir kbForMenus)
		{ id = "toolbars", label = "Barres d'outils", files = { "reaper-menu.ini" }, rule = "master", restart = true, menus = true },
		-- extensions (BeatFollow, ReaBeat, SWS, ReaPack, js_ReaScriptAPI…) : DLL verrouillées tant que REAPER tourne ;
		-- sur l'autre PC, l'ancienne est renommée en .old avant la copie (la nouvelle sert au prochain démarrage)
		{ id = "extensions", label = "Extensions (UserPlugins)", rel = "UserPlugins", rule = "master", restart = true, locked = true },
		-- réglages des extensions : dépôts et paquets installés de ReaPack, réglages de SWS
		{ id = "extcfg", label = "Réglages ReaPack et SWS", files = { "reapack.ini", "ReaPack\\registry.db", "S&M.ini" }, rule = "master", restart = true },
		{ id = "tbicons", label = "Icônes des barres", rel = "Data\\toolbar_icons", rule = "master",
			only = "^custom%-", skip = { ["data\\toolbar_icons\\150"] = true, ["data\\toolbar_icons\\200"] = true } },
	}

	-- Après copie de reaper-menu.ini : chaque bouton doit trouver son action sur le PC d'arrivée.
	-- Les identifiants des scripts (_RS…) et des actions perso viennent de leur chemin / de leur
	-- définition : on recopie depuis reaper-kb.ini de départ les lignes SCR / ACT qui manquent à l'arrivée.
	-- (Les cycle actions SWS, numérotées par ordre, ne sont pas reprises : signalées dans le journal.)
	local function kbForMenus(srcRoot, dstRoot)
		local function rd(path) local h = io.open(path, "rb") if not h then return nil end local c = h:read("*a") h:close() return c end
		local menu = rd(join(srcRoot, "reaper-menu.ini"))
		local skb, dkb = rd(join(srcRoot, "reaper-kb.ini")), rd(join(dstRoot, "reaper-kb.ini"))
		if not (menu and skb and dkb) then dbg("barres : reaper-kb.ini illisible, actions non vérifiées") return 0 end
		local need = {}
		for id in menu:gmatch("item_%d+=_([%w_&%-]+)") do
			need[id] = true
			if id:match("^S&M_CYCLACTION") then dbg("barres : cycle action non reprise :", id) end
		end
		local add = {}
		for line in skb:gmatch("[^\r\n]+") do
			local id = line:match("^SCR %d+ %d+ (%S+)") or line:match('^ACT %d+ %d+ "([^"]+)"')
			if id and need[id] and not dkb:find(id, 1, true) then add[#add + 1] = line need[id] = nil end
		end
		if #add > 0 then
			local nl = dkb:find("\r\n", 1, true) and "\r\n" or "\n"
			local h = io.open(join(dstRoot, "reaper-kb.ini"), "ab")
			if not h then dbg("barres : impossible d'écrire", join(dstRoot, "reaper-kb.ini")) return 0 end
			if dkb ~= "" and not dkb:match("[\r\n]$") then h:write(nl) end
			h:write(table.concat(add, nl) .. nl)
			h:close()
			for _, l in ipairs(add) do dbg("barres : action enregistrée sur l'autre PC :", l) end
		end
		return #add
	end

	local function scanCat(root, cat)
		local out = {}
		if cat.files then
			for _, f in ipairs(cat.files) do
				local st = stat(join(root, f))
				if st then out[f:lower()] = { rel = f, size = st.size, t = st.t, p = join(root, f) } end
			end
		elseif dirExists(join(root, cat.rel)) then
			-- chemins relatifs à la racine REAPER
			local skip = {}
			for k in pairs(cat.skip or {}) do skip[k] = true end
			local tmp = scanTree(root, cat.rel, {}, skip)
			for k, v in pairs(tmp) do
				-- cat.only : seuls les fichiers dont le nom correspond (ex. icônes perso « Custom-… »)
				if not cat.only or (v.rel:match("([^\\]+)$") or ""):lower():match(cat.only) then out[k] = v end
			end
		end
		return out
	end

	-- côté maître : "L" (ce PC) ou "R" (autre PC)
	local masterSide = cfg.localIsMaster and "L" or "R"

	local function buildTree(cat, items)
		local root = { dirs = {}, dirOrder = {}, files = {}, all = {} }
		local pre = cat.rel and (cat.rel:lower() .. "\\") or ""
		for _, it in ipairs(items) do
			local r = it.rel
			if pre ~= "" and r:lower():sub(1, #pre) == pre then r = r:sub(#pre + 1) end
			local node = root
			root.all[#root.all + 1] = it
			local parts = {}
			for p in r:gmatch("[^\\]+") do parts[#parts + 1] = p end
			for i = 1, #parts - 1 do
				local key = parts[i]:lower()
				if not node.dirs[key] then
					node.dirs[key] = { name = parts[i], dirs = {}, dirOrder = {}, files = {}, all = {} }
					node.dirOrder[#node.dirOrder + 1] = key
				end
				node = node.dirs[key]
				node.all[#node.all + 1] = it
			end
			node.files[#node.files + 1] = it
		end
		local function sortNode(n)
			table.sort(n.dirOrder, function(a, b) return a < b end)
			for _, k in ipairs(n.dirOrder) do sortNode(n.dirs[k]) end
		end
		sortNode(root)
		return root
	end

	local function compareReaper()
		local groups = {}
		for _, cat in ipairs(CATS) do
			local t1 = reaper.time_precise()
			local L = scanCat(cfg.here, cat)
			local R = scanCat(cfg.other, cat)
			local nL, nR = 0, 0
			for _ in pairs(L) do nL = nL + 1 end
			for _ in pairs(R) do nR = nR + 1 end
			dbg("settings", cat.id, "ici:", nL, "fichiers  autre:", nR, string.format("fichiers  (%.2fs)", reaper.time_precise() - t1))
			local items = {}
			local keys = {}
			for k in pairs(L) do keys[k] = true end
			for k in pairs(R) do keys[k] = true end
			for k in pairs(keys) do
				local a, b = L[k], R[k]
				local d
				local defOff = false
				if a and b then
					if not sameFile(a, b) then
						if cat.rule == "recent" and math.abs((a.t or 0) - (b.t or 0)) > 2 then
							d = (a.t > b.t) and "LR" or "RL"
						else
							d = (masterSide == "L") and "LR" or "RL"
						end
					end
				elseif a then
					if cat.rule == "recent" or masterSide == "L" then d = "LR"
					else d = "LR" defOff = true end -- seulement sur le PC non maître : affiché, décoché
				elseif b then
					if cat.rule == "recent" or masterSide == "R" then d = "RL"
					else d = "RL" defOff = true end
				end
				if d then
					local key = "R*" .. (a or b).rel:lower()
					local cur
					if defOff then
						key = "I*" .. key
						cur = skipSet[key] and d or "--" -- rien tant que l'utilisateur ne l'a pas coché
					else
						cur = skipSet[key] and "--" or d
					end
					items[#items + 1] = { rel = (a or b).rel, a = a, b = b, d = cur, d0 = d,
						restart = cat.restart, menus = cat.menus, locked = cat.locked, key = key, rule = cat.rule, onlySlave = defOff }
				end
			end
			table.sort(items, function(x, y) return x.rel:lower() < y.rel:lower() end)
			if #items > 0 then groups[#groups + 1] = { cat = cat, items = items, tree = buildTree(cat, items) } end
			breathe()
		end
		return groups
	end

	--------------------------------------------------------------------------------------------
	-- Partie Projets : titres de B et leurs clones dans A
	--------------------------------------------------------------------------------------------
	local function rppsOf(files)
		local r = {}
		for _, f in ipairs(files) do
			if f:lower():match("%.rpp$") then r[#r + 1] = f end
		end
		return r
	end

	-- index de A : nom de dossier (minuscules) -> liste de { path, rpps = {nom.rpp en minuscules = true} }
	local function indexA(root, rel, idx, depth)
		depth = depth or 0
		if depth > 8 then return idx end
		local path = join(root, rel)
		local files, dirs = listDir(path)
		if rel ~= "" then
			local rp = rppsOf(files)
			if #rp > 0 then
				local set = {}
				for _, f in ipairs(rp) do set[f:lower()] = true end
				local name = rel:match("([^\\]+)$"):lower()
				idx[name] = idx[name] or {}
				table.insert(idx[name], { rel = rel, rpps = set })
			end
		end
		breathe()
		for _, d in ipairs(dirs) do
			if not excludedDir(d) then indexA(root, join(rel, d), idx, depth + 1) end
		end
		return idx
	end

	local function compareProjects()
		local titres = {}
		if cfg.dirA == "" or cfg.dirB == "" then return titres, "Dossiers A et B à choisir dans les réglages" end
		if not dirExists(cfg.dirB) then return titres, "Dossier B injoignable : " .. cfg.dirB end
		if not dirExists(cfg.dirA) then return titres, "Dossier A introuvable : " .. cfg.dirA end
		local t1 = reaper.time_precise()
		local idx = indexA(cfg.dirA, "", {})
		dbg(string.format("index de A terminé (%.2fs)", reaper.time_precise() - t1))
		local _, dirsB = listDir(cfg.dirB)
		table.sort(dirsB, function(x, y) return x:lower() < y:lower() end)
		for _, name in ipairs(dirsB) do
			if not excludedDir(name) then
				local filesB = listDir(join(cfg.dirB, name))
				local rp = rppsOf(filesB)
				if #rp > 0 then
					-- clone : même nom de dossier ET même .rpp
					local relA
					for _, c in ipairs(idx[name:lower()] or {}) do
						for _, f in ipairs(rp) do
							if c.rpps[f:lower()] then relA = c.rel break end
						end
						if relA then break end
					end
					local isNew = (relA == nil)
					relA = relA or name -- nouveau titre : copié à la racine de A
					dbg("titre", name, "| rpp:", rp[1], "| clone A:", isNew and "(nouveau)" or relA)
					local A = isNew and {} or scanTree(join(cfg.dirA, relA), "", {})
					local B = scanTree(join(cfg.dirB, name), "", {})
					local files, keys = {}, {}
					for k in pairs(A) do keys[k] = true end
					for k in pairs(B) do keys[k] = true end
					local bNewer, diff = false, false
					for k in pairs(keys) do
						local a, b = A[k], B[k]
						local st = "="
						if a and b then
							if not sameFile(a, b) then
								diff = true
								if (b.t or 0) > (a.t or 0) + 2 then st = "B" bNewer = true
								elseif (a.t or 0) > (b.t or 0) + 2 then st = "A"
								else st = "B" bNewer = true end
							end
						elseif b then st = "B" diff = true bNewer = true
						else st = "A" diff = true end
						files[#files + 1] = { rel = (a or b).rel, a = a, b = b, st = st }
					end
					table.sort(files, function(x, y) return x.rel:lower() < y.rel:lower() end)
					local d = (not diff) and "=" or (bNewer and "BA" or "AB")
					local shown = rp[1]
					for _, f in ipairs(rp) do if f:lower() == (name .. ".rpp"):lower() then shown = f end end
					local key = "T*" .. name:lower() .. "*" .. shown:lower()
					titres[#titres + 1] = { name = name, rpp = shown, relA = relA, isNew = isNew,
						files = files, d = (d ~= "=" and skipSet[key]) and "--" or d, d0 = d, key = key }
				end
			end
		end
		return titres
	end

	--------------------------------------------------------------------------------------------
	-- Analyse (en tâche de fond, sans bloquer REAPER)
	--------------------------------------------------------------------------------------------
	local runScan
	local checkAccess -- défini plus bas (état lecture/écriture des 4 dossiers)
	-- un dossier est-il joignable ? local : vérifié tout de suite ; réseau : résultat du .bat (nil = en cours)
	local function pathOk(p)
		if not p or p == "" then return false end
		local r = netRoot(p)
		if r then return NET[r:lower()] end
		return S.localOk and S.localOk[p]
	end
	-- après la vérification : si l'un des deux PC est injoignable, on n'analyse rien (aucune commande)
	local function afterNet()
		local off = {}
		if not pathOk(cfg.here) or (cfg.dirA ~= "" and not pathOk(cfg.dirA)) then off[#off + 1] = me:lower() end
		if not pathOk(cfg.other) or (cfg.dirB ~= "" and not pathOk(cfg.dirB)) then off[#off + 1] = cfg.otherName:lower() end
		if #off > 0 then
			S.offline = table.concat(off, " et ")
			S.groups, S.titres, S.projMsg = {}, {}, nil
			S.otherOk, S.bOk = pathOk(cfg.other) == true, pathOk(cfg.dirB) == true
			S.status = S.offline .. " injoignable : synchro impossible"
			dbg("hors ligne :", S.offline, "-> pas d'analyse")
			checkAccess()
			return
		end
		runScan()
	end
	local function startScan()
		loadCfg()
		S.offline = nil
		S.localOk = {}
		for _, p in ipairs({ cfg.here, cfg.other, cfg.dirA, cfg.dirB }) do
			if p ~= "" and not netRoot(p) then S.localOk[p] = dirExists(p) end
		end
		-- d'abord : quels dossiers réseau répondent ? (petit .bat en arrière-plan, sans bloquer)
		local roots, seen = {}, {}
		for _, p in ipairs({ cfg.here, cfg.other, cfg.dirA, cfg.dirB }) do
			local r = netRoot(p)
			if r and not seen[r:lower()] then seen[r:lower()] = true roots[#roots + 1] = r end
		end
		S.groups, S.titres, S.projMsg, S.otherOk, S.bOk = nil, nil, nil, nil, nil
		if #roots == 0 then afterNet() return end
		local tmp = StageTempDir() -- (05/12/2026) dossier temp de Stage
		local id = string.format("%d", math.floor(reaper.time_precise() * 1000))
		local bat, out = join(tmp, "Stage_synchro_net_" .. id .. ".bat"), join(tmp, "Stage_synchro_net_" .. id .. ".txt")
		local L = { "@echo off", "chcp 65001 >nul", 'type nul > "' .. out .. '"' }
		-- 1) chaque PC (\\\\NOM) : connexion au partage de fichiers (port 445), 1,5 s maximum ;
		--    s'il ne répond pas, ses partages ne sont PAS interrogés (Windows bloquerait ~20 s)
		-- 2) puis chaque partage du PC qui répond
		local hosts, hostOf = {}, {}
		for i, r in ipairs(roots) do
			local host = r:match("^\\\\([^\\]+)")
			if host then
				if not hostOf[host:lower()] then hosts[#hosts + 1] = host hostOf[host:lower()] = {} end
				table.insert(hostOf[host:lower()], i)
			else
				L[#L + 1] = 'if exist "' .. r .. '\\" (echo S' .. i .. ')>>"' .. out .. '"'
			end
		end
		for k, host in ipairs(hosts) do
			-- IPv4 d'abord : le nom peut se résoudre en adresses IPv6 (temporaires) qui ne répondent pas sur 445
			-- (cas pcgame2 vu depuis galaxypro) ; on essaie au plus 3 adresses, 1,5 s chacune
			L[#L + 1] = 'powershell -NoProfile -NonInteractive -Command "try { $a = [Net.Dns]::GetHostAddresses(\'' .. host
				.. '\') | Sort-Object { $_.AddressFamily -ne \'InterNetwork\' } | Select-Object -First 3; '
				.. 'foreach ($ip in $a) { $c = New-Object Net.Sockets.TcpClient($ip.AddressFamily); '
				.. 'if ($c.ConnectAsync($ip, 445).Wait(1500)) { exit 0 }; $c.Close() }; exit 1 } catch { exit 1 }" >nul 2>&1'
			L[#L + 1] = 'if errorlevel 1 ((echo H' .. k .. ' ko)>>"' .. out .. '" & goto saute' .. k .. ')'
			L[#L + 1] = '(echo H' .. k .. ' ok)>>"' .. out .. '"'
			for _, i in ipairs(hostOf[host:lower()]) do
				L[#L + 1] = 'if exist "' .. roots[i] .. '\\" (echo S' .. i .. ')>>"' .. out .. '"'
			end
			L[#L + 1] = ':saute' .. k
		end
		S.netHosts = hosts
		L[#L + 1] = '(echo fin)>>"' .. out .. '"'
		local h = io.open(bat, "wb")
		if not h then for _, r in ipairs(roots) do NET[r:lower()] = false end afterNet() return end
		h:write(table.concat(L, "\r\n") .. "\r\n")
		h:close()
		S.net = { roots = roots, bat = bat, out = out, t0 = reaper.time_precise(), last = 0 }
		S.status = "Vérification du réseau…"
		dbg("vérification réseau :", table.concat(roots, "  "))
		RunHidden(bat)
	end
	local function stepNet()
		local nc = S.net
		if not nc then return end
		local now = reaper.time_precise()
		if now - nc.last < 0.25 then return end
		nc.last = now
		local h = io.open(nc.out, "rb")
		if not h then return end
		local c = h:read("*a") or ""
		h:close()
		if not c:find("fin") then return end
		S.net = nil
		for _, r in ipairs(nc.roots) do NET[r:lower()] = false end
		for n in c:gmatch("S(%d+)") do
			local r = nc.roots[tonumber(n)]
			if r then NET[r:lower()] = true end
		end
		for k, st in c:gmatch("H(%d+) (%a+)") do
			dbg(string.format("  PC %s : %s", (S.netHosts or {})[tonumber(k)] or "?", st == "ok" and "répond" or "NE RÉPOND PAS (partages non interrogés)"))
		end
		for _, r in ipairs(nc.roots) do dbg(string.format("  %s : %s (%.1fs)", r, NET[r:lower()] and "joignable" or "INJOIGNABLE", now - nc.t0)) end
		os.remove(nc.bat) os.remove(nc.out)
		afterNet()
	end

	runScan = function()
		masterSide = cfg.localIsMaster and "L" or "R"
		S.groups, S.titres, S.projMsg, S.otherOk = nil, nil, nil, nil
		sameCache = {}
		S.status = "Analyse en cours…"
		dbg("--- analyse")
		dbgCfg()
		S.scan = coroutine.create(function()
			local ok, err = xpcall(function()
				S.otherOk = dirExists(cfg.other)
				dbg("autre REAPER joignable :", S.otherOk)
				if S.otherOk then S.groups = compareReaper() else S.groups = {} end
				S.bOk = cfg.dirB ~= "" and dirExists(cfg.dirB)
				dbg("B joignable :", S.bOk)
				S.ledL = { here = dirExists(cfg.here), a = cfg.dirA ~= "" and dirExists(cfg.dirA) }
				S.titres, S.projMsg = compareProjects()
				checkAccess()
				dbg("analyse terminée", S.projMsg or "")
			end, debug.traceback)
			if not ok then
				dbg("ERREUR pendant l'analyse :", err)
				S.groups = S.groups or {}
				S.titres = S.titres or {}
				S.projMsg = "Erreur d'analyse (voir Synchro-debug.log)"
			end
		end)
	end

	local function stepScan()
		if not S.scan then return end
		budgetStart = reaper.time_precise()
		local ok, err = coroutine.resume(S.scan)
		if not ok then
			S.scan = nil
			S.status = "Erreur d'analyse : " .. tostring(err)
			dbg("ERREUR coroutine :", err)
			return
		end
		if coroutine.status(S.scan) == "dead" then
			S.scan = nil
			local n = 0
			for _, g in ipairs(S.groups or {}) do for _, it in ipairs(g.items) do if it.d ~= "--" then n = n + 1 end end end
			local t = 0
			for _, x in ipairs(S.titres or {}) do if x.d ~= "=" and x.d ~= "--" then t = t + 1 end end
			if not S.otherOk then
				S.status = cfg.otherName .. " injoignable (" .. cfg.other .. ")"
			elseif n + t == 0 then
				S.status = "Tout est à jour"
			else
				S.status = n .. " fichier(s) de settings et " .. t .. " titre(s) à synchroniser"
			end
		end
	end

	--------------------------------------------------------------------------------------------
	-- Copie : génération d'un .bat (robocopy), sans sauvegarde ni confirmation
	--------------------------------------------------------------------------------------------
	local function canWrite(root)
		local p = join(root, "_stage_synchro_test.tmp")
		local f = io.open(p, "wb")
		if not f then return false end
		f:write("ok")
		f:close()
		os.remove(p)
		return true
	end

	local function q(s) return '"' .. s:gsub("%%", "%%%%") .. '"' end

	-- only : (facultatif) ensemble des éléments à copier (synchro partielle) ; label : ce qui est copié
	-- (05/12/2026) Stage.ini : jamais copié en bloc ; le principal transmet seulement les réglages communs
	-- [Reglages] (StageCfg.Merge) ; seulement si l'autre PC répond
	local function mergeStageIni()
		if not S.otherOk or cfg.other == "" then return end
		local here = StageIni.Path()
		local there = cfg.other .. "\\" .. StageRelDir() .. "\\Stage.ini" -- (06/12/2026)
		local srcP, dstP, srcPC = here, there, me
		if not cfg.localIsMaster then srcP, dstP, srcPC = there, here, cfg.master end
		local fs = io.open(srcP, "rb")
		if not fs then return end
		local srcT = fs:read("*a") fs:close()
		local fd = io.open(dstP, "rb")
		local dstT = ""
		if fd then dstT = fd:read("*a") fd:close() end
		local merged = StageCfg.Merge(srcT, dstT, srcPC)
		if merged ~= dstT then
			local fw = io.open(dstP, "wb")
			if fw then fw:write(merged) fw:close() dbg("Stage.ini fusionné vers", dstP) end
		end
	end
	local function runSync(only, label)
		if S.busy or S.scan then return end
		pcall(mergeStageIni)
		-- liste des copies : { srcRoot, dstRoot, rel(src), relDst, restartLocal }
		local jobs = {}
		for _, g in ipairs(S.groups or {}) do
			for _, it in ipairs(g.items) do
				if only and not only[it] then
					-- synchro partielle : pas dans la sélection
				elseif it.d == "LR" and not it.a and it.b then
					-- le côté choisi (pcgame2) n'a pas ce fichier : on l'efface sur l'autre PC
					jobs[#jobs + 1] = { del = true, src = cfg.other, dst = cfg.other, rel = it.rel, relD = it.rel }
				elseif it.d == "RL" and not it.b and it.a then
					-- le côté choisi (l'autre PC) n'a pas ce fichier : on l'efface sur ce PC
					jobs[#jobs + 1] = { del = true, src = cfg.here, dst = cfg.here, rel = it.rel, relD = it.rel, restart = it.restart }
				elseif it.d == "LR" then
					jobs[#jobs + 1] = { src = cfg.here, dst = cfg.other, rel = it.rel, relD = it.rel, exists = it.b ~= nil,
						menus = it.menus, locked = it.locked }
				elseif it.d == "RL" then
					jobs[#jobs + 1] = { src = cfg.other, dst = cfg.here, rel = it.rel, relD = it.rel, exists = it.a ~= nil,
						restart = it.restart, menus = it.menus, locked = it.locked }
				end
			end
		end
		for _, t in ipairs(S.titres or {}) do
			if (t.d == "AB" or t.d == "BA") and (not only or only[t]) then
				local srcRoot = (t.d == "AB") and join(cfg.dirA, t.relA) or join(cfg.dirB, t.name)
				local dstRoot = (t.d == "AB") and join(cfg.dirB, t.name) or join(cfg.dirA, t.relA)
				local bakRoot = (t.d == "AB") and cfg.dirB or cfg.dirA
				local bakPrefix = (t.d == "AB") and t.name or t.relA
				for _, f in ipairs(t.files) do
					-- (pas de « x and y or z » : faux quand y est nil, le fichier était comparé à lui-même)
					local srcF, dstF
					if t.d == "AB" then srcF, dstF = f.a, f.b else srcF, dstF = f.b, f.a end
					if srcF and not sameFile(srcF, dstF) then
						jobs[#jobs + 1] = { src = srcRoot, dst = dstRoot, rel = f.rel, relD = f.rel, exists = dstF ~= nil,
							bakRoot = bakRoot, bakRel = join(bakPrefix, f.rel) }
					elseif t.d == "BA" and t.d0 ~= "BA" and f.a and not f.b then
						-- sens choisi à la main vers pcgame2 : galaxypro a raison, le fichier seulement dans A est effacé
						jobs[#jobs + 1] = { del = true, src = dstRoot, dst = dstRoot, rel = f.rel, relD = f.rel }
					elseif t.d == "AB" and f.b and not f.a then
						-- pcgame2 a raison : un fichier présent seulement sur galaxypro est effacé
						jobs[#jobs + 1] = { del = true, src = dstRoot, dst = dstRoot, rel = f.rel, relD = f.rel }
					end
				end
			end
		end
		if #jobs == 0 then
			S.status = "Rien à copier"
			return
		end

		-- la synchro ne démarre que si les dossiers réseau concernés sont accessibles
		local net, netList = {}, {}
		for _, j in ipairs(jobs) do
			for _, p in ipairs({ j.src, j.dst }) do
				if p == cfg.other then net[cfg.other] = true end
				if cfg.dirB ~= "" and p:sub(1, #cfg.dirB) == cfg.dirB then net[cfg.dirB] = true end
			end
		end
		local down = {}
		for p in pairs(net) do
			netList[#netList + 1] = p
			if not dirExists(p) then down[#down + 1] = p end
		end
		if #down > 0 then
			S.status = "Réseau inaccessible : synchro non lancée"
			reaper.ShowMessageBox("Dossier réseau inaccessible :\n\n" .. table.concat(down, "\n")
				.. "\n\nLa synchro n'est pas lancée.", TITLE, 0)
			return
		end

		-- dossiers de destination accessibles en écriture ?
		local roots, bad = {}, {}
		for _, j in ipairs(jobs) do roots[j.dst] = true end
		local checked = {}
		for _, j in ipairs(jobs) do
			local top = j.dst
			if top:sub(1, #cfg.dirA) == cfg.dirA and cfg.dirA ~= "" then top = cfg.dirA end
			if top:sub(1, #cfg.dirB) == cfg.dirB and cfg.dirB ~= "" then top = cfg.dirB end
			if checked[top] == nil then checked[top] = canWrite(top) end
			if not checked[top] then bad[top] = true end
		end
		local badList = {}
		for k in pairs(bad) do badList[#badList + 1] = k end
		if #badList > 0 then
			local r = reaper.ShowMessageBox("Impossible d'écrire dans :\n\n" .. table.concat(badList, "\n")
				.. "\n\n(partage réseau en lecture seule ?)\n\nContinuer sans ces copies ?", TITLE, 4)
			if r ~= 6 then return end
			local keep = {}
			for _, j in ipairs(jobs) do
				local isBad = false
				for _, b in ipairs(badList) do if j.dst:sub(1, #b) == b then isBad = true end end
				if not isBad then keep[#keep + 1] = j end
			end
			jobs = keep
			if #jobs == 0 then S.status = "Rien n'a été copié" return end
		end

		-- des fichiers vont être effacés : confirmation (sinon synchro directe, sans question)
		local dels = {}
		for _, j in ipairs(jobs) do if j.del then dels[#dels + 1] = j end end
		if #dels > 0 then
			local lines = {}
			for k, j in ipairs(dels) do
				if k > 12 then lines[#lines + 1] = "   … et " .. (#dels - 12) .. " autre(s)" break end
				local onNet = netRoot(j.dst) ~= nil
				lines[#lines + 1] = "   " .. j.relD .. (onNet and ("   (" .. cfg.otherName:lower() .. ", définitif)") or ("   (" .. me:lower() .. ", corbeille)"))
			end
			local msg = #dels .. " fichier" .. (#dels > 1 and "s vont être effacés" or " va être effacé") .. " :\n\n"
				.. table.concat(lines, "\n")
				.. "\n\nSur " .. me:lower() .. " ils vont dans la corbeille Windows ; sur " .. cfg.otherName:lower()
				.. " (réseau) l'effacement est définitif."
				.. ((#jobs > #dels) and ("\n\n" .. (#jobs - #dels) .. " fichier(s) seront aussi copiés.") or "")
				.. "\n\nContinuer ?"
			if reaper.ShowMessageBox(msg, TITLE, 1) ~= 1 then
				S.status = "Synchro annulée"
				dbg("synchro annulée (effacements refusés)")
				return
			end
		end

		local needRestart = false
		for _, j in ipairs(jobs) do if j.restart then needRestart = true end end

		-- synchro directe, sans confirmation ; on ne prévient que si REAPER doit se fermer
		if needRestart then
			if reaper.ShowMessageBox("Des presets ou réglages de ce PC vont être remplacés :\nREAPER va se fermer puis redémarrer tout seul.\n\nContinuer ?", TITLE, 1) ~= 1 then return end
		end

		local tmp = StageTempDir() -- (05/12/2026) dossier temp de Stage
		-- fichiers des synchros précédentes (autre jour) : effacés
		do
			local today, k = os.date("%Y%m%d"), 0
			while true do
				local fn = reaper.EnumerateFiles(tmp, k)
				if not fn then break end
				local dday = fn:match("^Stage_synchro_(%d%d%d%d%d%d%d%d)%-")
				if dday and dday < today and os.remove(tmp .. "\\" .. fn) then else k = k + 1 end
			end
		end
		local id = os.date("%Y%m%d-%H%M%S")
		local bat = join(tmp, "Stage_synchro_" .. id .. ".bat")
		S.rlog = join(tmp, "Stage_synchro_" .. id .. ".robocopy.log")
		dbg("--- synchro lancée :", #jobs, "copie(s)  redémarrage:", needRestart, " bat:", bat)
		for k, j in ipairs(jobs) do
			if j.del then dbg(string.format("  job %d  EFFACER (corbeille Windows) %s", k, join(j.dst, j.relD)))
			else dbg(string.format("  job %d  %s  ->  %s", k, join(j.src, j.rel), join(j.dst, j.relD))) end
		end
		S.log = join(tmp, "Stage_synchro_" .. id .. ".log")
		S.done = join(tmp, "Stage_synchro_" .. id .. ".fin")
		S.prog = join(tmp, "Stage_synchro_" .. id .. ".prog")
		S.total = #jobs
		local L = { "@echo off", "chcp 65001 >nul", "echo %time%  bat : début (" .. #jobs .. " copies)>> " .. q(DBG),
			"type nul > " .. q(S.log), "type nul > " .. q(S.prog) }
		if needRestart then
			L[#L + 1] = "set /a n=0"
			L[#L + 1] = ":attente"
			L[#L + 1] = 'tasklist /FI "IMAGENAME eq reaper.exe" 2>nul | find /I "reaper.exe" >nul'
			L[#L + 1] = "if errorlevel 1 goto copie"
			L[#L + 1] = "set /a n+=1"
			L[#L + 1] = "if %n% GEQ 600 goto trop"
			L[#L + 1] = "timeout /t 1 /nobreak >nul"
			L[#L + 1] = "goto attente"
			L[#L + 1] = ":trop"
			L[#L + 1] = "echo ERREUR : REAPER ne s'est pas ferme, rien n'a ete copie>> " .. q(S.log)
			L[#L + 1] = "goto fin"
			L[#L + 1] = ":copie"
		end
		-- au moment de copier, le réseau doit toujours être là ; sinon rien n'est copié
		for _, p in ipairs(netList) do
			L[#L + 1] = "if not exist " .. q(p .. "\\") .. " (echo ERREUR : " .. p
				.. " inaccessible, rien n'a ete copie>> " .. q(S.log) .. " & goto fin)"
		end
		for _, j in ipairs(jobs) do
			if j.del then
				-- effacement : vers la corbeille Windows (sur un partage réseau, Windows l'efface directement)
				local target = join(j.dst, j.relD)
				local ps = target:gsub("'", "''"):gsub("%%", "%%%%")
				L[#L + 1] = "if exist " .. q(target) .. ' powershell -NoProfile -NonInteractive -Command "Add-Type -AssemblyName Microsoft.VisualBasic; '
					.. "[Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile('" .. ps .. "','OnlyErrorDialogs','SendToRecycleBin')" .. '" >nul 2>&1'
				L[#L + 1] = "if exist " .. q(target) .. " echo ERREUR (effacement) : " .. q(target) .. ">> " .. q(S.log)
				L[#L + 1] = "echo .>> " .. q(S.prog)
			else
			local src = join(j.src, j.rel)
			local dst = join(j.dst, j.relD)
			local srcDir, name = src:match("^(.*)\\([^\\]+)$")
			local dstDir = dst:match("^(.*)\\[^\\]+$")
			if j.locked then
				-- DLL peut-être chargée par REAPER sur le PC d'arrivée : Windows permet de la renommer,
				-- pas de l'écraser ; la nouvelle sera prise au prochain démarrage de REAPER
				L[#L + 1] = "if exist " .. q(dst) .. " (del /f /q " .. q(dst .. ".old") .. " >nul 2>&1 & ren " .. q(dst) .. " " .. q(name .. ".old") .. " >nul 2>&1)"
			end
			L[#L + 1] = "robocopy " .. q(srcDir) .. " " .. q(dstDir) .. " " .. q(name)
				.. " /COPY:DAT /R:1 /W:1 /NP /LOG+:" .. q(S.rlog) .. " >nul"
			if j.locked then
				L[#L + 1] = "if errorlevel 8 echo ERREUR : " .. q(dst) .. " verrouillee (fermer REAPER sur le PC d arrivee puis relancer la synchro)>> " .. q(S.log)
			else
			L[#L + 1] = "if errorlevel 8 echo ERREUR (robocopy %errorlevel%) : " .. q(dst) .. ">> " .. q(S.log)
			end
			L[#L + 1] = "echo .>> " .. q(S.prog)
			end
		end
		L[#L + 1] = ":fin"
		L[#L + 1] = "echo %time%  bat : fin des copies>> " .. q(DBG)
		L[#L + 1] = "type " .. q(S.log) .. ">> " .. q(DBG) .. " 2>nul"
		L[#L + 1] = "echo fin> " .. q(S.done)
		if needRestart then
			L[#L + 1] = "start \"\" " .. q(join(reaper.GetExePath(), "reaper.exe"))
		end
		local h = io.open(bat, "wb")
		if not h then S.status = "Impossible de créer " .. bat return end
		h:write(table.concat(L, "\r\n") .. "\r\n")
		h:close()

		-- barres d'outils : actions des boutons à enregistrer sur le PC d'arrivée
		S.kbAfter = nil
		for _, j in ipairs(jobs) do
			if j.menus and not j.del then
				if j.dst == cfg.here then
					kbForMenus(cfg.other, cfg.here) -- vers ce PC : avant la fermeture de REAPER
				else
					S.kbAfter = { src = j.src, dst = j.dst } -- vers l'autre PC : après la copie
				end
			end
		end

		S.busy = true
		S.status = "Copie en cours…"
		RunHidden(bat)
		if needRestart then
			reaper.Main_OnCommand(40004, 0) -- Fichier : quitter REAPER (demande d'enregistrer le projet)
		end
	end

	local function pollSync()
		if not S.busy then return end
		local now = reaper.time_precise()
		if S.lastPoll and now - S.lastPoll < 0.3 then return end
		S.lastPoll = now
		local p = io.open(S.prog, "rb")
		local count = 0
		if p then local c = p:read("*a") or "" p:close() for _ in c:gmatch("%.") do count = count + 1 end end
		local d = io.open(S.done, "rb")
		if not d then
			S.status = "Copie en cours… " .. count .. " / " .. (S.total or 0)
			return
		end
		d:close()
		dbg("copie terminée :", count, "/", S.total or 0)
		local errs = {}
		local l = io.open(S.log, "rb")
		if l then for line in (l:read("*a") or ""):gmatch("[^\r\n]+") do errs[#errs + 1] = line end l:close() end
		S.busy = false
		for _, e in ipairs(errs) do dbg("  ", e) end
		if S.kbAfter then
			kbForMenus(S.kbAfter.src, S.kbAfter.dst)
			S.kbAfter = nil
		end
		if S.rlog then
			local r = io.open(S.rlog, "rb")
			if r then
				for line in (r:read("*a") or ""):gmatch("[^\r\n]+") do
					if line:match("ERR") or line:match("ERREUR") or line:match("chou") then dbg("  robocopy:", line) end
				end
				r:close()
			end
			dbg("  journal robocopy complet :", S.rlog)
		end
		if #errs > 0 then
			S.status = #errs .. " erreur(s) de copie"
			reaper.ShowMessageBox(table.concat(errs, "\n"), TITLE .. " : erreurs", 0)
		else
			S.status = "Synchro terminée (" .. count .. " fichier(s))"
		end
		os.remove(S.done) os.remove(S.prog)
		startScan()
	end

	--------------------------------------------------------------------------------------------
	-- Réglages (bouton ⚙)
	--------------------------------------------------------------------------------------------
	local Z -- taille (défini plus bas)
	-- taille affichée : 100 % = échelle 1.2 ; réglable de 80 % à 120 %
	local ZBASE, DMIN, DMAX = 1.2, 0.8, 1.2
	local D = math.max(DMIN, math.min(DMAX, tonumber(get("taille", "")) or 1))
	local function browse(caption, current)
		-- fenêtre Windows moderne, ouverte directement DANS le dossier actuel :
		-- on y navigue puis « Enregistrer » choisit le dossier affiché
		if reaper.JS_Dialog_BrowseForSaveFile then
			local r, f = reaper.JS_Dialog_BrowseForSaveFile(caption .. "  (ouvrez le dossier voulu puis cliquez Enregistrer)",
				current or "", "Choisir ce dossier", "Dossier\0*.*\0\0")
			if r == 1 and f and f ~= "" then
				local dir = clean(f):match("^(.*)\\[^\\]*$")
				if dir and dir ~= "" then return dir end
			end
			return nil
		end
		if reaper.JS_Dialog_BrowseForFolder then
			local r, f = reaper.JS_Dialog_BrowseForFolder(caption, current)
			if r == 1 and f and f ~= "" then return clean(f) end
			return nil
		end
		local ok, v = reaper.GetUserInputs(TITLE, 1, caption .. ",extrawidth=260", current)
		if ok and v ~= "" then return clean(v) end
	end

	-- accès à un dossier : "rw" (lecture/écriture), "r" (lecture seule) ou "no" (inaccessible)
	local function access(path)
		if not path or path == "" then return "no" end
		if canWrite(path) then return "rw" end
		pcall(reaper.EnumerateFiles, path, -1)
		pcall(reaper.EnumerateSubdirectories, path, -1)
		if reaper.EnumerateFiles(path, 0) or reaper.EnumerateSubdirectories(path, 0) then return "r" end
		return "no"
	end
	-- explications pour autoriser la lecture / écriture
	local function accessHelp(path, a)
		local host, share = path:match("^\\\\([^\\]+)\\([^\\]+)")
		if host then
			local sub = path:sub(#host + #share + 4)
			local where = {
				"PC : " .. host .. "    partage : « " .. share .. " »" .. (sub ~= "" and ("    sous-dossier : " .. sub) or ""),
				"Le dossier réel sur " .. host .. " n'est pas lisible d'ici. Pour le voir, sur " .. host .. " :",
				"touche Windows > cmd > taper  net share  (la ligne « " .. share .. " » donne son chemin).",
			}
			local t
			if a == "r" then
				t = {
					"Partage en lecture seule.",
					where[1], where[2], where[3],
					"Puis, sur " .. host .. ", clic droit sur ce dossier > Propriétés :",
					"1. Onglet Partage > Partage avancé > Autorisations :",
					"   « Tout le monde » (ou ton compte) > cocher « Modifier » > OK.",
					"2. Onglet Sécurité > Modifier : même compte > cocher « Modification » > OK.",
					"Ensuite, rouvrir les Réglages pour revérifier.",
				}
			else
				t = {
					"Dossier réseau inaccessible.",
					where[1],
					"1. " .. host .. " est allumé, réveillé et sur le même réseau.",
					"2. Sur " .. host .. ", le partage « " .. share .. " » existe (cmd >  net share ).",
					"3. Sur ce PC, ouvrir " .. path .. " dans l'Explorateur (identifiants si demandés).",
					"4. Si " .. host .. " n'apparaît pas : Paramètres > Réseau > profil « Privé »,",
					"   découverte du réseau et partage de fichiers activés (sur les deux PC).",
				}
			end
			return t
		end
		if a == "r" then
			return {
				"Dossier en lecture seule sur ce PC (" .. me:lower() .. ") :",
				path,
				"1. Explorateur : clic droit sur ce dossier > Propriétés.",
				"2. Onglet Général : décocher « Lecture seule » > Appliquer.",
				"3. Onglet Sécurité > Modifier : ton compte, cocher « Modification » > OK.",
				"4. S'il est dans OneDrive : vérifier qu'il est bien synchronisé.",
			}
		end
		return {
			"Dossier introuvable ou vide sur ce PC (" .. me:lower() .. ") :",
			path,
			"Vérifier qu'il existe (et contient au moins un fichier),",
			"ou en choisir un autre en cliquant sur ce bouton.",
		}
	end

	S.acc = {}
	-- état lecture/écriture, calculé pendant l'analyse (jamais au dépliage des réglages)
	-- un dossier injoignable n'est pas touché (sinon Windows bloque de longues secondes)
	checkAccess = function()
		local acc = {}
		for _, p in ipairs({ cfg.here, cfg.other, cfg.dirA, cfg.dirB }) do
			if p ~= "" and not acc[p] then
				if pathOk(p) then acc[p] = access(p) else acc[p] = "no" end
				breathe()
			end
		end
		S.acc = acc
	end

	-- choisir un dossier (bouton du panneau Réglages) : ouvre directement « Parcourir »,
	-- puis vérifie que le dossier est bien en lecture/écriture
	local function chooseDir(key, caption, current)
		local v = browse(caption, current)
		while v do
			local r = netRoot(v)
			if r then NET[r:lower()] = true end
			local a = access(v)
			if a == "rw" then break end
			local why = (a == "r") and "est en LECTURE SEULE (partage réseau ?)" or "est inaccessible ou vide"
			local r = reaper.ShowMessageBox("Le dossier\n\n" .. v .. "\n\n" .. why
				.. ".\nLa synchro ne pourra pas y écrire.\n\nOui : choisir un autre dossier\nNon : garder quand même ce dossier\nAnnuler : ne rien changer", TITLE, 3)
			if r == 6 then v = browse(caption, v)
			elseif r == 7 then break
			else v = nil end
		end
		if v and v ~= current then
			set(key, v)
			loadCfg()
			S.acc[v] = access(v)
			startScan()
		end
	end

	-- taille de la fenêtre (Ctrl + molette)
	local function setZoomTo(nd)
		nd = math.max(DMIN, math.min(DMAX, math.floor(nd * 20 + 0.5) / 20))
		local nz = ZBASE * nd
		if math.abs(nz - Z) < 0.001 then return end
		D = nd
		set("taille", tostring(D))
		local old = Z
		Z = nz
		if reaper.JS_Window_Find and reaper.JS_Window_SetPosition then
			local hwnd = reaper.JS_Window_Find(TITLE, true)
			if hwnd then
				local ok, l, t, r, b = reaper.JS_Window_GetRect(hwnd)
				if ok and l and t and r and b then reaper.JS_Window_SetPosition(hwnd, l, t, math.floor((r - l) * Z / old), math.floor((b - t) * Z / old)) end
			end
		end
	end
	local function setZoom(step) setZoomTo(D + step * 0.05) end

	--------------------------------------------------------------------------------------------
	-- Dessin (style de la maquette : bleu nuit, cases surlignées, grosse flèche bleue)
	--------------------------------------------------------------------------------------------
	local function hexc(h)
		return { tonumber(h:sub(1, 2), 16) / 255, tonumber(h:sub(3, 4), 16) / 255, tonumber(h:sub(5, 6), 16) / 255, 1 }
	end
	local K = {
		bg = hexc("102538"), bar = hexc("16324d"), card = hexc("1b3b5a"), card2 = hexc("214566"),
		sub = hexc("0b1c2b"), line = hexc("1b3b5a"), text = hexc("e8f2fa"), muted = hexc("a3bfd6"),
		dim = hexc("6f8ea9"), ok = hexc("46d19a"), okFill = hexc("14402d"), amber = hexc("f2b441"),
		amberFill = hexc("3a2f12"), arrow = hexc("5cc3f2"), red = hexc("e5392b"), white = { 1, 1, 1, 1 },
		newLine = hexc("5cc3f2"),
	}
	-- couleurs du thème Stage choisi (menu Thème) ; recalculées à chaque image
	local function refreshK()
		local C = Theme and Theme.C
		if not (C and C.bg and C.text) then return end
		local m = Theme.mix
		local dark = C.dark
		local black, white = { 0, 0, 0, 1 }, { 1, 1, 1, 1 }
		K.bg, K.text, K.muted, K.dim = C.bg, C.text, C.muted, C.dim
		K.bar = C.bg2 or C.panel
		K.card = C.panel
		K.card2 = C.panel2 or C.hover
		K.line = C.line or C.panel
		K.sub = dark and m(C.bg, black, 0.3) or m(C.bg, C.text, 0.06)
		K.ok = C.ok
		K.okFill = dark and m(C.bg, C.ok, 0.22) or m(white, C.ok, 0.16)
		K.amber = C.amber
		K.amberFill = dark and m(C.bg, C.amber, 0.2) or m(white, C.amber, 0.2)
		K.arrow = dark and m(C.blue, white, 0.2) or C.blue
		K.newLine = K.arrow
		K.red = hexc("e5392b")
		if not dark then
			-- thème clair : cartes blanches sur fond crème, bandeaux un peu plus marqués
			K.bar = m(C.bg, C.text, 0.05)
			K.card = C.panel
			K.card2 = m(C.panel, C.text, 0.06)
		end
	end

	-- taille : « zoom » réglable (Réglages), par défaut d'après la hauteur de la fenêtre REAPER
	Z = ZBASE * D
	local function z(v) return math.floor(v * Z + 0.5) end

	local hits = {}
	local clipTop, clipBot = 0, 1e9
	-- écran tactile : toute zone cliquable fait au moins ~1 cm (44 px à 100 %) de côté
	local function hit(x, y, w, h, fn)
		local MIN = math.max(44, z(36))
		if w < MIN then x = x - (MIN - w) / 2 w = MIN end
		if h < MIN then y = y - (MIN - h) / 2 h = MIN end
		local y1, y2 = math.max(y, clipTop), math.min(y + h, clipBot)
		if y2 > y1 then hits[#hits + 1] = { x = x, y = y1, w = w, h = y2 - y1, fn = fn } end
	end
	local function setc(c, a) gfx.set(c[1], c[2], c[3], a or 1) end
	local function fillRound(x, y, w, h, r, c, a)
		x, y, w, h = math.floor(x), math.floor(y), math.floor(w), math.floor(h)
		r = math.floor(math.max(0, math.min(r, w / 2, h / 2)))
		setc(c, a)
		if r < 1 then gfx.rect(x, y, w, h, 1) return end
		gfx.rect(x + r, y, w - 2 * r, h, 1)
		gfx.rect(x, y + r, w, h - 2 * r, 1)
		gfx.circle(x + r, y + r, r, 1, 1)
		gfx.circle(x + w - r - 1, y + r, r, 1, 1)
		gfx.circle(x + r, y + h - r - 1, r, 1, 1)
		gfx.circle(x + w - r - 1, y + h - r - 1, r, 1, 1)
	end
	local function outlineRound(x, y, w, h, r, c, thick)
		setc(c)
		for t = 0, (thick or 1) - 1 do
			gfx.roundrect(math.floor(x + t), math.floor(y + t), math.floor(w - 1 - 2 * t), math.floor(h - 1 - 2 * t), math.max(0, r - t), 1)
		end
	end
	local FONT = 1.35 -- polices agrandies
	local function font(size) gfx.setfont(1, Theme.font or "Segoe UI", z(size * FONT)) end
	local function fit(s, w)
		if gfx.measurestr(s) <= w then return s end
		while #s > 1 and gfx.measurestr(s .. "…") > w do
			s = s:sub(1, -2)
			while #s > 0 and s:byte(-1) >= 128 and s:byte(-1) < 192 do s = s:sub(1, -2) end
		end
		return s .. "…"
	end
	local function text(s, x, y, w, c, size, align)
		font(size)
		setc(c)
		s = fit(s, w)
		local tw = gfx.measurestr(s)
		gfx.x = (align == "r") and (x + w - tw) or (align == "c") and (x + (w - tw) / 2) or x
		gfx.y = y
		gfx.drawstr(s)
	end
	-- grosse flèche pleine (corps épais + pointe), vers la droite si toRight
	local function arrow(cx, cy, toRight, c, k)
		setc(c)
		k = k or 1
		local w2, sh, hh, head = z(24 * k), z(7 * k), z(16 * k), z(18 * k)
		local tip = toRight and (cx + w2) or (cx - w2)
		local base = toRight and (cx + w2 - head) or (cx - w2 + head)
		local tail = toRight and (cx - w2) or (cx + w2)
		gfx.rect(math.min(tail, base), cy - sh, math.abs(base - tail) + 1, 2 * sh + 1, 1)
		gfx.triangle(base, cy - hh, base, cy + hh, tip, cy)
	end
	-- compteurs alignés en colonnes : fichiers | → | ← | ignorés
	-- « LED boussole » : pastille ronde avec le nombre ; petit triangle accolé vers le sens de copie
	local LEDGREEN = hexc("33b830")
	local function ledCount(cx, cy, n, col, dir, tcol, fn)
		local label = tostring(n)
		font(11)
		local tw = gfx.measurestr(label)
		local r = z(9)
		local w = math.max(2 * r, tw + z(10))
		local x0 = math.floor(cx - w / 2)
		fillRound(x0, cy - r, w, 2 * r, r, col)
		setc(col)
		local tri = z(6)
		if dir == "r" then
			gfx.triangle(x0 + w - z(2), cy - z(5), x0 + w + tri, cy, x0 + w - z(2), cy + z(5))
		elseif dir == "l" then
			gfx.triangle(x0 + z(2), cy - z(5), x0 - tri, cy, x0 + z(2), cy + z(5))
		end
		if fn then
			local hw = math.max(44, z(36)) / 2
			hit(cx - hw, cy - math.max(22, r + z(8)), 2 * hw, 2 * math.max(22, r + z(8)), fn)
		end
		-- chiffre centré exactement (hauteur réelle mesurée)
		font(11)
		local lw, lh = gfx.measurestr(label)
		setc(tcol or K.white)
		gfx.x = math.floor(x0 + (w - lw) / 2 + 0.5)
		-- la hauteur de police inclut un espace sous les chiffres : on remonte d'environ 10 %
		gfx.y = math.floor(cy - lh / 2 - lh * 0.1 + 0.5)
		gfx.drawstr(label)
	end
	-- compteurs alignés en colonnes : total | vert → | vert ← | gris (ignorés)
	local function counts(items, cxMid, cy, size, unit, label)
		unit = unit or "fichier"
		local n, a, b, k = #items, 0, 0, 0
		for _, it in ipairs(items) do
			if it.d == "LR" or it.d == "AB" then a = a + 1
			elseif it.d == "RL" or it.d == "BA" then b = b + 1
			elseif it.d == "--" then k = k + 1 end
		end
		-- LED dans la colonne du milieu, alignées sur les flèches bleues : → à gauche, ← à droite, ignorés ensuite
		-- (plus de « x fichiers » : la somme des LED suffit) ; espacées pour le doigt
		local STEP = math.max(52, z(44))
		local xRight = cxMid - STEP / 2
		local xLeft = cxMid + STEP / 2
		local xGrey = xLeft + STEP
		-- appui sur une LED verte : copie seulement ces éléments, dans ce sens (avec confirmation)
		local function partial(wantA)
			if S.busy or S.scan or S.net or S.offline then return nil end
			return function()
				local only, n = {}, 0
				for _, it in ipairs(items) do
					local isA = (it.d == "LR" or it.d == "AB")
					local isB = (it.d == "RL" or it.d == "BA")
					if (wantA and isA) or (not wantA and isB) then only[it] = true n = n + 1 end
				end
				if n == 0 then return end
				local dest = wantA and cfg.otherName:lower() or me:lower()
				runSync(only, (label or "sélection") .. "  →  vers " .. dest .. "  (" .. n .. " " .. unit .. (n > 1 and "s" or "") .. ")")
			end
		end
		-- couleur de la LED : rouge si elle va effacer, orange si un sens a été changé à la main, sinon vert
		local function willDelete(it)
			if it.files then -- titre
				for _, f in ipairs(it.files) do
					if it.d == "AB" and f.b and not f.a then return true end
					if it.d == "BA" and it.d0 ~= "BA" and f.a and not f.b then return true end
				end
				return false
			end
			return (it.d == "LR" and it.b and not it.a) or (it.d == "RL" and it.a and not it.b) or false
		end
		local function ledColor(wantA)
			local del, man = false, false
			for _, it in ipairs(items) do
				local isA = (it.d == "LR" or it.d == "AB")
				local isB = (it.d == "RL" or it.d == "BA")
				if (wantA and isA) or (not wantA and isB) then
					if willDelete(it) then del = true end
					if it.d ~= it.d0 then man = true end
				end
			end
			if man then return K.amber, hexc("3a2a05"), del end
			return LEDGREEN, K.white, del
		end
		-- petite croix rouge en haut à droite de la LED : elle va effacer au moins un fichier
		local function delCross(cx, n)
			local r = z(9)
			font(11)
			local half = math.max(2 * r, gfx.measurestr(tostring(n)) + z(10)) / 2
			local x, y, d = cx + half - r * 0.15, cy - r * 0.85, math.max(3, z(4))
			setc(K.bg)
			for t = -2, 2 do
				gfx.line(x - d + t, y - d, x + d + t, y + d, 1)
				gfx.line(x - d + t, y + d, x + d + t, y - d, 1)
			end
			setc(K.red)
			for t = -1, 1 do
				gfx.line(x - d + t, y - d, x + d + t, y + d, 1)
				gfx.line(x - d + t, y + d, x + d + t, y - d, 1)
			end
		end
		if a > 0 then
			local c, tc, del = ledColor(true)
			ledCount(xRight, cy, a, c, "r", tc, partial(true))
			if del then delCross(xRight, a) end
		end
		if b > 0 then
			local c, tc, del = ledColor(false)
			ledCount(xLeft, cy, b, c, "l", tc, partial(false))
			if del then delCross(xLeft, b) end
		end
		-- ignorés : LED grise « éteinte », sans pointe
		if k > 0 then ledCount(xGrey, cy, k, Theme.mix(K.dim, K.bg, 0.35), nil, K.white) end
	end
	-- cycle du clic : sens proposé -> inverse -> rien -> sens proposé
	-- case à cocher « à synchroniser » : "on" (tout), "some" (en partie), "off" (ignoré)
	local function includeState(items)
		local n, k = 0, 0
		for _, it in ipairs(items) do
			if it.d0 ~= "=" then n = n + 1 if it.d == "--" then k = k + 1 end end
		end
		if n == 0 then return nil end
		if k == 0 then return "on" end
		return (k == n) and "off" or "some"
	end
	-- clic sur une case : tout coché -> tout ignoré ; sinon -> tout coché (sens proposé)
	local function toggleInclude(items)
		local ignore = includeState(items) == "on"
		for _, it in ipairs(items) do
			if it.d0 ~= "=" then
				if ignore then it.d = "--" elseif it.d == "--" then it.d = it.d0 end
				if it.key then markSkip(it.key, ignore) end
			end
		end
		saveSkips()
	end
	-- interrupteur discret (contour seul, plein quand actif), tout au bout à droite de la ligne
	-- on : rond à droite, vert ; en partie : rond au milieu, orange ; off : rond à gauche, gris
	local SW_ON = hexc("6fbf72")
	local function switch(cx, cy, items, rowY, rowH)
		local st = includeState(items)
		if not st then return end
		local w, hh = z(30), z(16)
		local x0, y0 = math.floor(cx - w / 2), math.floor(cy - hh / 2)
		local col = (st == "on") and SW_ON or (st == "off" and K.dim or K.amber)
		local th = math.max(1, z(1.5))
		outlineRound(x0, y0, w, hh, hh / 2, col, th)
		local d = hh - 2 * th - z(2)
		local kx = (st == "on") and (x0 + w - th - z(1) - d) or (st == "off" and (x0 + th + z(1)) or (x0 + (w - d) / 2))
		fillRound(math.floor(kx), math.floor(cy - d / 2), d, d, d / 2, col)
		-- zone de toucher : toute la hauteur de la ligne, au moins 44 px de large
		local hw = math.max(44, z(46))
		local ty, tb = rowY or (cy - 22), (rowY and rowY + rowH) or (cy + 22)
		local y1, y2 = math.max(ty, clipTop), math.min(tb, clipBot)
		if y2 > y1 then hits[#hits + 1] = { x = cx - hw / 2, y = y1, w = hw, h = y2 - y1, fn = function() toggleInclude(items) end } end
	end
	-- libellé d'en-tête : barré si ignoré, point orange si un sens a été changé à la main
	local function headLabel(label, x, y, w, size, items, col)
		local st = includeState(items)
		local c = (st == "off") and K.dim or (col or K.text)
		text(label, x, y, w, c, size)
		-- largeur réellement dessinée : gfx.x avance jusqu'à la fin du texte après drawstr
		local lw = math.max(0, math.min(w, gfx.x - x))
		local hh = z(size * FONT)
		if st == "off" then setc(K.dim) gfx.rect(x, y + hh * 0.55, lw, math.max(1, z(1.5)), 1) end
	end

	-- case de fichier : même présentation des deux côtés, fond à peine teinté
	-- vert = version la plus récente, orange = la plus ancienne ; « abs » = absent (pointillés)
	local DATE_NEW = hexc("4cc95a")
	local function tintCell(x, y, w, h, state)
		local r = z(8)
		if state == "abs" then
			setc(K.newLine)
			local step = z(6)
			for xx = x + r, x + w - r, step * 2 do gfx.line(xx, y, math.min(xx + step, x + w - r), y) gfx.line(xx, y + h - 1, math.min(xx + step, x + w - r), y + h - 1) end
			for yy = y + r, y + h - r, step * 2 do gfx.line(x, yy, x, math.min(yy + step, y + h - r)) gfx.line(x + w - 1, yy, x + w - 1, math.min(yy + step, y + h - r)) end
			return
		end
		local base = Theme.mix(K.bg, K.card, 0.75)
		if state == "new" then base = Theme.mix(base, DATE_NEW, 0.12)
		elseif state == "old" then base = Theme.mix(base, K.amber, 0.12) end
		fillRound(x, y, w, h, r, base)
	end
	-- nom + date centrés sur deux lignes ; x0 : début de la zone de texte (après une vignette)
	local function nameDate(name, x0, x1, cy, chh, nameCol, dateTxt, dateCol)
		local lh1, lh2 = z(15 * FONT * 1.25), z(12 * FONT * 1.25)
		local top = cy + (chh - lh1 - lh2) / 2
		text(name, x0, top, x1 - x0, nameCol, 15, "c")
		if dateTxt then text(dateTxt, x0, top + lh1, x1 - x0, dateCol, 12, "c") end
	end
	-- date courte : « auj. 11:25 », « hier 21:08 », sinon « 16/11 12:00 »
	local function shortDate(t)
		if not t or t == 0 then return nil end
		local now = os.time()
		if os.date("%Y%m%d", t) == os.date("%Y%m%d", now) then return "auj. " .. os.date("%H:%M", t) end
		if os.date("%Y%m%d", t) == os.date("%Y%m%d", now - 86400) then return "hier " .. os.date("%H:%M", t) end
		return os.date("%d/%m %H:%M", t)
	end
	-- état (new/old/nil) de chaque côté d'après les dates
	local function ages(ta, tb, off)
		if off or not ta or not tb then return (ta and not off and not tb) and "new" or nil, (tb and not off and not ta) and "new" or nil end
		if ta > tb + 2 then return "new", "old" elseif tb > ta + 2 then return "old", "new" end
		return nil, nil
	end

	-- ouvrir un fichier avec le programme de Windows
	local function openFile(path)
		if not path then return end
		if reaper.CF_ShellExecute then reaper.CF_ShellExecute(path)
		else reaper.ExecProcess('explorer.exe "' .. path .. '"', -2) end
	end
	-- vignettes des images (réduites à la taille de la case)
	local IMG = { png = true, jpg = true, jpeg = true, bmp = true, gif = true, ico = true }
	local thumbs, nextSlot = {}, 200
	local function isImg(p) return IMG[(p:match("%.([^%.\\]+)$") or ""):lower()] end
	local function thumb(path, x, y, maxW, h)
		local slot = thumbs[path]
		if slot == nil then
			if nextSlot > 1000 then thumbs, nextSlot = {}, 200 end
			slot = nextSlot
			nextSlot = nextSlot + 1
			if gfx.loadimg(slot, path) < 0 then slot = false end
			thumbs[path] = slot
		end
		if not slot then return 0 end
		local iw, ih = gfx.getimgdim(slot)
		if not iw or iw <= 0 or ih <= 0 then return 0 end
		-- icône de barre d'outils (3 états côte à côte) : seulement le 1er
		if math.abs(iw - 3 * ih) <= 2 then iw = math.floor(iw / 3) end
		local sc = math.min(h / ih, maxW / iw)
		local dw, dh = math.floor(iw * sc), math.floor(ih * sc)
		gfx.a = 1
		gfx.blit(slot, 1, 0, 0, 0, iw, ih, x, y + math.floor((h - dh) / 2), dw, dh)
		return dw
	end
	local function pathL(it) return it.a and join(cfg.here, it.rel) end
	local function pathR(it) return it.b and join(cfg.other, it.rel) end
	local function pathTA(t, f) return f.a and join(join(cfg.dirA, t.relA), f.rel) end
	local function pathTB(t, f) return f.b and join(join(cfg.dirB, t.name), f.rel) end
	-- survol d'une case de fichier : bulle avec l'emplacement (dossier) du fichier
	local function hoverPath(x, y, w, h, p)
		if not p then return end
		local mx, my = gfx.mouse_x, gfx.mouse_y
		if mx >= x and mx < x + w and my >= math.max(y, clipTop) and my < math.min(y + h, clipBot) then
			S.tip = { x = x, y = y + h + z(2), h = h, w = w, lines = {}, col = K.text, close = true, passive = true,
				path = p:match("^(.*)\\[^\\]+$") or p }
		end
	end

	-- chapitres dépliables, état mémorisé
	-- à l'ouverture : Settings plié, Titres déplié
	S.chap = { S = false, T = true }
	local function toggleChap(id) S.chap[id] = not S.chap[id] end

	-- œil : afficher / masquer les éléments ignorés (décochés) ; mémorisé
	S.showIgn = get("voirIgnores", "1") == "1"
	local function allIgn(items)
		if not items or #items == 0 then return false end
		for _, it in ipairs(items) do if it.d ~= "--" then return false end end
		return true
	end
	local function buildRows()
		local rows = {}
		local hide = not S.showIgn
		if S.offline then
			rows[#rows + 1] = { kind = "info", text = S.offline .. " injoignable : rien n'est analysé ni modifiable." }
			rows[#rows + 1] = { kind = "info", text = "Allumer / reconnecter le PC, puis « Actualiser »." }
			return rows
		end
		-- chapitre Settings (masqué en entier si œil fermé et tout est ignoré)
		local nS, nSk = 0, 0
		for _, g in ipairs(S.groups or {}) do
			for _, it in ipairs(g.items) do if it.d == "--" then nSk = nSk + 1 else nS = nS + 1 end end
		end
		local hiddenS = hide and S.groups and nS == 0 and nSk > 0
		if not hiddenS then
		rows[#rows + 1] = { kind = "chap", id = "S", label = "Settings",
			sub = "scripts, presets, effets  ·  maître : " .. cfg.master:lower(),
			info = S.groups and ((nS > 0 and (nS .. " à copier") or "à jour") .. (nSk > 0 and ("  ·  " .. nSk .. " ignoré" .. (nSk > 1 and "s" or "")) or "")) or "…" }
		if S.chap.S then
			if S.groups and #S.groups > 0 then
				for _, g in ipairs(S.groups) do
					local key = "cat:" .. g.cat.id
					if not (hide and allIgn(g.items)) then
					rows[#rows + 1] = { kind = "cat", g = g, key = key }
					if S.open[key] then
						-- arborescence par répertoire (dépliable, pliée par défaut)
						local function emit(node, depth, path)
							-- fichiers d'abord, juste sous la barre de leur dossier ; sous-dossiers ensuite
							-- (sinon un fichier après un sous-dossier fermé semble appartenir à ce sous-dossier)
							for _, it in ipairs(node.files) do
								if not (hide and it.d == "--") then rows[#rows + 1] = { kind = "file", it = it, depth = depth } end
							end
							for _, d in ipairs(node.dirOrder) do
								local sub = node.dirs[d]
								local p = path .. "\\" .. d
								local k2 = "dir:" .. g.cat.id .. ":" .. p:lower()
								if not (hide and allIgn(sub.all)) then
									rows[#rows + 1] = { kind = "dir", node = sub, name = sub.name, depth = depth, key = k2 }
									if S.open[k2] then emit(sub, depth + 1, p) end
								end
							end
						end
						emit(g.tree, 0, "")
					end
					end
				end
			elseif S.groups then
				rows[#rows + 1] = { kind = "info", text = S.otherOk and "Rien à synchroniser" or (cfg.otherName .. " injoignable : " .. cfg.other) }
			else
				rows[#rows + 1] = { kind = "info", text = "Analyse…" }
			end
		end
		end
		-- chapitre Titres : seulement les titres NON synchronisés ; rien du tout si tous le sont
		local nT, nTk = 0, 0
		local todo = {}
		for _, t in ipairs(S.titres or {}) do
			if t.d0 ~= "=" then
				todo[#todo + 1] = t
				if t.d == "--" then nTk = nTk + 1 elseif t.d ~= "=" then nT = nT + 1 end
			end
		end
		local hiddenT = hide and nT == 0 and nTk > 0 and not S.projMsg
		if (#todo > 0 or S.projMsg) and not hiddenT then
			rows[#rows + 1] = { kind = "chap", id = "T", label = "Titres",
				sub = "xchange (B) et leurs clones dans A",
				info = S.titres and ((nT > 0 and (nT .. " à copier") or "à jour") .. (nTk > 0 and ("  ·  " .. nTk .. " ignoré" .. (nTk > 1 and "s" or "")) or "")) or "…" }
			if S.chap.T then
				if S.projMsg then rows[#rows + 1] = { kind = "info", text = S.projMsg } end
				for _, t in ipairs(todo) do
					local key = "t:" .. t.name .. "|" .. t.rpp
					if not (hide and t.d == "--") then
						rows[#rows + 1] = { kind = "titre", t = t, key = key }
						if S.open[key] then
							for _, f in ipairs(t.files) do rows[#rows + 1] = { kind = "tfile", f = f, t = t } end
						end
					end
				end
			end
		end
		if #rows == 0 and S.groups and S.titres then
			rows[#rows + 1] = { kind = "info", text = (hiddenS or hiddenT) and "Rien à faire : le reste est ignoré (œil fermé)." or "Tout est à jour." }
		end
		return rows
	end

	local function rowH(r)
		if r.kind == "chap" then return z(70) end
		if r.kind == "colhead" then return z(70) end
		if r.kind == "file" or r.kind == "titre" then return z(58) end -- nom + date (chemin : au survol)
		if r.kind == "cat" then return z(46) end
		if r.kind == "dir" then return z(40) end
		if r.kind == "tfile" then return z(38) end
		return z(28)
	end

	local function draw()
		refreshK()
		hits = {}
		gfx.clear = Theme.native and Theme.native(K.bg) or 0
		setc(K.bg) gfx.rect(0, 0, gfx.w, gfx.h, 1)
		local M = z(14)
		local MID = z(76)
		local SB = z(14) -- place de l'ascenseur à droite
		local W = gfx.w - 2 * M - SB
		local colW = math.floor((W - MID) / 2)
		local xL, xM, xR = M, M + colW, M + colW + MID
		local BOTTOM = z(56)
		local CI = z(20) -- retrait des enfants sous une tête de chapitre

		-- en-tête : deux cartes « Ce PC » / « autre PC »
		local y0 = z(10)
		local hdrH = z(52)
		local top = y0 + hdrH + z(8)
		local bottom = gfx.h - BOTTOM
		clipTop, clipBot = top, bottom
		S.listTop, S.listBot = top, bottom

		local rows = buildRows()
		local total = 0
		for _, r in ipairs(rows) do total = total + rowH(r) end
		-- réglages dépliés sous l'en-tête (clic sur un PC)
		local PANEL_BH = z(84)
		local PCROW = z(100) -- (05/12/2026) cartes des deux PC avec la couronne du principal
		local panelH = S.settings and (PCROW + z(14) + 2 * (z(30) + PANEL_BH + z(14)) + z(50) + z(16)) or 0
		total = total + panelH
		local maxScroll = math.max(0, total - (bottom - top))
		S.scroll = math.max(0, math.min(S.scroll, maxScroll))
		local y = top - S.scroll + panelH
		local SWC = z(46) -- bande de droite : interrupteurs
		local SWX = M + W - SWC / 2
		for _, r in ipairs(rows) do
			local h = rowH(r)
			local colW = math.floor((W - MID - SWC) / 2)
			local xM = xL + colW
			local xR = xM + MID
			if y + h > top and y < bottom then
				if r.kind == "chap" then
					local open = S.chap[r.id]
					fillRound(xL, y + z(6), W, h - z(10), z(10), K.bar)
					text(r.sub, xL + z(16), y + z(42), colW - z(20), K.dim, 11)
					hit(xL, y, W, h, function() toggleChap(r.id) end)
					local all = {}
					if r.id == "S" then
						for _, g in ipairs(S.groups or {}) do for _, it in ipairs(g.items) do all[#all + 1] = it end end
					else
						for _, t in ipairs(S.titres or {}) do all[#all + 1] = t end
					end
					headLabel(r.label, xL + z(16), y + z(12), colW - z(20), 20, all)
					if #all > 0 then
						switch(SWX, y + h / 2, all, y, h)
						local diff = {}
						for _, it in ipairs(all) do if it.d0 ~= "=" then diff[#diff + 1] = it end end
						counts(diff, xM + MID / 2, y + h / 2, 14, r.id == "S" and "fichier" or "titre", r.label)
					elseif r.info then
						text(r.info, xR, y + h / 2 - z(9), colW - z(14), K.muted, 14, "r")
					end
				elseif r.kind == "colhead" then
					local hy = y + z(12)
					fillRound(xL, hy, colW, z(52), z(10), K.card)
					fillRound(xR, hy, colW, z(52), z(10), K.card)
					text("A  ·  " .. me:lower(), xL + z(12), hy + z(6), colW - z(24), K.text, 17)
					text(cfg.dirA ~= "" and cfg.dirA or "à choisir dans Réglages", xL + z(12), hy + z(29), colW - z(24), K.muted, 12)
					text("B  ·  " .. (cfg.dirB:match("^\\\\([^\\]+)") or "xchange"):lower(), xR + z(12), hy + z(6), colW - z(24), K.text, 17)
					text(cfg.dirB ~= "" and cfg.dirB or "à choisir dans Réglages", xR + z(12), hy + z(29), colW - z(24), K.muted, 12)
				elseif r.kind == "info" then
					text(r.text, xL + z(10), y + z(5), W - z(20), K.dim, 13)
				elseif r.kind == "cat" then
					local open = S.open[r.key]
					local xL, W, colW = xL + CI, W - CI, colW - CI
					fillRound(xL, y + z(4), W, h - z(8), z(8), K.card)
					headLabel(r.g.cat.label, xL + z(14), y + h / 2 - z(12), colW - z(20), 16, r.g.items)
					hit(xL, y, W, h, function() S.open[r.key] = not S.open[r.key] end)
					counts(r.g.items, xM + MID / 2, y + h / 2, 14, nil, r.g.cat.label)
					switch(SWX, y + h / 2, r.g.items, y, h)
				elseif r.kind == "dir" then
					local open = S.open[r.key]
					local ind = CI + z(18) * (r.depth + 1)
					fillRound(xL + ind, y + z(3), W - ind, h - z(6), z(7), K.card2)
					headLabel(r.name, xL + ind + z(12), y + h / 2 - z(11), colW - ind - z(18), 14, r.node.all)
					hit(xL + ind, y, W - ind, h, function() S.open[r.key] = not S.open[r.key] end)
					counts(r.node.all, xM + MID / 2, y + h / 2, 13, nil, r.g and r.g.cat.label .. " \\ " .. r.name or r.name)
					switch(SWX, y + h / 2, r.node.all, y, h)
				elseif r.kind == "file" then
					local it = r.it
					local manual = it.d ~= it.d0
					local cy, chh = y + z(4), h - z(8)
					local ind = CI + z(18) * ((r.depth or 0) + 1) -- un cran de plus que la barre du dossier parent
					local xL, xR, colW = xL + ind, xR + ind, colW - ind
					local off = it.d == "--"
					local ta, tb = it.a and it.a.t, it.b and it.b.t
					local sA, sB = ages(ta, tb, off)
					tintCell(xL, cy, colW, chh, it.a and sA or "abs")
					tintCell(xR, cy, colW, chh, it.b and sB or "abs")
					local name = it.rel:match("([^\\]+)$") or it.rel
					local pL, pR = pathL(it), pathR(it)
					local tL = (pL and isImg(pL)) and thumb(pL, xL + z(8), cy + z(5), colW / 3, chh - z(10)) or 0
					local tR = (pR and isImg(pR)) and thumb(pR, xR + z(8), cy + z(5), colW / 3, chh - z(10)) or 0
					local oL = tL > 0 and (tL + z(16)) or z(8)
					local oR = tR > 0 and (tR + z(16)) or z(8)
					local delL = (it.d == "RL") and it.a and not it.b
					local delR = (it.d == "LR") and it.b and not it.a
					local function dcol(st) return off and K.dim or (st == "new" and DATE_NEW or (st == "old" and K.amber or K.muted)) end
					local ABS = 17
					local midY = cy + chh / 2 - math.floor(z(ABS * FONT) * 0.62)
					if it.a then
						nameDate(name, xL + oL, xL + colW - z(8), cy, chh, off and K.dim or K.text,
							delL and "sera effacé" or shortDate(ta), delL and K.red or dcol(sA))
					else
						text("Absent", xL, midY, colW, K.dim, ABS, "c")
					end
					if it.b then
						nameDate(name, xR + oR, xR + colW - z(8), cy, chh, off and K.dim or K.text,
							delR and "sera effacé" or shortDate(tb), delR and K.red or dcol(sB))
					else
						text("Absent", xR, midY, colW, K.dim, ABS, "c")
					end
					if pL then hit(xL, y, colW, h, function() openFile(pL) end) end
					if pR then hit(xR, y, colW, h, function() openFile(pR) end) end
					hoverPath(xL, cy, colW, chh, pL)
					hoverPath(xR, cy, colW, chh, pR)
					if off then arrow(xM + MID / 2, y + h / 2, it.d0 == "LR", K.card2, 0.8)
					else arrow(xM + MID / 2, y + h / 2, it.d == "LR", manual and K.amber or K.arrow, 0.8) end
					hit(xM, y, MID, h, function()
						if it.d == "--" then it.d = it.d0 setSkip(it.key, false)
						else it.d = (it.d == "LR") and "RL" or "LR" end
					end)
					-- bulle d'aide au survol de la flèche : pourquoi ce sens
					do
						local mx, my = gfx.mouse_x, gfx.mouse_y
						if mx >= xM and mx < xM + MID and my >= math.max(y, clipTop) and my < math.min(y + h, clipBot) then
							S.tip = { x = xM - z(60), y = y + h + z(2), h = h, w = W, lines = nil, col = K.arrow, close = true, passive = true }
							S.tip.lines, S.tip.rich = fileWhy(it)
						end
					end
					switch(SWX, y + h / 2, { it }, y, h)
				elseif r.kind == "titre" then
					local t = r.t
					local xL, xR, colW = xL + CI, xR + CI, colW - CI
					local manual = t.d ~= t.d0
					local cy, chh = y + z(4), h - z(8)
					local open = S.open[r.key]
					local off = t.d == "--" or t.d == "="
					local rf = rppFile(t)
					local ta, tb = rf and rf.a and rf.a.t, rf and rf.b and rf.b.t
					local sA, sB = ages(ta, tb, off)
					local function dcol(st) return off and K.dim or (st == "new" and DATE_NEW or (st == "old" and K.amber or K.muted)) end
					tintCell(xL, cy, colW, chh, t.isNew and "abs" or sA)
					tintCell(xR, cy, colW, chh, sB)
					if t.isNew then
						text("Absent", xL, cy + chh / 2 - math.floor(z(17 * FONT) * 0.62), colW, K.dim, 17, "c")
					else
						nameDate(t.relA:match("([^\\]+)$") or t.relA, xL + z(8), xL + colW - z(8), cy, chh, off and K.dim or K.text, shortDate(ta), dcol(sA))
					end
					nameDate(t.name, xR + z(8), xR + colW - z(8), cy, chh, off and K.dim or K.text, shortDate(tb), dcol(sB))
					if t.d == "=" then
						text("=", xM, y + h / 2 - z(13), MID, K.dim, 24, "c")
					else
						if off then arrow(xM + MID / 2, y + h / 2, t.d0 == "AB", K.card2, 0.8)
						else arrow(xM + MID / 2, y + h / 2, t.d == "AB", manual and K.amber or K.arrow, 0.8) end
						hit(xM, y, MID, h, function()
							if t.d == "--" then t.d = t.d0 setSkip(t.key, false)
							else t.d = (t.d == "AB") and "BA" or "AB" end
						end)
						-- bulle d'aide au survol de la flèche : pourquoi ce sens
						local mx, my = gfx.mouse_x, gfx.mouse_y
						if mx >= xM and mx < xM + MID and my >= math.max(y, clipTop) and my < math.min(y + h, clipBot) then
							S.tip = { x = xM - z(60), y = y + h + z(2), h = h, w = W, lines = nil, col = K.arrow, close = true, passive = true }
							S.tip.lines, S.tip.rich = titreWhy(t)
						end
					end
					hit(xL, y, colW, h, function() S.open[r.key] = not S.open[r.key] end)
					hit(xR, y, colW, h, function() S.open[r.key] = not S.open[r.key] end)
					if not t.isNew then hoverPath(xL, cy, colW, chh, join(join(cfg.dirA, t.relA), t.rpp)) end
					hoverPath(xR, cy, colW, chh, join(join(cfg.dirB, t.name), t.rpp))
					if t.d0 ~= "=" then switch(SWX, cy + chh / 2, { t }, y, h) end
				elseif r.kind == "tfile" then
					local f = r.f
					local xL, xR, colW, W = xL + CI, xR + CI, colW - CI, W - CI
					setc(K.sub) gfx.rect(xL, y, W, h, 1)
					-- titre envoyé de pcgame2 vers galaxypro : un fichier seulement sur galaxypro sera effacé
					local willDelA = (r.t.d == "BA") and (r.t.d0 ~= "BA") and f.a and not f.b
					local willDel = ((r.t.d == "AB") and f.b and not f.a) or willDelA
					local ca = willDelA and K.red or (f.st == "A") and K.ok or K.muted
					local cb = (willDel and not willDelA) and K.red or (f.st == "B") and K.ok or K.muted
					local pA, pB = pathTA(r.t, f), pathTB(r.t, f)
					local th = h - z(6)
					if f.a then
						local tw = isImg(pA) and thumb(pA, xL + z(26), y + z(3), z(60), th) or 0
						local o = z(30) + (tw > 0 and tw + z(6) or 0)
						text(f.rel, xL + o, y + z(11), colW - o - z(120), ca, 12)
						text(willDelA and "sera effacé" or showDate(f.a.t), xL, y + z(11), colW - z(8), ca, 12, "r")
						hit(xL, y, colW, h, function() openFile(pA) end)
						hoverPath(xL, y, colW, h, pA)
					else text("absent", xL + z(30), y + z(11), colW - z(40), K.dim, 12) end
					if f.b then
						local tw = isImg(pB) and thumb(pB, xR + z(8), y + z(3), z(60), th) or 0
						local o = z(12) + (tw > 0 and tw + z(6) or 0)
						text(f.rel, xR + o, y + z(11), colW - o - z(120), cb, 12)
						text((willDel and not willDelA) and "sera effacé" or showDate(f.b.t), xR, y + z(11), colW - z(8), cb, 12, "r")
						hit(xR, y, colW, h, function() openFile(pB) end)
						hoverPath(xR, y, colW, h, pB)
					else text("absent", xR + z(12), y + z(11), colW - z(20), K.dim, 12) end
					if willDel then
						-- croix rouge : effacement sur galaxypro
						setc(K.red)
						local cx, cy, d = xM + MID / 2, y + h / 2, z(7)
						for t2 = -1, 1 do
							gfx.line(cx - d + t2, cy - d, cx + d + t2, cy + d, 1)
							gfx.line(cx - d + t2, cy + d, cx + d + t2, cy - d, 1)
						end
					elseif f.st == "=" then
						text("=", xM, y + h / 2 - z(13), MID, K.dim, 22, "c")
					else
						arrow(xM + MID / 2, y + h / 2, f.st == "A", K.red, 0.55)
					end
				end
			end
			y = y + h
		end

		-- panneau Réglages : 2 lignes (Settings, Titres) x 2 colonnes (ce PC, autre PC)
		if S.settings then
			local RB = math.max(52, z(40)) -- bouton rond (52 px au moins : écran tactile)
			local IC = { panel2 = K.card2, hover = Theme.mix(K.card2, K.white, 0.1), accent = K.arrow }
			local function dirButton(x, yy, w, hh, title, path, fn)
				local hov = gfx.mouse_x >= x and gfx.mouse_x < x + w and gfx.mouse_y >= yy and gfx.mouse_y < yy + hh
				fillRound(x, yy, w, hh, z(10), K.card)
				local bx, by = x + w - RB - z(12), yy + (hh - RB) / 2
				local tw = bx - x - z(24)
				text(title, x + z(14), yy + z(8), tw, K.muted, 12)
				text((path ~= "" and path) or "à choisir", x + z(14), yy + z(28), tw, path ~= "" and K.text or K.amber, 14)
				local a = S.acc[path]
				if a then
					local lab = (a == "rw") and "lecture / écriture" or (a == "r") and "lecture seule" or "inaccessible"
					local col = (a == "rw") and K.ok or (a == "r") and K.amber or K.red
					setc(col) gfx.circle(x + z(19), yy + z(64), z(4), 1, 1)
					text(lab, x + z(30), yy + z(56), tw - z(16), col, 11)
					if a ~= "rw" then
						-- petit « ? » : au survol, bulle qui explique comment autoriser l'écriture
						font(11)
						local qx = x + z(30) + gfx.measurestr(lab) + z(16)
						local qy = yy + z(64)
						setc(col) gfx.circle(qx, qy, z(8), 0, 1)
						text("?", qx - z(8), qy - z(9), z(16), col, 11, "c")
						-- appui sur la ligne d'état : affiche / masque l'aide (utilisable au doigt)
						hit(x, yy + z(48), bx - x - z(8), hh - z(48), function() S.helpFor = (S.helpFor ~= path) and path or nil end)
						if S.helpFor == path then
							S.tip = { x = x, y = yy + hh + z(4), h = hh, w = w, lines = accessHelp(path, a), col = col, close = true }
						end
					end
				end
				-- bouton rond : globe pour un dossier réseau, dossier + loupe sinon
				local net = path:match("^\\\\") ~= nil
				local bh = gfx.mouse_x >= bx and gfx.mouse_x < bx + RB and gfx.mouse_y >= by and gfx.mouse_y < by + RB
				StageRoundButton(bx, by, RB, net and "world-search" or "folder-search", IC, bh)
				if bh then Theme.overButton = true Theme.tipCand = { x = bx, y = by, w = RB, h = RB, text = net and "Choisir un dossier réseau" or "Choisir un dossier" } end
				hit(bx, by, RB, RB, fn)
				if hov and not bh then Theme.overButton = true end
			end
			local leftName = me:lower()
			local rightName = cfg.otherName:lower()
			local lines = {
				{ "Emplacement des settings", "dossier REAPER : scripts, presets, effets",
					{ leftName, cfg.here,
						function() chooseDir("ici", "Dossier REAPER de ce PC", cfg.here) end },
					{ rightName, cfg.other,
						function() chooseDir("autre", "Dossier REAPER de l'autre PC", cfg.other) end } },
				{ "Emplacement des titres", "dossiers de morceaux (un .rpp par titre)",
					{ leftName, cfg.dirA, function() chooseDir("dirA", "Dossier des titres sur ce PC (A)", cfg.dirA) end },
					{ rightName, cfg.dirB, function() chooseDir("dirB", "Dossier des titres partagé (B)", cfg.dirB) end } },
			}
			-- une colonne n'est montrée que si son PC est joignable
			local showL = pathOk(cfg.here) or pathOk(cfg.dirA)
			local showR = pathOk(cfg.other) or pathOk(cfg.dirB)
			local yy = top + z(4) - S.scroll
			-- cartes des deux PC : la couronne marque le principal ; toucher l'autre carte le désigne
			do
				local function pcPick(x, isMe)
					local name = isMe and me or cfg.otherName:upper()
					local main = (isMe and cfg.localIsMaster) or (not isMe and not cfg.localIsMaster)
					local hov = not main and gfx.mouse_x >= x and gfx.mouse_x < x + colW and gfx.mouse_y >= yy and gfx.mouse_y < yy + PCROW
					local bg = main and Theme.mix(K.card, K.arrow, 0.14) or (hov and K.card2 or K.card)
					fillRound(x, yy, colW, PCROW, z(14), main and K.arrow or (hov and K.dim or K.card2))
					fillRound(x + z(2), yy + z(2), colW - z(4), PCROW - z(4), z(12), bg)
					local cx = x + colW / 2
					StageIcon(isMe and "desktop" or "laptop", cx, yy + z(28), z(13), main and K.arrow or K.muted)
					text(name, x + z(12), yy + z(46), colW - z(24), K.text, 17, "c")
					text((main and "Principal · " or "") .. (isMe and "ce PC" or "autre PC"), x + z(12), yy + z(72), colW - z(24), main and K.arrow or K.dim, 12, "c")
					if main or hov then
						-- couronne en haut à droite (en filigrane au survol de l'autre carte)
						local cc = main and K.amber or Theme.mix(bg, K.amber, 0.4)
						StageIcon("crown", x + colW - z(26), yy + z(22), z(11), cc)
					end
					if not main then
						if hov then
							Theme.overButton = true
							Theme.tipCand = { x = x, y = yy, w = colW, h = PCROW, text = "Clic pour désigner le PC maître" }
						end
						hit(x, yy, colW, PCROW, function()
							if S.busy then return end
							local nm = isMe and me or cfg.other:match("^\\\\([^\\]+)")
							if not nm then
								reaper.ShowMessageBox("Choisis d'abord le dossier REAPER de l'autre PC (chemin réseau \\\\NOM\\...).", TITLE, 0)
								return
							end
							set("maitre", nm:upper())
							loadCfg()
							startScan()
						end)
					end
				end
				pcPick(xL, true)
				pcPick(xR, false)
				yy = yy + PCROW + z(14)
			end
			local bh = PANEL_BH
			for _, ln in ipairs(lines) do
				text(ln[1], xL + z(4), yy + z(4), colW, K.text, 15)
				text(ln[2], xR, yy + z(7), colW, K.dim, 11, "r")
				yy = yy + z(30)
				if showL then dirButton(xL, yy, colW, bh, ln[3][1], ln[3][2], ln[3][3]) end
				if showR then dirButton(xR, yy, colW, bh, ln[4][1], ln[4][2], ln[4][3]) end
				if showL and showR then
					arrow(xM + MID / 2, yy + bh / 2 - z(9), true, K.dim, 0.5)
					arrow(xM + MID / 2, yy + bh / 2 + z(9), false, K.dim, 0.5)
				end
				yy = yy + bh + z(14)
			end
			-- réglette de taille
			fillRound(xL, yy, W, z(50), z(10), K.bar)
			text("Taille de la fenêtre", xL + z(16), yy + z(13), z(250), K.text, 15)
			local zv = S.zDrag or D
			text(math.floor(zv * 100 + 0.5) .. " %", xL + W - z(86), yy + z(14), z(70), K.text, 15, "r")
			local tx, tw = xL + z(270), W - z(270) - z(100)
			local ty = yy + z(25)
			fillRound(tx, ty - z(3), tw, z(6), z(3), K.card2)
			local kx = tx + (zv - DMIN) / (DMAX - DMIN) * tw
			fillRound(tx, ty - z(3), kx - tx, z(6), z(3), K.arrow)
			-- repère 100 % au milieu
			setc(K.dim) gfx.rect(tx + tw / 2 - 1, ty - z(9), 2, z(18), 1)
			setc(K.white) gfx.circle(kx, ty, z(9), 1, 1)
			if yy >= top and yy + z(50) <= bottom then S.zr = { x = tx, y = yy, w = tw, h = z(50) } end
		end

		-- en-tête fixe par-dessus la liste
		clipTop, clipBot = 0, 1e9
		setc(K.bg) gfx.rect(0, 0, gfx.w, top, 1)
		do
			-- état de chaque PC : LED verte (en service), orange (en partie), rouge (injoignable), grise (vérification)
			-- état d'un PC : "wait" (interrogation en cours, orange), "on" (vert), "off" (échec, rouge)
			local function ledState(side)
				local paths = (side == "L") and { cfg.here, cfg.dirA } or { cfg.other, cfg.dirB }
				local wait, fail = false, false
				-- vérification réseau ou actualisation en cours : les dossiers réseau sont « en attente » (orange)
				local busyNet = (S.net ~= nil) or (S.scan ~= nil)
				for _, p in ipairs(paths) do
					if p ~= "" then
						local ok = pathOk(p)
						if busyNet and netRoot(p) then ok = nil end
						if ok == nil then wait = true elseif not ok then fail = true end
					end
				end
				if wait then return "wait" end
				return fail and "off" or "on"
			end
			local function gear(cx, cy, c)
				setc(c)
				local r = z(7)
				for k = 0, 7 do
					local a = k * math.pi / 4
					local x1, y1 = cx + math.cos(a) * r, cy + math.sin(a) * r
					local x2, y2 = cx + math.cos(a) * (r + z(3)), cy + math.sin(a) * (r + z(3))
					for d = -1, 1 do gfx.line(x1 + d * math.sin(a), y1 - d * math.cos(a), x2 + d * math.sin(a), y2 - d * math.cos(a), 1) end
				end
				for t = 0, math.max(1, z(2)) do gfx.circle(cx, cy, r - t, 0, 1) end
			end
			-- en-tête sans fond (pour ne pas ressembler aux cases) : icône d'ordinateur, nom, statut dessous, engrenage
			-- colonnes alignées sur celles de la liste (bande des interrupteurs à droite)
			local hColW = math.floor((W - MID - z(46)) / 2)
			local hxR = xL + hColW + MID
			local function monitor(x, cy, c)
				local w, h = z(26), z(18)
				local y = cy - h / 2 - z(3)
				for t = 0, math.max(1, z(1.5)) - 1 do outlineRound(x + t, y + t, w - 2 * t, h - 2 * t, z(3), c, 1) end
				setc(c)
				gfx.rect(x + w / 2 - z(1), y + h, math.max(2, z(2)), z(4), 1)
				gfx.rect(x + w / 2 - z(7), y + h + z(4), z(14), math.max(2, z(2)), 1)
			end
			local function pcCard(x, side, name)
				local st = ledState(side)
				-- injoignable, en vérification, ou l'autre PC injoignable : inactif
				local active = (st == "on")
				local hov = active and gfx.mouse_x >= x and gfx.mouse_x < x + hColW and gfx.mouse_y >= y0 and gfx.mouse_y < y0 + hdrH
				local cy = y0 + hdrH / 2
				local ic = active and (hov and K.text or K.muted) or K.dim
				local word = (st == "on") and "en service" or (st == "off") and "injoignable" or "vérification…"
				-- groupe icône + nom + statut centré dans la colonne (l'engrenage reste au bout)
				font(19) local nW = gfx.measurestr(name)
				font(11) local wW = gfx.measurestr(word) + z(12)
				local maxT = hColW - z(38) - z(80)
				local gW = z(38) + math.min(math.max(nW, wW), maxT)
				local gx = x + math.max(z(4), (hColW - gW) / 2)
				monitor(gx, cy, ic)
				local tx = gx + z(38)
				local tw = math.min(math.max(nW, wW), maxT) + z(2)
				text(name, tx, cy - z(19), tw, active and K.text or K.dim, 19)
				local col = (st == "on") and K.ok or (st == "off") and K.red or K.amber
				setc(col) gfx.circle(tx + z(4), cy + z(11), z(3.5), 1, 1)
				text(word, tx + z(12), cy + z(4), tw - z(12), col, 11)
				if active then
					gear(x + hColW - z(18), cy, S.settings and K.arrow or (hov and K.text or K.muted))
					hit(x, y0, hColW, hdrH, function()
						if S.busy then return end
						S.settings = not S.settings
						S.scroll = 0
						S.helpFor = nil
					end)
				end
			end
			pcCard(xL, "L", me:lower())
			pcCard(hxR, "R", cfg.otherName:lower())
			local xM = xL + hColW
			-- grosse icône d'échange au milieu
			local cx, cy = xM + MID / 2, y0 + hdrH / 2
			local aw, ah = z(16), z(5)
			setc(K.muted)
			for t = 0, math.max(1, z(1.5)) do
				gfx.line(cx - aw, cy - z(7) + t, cx + aw, cy - z(7) + t, 1)
				gfx.line(cx - aw, cy + z(7) + t, cx + aw, cy + z(7) + t, 1)
			end
			for t = 0, math.max(1, z(1.5)) do
				gfx.line(cx + aw - z(7), cy - z(7) - ah + t, cx + aw + t * 0.3, cy - z(7) + t * 0.5, 1)
				gfx.line(cx + aw - z(7), cy - z(7) + ah + t, cx + aw + t * 0.3, cy - z(7) + t * 0.5, 1)
				gfx.line(cx - aw + z(7), cy + z(7) - ah + t, cx - aw - t * 0.3, cy + z(7) + t * 0.5, 1)
				gfx.line(cx - aw + z(7), cy + z(7) + ah + t, cx - aw - t * 0.3, cy + z(7) + t * 0.5, 1)
			end
		end

		-- barre de défilement
		S.sb = nil
		if maxScroll > 0 then
			local tx, tw = gfx.w - M - z(10), z(10)
			local th = bottom - top
			local bh = math.max(z(36), th * th / total)
			local sy = top + (th - bh) * (S.scroll / maxScroll)
			fillRound(tx, top, tw, th, z(5), K.sub)
			local hov = S.sbDrag or (gfx.mouse_x >= tx - z(4) and gfx.mouse_x < tx + tw + z(4) and gfx.mouse_y >= sy and gfx.mouse_y < sy + bh)
			fillRound(tx, sy, tw, bh, z(5), hov and K.arrow or K.card2)
			S.sb = { x = tx - z(12), w = gfx.w - (tx - z(12)), top = top, h = th, ty = sy, th = bh, max = maxScroll }
		end

		-- bas : légende, état, boutons
		setc(K.bg) gfx.rect(0, bottom, gfx.w, gfx.h - bottom, 1)

		local by, bhh = bottom + z(8), z(40)
		local function button(x, w, label, bg, fg, fn, size)
			local hov = gfx.mouse_x >= x and gfx.mouse_x < x + w and gfx.mouse_y >= by and gfx.mouse_y < by + bhh
			if hov then Theme.overButton = true end
			fillRound(x, by, w, bhh, z(10), hov and Theme.mix(bg, K.white, 0.08) or bg)
			text(label, x, by + (bhh - z(size * FONT) * 1.25) / 2, w, fg, size, "c")
			hit(x, by, w, bhh, fn)
		end
		local busy = S.busy or S.scan ~= nil or S.net ~= nil
		local b1, b2, b4 = z(110), z(120), z(100)
		-- œil (comme dans Régions) : ouvert = ignorés affichés, fermé = masqués
		local EYE = 190
		if not S.eyeImg then S.eyeImg = (Theme.loadimg and Theme.loadimg(EYE, "Eye.png") or (LoadIcn and LoadIcn("Eye.png", EYE).Icon) or -1) >= 0 end
		do
			local ex, es = xL, bhh
			local hov = gfx.mouse_x >= ex and gfx.mouse_x < ex + es and gfx.mouse_y >= by and gfx.mouse_y < by + es
			local iw, ih = gfx.getimgdim(EYE)
			if S.eyeImg and iw and iw > 0 then
				local fw = math.floor(iw / 2)
				gfx.a = hov and 0.85 or 1
				gfx.blit(EYE, 1, 0, S.showIgn and 0 or fw, 0, fw, ih, ex, by, es, es)
				gfx.a = 1
			else
				fillRound(ex, by, es, es, z(10), K.card)
				text(S.showIgn and "◉" or "–", ex, by + z(8), es, K.text, 16, "c")
			end
			hit(ex, by, es, es, function()
				S.showIgn = not S.showIgn
				set("voirIgnores", S.showIgn and "1" or "0")
			end)
		end
		local x0 = xL + bhh + z(8)
		button(x0, b2, "Actualiser", K.card, K.text, function() if not busy then startScan() end end, 15)
		-- pas de bouton Synchroniser tant qu'un PC est injoignable ou que le réseau est vérifié
		if not S.offline and not S.net then
			-- reste-t-il quelque chose à copier (cases cochées) ? sinon : vert « À jour »
			local pending = 0
			for _, g in ipairs(S.groups or {}) do for _, it in ipairs(g.items) do if it.d ~= "--" then pending = pending + 1 end end end
			for _, t in ipairs(S.titres or {}) do if t.d ~= "=" and t.d ~= "--" then pending = pending + 1 end end
			local upToDate = not busy and pending == 0
			local label = S.busy and (S.status or "…") or busy and "…" or upToDate and "À jour" or "Synchroniser"
			local bg = busy and K.card2 or upToDate and hexc("33b830") or hexc("2f80d1")  -- vert « À jour » (REAPER 7) / bleu action
			local fg = busy and K.muted or K.white
			button(x0 + b2 + z(8), W - (x0 - xL) - b2 - b4 - z(16), label, bg, fg,
				function() if not busy and not upToDate then runSync() end end, 16)
		end
		button(gfx.w - M - b4, b4, "Fermer", K.card, K.text, function() S.quit = true end, 15)

		-- poignée de redimensionnement (coin bas-droit)
		setc(K.dim)
		for k = 1, 3 do
			local d = z(4) * k
			gfx.line(gfx.w - 2 - d, gfx.h - 2, gfx.w - 2, gfx.h - 2 - d, 1)
		end

		-- bulle d'aide (par-dessus tout)
		local tip = S.tip
		S.tip = nil
		if tip and tip.close then
			local pad, lh = z(12), z(12 * FONT * 1.45)
			font(12)
			-- retour à la ligne automatique si la bulle dépasse la fenêtre
			local maxw = gfx.w - 2 * M - 2 * pad
			-- chemin : coupé après les « \ » pour tenir dans la largeur
			if tip.path then
				local out, cur = {}, ""
				for seg in tip.path:gmatch("[^\\]+\\?") do
					if cur ~= "" and gfx.measurestr(cur .. seg) > maxw then out[#out + 1] = cur cur = "    " .. seg
					else cur = cur .. seg end
				end
				if cur ~= "" then out[#out + 1] = cur end
				local lead = tip.path:match("^\\+")
				if lead and out[1] then out[1] = lead .. out[1] end
				tip.lines = out
			end
			local lines, first = {}, {}
			for k, l in ipairs(tip.lines) do
				local indent = l:match("^(%s*)") or ""
				local cur = ""
				for word in l:gmatch("%S+") do
					local try = (cur == "") and (indent .. word) or (cur .. " " .. word)
					if cur ~= "" and gfx.measurestr(try) > maxw then
						lines[#lines + 1] = cur
						first[#lines] = (k == 1)
						cur = indent .. "   " .. word
					else
						cur = try
					end
				end
				lines[#lines + 1] = cur
				first[#lines] = (k == 1)
			end
			tip.lines, tip.first = lines, first
			local tw = 0
			for _, l in ipairs(tip.lines) do tw = math.max(tw, gfx.measurestr(l)) end
			-- ligne riche (dates) : police plus grande, segments colorés
			local RS, rh, rw = 16, 0, 0
			if tip.rich then
				font(RS)
				for _, sg in ipairs(tip.rich) do rw = rw + gfx.measurestr(sg[1]) end
				rh = z(RS * FONT * 1.4)
				tw = math.max(tw, rw)
				font(12)
			end
			tw = math.min(tw + 2 * pad, gfx.w - 2 * M)
			local th = #tip.lines * lh + rh + 2 * pad
			local tx = math.max(M, math.min(tip.x, gfx.w - M - tw))
			local ty = tip.y
			if ty + th > gfx.h - z(6) then ty = tip.y - tip.h - z(8) - th end
			ty = math.max(z(6), ty)
			fillRound(tx, ty, tw, th, z(10), K.sub)
			outlineRound(tx, ty, tw, th, z(10), tip.col, math.max(1, z(1.5)))
			if tip.rich then
				font(RS)
				gfx.x, gfx.y = tx + pad, ty + pad
				for _, sg in ipairs(tip.rich) do setc(sg[2] == "ok" and LEDGREEN or K[sg[2]] or K.text) gfx.drawstr(sg[1]) end
			end
			for k, l in ipairs(tip.lines) do
				local c = tip.first[k] and tip.col or K.text
				if tip.rich then c = K.amber end
				text(l, tx + pad, ty + pad + rh + (k - 1) * lh, tw - 2 * pad + z(4), c, 12)
			end
			if not tip.passive then hit(tx, ty, tw, th, function() S.helpFor = nil end) end
		end
	end

	--------------------------------------------------------------------------------------------
	-- Boucle
	--------------------------------------------------------------------------------------------
	local wx, wy = LoadWindowPos(WINPOS)
	local ww = tonumber(reaper.GetExtState(EXTS, "w")) or z(540)
	local wh = tonumber(reaper.GetExtState(EXTS, "h")) or z(220)
	if ww < z(380) then ww = z(540) end
	if wh < z(180) then wh = z(220) end
	gfx.init(TITLE, ww, wh, 0, wx, wy)
	startScan()

	local wasDown = false
	local downHit = nil
	local loopBody
	local crashed = false
	local function loop()
		local ok, err = xpcall(loopBody, debug.traceback)
		if not ok then
			crashed = (crashed or 0) + 1
			dbg("ERREUR dans la fenêtre :", err)
			if crashed == 1 then
				reaper.ShowConsoleMsg("Stage – Synchro : erreur\n" .. tostring(err) .. "\n(détails dans " .. DBG .. ")\n")
			end
			S.status = "Erreur (voir Synchro-debug.log)"
			S.scan = nil
			if crashed < 20 then reaper.defer(loop) else gfx.quit() end
		end
	end
	loopBody = function()
		stepNet()
		stepScan()
		pollSync()
		local ch = gfx.getchar()
		if ch == 27 or ch == -1 or S.quit then
			SaveWindowPos(WINPOS)
			reaper.SetExtState(EXTS, "w", tostring(gfx.w), true)
			reaper.SetExtState(EXTS, "h", tostring(gfx.h), true)
			gfx.quit()
			return
		end
		if gfx.mouse_wheel ~= 0 and (gfx.mouse_cap & 4) == 4 then
			setZoom(gfx.mouse_wheel > 0 and 1 or -1)
			gfx.mouse_wheel = 0
		elseif gfx.mouse_wheel ~= 0 then
			S.scroll = S.scroll - gfx.mouse_wheel / 120 * z(58)
			gfx.mouse_wheel = 0
		end
		S.zr = nil
		draw()
		-- clics : action au relâchement, sur la même zone qu'à l'appui
		local down = (gfx.mouse_cap & 1) == 1

		-- redimensionnement à la souris : bord droit, bord bas ou coin (fenêtre sans cadre)
		local RZ = math.max(14, z(12))
		local CZ = math.max(48, z(40)) -- coin bas-droit : zone à la taille du doigt
		local inCorner = gfx.mouse_x >= gfx.w - CZ and gfx.mouse_y >= gfx.h - CZ
			and gfx.mouse_x < gfx.w + 2 and gfx.mouse_y < gfx.h + 2
		local onR = inCorner or (gfx.mouse_x >= gfx.w - RZ and gfx.mouse_x < gfx.w + 2)
		local onB = inCorner or (gfx.mouse_y >= gfx.h - RZ and gfx.mouse_y < gfx.h + 2)
		local hasJS = reaper.JS_Window_Find and reaper.JS_Window_SetPosition and reaper.JS_Window_GetRect
		if hasJS and down and not wasDown and (onR or onB) and not S.rs then
			local hwnd = reaper.JS_Window_Find(TITLE, true)
			local ok, l, t, r, b = false
			if hwnd then ok, l, t, r, b = reaper.JS_Window_GetRect(hwnd) end
			if ok and l and t and r and b then
				local mx, my = reaper.GetMousePosition()
				S.rs = { hwnd = hwnd, r = onR, b = onB, mx = mx, my = my, l = l, t = t, w = r - l, h = b - t }
			end
		end
		if S.rs then
			if down then
				local rs = S.rs
				local mx, my = reaper.GetMousePosition()
				local nw = rs.r and math.max(z(380), rs.w + mx - rs.mx) or rs.w
				local nh = rs.b and math.max(z(180), rs.h + my - rs.my) or rs.h
				reaper.JS_Window_SetPosition(rs.hwnd, rs.l, rs.t, math.floor(nw), math.floor(nh))
			else
				S.rs = nil
				reaper.SetExtState(EXTS, "w", tostring(gfx.w), true)
				reaper.SetExtState(EXTS, "h", tostring(gfx.h), true)
			end
		end
		if hasJS and reaper.JS_Mouse_SetCursor and reaper.JS_Mouse_LoadCursor then
			local cr = S.rs and ((S.rs.r and S.rs.b) and 32642 or S.rs.r and 32644 or 32645)
				or (onR and onB and 32642) or (onR and 32644) or (onB and 32645)
			if cr and (S.rs or (gfx.mouse_x >= 0 and gfx.mouse_y >= 0)) then
				reaper.JS_Mouse_SetCursor(reaper.JS_Mouse_LoadCursor(cr))
			end
		end
		-- ascenseur : glisser le curseur, ou clic dans la piste = page suivante / précédente
		local sb = S.sb
		if down and not wasDown and sb and gfx.mouse_x >= sb.x and gfx.mouse_x < sb.x + sb.w
			and gfx.mouse_y >= sb.top and gfx.mouse_y < sb.top + sb.h then
			if gfx.mouse_y >= sb.ty and gfx.mouse_y < sb.ty + sb.th then
				S.sbDrag = { off = gfx.mouse_y - sb.ty }
			elseif gfx.mouse_y < sb.ty then
				S.scroll = S.scroll - sb.h * 0.9
			else
				S.scroll = S.scroll + sb.h * 0.9
			end
			S.sbClick = true
		end
		if S.sbDrag and sb and down then
			local range = sb.h - sb.th
			if range > 0 then S.scroll = (gfx.mouse_y - S.sbDrag.off - sb.top) / range * sb.max end
		end
		if not down then S.sbDrag = nil end

		-- réglette de taille : on glisse, la taille s'applique au relâchement
		local zr = S.zr
		if down and not wasDown and zr and gfx.mouse_x >= zr.x - z(12) and gfx.mouse_x <= zr.x + zr.w + z(12)
			and gfx.mouse_y >= zr.y and gfx.mouse_y < zr.y + zr.h then
			S.zDragging = true
		end
		if S.zDragging and zr then
			local v = DMIN + math.max(0, math.min(1, (gfx.mouse_x - zr.x) / zr.w)) * (DMAX - DMIN)
			S.zDrag = math.floor(v * 20 + 0.5) / 20
		end
		if S.zDragging and not down then
			S.zDragging = false
			local v = S.zDrag
			S.zDrag = nil
			if v then setZoomTo(v) end
		end
		local function at()
			for i = #hits, 1, -1 do
				local h = hits[i]
				if gfx.mouse_x >= h.x and gfx.mouse_x < h.x + h.w and gfx.mouse_y >= h.y and gfx.mouse_y < h.y + h.h then return h end
			end
		end
		if down and not wasDown then downHit = (not S.sbClick and not S.zDragging and not S.rs) and at() or nil end
		-- glisser le doigt dans la liste = faire défiler (et annule l'appui)
		if down and not wasDown and not S.sbClick and not S.zDragging and not S.rs and S.listTop
			and gfx.mouse_y >= S.listTop and gfx.mouse_y < S.listBot then
			S.touch = { y0 = gfx.mouse_y, s0 = S.scroll, moved = false }
		end
		if S.touch then
			if down then
				local dy = gfx.mouse_y - S.touch.y0
				if math.abs(dy) > z(10) then S.touch.moved = true end
				if S.touch.moved then S.scroll = S.touch.s0 - dy downHit = nil end
			else
				S.touch = nil
			end
		end
		if not down then S.sbClick = nil end
		if not down and wasDown then
			local h = at()
			if h and downHit and h.x == downHit.x and h.y == downHit.y then h.fn() end
			downHit = nil
		end
		wasDown = down
		gfx.update()
		reaper.defer(loop)
	end
	loop()
end

-------------------------------------------------------------------------------------------------------------
-- ANCIENNE FENÊTRE « STRUCTURE DU MORCEAU » (OldRegion) : NewRegion la lance quand Player.rpp n'est pas ouvert
-------------------------------------------------------------------------------------------------------------

-- Fonction pour extraire les snapshots du projet
local function extractSnapshots()
	local snapshots = {}
	local SnapList = {}
	local _, projectFileName = reaper.EnumProjects(-1, "")

	if not projectFileName or projectFileName == "" then
		reaper.ShowConsoleMsg("Attention: Le projet n'a pas encore été sauvegardé.\n")
		return snapshots
	end

	local file = io.open(projectFileName, "r")
	if not file then
		reaper.ShowConsoleMsg("Erreur: Impossible d'accéder au fichier du projet.\n")
		return snapshots
	end

	-- Lecture ligne par ligne pour réduire l'utilisation mémoire
	for line in file:lines() do
		if line:find("<SWSSNAPSHOT") then
			local title = line:match('"([^"]*)"')
			local index = line:match('"[^"]*"%s+(%d+)')
			if title and index then
				table.insert(SnapList, { title = title, index = tonumber(index) })
			end
		end
	end
	file:close()

	-- Trier par index
	table.sort(SnapList, function(a, b) return a.index < b.index end)
	for _, snap in ipairs(SnapList) do
		table.insert(snapshots, {title=snap.title})
	end
	return snapshots
end

-- Fonction pour vérifier s'il existe des items vidéo sur une piste non mutée
function IsVideo()
    local project = 0 -- 0 = projet courant
    local trackCount = reaper.CountTracks(project)

    for i = 0, trackCount - 1 do
        local track = reaper.GetTrack(project, i)
        -- Vérifier si la piste est mutée
        local isMuted = reaper.GetMediaTrackInfo_Value(track, "B_MUTE") == 1

        -- Si la piste n'est pas mutée, vérifier si elle contient des éléments vidéo
        if not isMuted then
            local itemCount = reaper.CountTrackMediaItems(track)
            for j = 0, itemCount - 1 do
                local item = reaper.GetTrackMediaItem(track, j)
                local take = reaper.GetActiveTake(item)

                if take then
                    local source = reaper.GetMediaItemTake_Source(take)
                    local sourceType = reaper.GetMediaSourceType(source, "")

                    -- Si c'est un item vidéo et la piste n'est pas mutée, c'est la piste vidéo affichée
                    if sourceType == "VIDEO" then
                        return true
                    end
                end
            end
        end
    end

    return false -- Aucune piste avec vidéo visible trouvée
end

-- Fonction qui affiche une carte du morceau
function ShowRegions()
	Theme.setTips({ ["QSave.png"] = "Enregistrer le morceau", ["Qsave.png"] = "Enregistrer le morceau" }) -- bulles d'aide propres à cette fenêtre

    -- Variables de la fenêtre
	local ProjectName = reaper.GetProjectName(0) if (ProjectName == "" or ProjectName == PlayerProject) then return end
	local Window_Name = "RegionsDisplay"
    local windowX, windowY = LoadWindowPos(Window_Name)
    local running = true
    local Gap = 20
    local ButtonHeight = 64 -- régions : place pour un nom bien lisible + les mesures
	local ProjectTitle = reaper.GetProjectName(0):match("(.+)%..+$")
	local ProjectLength = reaper.GetProjectLength(0) -- Obtenir la durée totale du projet (en secondes)
	local FontSize = 25
	local CurrentRegion = nil
	local CurrentSnap = tonumber(reaper.GetExtState(SnapWindow, "CurrSnap"..ProjectName)) ---
	local FirsTopened = reaper.GetExtState(Window_Name, "Opened") == ""
	local Decompte = reaper.GetExtState(Window_Name, "Decompte") == "true" and true or false
	local cursor_pos = reaper.GetCursorPosition() -- Obtenir la position actuelle du curseur de lecture (en secondes)
	local beats, measures = reaper.TimeMap2_timeToBeats(0, cursor_pos) -- Convertir la position du curseur en beats
	local measure_str = string.format("%d:%d", measures, math.floor(beats))
	local toggle_state = true -- track visibles
	-- relance après redimensionnement : on reprend l'état, sans re-cacher les pistes ni changer de screenset
	local relayout = RegionsRelayout
	RegionsRelayout = nil
	if relayout then toggle_state = relayout.state end

	local Pointer    = LoadIcn("Pointeur.png",0)-- Charger l'image du pointeur
	local Metronome	 = LoadIcn("Metronome.png",1)
	local AutoRepeat = LoadIcn("AutoRepeat.png",2)
	local PlayStop   = LoadIcn("PlayStop.png",3)
	local CountIn    = LoadIcn("CountIn.png",4)
	local Play       = LoadIcn("Play.png",5)  -- Ajout de l'icône Play
	local SnapShots	 = LoadIcn("SnapShots.png",6)
	local Video	 	 = LoadIcn("Video.png",7)
	local Quit		 = LoadIcn("Quit.png",8)
	local TSelLeft   = LoadIcn("TSelLeft.png",9)
	local TSelRight  = LoadIcn("TSelRight.png",10)
	local All        = LoadIcn("All.png",11)
	local NoOne      = LoadIcn("NoOne.png",12)
	local Monkey     = LoadIcn("Eye.png",13)
	local QSave		 = LoadIcn("QSave.png",14)

	-- empeche l'ouverture d'une deuxieme instance tant que quit() n'a pas été executé
	-- « Running » = heure du dernier affichage : si la fenêtre a planté, l'heure ne bouge plus
	-- et on peut la relancer (avant, un plantage laissait "true" et bloquait toute réouverture)
	local runStamp = tonumber(reaper.GetExtState(Window_Name, "Running"))
	if runStamp and reaper.time_precise() - runStamp < 2 then return end
	reaper.SetExtState(Window_Name, "Running", tostring(reaper.time_precise()), false)


	local function ShowUI(forced)
		-- Ne rien faire si on force un état qui est déjà celui actuel
		if forced ~= nil and forced == toggle_state then return end

		local track_count = reaper.CountTracks(0)

		-- Déterminer le nouvel état à appliquer
		local new_state = forced ~= nil and forced or not toggle_state
		local status = new_state and 1 or 0

		-- (05/12/2026) plus de changement de screenset (perturbant)

		for i = 0, track_count - 1 do
			local track = reaper.GetTrack(0, i)
			if reaper.GetMediaTrackInfo_Value(track, "I_RECARM") ~= 1 then
				reaper.SetMediaTrackInfo_Value(track, "B_SHOWINTCP", status)
				reaper.SetMediaTrackInfo_Value(track, "B_SHOWINMIXER", status)
			end
		end

		toggle_state = new_state
		-- (05/12/2026) état choisi à la main (œil) : retenu pour la prochaine ouverture
		if forced == nil then reaper.SetExtState("Stage", "StructEye", new_state and "1" or "0", true) end
		reaper.TrackList_AdjustWindows(false)
	end

	local function SpecSave()
		reaper.Main_SaveProject(0, false)
	end

	local function quit()
		running = false
		reaper.SetExtState(Window_Name, "Running","false",false)
		SaveWindowPos(Window_Name)
		gfx.quit()
		-- ShowUI(true) remet déjà le screenset 1 si besoin : on ne le recharge pas une 2e fois
		-- (ni la barre d'outils, jamais changée) — évite le « hoquet » à la fermeture
		ShowUI(true)
		return
	end

	-- (05/12/2026) l'œil reprend l'état de la dernière fois (fermé par défaut)
	if not relayout then ShowUI(reaper.GetExtState("Stage", "StructEye") ~= "0") end
	gfx.setfont(1, Theme.font, FontSize)
	---------------------------------------------------------------------------------------------------------------- CALCUL DIMENSIONS FENETRE
	local MainWidth, _ = GetWSize()
    local window_width = (MainWidth/3*2)
	-- largeur choisie par l'utilisateur (la hauteur suit le contenu)
	local savedW, savedH = Theme.savedSize("Structure du morceau")
	if savedW then window_width = savedW end
	if relayout and relayout.width then window_width = relayout.width end
    local window_height =  150
	gfx.w = window_width

	---------------------------------------------------------------------------------------------------------------- CREATION DU TITRE
	local TotalBeats = reaper.TimeMap2_timeToQN(0, ProjectLength) -- Convertit en quarter notes (beats)

	local GrossBpm   =  TotalBeats == 0 and  reaper.Master_GetTempo() or TotalBeats / ProjectLength * 60
	GrossBpm = roundToStep(GrossBpm,5) -- arrondi à l'unité la + proche

	local Titre = "   "..ProjectTitle.."   " -- le tempo est dans l'afficheur LCD à droite du titre
	if FirsTopened then
		reaper.CSurf_OnPlayRateChange(1)
		reaper.SetExtState(Window_Name,"Opened","true",false)
	end
	---------------------------------------------------------------------------------------------------------------- CREATION OBJET TITRE

	-- titre + boutons ▼ ▲ : ensemble centré, pas plus large que la rangée des BPM (12 x 45 px),
	-- boutons à la hauteur des BPM (35 px) ; la police du titre réduit si besoin
	local BPM_ROW_W, RATE_BTN, RATE_GAP = 12 * 45, 35, 6
	local TitleBoxFntSz = 40
	local TitleBoxFont = Theme.font
	local tw, th
	repeat
		gfx.setfont(1, TitleBoxFont, TitleBoxFntSz)
		tw, th = gfx.measurestr(Titre)
		if tw + RATE_GAP + math.max(130, 3 * (th + 8)) + 2 * (RATE_GAP + th + 8) <= BPM_ROW_W or TitleBoxFntSz <= 18 then break end
		TitleBoxFntSz = TitleBoxFntSz - 1
	until false
	local TitleBoxW, TitleBoxH = tw, th + 8
	RATE_BTN = TitleBoxH -- boutons carrés, exactement la hauteur du titre
	local LCDW = math.max(130, math.floor(TitleBoxH * 3)) -- afficheur LCD du tempo : 3 chiffres + multiplicateur
	local groupW = TitleBoxW + RATE_GAP + LCDW + 2 * (RATE_GAP + RATE_BTN)
	-- centré en hauteur sur la bande du haut (celle de l'afficheur : y 5, hauteur 80)
	local TitleBoX, TitleBoxY = math.floor((gfx.w - groupW) / 2), 5 + math.floor((80 - TitleBoxH) / 2)

	local TitleBox = createButton(TitleBoX, TitleBoxY, TitleBoxW, TitleBoxH,Titre,bleu_clair,blanc,TitleBoxFntSz,FlagHVCent,
		function (self)
			reaper.CSurf_OnPlayRateChange(1)
		end
	)

	-- vitesse : molette sur le titre ou boutons ▼ / ▲ ; ± 0,1 (entre 0,25 et 2)
	local function StepRate(step)
		local r = StageRateStep5(GrossBpm, reaper.Master_GetPlayRate(0), step)
		reaper.CSurf_OnPlayRateChange(r)
	end
	-- boutons ▼ (plus lent) et ▲ (plus vite) à droite du titre, centrés verticalement sur lui
	local rbY = TitleBoxY + math.floor((TitleBoxH - RATE_BTN) / 2)
	-- afficheur LCD du tempo réel (bpm x vitesse) ; le toucher remet la vitesse d'origine
	local LcdBox = createButton(TitleBoX + TitleBoxW + RATE_GAP, TitleBoxY, LCDW, TitleBoxH, "", bleu_clair, blanc, 20, FlagHVCent,
		function() reaper.CSurf_OnPlayRateChange(1) end)
	LcdBox.tip = "Tempo du morceau ; toucher = revenir à x1.0"
	local rx0 = TitleBoX + TitleBoxW + RATE_GAP + LCDW
	local RateMinus = createButton(rx0 + RATE_GAP, rbY, RATE_BTN, RATE_BTN,
		"", bleu_clair, ButTxtCol, 20, FlagHVCent, function() StepRate(-0.1) end)
	local RatePlus = createButton(rx0 + RATE_GAP + RATE_BTN + RATE_GAP, rbY, RATE_BTN, RATE_BTN,
		"", bleu_clair, ButTxtCol, 20, FlagHVCent, function() StepRate(0.1) end)
	RateMinus.arrow, RatePlus.arrow = "down", "up"
	local function DrawRateArrow(b)
		-- tracé ligne par ligne en pixels entiers : ▼ et ▲ strictement identiques (miroir)
		local c = b.FtColor or ButTxtCol
		gfx.set(c[1], c[2], c[3], 1)
		local H = math.max(8, math.floor(b.height * 0.3)) -- taille proportionnelle au bouton
		local W = 2 * math.floor(H * 0.9)
		local x0 = math.floor(b.x + (b.width - W) / 2 + 0.5)
		local y0 = math.floor(b.y + (b.height - H) / 2 + 0.5)
		for k = 0, H - 1 do
			local inset = math.floor(k * (W / 2) / H + 0.5) -- rétrécit de la base vers la pointe
			local y = (b.arrow == "down") and (y0 + k) or (y0 + H - 1 - k)
			gfx.rect(x0 + inset, y, W - 2 * inset, 1, 1)
		end
	end
	-- après le titre, et sous l'afficheur (en haut à droite : y 5, hauteur 80) pour qu'il ne couvre pas la frise
	local NextDisplay = math.max(TitleBox.y + TitleBox.height + math.floor(Gap / 2), 5 + 80 + math.floor(Gap / 2))

    ---------------------------------------------------------------------------------------------------------------- CREATION DES RÉGIONS

    local Lane2Regions = {} -- régions de la 2e lane (bandeau fin)
    local function GetRegions()
        -- Créer une table pour stocker toutes les régions
        local regions = {}
		--------------------------------------------------------------------------------------------                  1ERE PHASE CREATION 1 REGION SI AUCUNE
        -- Compter le nombre de marqueurs/régions dans le projet
        local num_markers = reaper.CountProjectMarkers(0)

		local CountRegions = 0
        for i = 0, num_markers - 1 do
			local retval, isrgn, rpos, rend = reaper.EnumProjectMarkers3(0, i)
				if isrgn and rend - rpos > 0.01 then CountRegions = CountRegions+1 end
			end
		-- région automatique seulement si le projet a une durée (sinon elle naît vide, longueur 0)
		if CountRegions == 0 and ProjectLength > 0 then
			local start_time = 0  -- Début de la région à 0
			reaper.AddProjectMarker(0, true, start_time, ProjectLength, ProjectTitle, -1)
			num_markers = reaper.CountProjectMarkers(0)

		end

		--------------------------------------------------------------------------------------------                  2EME PHASE REGIONS EXISTANTES
		-- lanes de régions (REAPER 7.x) : lane principale = 1re lane visible qui contient des régions,
		-- 2e lane = la suivante (affichée en bandeau fin sous les tuiles). Les autres lanes sont ignorées.
		local function laneOf(i)
			if not (reaper.GetRegionOrMarker and reaper.GetRegionOrMarkerInfo_Value) then return 0 end
			local _, guid = reaper.GetSetProjectInfo_String(0, "MARKER_GUID:" .. i, "", false)
			local rm = guid and guid ~= "" and reaper.GetRegionOrMarker(0, -1, guid)
			if not rm then return 0 end
			return math.floor(reaper.GetRegionOrMarkerInfo_Value(0, rm, "I_LANENUMBER") or 0)
		end
		local function laneHidden(l)
			return reaper.GetSetProjectInfo(0, "RULER_LANE_HIDDEN:" .. l, 0, false) == 1
		end
		local lanesUsed, laneByIdx = {}, {}
		for i = 0, num_markers - 1 do
			local _, isr, p0, p1 = reaper.EnumProjectMarkers3(0, i)
			if isr and p1 - p0 > 0.01 then
				local l = laneOf(i)
				laneByIdx[i] = l
				if not laneHidden(l) then lanesUsed[l] = true end
			end
		end
		local lanesSorted = {}
		for l in pairs(lanesUsed) do lanesSorted[#lanesSorted + 1] = l end
		table.sort(lanesSorted)
		local mainLane, secondLane = lanesSorted[1] or 0, lanesSorted[2]
		for k in pairs(Lane2Regions) do Lane2Regions[k] = nil end
        -- Parcourir tous les marqueurs/régions
        for i = 0, num_markers - 1 do
            local retval, isrgn, pos, rgnend, name, markrgnindexnumber, color = reaper.EnumProjectMarkers3(0, i)
            local lane = laneByIdx[i] or 0
            if isrgn and secondLane and lane == secondLane and rgnend - pos > 0.01 then
                local raw = color == 0 and {0,0.5,1} or Hex2Rgb(color)
                table.insert(Lane2Regions, { index = markrgnindexnumber, name = name, rawColor = raw,
                    pos = pos, endpos = rgnend, duration = rgnend - pos })
            end
            -- Vérifier si c'est une région de la lane principale (on ignore les régions de longueur nulle)
            if isrgn and rgnend - pos > 0.01 and lane == mainLane then
                -- Convertir la position en mesures
                local startppq = reaper.TimeMap2_timeToQN(0, pos)
                local startMeasure = reaper.TimeMap_QNToMeasures(0, startppq)

                -- Calculer la longueur en mesures
                local endppq = reaper.TimeMap2_timeToQN(0, rgnend)
                local lengthMeasures = reaper.TimeMap_QNToMeasures(0, endppq) - startMeasure

                -- Convertir la couleur native en format RGBA
				-- la couleur par defaut est bleue mais 0 est renvoyé
                local rawColor = color == 0 and {0,0.5,1} or Hex2Rgb(color)
                local colorRGBA = Theme.soft(rawColor) -- adoucie selon le thème
 				local label = name.."\n"..startMeasure.." - "..startMeasure+lengthMeasures-1
				local _,TextWidth = TextWidth(label)
                -- Ajouter la région à la table
                table.insert(regions, {
                    index = markrgnindexnumber,
                    name = name,
					color=color,
                    rawColor = rawColor,
                    bgcolor = colorRGBA,
                    startMeasure = startMeasure,
                    length = lengthMeasures,
                    pos = pos,
                    endpos = rgnend,
					duration= rgnend-pos,
					label = label,
					TextWidth = TextWidth
                })

            end
        end
        -- Trier la table par ordre croissant de mesure de début
        table.sort(regions, function(a, b)
            return a.pos < b.pos
        end)

		--------------------------------------------------------------------------------------------                  3EME PHASE VERIFICATION TROUS  AJOUT REGIONS FICTIVES
        local temp_regions = {}

        -- Vérifier s'il y a des trous entre les régions
        for i = 1, #regions do
            local end_pos = regions[i].endpos
            local next_start = i < #regions and regions[i+1].pos or ProjectLength

            -- S'il y a un trou entre cette région et la suivante (ou la fin du projet)
            if math.floor(end_pos*1000) < math.floor(next_start*1000) then
                -- Convertir la position en mesures
                local startppq = reaper.TimeMap2_timeToQN(0, end_pos)
                local startMeasure = reaper.TimeMap_QNToMeasures(0, startppq)

                -- Calculer la longueur en mesures
                local endppq = reaper.TimeMap2_timeToQN(0, next_start)
                local lengthMeasures = reaper.TimeMap_QNToMeasures(0, endppq) - startMeasure

                local label = "No Name\n"..startMeasure.." - "..startMeasure+lengthMeasures-1
                local _,TextWidth = TextWidth(label)

                -- Ajouter la région temporaire
                table.insert(temp_regions, {
                    index = -1, -- Marquer comme temporaire
                    name = "No Name",
                    color = 0,
                    bgcolor = {0.5, 0.5, 0.5}, -- Gris pour les régions temporaires
                    startMeasure = startMeasure,
                    length = lengthMeasures,
                    pos = end_pos,                     		-- le debut de la mesure fictive est la fin de la precedente mesure existante
                    endpos = next_start,					-- la fin de la mesure fictive est le debut de la prochaine  mesure  existant
					duration= next_start - end_pos,          -- la durée est donc le debut de la prochaine  mesure existante - fin de la precedente mesure existante
                    label = label,
                    TextWidth = TextWidth,
                    isTemp = true -- Marquer comme temporaire
                })
            end
        end
        for _, region in ipairs(temp_regions) do
            table.insert(regions, region)
        end
        -- Trier la table par ordre croissant de mesure de début
        table.sort(regions, function(a, b)
            return a.pos < b.pos
        end)

        return regions
    end
	local regions = GetRegions()

	local buttons = {}
	local RegButtons = {}
	local BtnX = Gap
	local scale =  window_width / ProjectLength
	local DrawWidth = window_width-(2*Gap)
	local BtnGap = 2
    ---------------------------------------------------------------------------------------------------------------- CREATION BOUTONS DES RÉGIONS
	local RegObj = {x=0,y=0,width=0,height=0,Name="RegObj"}
    --for i, region in ipairs(all_regions) do
    for i, region in ipairs(regions) do

		local buttonWidth = DrawWidth / ProjectLength*region.duration -- Ajoute une marge
		local ScaledFont = Text2Width(region.label, buttonWidth-10, Theme.font, 25, 8)

       -- Créer un bouton pour chaque région
	   RegObj.x,RegObj.y = Gap,NextDisplay
        local button = createButton(
			BtnX, NextDisplay, buttonWidth - BtnGap, ButtonHeight,
			region.label, region.bgcolor, blanc, ScaledFont, FlagHCenter,
			function()
				-- positionner le curseur de lecture au debut
				reaper.SetEditCurPos(region.pos, true, true)
				-- si la region a déjà été cliquée  on y cree une time selection
				if CurrentRegion == region.index then
					reaper.GetSet_LoopTimeRange(true, false, region.pos, region.endpos, false)
					if reaper.GetPlayStateEx(0) == 0 then
						if Decompte then
							DoCountIn()
						else
							reaper.OnPlayButton()-- play
						end
					else
						reaper.OnStopButton() -- Stop
						reaper.Main_OnCommand(40020,0) -- Time selection: Remove (unselect) time selection and loop points
					end
				else
				-- si la region n'etait pas antérieurment cliquée
					reaper.Main_OnCommand(40020,0) -- Time selection: Remove (unselect) time selection and loop points
					CurrentRegion = region.index
				end
			end)

        button.kind = "region"
        button.regionColor = region.rawColor or region.bgcolor
        button.rpos, button.rend = region.pos, region.endpos
        table.insert(RegButtons, button)
        table.insert(buttons, button)
		BtnX = BtnX + buttonWidth
		RegObj.width = RegObj.width + buttonWidth
		RegObj.height = ButtonHeight
    end

	-- Calculer la position horizontale du pointeur
	Pointer.x = RegObj.x + (RegObj.width / ProjectLength) * cursor_pos
	-- Position y du pointeur (au-dessus de RegObj)
	Pointer.Scale = 0.5
	Pointer.y = RegObj.y - (Pointer.H*Pointer.Scale)
	---------------------------------------------------------------------------------------------------------------- AFFICHAGE DE LA TIME SELECTION
    -- Créer l'objet TimeSel pour la time selection
    local TimeSel = {
        start = 0,
        stop = 0,
        x1 = 0,
        x2 = 0,
        y = RegObj.y - 10,  -- 25px au-dessus de la barre de régions
        height = 4,  -- 3px d'épaisseur
        color = gris,
        visible = false
    }

    -- Initialiser l'icône Play pour TimeSel
    --Play.Scale = 0.5

	NextDisplay = NextDisplay+ ButtonHeight
	---------------------------------------------------------------------------------------------- 2E LANE : BANDEAU FIN SOUS LES TUILES
	local Lane2Btns = {}
	local LANE2_H = 30 -- assez haut pour le doigt, reste discret
	if Lane2Regions and #Lane2Regions > 0 then
		local y2 = NextDisplay + 4
		for _, r in ipairs(Lane2Regions) do
			local x2 = Gap + DrawWidth / ProjectLength * r.pos
			local w2 = math.max(8, DrawWidth / ProjectLength * r.duration - BtnGap)
			local col = Theme.soft(r.rawColor)
			local b = createButton(x2, y2, w2, LANE2_H, r.name, col, BestTextCol(col),
				Text2Width(r.name, w2 - 8, Theme.font, 17, 8), FlagHVCent,
				function()
					reaper.SetEditCurPos(r.pos, true, true)
					if CurrentRegion == r.index then
						reaper.GetSet_LoopTimeRange(true, false, r.pos, r.endpos, false)
						if reaper.GetPlayStateEx(0) == 0 then
							if Decompte then DoCountIn() else reaper.OnPlayButton() end
						else
							reaper.OnStopButton()
							reaper.Main_OnCommand(40020,0)
						end
					else
						reaper.Main_OnCommand(40020,0)
						CurrentRegion = r.index
					end
				end)
			b.rpos, b.rend = r.pos, r.endpos
			b.kind = "lane2"
			table.insert(Lane2Btns, b)
		end
		RegObj.lane2Bottom = y2 + LANE2_H
		NextDisplay = y2 + LANE2_H
	end
	NextDisplay = NextDisplay + Gap
	----------------------------------------------------------------------------------------------------------------- CREATION DES BOUTONS MUSICIENS

		-- Fonction pour obtenir les pistes lead/bus avec des tags pour mute ou solo
	local function GetLeadTracksWithTags()
	  local leadTracks = {}
	  local trackCount = reaper.CountTracks(0)

	  -- Parcourir toutes les pistes du projet
	  for i = 0, trackCount - 1 do
		local track = reaper.GetTrack(0, i)

		-- Vérifier si la piste a un tag "lead"
		local retval, trackName = reaper.GetTrackName(track)

		-- Récupérer les tags de la piste
		local _, notes = reaper.GetSetMediaTrackInfo_String(track, "P_NOTES", "", false)

		-- Vérifier si cette piste est un lead/bus et a des tags pour mute ou solo
		local isLead =   string.match(string.lower(notes), "lead")
		local hasMuteTag = string.match(string.lower(notes), "mute")
		local hasSoloTag = string.match(string.lower(notes), "solo")

		-- Vérifier également les relations de groupe
		local isGroupMaster = false

		-- Utiliser GetSetTrackGroupMembership pour vérifier les appartenances aux groupes
		local muteLeadFlags = reaper.GetSetTrackGroupMembership(track, "MUTE_LEAD", 0, 0)
		if muteLeadFlags ~= 0 then isGroupMaster = true	end

		local soloLeadFlags = reaper.GetSetTrackGroupMembership(track, "SOLO_LEAD", 0, 0)
		if soloLeadFlags ~= 0 then  isGroupMaster = true end

		local volumeLeadFlags = reaper.GetSetTrackGroupMembership(track, "VOLUME_LEAD", 0, 0)
		if volumeLeadFlags ~= 0 then isGroupMaster = true end

		-- Si c'est une piste lead avec des tags pertinents ou un maître de groupe, l'ajouter au résultat
		if (isLead and (hasMuteTag or hasSoloTag)) or isGroupMaster then
		  local trackInfo = {
			track = track,
			TrackId = i,
			name = trackName,
			isMuteLeader = (muteLeadFlags ~= 0),
			isSoloLeader = (soloLeadFlags ~= 0),
			isVolumeLeader = (volumeLeadFlags ~= 0),
			hasMuteTag = hasMuteTag,
			hasSoloTag = hasSoloTag,
			isMuted = reaper.GetMediaTrackInfo_Value(track, "B_MUTE") == 1
		  }

		  table.insert(leadTracks, trackInfo)
		end
	  end

	  return leadTracks
	end
	-- Une piste « lead/bus » n'a de bouton que si au moins une de ses pistes dépendantes
	-- contient des items : enfants du dossier, pistes qui lui envoient (sends), suiveurs de
	-- ses groupes mute/solo/volume (et de proche en proche), ou la piste elle-même.
	local function LeadHasContent(lead)
		local seen, todo = {}, { lead }
		local function add(tr) if tr and not seen[tr] then todo[#todo + 1] = tr end end
		local nTr = reaper.CountTracks(0)
		while #todo > 0 do
			local tr = table.remove(todo)
			if not seen[tr] then
				seen[tr] = true
				if reaper.CountTrackMediaItems(tr) > 0 then return true end
				-- enfants du dossier
				local idx = math.floor(reaper.GetMediaTrackInfo_Value(tr, "IP_TRACKNUMBER")) - 1
				if reaper.GetMediaTrackInfo_Value(tr, "I_FOLDERDEPTH") == 1 then
					local depth = 1
					for j = idx + 1, nTr - 1 do
						local c = reaper.GetTrack(0, j)
						add(c)
						depth = depth + reaper.GetMediaTrackInfo_Value(c, "I_FOLDERDEPTH")
						if depth <= 0 then break end
					end
				end
				-- pistes qui envoient vers cette piste (réceptions)
				for r = 0, reaper.GetTrackNumSends(tr, -1) - 1 do
					add(reaper.GetTrackSendInfo_Value(tr, -1, r, "P_SRCTRACK"))
				end
				-- suiveurs des groupes dont cette piste est meneuse
				for _, g in ipairs({ "MUTE", "SOLO", "VOLUME" }) do
					local lf = reaper.GetSetTrackGroupMembership(tr, g .. "_LEAD", 0, 0)
					if lf ~= 0 then
						for j = 0, nTr - 1 do
							local o = reaper.GetTrack(0, j)
							if o ~= tr and (reaper.GetSetTrackGroupMembership(o, g .. "_FOLLOW", 0, 0) & lf) ~= 0 then add(o) end
						end
					end
				end
			end
		end
		return false
	end

	local AllBtn,NoOneBtn = nil,nil
	local Musicians = {}
	for _, m in ipairs(GetLeadTracksWithTags()) do
		if LeadHasContent(m.track) then Musicians[#Musicians + 1] = m end -- bus vide : pas de bouton
	end

	local MusiciansBtn = {}
	local MusicBtns = {}
	local function CreateMusiciansBtns(MusiciansPos)
		MusiciansBtn = {}
		local IcnSize = 50
		local btnSpacing = 5
		local button_width, button_height = (DrawWidth -(2*(IcnSize+btnSpacing))-((#Musicians-1)*btnSpacing)) / #Musicians, IcnSize
		local xpos = Gap

		AllBtn = createButton(
			xpos, NextDisplay,
			IcnSize, IcnSize, {Icon=All.Icon,frames=3}, bleu_clair, ButTxtCol, 30, FlagHVCent,
			function()
				for i, button in ipairs(MusiciansBtn) do
					local track = button.track
					reaper.CSurf_OnMuteChange(track, 0)
				end
			end
		)

		local xpos= xpos+ IcnSize+btnSpacing
		for i, Musician in ipairs(Musicians) do

			NextDisplay = MusiciansPos or NextDisplay
			-- Choisir une couleur basée sur l'index
			local btnColor = MusicOn -- musicien actif (vert du thème, adouci)
			local x_pos = Gap+(IcnSize+btnSpacing) + (i - 1) * (button_width + btnSpacing)
			local button=createButton(

				x_pos,NextDisplay, button_width, button_height,
				Musician.name,
				btnColor, BestTextCol(btnColor), Text2Width(Musician.name,button_width,Theme.font), FlagHVCent,
				function(self)
                -- Fonction pour basculer le mute
					local track = Musician.track
					local currentMute = reaper.GetMediaTrackInfo_Value(track, "B_MUTE")
					local newMute = currentMute == 0 and 1 or 0
				-- Appel qui respecte les groupes de mute sans changer la sélection
					reaper.CSurf_OnMuteChange(track, newMute)
				-- Mettre à jour l'état du bouton
					self.isMuted = newMute == 1
				end
			)

			button.kind = "musician"
			button.name = Musician.name
			button.isMuted = Musician.isMuted
			button.track = Musician.track
			table.insert(MusiciansBtn,button)
		end
		xpos = xpos + IcnSize+btnSpacing

		NoOneBtn = createButton(
			DrawWidth +Gap - IcnSize, NextDisplay,
			IcnSize, IcnSize, {Icon=NoOne.Icon,frames=3}, bleu_clair, ButTxtCol, 30, FlagHVCent,
			function()
				for i, button in ipairs(MusiciansBtn) do
					local track= button.track
					reaper.CSurf_OnMuteChange(track, 1)
				end
			end
		)

		if #MusiciansBtn >0 then
			NextDisplay = NextDisplay + button_height + Gap
			MusicBtns={AllBtn,NoOneBtn}
		end

	end

	CreateMusiciansBtns()

	---------------------------------------------------------------------------------------------------------------- CREATION BOUTONS DES SNAPSHOTS
	local snapshots = {}

	if relayout and relayout.snapshots then
		snapshots = relayout.snapshots -- liste mise à jour par la fenêtre Snapshots
	elseif CurrentSnap then
		snapshots = DeserializeSnaps(reaper.GetExtState(SnapWindow, "Snap"..ProjectName))
	else
		snapshots = extractSnapshots()
		local retval = SerializeSnaps(snapshots)
		reaper.SetExtState(SnapWindow, "Snap"..ProjectName,retval,false)
	end

	-- Creation des boutons de Snapshot
	local SnapButtons = {}
	local function CreateSnapBtn(SnapPos)
		SnapButtons = {}
		local btnSpacing = 5
		local button_width, button_height = (DrawWidth -((#snapshots-1)*btnSpacing)) / #snapshots, 60
		for i, snapshot in ipairs(snapshots) do
			local x_pos = Gap + (i - 1) * (button_width + btnSpacing)
			NextDisplay = SnapPos or NextDisplay
			-- Choisir une couleur basée sur l'index
			local btnColor = randomPastelColor(i)
			table.insert(SnapButtons, createButton(
				x_pos,NextDisplay, button_width, button_height,
				snapshot.title,
				btnColor, BestTextCol(btnColor), Text2Width(snapshot.title,button_width-16,Theme.font,34,10), FlagHVCent,
				function()
					--  on garde en memoire le snapshot actuel et on le charge
					CurrentSnap	 = i
					reaper.SetExtState(SnapWindow, "CurrSnap"..ProjectName, i, false)
					if i <= 12 then
						reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_GET1") + i - 1, 0)
					else
						-- Charge le 12e snapshot
						reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_GET12"), 0)
						-- Ensuite NEXT jusqu’au snapshot ciblé
						for j = 13, i do
							reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_GET_NEXT"), 0)
						end
					end

				end
			))
		end
		if #SnapButtons >0 then NextDisplay = NextDisplay + button_height + Gap end
	end

	CreateSnapBtn()

    ---------------------------------------------------------------------------------------------------------------- CREATION BOUTONS TOOLBAR
		local BtnGap = 60
		local NbIcons = 4
		local IcnSize = 50
		local BtnStartX = (window_width-(NbIcons*IcnSize) - (BtnGap-1))/2
		local BtnStartY = NextDisplay --window_height - 60

		local VidBtn = createButton(
			BtnStartX, BtnStartY,
			IcnSize, IcnSize, {Icon=Video.Icon,frames=3}, bleu_clair, ButTxtCol, 30, FlagHVCent,
			function()
				reaper.Main_OnCommand(50125,0) --Video: Show/hide video window
			end
		)
		BtnStartX = BtnStartX  + BtnGap
		-- (04/12/2026) plus de bouton Snapshots : il est dans la barre d'outils
		-- (plus de métronome : bouton Métronome de la Main toolbar)
		local CntBtn = createButton(
			BtnStartX, BtnStartY,
			IcnSize, IcnSize, {Icon=CountIn.Icon,frames=3}, bleu_clair, ButTxtCol, 30, FlagHVCent,
			function(self)
				 Decompte = not Decompte
				reaper.SetExtState(Window_Name, "DoCountIn",tostring(DoCountIn),false)
			end
		)
		BtnStartX = BtnStartX  + BtnGap
		local RptBtn = createButton(
			BtnStartX, BtnStartY,
			IcnSize, IcnSize, {Icon=AutoRepeat.Icon,frames=3}, bleu_clair, ButTxtCol, 30, FlagHVCent,
			function(self)
					reaper.Main_OnCommand(1068,0) -- disable autorepeat
			end
		)
		BtnStartX = BtnStartX  + BtnGap
		local PlayBtn = createButton(
			BtnStartX, BtnStartY,
			IcnSize, IcnSize, {Icon=PlayStop.Icon,frames=3}, bleu_clair, ButTxtCol, 30, FlagHVCent,
			function(self)
					if  reaper.GetPlayStateEx(0) == 1 then
						reaper.OnStopButton()
					else
						if Decompte then
							DoCountIn()
						else
						reaper.OnPlayButton()
						end
					end

			end
		)
		-- (plus de bouton Quitter : la croix de la barre de titre ferme Regions, via quit())
		-- barre d'outils du bas : elle restera collée en bas de la fenêtre
		for _, b in ipairs({VidBtn, CntBtn, RptBtn, PlayBtn}) do b.bottomRow = true end
		NextDisplay = NextDisplay + IcnSize + 10 -- même marge que l'ancrage en bas (gfx.h - h - 10)
		------------------------------------------------------------------------------------------------------------- CREATION BIGBOX
		local BoxWidth, BoxHeight = 100,80 -- (hauteur reprise pour placer la frise dessous, voir NextDisplay)
		local BoxX,BoxY = gfx.w-BoxWidth-(BoxWidth/2) , 5
		local BoxColor = bleu_clair

		local TimeBtn = createButton(
			BoxX, BoxY,
			BoxWidth, BoxHeight, "", BoxColor, BestTextCol(BoxColor), 30, FlagHVCent,
			function(self)
				self.SelMode = not self.SelMode
				if not self.SelMode then
					reaper.GetSet_LoopTimeRange(true, false, 0, 0, false)
				end
			end
		)
		TimeBtn.SelMode = false
		local BackBtn = createButton(
			TimeBtn.x - TimeBtn.height/2 , TimeBtn.y,
			TimeBtn.height/2, TimeBtn.height/2, "<", BoxColor, BestTextCol(BoxColor), 30, FlagHVCent,
			function()
				local cur = reaper.GetCursorPosition()
				local start_time, end_time = reaper.GetSet_LoopTimeRange2(0, false, false, 0, 0, false)

				if TimeBtn.SelMode then
					if start_time == end_time then
						local old = cur
						reaper.Main_OnCommand(41041, 0)
						local new_pos = reaper.GetCursorPosition()
						reaper.GetSet_LoopTimeRange2(0, true, false, new_pos, old, false)
					elseif cur > start_time and cur < end_time then
						reaper.Main_OnCommand(41041, 0)
					elseif cur <= start_time then
						reaper.SetEditCurPos(start_time, false, true)
						reaper.Main_OnCommand(41041, 0)
						local new_pos = reaper.GetCursorPosition()
						reaper.GetSet_LoopTimeRange2(0, true, false, new_pos, end_time, false)
					else
						reaper.Main_OnCommand(41041, 0)
					end
				else
					reaper.Main_OnCommand(41041, 0)
				end
			end
		)
		local FBackBtn = createButton(
			TimeBtn.x - TimeBtn.height/2 , TimeBtn.y + TimeBtn.height/2,
			TimeBtn.height/2, TimeBtn.height/2, "<<", BoxColor, BestTextCol(BoxColor), 30, FlagHVCent,
			function()
				local start_time, end_time = reaper.GetSet_LoopTimeRange2(0, false, false, 0, 0, false)
				local cur = reaper.GetCursorPosition()

				if TimeBtn.SelMode then
					if start_time == end_time then
						local old = cur
						for i = 1, 10 do reaper.Main_OnCommand(41041, 0) end
						local new_pos = reaper.GetCursorPosition()
						reaper.GetSet_LoopTimeRange2(0, true, false, new_pos, old, false)
					else
						for i = 1, 10 do
							reaper.Main_OnCommand(41041, 0)
							cur = reaper.GetCursorPosition()
							if cur < start_time then
								reaper.GetSet_LoopTimeRange2(0, true, false, cur, end_time, false)
								start_time = cur
							end
						end
					end
				else
					for i = 1, 10 do reaper.Main_OnCommand(41041, 0) end
				end
			end
		)
		local FwdBtn = createButton(
			TimeBtn.x + TimeBtn.width, TimeBtn.y,
			TimeBtn.height/2, TimeBtn.height/2, ">", BoxColor, BestTextCol(BoxColor), 30, FlagHVCent,
			function()
				local cur = reaper.GetCursorPosition()
				local start_time, end_time = reaper.GetSet_LoopTimeRange2(0, false, false, 0, 0, false)

				if TimeBtn.SelMode then
					if start_time == end_time then
						local old = cur
						reaper.Main_OnCommand(41040, 0)
						local new_pos = reaper.GetCursorPosition()
						reaper.GetSet_LoopTimeRange2(0, true, false, old, new_pos, false)
					elseif cur > start_time and cur < end_time then
						reaper.Main_OnCommand(41040, 0)
					elseif cur >= end_time then
						reaper.SetEditCurPos(end_time, false, true)
						reaper.Main_OnCommand(41040, 0)
						local new_pos = reaper.GetCursorPosition()
						reaper.GetSet_LoopTimeRange2(0, true, false, start_time, new_pos, false)
					else
						reaper.Main_OnCommand(41040, 0)
					end
				else
					reaper.Main_OnCommand(41040, 0)
				end
			end
		)
		local FFwdBtn = createButton(
			TimeBtn.x + TimeBtn.width, TimeBtn.y + TimeBtn.height/2,
			TimeBtn.height/2, TimeBtn.height/2, ">>", BoxColor, BestTextCol(BoxColor), 30, FlagHVCent,
			function()
				local start_time, end_time = reaper.GetSet_LoopTimeRange2(0, false, false, 0, 0, false)
				local cur = reaper.GetCursorPosition()

				if TimeBtn.SelMode then
					if start_time == end_time then
						local old = cur
						for i = 1, 10 do reaper.Main_OnCommand(41040, 0) end
						local new_pos = reaper.GetCursorPosition()
						reaper.GetSet_LoopTimeRange2(0, true, false, old, new_pos, false)
					else
						for i = 1, 10 do
							reaper.Main_OnCommand(41040, 0)
							cur = reaper.GetCursorPosition()
							if cur > end_time then
								reaper.GetSet_LoopTimeRange2(0, true, false, start_time, cur, false)
								end_time = cur
							end
						end
					end
				else
					for i = 1, 10 do reaper.Main_OnCommand(41040, 0) end
				end
			end
		)

		local EyeBtn = createButton(
			Gap, 5 + (80 - IcnSize) / 2, -- centré en hauteur sur la bande de l'afficheur
			IcnSize, IcnSize, {Icon=Monkey.Icon,frames=2}, bleu_clair, ButTxtCol, 30, FlagHVCent,
			function()
				ShowUI()
			end
		)
		local QsaveBtn = createButton(
			Gap+IcnSize+10, 5 + (80 - IcnSize) / 2,
			IcnSize, IcnSize, {Icon=QSave.Icon,frames=3}, bleu_clair, ButTxtCol, 30, FlagHVCent,
			function()
				SpecSave()
			end
		)

		local bottom_buttons = {RptBtn,PlayBtn,CntBtn,BackBtn,FBackBtn,TimeBtn,FwdBtn,FFwdBtn,EyeBtn,QsaveBtn} --Pas VidBtn traitement a part

	-- Initialiser la fenêtre seulement si il existe des regions
	window_height = NextDisplay
	if not (relayout and relayout.keepWindow) then
		gfx.init("Structure du morceau", window_width, savedH or window_height, 0, windowX, windowY)
		-- redimensionnable ; si le contenu est plus haut que la fenêtre, il défile
		Theme.resizable("Structure du morceau", 500, 150)
	end
	Theme.setContentHeight(window_height)
	-- comme CC : glisser depuis n'importe quelle zone vide déplace la fenêtre
	Theme.setBodyDrag(function(mx, my)
		local function hit(list)
			for _, b in ipairs(list or {}) do
				if b and not b.hidden and mx >= b.x and mx < b.x + b.width and my >= b.y and my < b.y + b.height then return true end
			end
			return false
		end
		return not (hit(buttons) or hit(Lane2Btns) or hit(MusiciansBtn) or hit(MusicBtns) or hit(SnapButtons)
			or hit(bottom_buttons) or hit({VidBtn, TitleBox, LcdBox, RateMinus, RatePlus}))
	end)
	--------------------------------------------------------------------------------------------------------------------------------------------------------
	---------------------------------------------------------------------------------------------------------------- FONCTION PRINCIPALE AFFICHAGE
	--------------------------------------------------------------------------------------------------------------------------------------------------------
    function DrawRegionsWindow()
		-- largeur changée à la main : on reconstruit la fenêtre à la nouvelle largeur (sans hoquet)
		if not Theme.resizing() and gfx.w and gfx.w > 0 and math.abs(gfx.w - window_width) > 2 then
			-- reconstruction DANS la même fenêtre (pas de fermeture / réouverture)
			SaveWindowPos(Window_Name)
			reaper.SetExtState(Window_Name, "Running","false",false)
			RegionsRelayout = { state = toggle_state, keepWindow = true, width = gfx.w }
			ShowRegions()
			return
		end

		--  Geston de l'ouverture d'un nouveau projet
		if reaper.GetProjectName(0) ~= ProjectName then
			SaveWindowPos(Window_Name)
			ProjectName = reaper.GetProjectName(0)
			gfx.quit()
			reaper.SetExtState(Window_Name, "Running","false",false)
			ShowRegions()
			return
		end

        gfx.clear = rgbToHex(WdwBgDefault)
		reaper.SetExtState(Window_Name, "Running", tostring(reaper.time_precise()), false) -- « je suis vivante »
		if reaper.HasExtState(SnapWindow, "Snap"..ProjectName) then
			local ExtSnap = tonumber(reaper.GetExtState(SnapWindow, "Currsnap"..ProjectName))
			-- (05/12/2026) désérialisé seulement si la chaîne a changé (et non à chaque image)
			local extStr = reaper.GetExtState(SnapWindow, "Snap"..ProjectName)
			if extStr ~= RegSnapStr then RegSnapStr, RegSnapTab = extStr, DeserializeSnaps(extStr) end
			local ExtSnapshots = RegSnapTab

			if ExtSnapshots and (#ExtSnapshots ~= #snapshots) then
				-- nombre de snapshots changé (ex. 1er snapshot créé alors qu'il n'y en avait aucun) :
				-- on reconstruit la fenêtre sur place, la rangée apparaît / disparaît proprement
				SaveWindowPos(Window_Name)
				reaper.SetExtState(Window_Name, "Running","false",false)
				RegionsRelayout = { state = toggle_state, keepWindow = true, width = gfx.w, snapshots = ExtSnapshots }
				ShowRegions()
				return
			end
			if CurrentSnap ~= ExtSnap then
				CurrentSnap = ExtSnap
			end
		end

	----------------------------------------------------------------------------------------------------------- AFFICHAGE DU POINTEUR DE LECTURE
		function RefreshPointer()

			-- Mettre à jour la position du curseur
			cursor_pos = reaper.GetPlayStateEx(0) == 0 and reaper.GetCursorPosition() or reaper.GetPlayPosition()
			Pointer.x = RegObj.x + (RegObj.width / ProjectLength) * cursor_pos
			beats, measures = reaper.TimeMap2_timeToBeats(0, cursor_pos)
			measure_str = string.format("%d.%0d", measures+1, math.floor(beats)+1)

			-------------------------------------------------------------- Rafraichir le pointeur
			-- Dessiner l'image du pointeur
			--gfx.blit(Pointer.icon, Pointer.Scale, 0, 0, 0, Pointer.W, Pointer.H, Pointer.x - (Pointer.Scale*Pointer.W/2), Pointer.y)

			-- Dessiner le texte de la position en mesures:beats

			for i, button in ipairs(RegButtons) do
				if Pointer.x >= button.x and Pointer.x <= button.x+button.width then
					gfx.set(table.unpack(BestTextCol(button.BgColor)))
					break
				else
					gfx.set(table.unpack(ButTxtCol))
				end
			end

			-- Dessiner la ligne verticale sous le pointeur

			local line_y_start = RegObj.y -- + RegObj.height/2
			local line_y_end = RegObj.lane2Bottom or (RegObj.y + RegObj.height)
			gfx.line(Pointer.x, line_y_start, Pointer.x, line_y_end)

			-- Définir l'épaisseur de la ligne à 3px
			for i = -2, 0 do
			  gfx.line(Pointer.x + i, line_y_start, Pointer.x + i, line_y_end)
			end

			----------------------------------------------------------------------------------------------------- AFFICHAGE BIXBOX
			-- Texte Mesure.Beat (ligne 1)
			gfx.set(table.unpack(BestTextCol(TimeBtn.BgColor)))
			gfx.setfont(1, "", 40)
			local str1_w, str1_h = gfx.measurestr(measure_str)
			gfx.x = TimeBtn.x  + (TimeBtn.width - str1_w) / 2
			gfx.y = TimeBtn.y
			gfx.drawstr(measure_str)

			-- Position en mm:ss
			local min = math.floor(cursor_pos / 60)
			local sec = math.floor(cursor_pos % 60)
			local time_str = string.format("%02d:%02d", min, sec)

			-- Texte Minutes:Secondes (ligne 2)
			gfx.setfont(1, "", 25)
			local str2 = time_str
			local str2_w, str2_h = gfx.measurestr(str2)
			gfx.x = TimeBtn.x + (TimeBtn.width - str2_w) / 2
			gfx.y = TimeBtn.y+str1_h+5  --TimeBtn.y + (TimeBtn.height - str2_h) * 2 / 3
			gfx.drawstr(str2)

		end
	----------------------------------------------------------------------------------------------------------- AFFICHAGE DE LA TIME SELECTION

		function DrawTimeSelection()
			-- Obtenir la time selection actuelle
			local start_time, end_time = reaper.GetSet_LoopTimeRange(false, false, 0, 0, false)

			-- Vérifier si une time selection existe
			if start_time ~= end_time then
				TimeSel.visible = true
				TimeSel.start = start_time
				TimeSel.stop = end_time

				-- Calculer les coordonnées x proportionnelles à la largeur des régions
				TimeSel.x1 = RegObj.x + (RegObj.width / ProjectLength) * start_time
				TimeSel.x2 = RegObj.x + (RegObj.width / ProjectLength) * end_time

				-- Dessiner la ligne horizontale pour la time selection
				gfx.set(TimeSel.color[1], TimeSel.color[2], TimeSel.color[3], TimeSel.color[4])

				gfx.x = RegObj.x + (RegObj.width / ProjectLength) * start_time
				gfx.y = TimeSel.y
				gfx.rectto(TimeSel.x2,TimeSel.y + TimeSel.height)

				-- Dessiner l'icône RegPointer à gauche
				gfx.blit(TSelLeft.Idx, 1, 0 ,0, 0, Play.W, Play.H,TimeSel.x1 , TimeSel.y)

				-- Dessiner l'icône RegPointer inversée à droite
				gfx.blit(TSelRight.Idx, 1, 0, 0, 0, Play.W, Play.H,TimeSel.x2 - TSelRight.W, TimeSel.y )
			else
				TimeSel.visible = false
			end
		end

        ----------------------------------------------------------------------------------------------------------- AFFICHAGE TITRE

		-- molette sur le titre : rate ± 0.1 (arrondi au dixième, entre 0.5 et 2.0)
		if gfx.mouse_wheel ~= 0 and IsHovered(TitleBox) then
			local step = gfx.mouse_wheel > 0 and 0.1 or -0.1
			gfx.mouse_wheel = 0
			StepRate(step)
		end
		RateMinus:draw(); DrawRateArrow(RateMinus)
		RatePlus:draw(); DrawRateArrow(RatePlus)
		if RateMinus:Clicked() then RateMinus.action() end
		if RatePlus:Clicked() then RatePlus.action() end
		TitleBox.label = Titre
		TitleBox:draw()
		do
			local r = reaper.Master_GetPlayRate(0)
			StageDrawLCD(LcdBox, math.floor(GrossBpm * r + 0.5), false, StageRateText(r))
			if LcdBox:Clicked() then LcdBox.action() end
			if gfx.mouse_wheel ~= 0 and IsHovered(LcdBox) then
				local step = gfx.mouse_wheel > 0 and 0.1 or -0.1
				gfx.mouse_wheel = 0
				StepRate(step)
			end
		end
		newregions = nil
		-- Dessiner la time selection
		DrawTimeSelection()

		----------------------------------------------------------------------------------------------------------- AFFICHAGE BOUTONS DES RÉGIONS
		local drag  = DraggedBox(RegObj)
		local xstart ,xstop = nil,nil
		if drag then xstart ,xstop = drag.start, drag.finish end-- drag:kill() end
		local FirstDrag = nil
		local LastDrag =  nil
		local i= 1
		-- Afficher les boutons et gestion clic
		local curPos = (reaper.GetPlayState() & 1 == 1) and reaper.GetPlayPosition() or reaper.GetCursorPosition()
        for _, button in ipairs(buttons) do
            if button.rpos then button.isCurrent = curPos >= button.rpos and curPos < button.rend end
            button:draw()
			if button:Clicked() then button.action() end
			if drag then
				FirstDrag = button.x < xstart and i or FirstDrag
				LastDrag = (FirstDrag and not LastDrag) and xstop < (button.x+button.width) and i or LastDrag
			end
		i=i+1
        end

		for _, b in ipairs(Lane2Btns) do
			b.isCurrent = curPos >= b.rpos and curPos < b.rend
			b:draw()
			if b.isCurrent then -- région en cours de la 2e lane : liseré
				gfx.set(ButHighlight[1], ButHighlight[2], ButHighlight[3], 1)
				gfx.roundrect(b.x, b.y, b.width, b.height, 6, 1)
				gfx.roundrect(b.x + 1, b.y + 1, b.width - 2, b.height - 2, 5, 1)
			end
			if b:Clicked() then b.action() end
		end

		if FirstDrag then

		local SelStart = regions[FirstDrag].pos
		local SelEnd =  regions[LastDrag].endpos
		reaper.GetSet_LoopTimeRange( true, true, SelStart, SelEnd, false)
		reaper.SetEditCurPos(SelStart, true, false)
		reaper.UpdateTimeline()
		end

		----------------------------------------------------------------------------------------------------------- AFFICHAGE BOUTONS DES MUSICIANS

		-- (03/12/2026) toucher / glisser : voir MusicGesture (mêmes gestes que dans CC)
		local preview = MusicGesture(MusiciansBtn, function(tr, m) reaper.CSurf_OnMuteChange(tr, m) end)
		for i, button in ipairs(MusiciansBtn) do
			-- Changer la couleur du bouton
			local track = button.track
			button.isMuted  = reaper.GetMediaTrackInfo_Value(track, "B_MUTE") == 1
			local m = button.isMuted
			if preview then m = preview[track] end
			button:setColor( m and MusicOff or button.BgDefault)
            button:draw()
        end

		for i, button in ipairs(MusicBtns) do
		       button:draw()
			if button:Clicked() then button:action()	end
		end
		----------------------------------------------------------------------------------------------------------- AFFICHAGE BOUTONS DES SNAPSHOTS

		for i, button in ipairs(SnapButtons) do
			button.BgColor = CurrentSnap == i  and ButHighlight or button.BgDefault
            button:draw()
			if button:Clicked() then	button.action()	end
        end
        ----------------------------------------------------------------------------------------------------------- AFFICHAGE BOUTONS DU BAS
		local is_repeat_enabled = reaper.GetToggleCommandState(1068) == 1
		local is_play_enabled = reaper.GetToggleCommandState(1007) == 1

		is_snap_opened = LSnapAlive()

		-- (bascules : clair + cadre si actif, sombre sinon ; voir DrawToggleIcon)
		RptBtn.toggle  = is_repeat_enabled and true or false
		PlayBtn.offset = is_play_enabled      and 3 or IsHovered(PlayBtn) 	and 2 or 1
		VidBtn.offset  = 							   IsHovered(VidBtn) 	and 2 or 1
		CntBtn.toggle  = Decompte and true or false
		AllBtn.offset = 							   IsHovered(AllBtn) 	and 2 or 1
		NoOneBtn.offset = 							   IsHovered(NoOneBtn)	and 2 or 1
		EyeBtn.offset = 							   toggle_state			and 1 or 2
		QsaveBtn.offset = 							   IsHovered(QsaveBtn) 	and 2 or 1
		-- couleur du bouton
		local start_time, end_time = reaper.GetSet_LoopTimeRange(false, false, 0, 0, false)
		TimeBtn.SelMode = start_time ~= end_time or TimeBtn.SelMode
		TimeBtn.BgColor = TimeBtn.SelMode  and ButHighlight or TimeBtn.BgDefault

        for i, button in ipairs(bottom_buttons) do
			if button.bottomRow then button.y = gfx.h - button.height - 10 end
            button:draw()
			if button:Clicked() then	button.action(button)	end
        end

		-- (05/12/2026) recherche des vidéos (toutes les pistes, tous les items) 2 fois par seconde
		local nowV = reaper.time_precise()
		if nowV - (RegVidT or 0) >= 0.5 then RegVidT, RegVidV = nowV, IsVideo() end
		if RegVidV then
			VidBtn.y = gfx.h - VidBtn.height - 10
			VidBtn:draw()
			if VidBtn:Clicked() then	VidBtn.action()	end
		end

        if IsClicked(TitleBox) then
            TitleBox.action()
        end

        -- Gestion de la fermeture de la fenêtre
        local char = gfx.getchar()

        if char == -1 or char == 27 or not running then
			quit()
		elseif char == 32 then
			PlayBtn:action()
        end
        RefreshPointer()
        gfx.update()

		-- Sauvegarde  position fenetre
		SaveWindowPos(Window_Name)
		if running then reaper.defer(DrawRegionsWindow) end
    end

	DrawRegionsWindow()
end

-------------------------------------------------------------------------------------------------------------
-- BARRES D'OUTILS DE CONTEXTE (04/12/2026)
-- La Main toolbar (barre « normale ») est remplacée, au même endroit, par une barre propre au contexte de CC :
--   Toolbar 1 = Préparation (avec Player)  Toolbar 2 = Régions sans Player  Toolbar 3 = Régions avec Player
--   (pas de Préparation sans Player : sans Player, CC est la fenêtre Structure du morceau)
-- (actions REAPER « Toolbars: Switch to toolbar N » / « Toolbars: Switch to main toolbar », trouvées par leur nom)
-- Les boutons des barres parlent à CC par l'ExtState StageLive / TB (voir StageTBSend).
-------------------------------------------------------------------------------------------------------------
StageTB = StageTB or { cur = nil }
STAGE_TB_SCRIPTS = { -- scripts des barres (enregistrés dans reaper-kb.ini sous ces identifiants)
	Quit = "9920be67bcf53d515afb97d9e3ced2fd4e12b4de", ToRegions = "12910862d2dfe1c5a309dbf1071ef5d467937250",
	ToPrep = "1ca8d2a962f6336c64158f6923eb7b92e010c558", LoadPlayer = "37fbd26b8f7e5deb34a77568ef458be808fc90eb",
	SongMetro = "2f3e6dd41b7abc2d110a7b9121611827aa98f355", GoLive = "047cb76a625e0f55e6a031420cdcb20cf067fdd4",
	ToggleFX = "c3df75c9a0c1753cbb31ae2eb530544e28cfa3fb", Snapshots = "7b0eb74cd5e24025494a2af1c5be1313a41f8c66",
}
-- (06/12/2026) fichiers des mêmes scripts : sur une autre installation (ReaPack…), les identifiants ci-dessus
-- n'existent pas ; on retrouve alors l'action par le nom du fichier (sans l'enregistrer si elle n'y est pas)
STAGE_TB_FILES = {
	Quit = "Stage-Quit.lua", ToRegions = "Stage-ToRegions.lua", ToPrep = "Stage-ToPrep.lua", LoadPlayer = "Stage-LoadPlayer.lua",
	SongMetro = "Stage-SongMetro.lua", GoLive = "Stage-GoLive.lua", ToggleFX = "Stage-ToggleFX.lua", Snapshots = "Stage-LiveSnapshots.lua",
}
function StageTBScriptCmd(name)
	local h = STAGE_TB_SCRIPTS[name]
	local c = h and reaper.NamedCommandLookup("_RS" .. h) or 0
	if c and c > 0 then return c end
	StageTB.cmdCache = StageTB.cmdCache or {}
	local v = StageTB.cmdCache[name]
	if v == nil then
		local f = STAGE_TB_FILES[name]
		v = (f and StageEnsureScript and StageEnsureScript(f, true)) or false
		StageTB.cmdCache[name] = v
	end
	return v or nil
end
-- identifiants des actions de bascule : cherchés une fois (puis gardés pour cette version de REAPER)
function StageTBIds()
	if StageTB.ids then return StageTB.ids end
	local ver = reaper.GetAppVersion()
	local ids = {}
	local c = reaper.GetExtState("Stage", "ToolbarIds4")
	local v, m, a, b, d, e = c:match("^(.-)|(%d+),(%d+),(%d+),(%d+),(%d+)$")
	if v == ver then
		ids = { main = tonumber(m), tonumber(a), tonumber(b), tonumber(d), tonumber(e) }
	elseif c ~= ver .. "|absent" then
		for cmd = 1, 65535 do
			local t = reaper.kbd_getTextFromCmd(cmd, 0)
			if type(t) == "string" and t ~= "" then
				t = t:lower()
				local n = t:match("^toolbars?: switch to toolbar (%d+)$")
				if n and tonumber(n) <= 4 then ids[tonumber(n)] = cmd
				elseif t:match("^toolbars?: switch to main toolbar$") then ids.main = cmd end
			end
		end
		if ids.main and ids[1] and ids[2] and ids[3] and ids[4] then
			reaper.SetExtState("Stage", "ToolbarIds4", ver .. "|" .. ids.main .. "," .. ids[1] .. "," .. ids[2] .. "," .. ids[3] .. "," .. ids[4], true)
		else
			-- (04/12/2026) introuvables : on le retient pour cette version de REAPER et on le dit une fois
			ids = {}
			reaper.SetExtState("Stage", "ToolbarIds4", ver .. "|absent", true)
			reaper.ShowMessageBox("Les actions REAPER « Toolbars: Switch to toolbar N » et « Switch to main toolbar » "
				.. "sont introuvables dans cette version de REAPER (" .. ver .. ").\n\n"
				.. "CC ne changera pas la barre d'outils.", "Stage - barres d'outils", 0)
		end
	end
	reaper.DeleteExtState("Stage", "ToolbarIds", true) -- anciennes clés
	reaper.DeleteExtState("Stage", "ToolbarIds3", true)
	StageTB.ids = ids
	return ids
end
-- n = 0 : barre normale ; 1 à 3 : barres de CC
-- (06/12/2026) une barre de contexte (Toolbar N) n'est utilisée que si elle a des boutons dans reaper-menu.ini :
-- chez un nouvel utilisateur elles sont vides, CC garderait sinon une barre vide à la place de la Main toolbar
function StageToolbarInstalled(n)
	StageTB.inst = StageTB.inst or {}
	if StageTB.inst[n] ~= nil then return StageTB.inst[n] end
	local ok, f = false, io.open(reaper.GetResourcePath() .. "/reaper-menu.ini", "r")
	if f then
		local inSec = false
		for l in f:lines() do
			local sec = l:match("^%[(.-)%]")
			if sec then inSec = (sec == "Floating toolbar " .. n)
			elseif inSec and l:match("^item_%d+=") then ok = true break end
		end
		f:close()
	end
	StageTB.inst[n] = ok
	return ok
end
function StageSetToolbar(n)
	-- (05/12/2026) barres contextuelles désactivées dans les Réglages : toujours la barre normale
	if n ~= 0 and StageCfg and StageCfg.On and not StageCfg.On("f_barres") then n = 0 end
	if n ~= 0 and not StageToolbarInstalled(n) then n = 0 end
	if StageTB.cur == n then return end
	local ids = StageTBIds()
	local id = (n == 0) and ids.main or ids[n]
	if not id then return end
	if reaper.GetToggleCommandState(id) ~= 1 then reaper.Main_OnCommand(id, 0) end
	StageTB.cur = n
end
-- (04/12/2026) dernier Player.rpp ouvert sur ce PC (jamais un chemin réseau \\…) : « Charger Player » l'ouvre,
-- et son dossier parent (celui qui contient le dossier Player) sert de dossier de base (Synchro)
function StageRememberPlayer(fn)
	if type(fn) == "string" and fn ~= "" and not fn:match("^[\\/][\\/]") then
		if reaper.GetExtState("Stage", "PlayerPath") ~= fn then reaper.SetExtState("Stage", "PlayerPath", fn, true) end
	end
end
function StagePlayerBaseDir()
	local fn = reaper.GetExtState("Stage", "PlayerPath")
	local dir = fn:match("^(.*)[\\/][^\\/]+$")
	return dir and dir:match("^(.*)[\\/][^\\/]+$") or ""
end
-- (05/12/2026) boutons de mode Préparation / Régions (toggles) : CC publie sa vue (StageLive/View :
-- "prep", "regions" ou "" quand il est fermé) et allume le bouton du mode en cours
function StageSetModeView(v)
	if StageTB.view == v then return end
	StageTB.view = v
	reaper.SetExtState("StageLive", "View", v, false)
	for name, on in pairs({ ToPrep = v == "prep", ToRegions = v == "regions" }) do
		local c = StageTBScriptCmd(name)
		if c then reaper.SetToggleCommandState(0, c, on and 1 or 0) reaper.RefreshToolbar2(0, c) end
	end
end
-- bouton d'une barre : CC (avec Player) ouvert -> la demande lui est passée ; sinon fallback()
function StageTBSend(cmd, fallback)
	local run = tonumber(reaper.GetExtState("StageLive", "Running"))
	if run and reaper.time_precise() - run < 2 then
		reaper.SetExtState("StageLive", "TB", cmd, false)
	elseif fallback then
		fallback()
	end
end

-------------------------------------------------------------------------------------------------------------
------------------------------------------------------------LIVE---------------------------------------------
-------------------------------------------------------------------------------------------------------------
-- Fenêtre unique « Live », réservée à Player.rpp.
-- Elle réunit « Structure du morceau » et « Liste des presets » :
--   • en haut : les onglets ouverts (Player + morceaux) et le bouton + qui ouvre un .rpp
--     rangé dans un dossier voisin de Player.rpp (nouvel onglet, Player reste au premier plan) ;
--   • la frise du morceau choisi (régions, 2e lane, musiciens, snapshots) : on l'écoute
--     en arrière-plan pendant qu'on joue au clavier sur Player ;
--   • les presets de Player (chunks) ;
--   • une seule barre de BPM, un seul métronome, un seul décompte, un seul Quitter.
-- Pour entendre un morceau en arrière-plan, REAPER doit autoriser la lecture des
-- projets d'arrière-plan (clic droit sur un onglet de projet).

-- exécute fn avec proj comme projet actif (le métronome et certaines options sont propres à chaque projet
-- et ne se règlent que par actions) : micro-bascule écran gelé si proj est en arrière-plan, retour immédiat
function OnProject(proj, fn)
	local cur = reaper.EnumProjects(-1)
	if proj == nil or proj == 0 or proj == cur then return fn() end
	local r
	LStageFrozen(function()
		reaper.SelectProjectInstance(proj)
		local ok, res = pcall(fn)
		reaper.SelectProjectInstance(cur)
		if not ok then error(res) end
		r = res
	end)
	return r
end

-- identifiant d'un script de Stage dans la liste des actions ; l'y ajoute s'il n'y est pas
-- (06/12/2026) noAdd : seulement chercher (ne pas l'ajouter)
function StageEnsureScript(file, noAdd)
	local pat = '^SCR%s+%d+%s+%d+%s+(RS%S+)%s.-' .. file:gsub("%p", "%%%0")
	local f = io.open(reaper.GetResourcePath() .. "/reaper-kb.ini", "r")
	if f then
		for line in f:lines() do
			local rs = line:match(pat)
			if rs then
				f:close()
				local id = reaper.NamedCommandLookup("_" .. rs)
				return (id and id > 0) and id or nil
			end
		end
		f:close()
	end
	if noAdd then return nil end
	local path = StageDir() .. file
	if not reaper.file_exists(path) then return nil end
	local id = reaper.AddRemoveReaScript(true, 0, path, true)
	return (id and id > 0) and id or nil
end

-- Décompte de 2 mesures sur un projet donné (même principe que DoCountIn, mais sur proj,
-- qui peut être un onglet d'arrière-plan)
function DoCountInEx(proj, DisableMetAfter)
	local function MarkAt(position)
		for i = 0, reaper.CountTempoTimeSigMarkers(proj) - 1 do
			local ok, timepos, measurepos, beatpos, bpm, num, denom, lin = reaper.GetTempoTimeSigMarker(proj, i)
			if ok and math.abs(timepos - position) <= 0.001 then
				return { index = i, timepos = timepos, measurepos = measurepos, beatpos = beatpos,
					bpm = bpm, timesig_num = num, timesig_denom = denom, lineartempo = lin }
			end
		end
	end
	local function MoveMeasures(pos, n)
		local num = reaper.TimeMap_GetTimeSigAtTime(proj, pos)
		return reaper.TimeMap2_QNToTime(proj, reaper.TimeMap2_timeToQN(proj, pos) + n * num)
	end
	local function BpmAt(pos)
		local _, _, bpm = reaper.TimeMap_GetTimeSigAtTime(proj, pos)
		return bpm
	end
	local function restore(m)
		if m then
			reaper.SetTempoTimeSigMarker(proj, -1, m.timepos, m.measurepos, m.beatpos, m.bpm,
				m.timesig_num, m.timesig_denom, m.lineartempo)
		end
	end

	local origine = reaper.GetCursorPositionEx(proj)
	local master = reaper.GetMasterTrack(proj)
	local cntCmd = reaper.NamedCommandLookup("_SWS_AWCOUNTPLAYTOG")
	local Met_State, CountIn_State, PreRoll_State, Spd2, Spd4
	OnProject(proj, function() -- métronome et options du morceau, pas de Player
		Met_State = reaper.GetToggleCommandState(40364)
		reaper.Main_OnCommand(41745, 0) -- métronome actif
		CountIn_State = cntCmd ~= 0 and reaper.GetToggleCommandState(cntCmd) or 0
		if cntCmd ~= 0 then reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWS_AWCOUNTPLAYOFF"), 0) end
		PreRoll_State = reaper.GetToggleCommandState(41818)
		if PreRoll_State == 1 then reaper.Main_OnCommand(41818, 0) end
		Spd2 = reaper.GetToggleCommandState(42457)
		Spd4 = reaper.GetToggleCommandState(42458)
		if reaper.GetToggleCommandState(42456) == 0 then reaper.Main_OnCommand(42456, 0) end
	end)

	reaper.SetMediaTrackInfo_Value(master, "B_MUTE", 1) -- on n'entend que le décompte

	local play_start = origine
	local play_mid = MoveMeasures(play_start, 1)
	local play_end = MoveMeasures(play_mid, 1)
	local BpmStart, BpmMid = BpmAt(play_start), BpmAt(play_mid)
	-- motifs de clic d'origine (ABBB…) : à remettre après le décompte (bug corrigé le 28/11/2026)
	local _, patStart = reaper.TimeMap_GetMetronomePattern(proj, play_start, "EXTENDED")
	local _, patMid = reaper.TimeMap_GetMetronomePattern(proj, play_mid, "EXTENDED")
	local savedStart, savedMid = MarkAt(play_start), MarkAt(play_mid)
	if savedStart then reaper.DeleteTempoTimeSigMarker(proj, savedStart.index) end
	if savedMid then
		local m = MarkAt(play_mid)
		if m then reaper.DeleteTempoTimeSigMarker(proj, m.index) end
	end
	reaper.SetTempoTimeSigMarker(proj, -1, play_start, -1, -1, BpmStart, 0, 0, false)
	reaper.SetTempoTimeSigMarker(proj, -1, play_mid, -1, -1, BpmMid, 0, 0, false)
	reaper.TimeMap_GetMetronomePattern(proj, play_start, "SET:C,C,")
	reaper.TimeMap_GetMetronomePattern(proj, play_mid, "SET:CCCC")
	reaper.SetEditCurPos2(proj, play_start, false, false)
	reaper.OnPlayButtonEx(proj)

	local function wait()
		local playing = (reaper.GetPlayStateEx(proj) & 1) == 1
		if playing and reaper.GetPlayPositionEx(proj) <= play_end - 0.1 then
			reaper.defer(wait)
			return
		end
		local m = MarkAt(play_mid)
		if m then reaper.DeleteTempoTimeSigMarker(proj, m.index) end
		m = MarkAt(play_start)
		if m then reaper.DeleteTempoTimeSigMarker(proj, m.index) end
		restore(savedStart)
		restore(savedMid)
		if patMid and patMid ~= "" then reaper.TimeMap_GetMetronomePattern(proj, play_mid, "SET:" .. patMid) end
		if patStart and patStart ~= "" then reaper.TimeMap_GetMetronomePattern(proj, play_start, "SET:" .. patStart) end
		reaper.SetMediaTrackInfo_Value(master, "B_MUTE", 0)
		if reaper.ValidatePtr(proj, "ReaProject*") then
			OnProject(proj, function()
				if Met_State == 0 or DisableMetAfter then reaper.Main_OnCommand(41746, 0) else reaper.Main_OnCommand(41745, 0) end
				if cntCmd ~= 0 and CountIn_State == 1 then reaper.Main_OnCommand(cntCmd, 0) end
				if PreRoll_State == 1 then reaper.Main_OnCommand(41818, 0) end
				if Spd2 == 1 then reaper.Main_OnCommand(42457, 0) end
				if Spd4 == 1 then reaper.Main_OnCommand(42458, 0) end
			end)
		end
		-- décompte terminé : la lecture repart de l'origine ; arrêté pendant le décompte : on ne relance pas
		reaper.SetEditCurPos2(proj, origine, false, playing)
	end
	wait()
end

function ShowLive()
	local WIN, KEY = "StageLive", "CC" -- ExtState de la fenêtre / titre « CC » (Command Center) et clé de taille (Theme)
	-- (06/12/2026) extensions nécessaires : SWS (snapshots, décompte, presets d'instrument) ; js_ReaScriptAPI conseillé.
	-- Prévenu une seule fois par session de REAPER.
	if reaper.GetExtState(WIN, "ExtWarned") ~= "1" then
		local miss = {}
		if not reaper.CF_GetSWSVersion then miss[#miss + 1] = TR("SWS/S&M (indispensable : snapshots, décompte, presets d'instrument)", "SWS/S&M (required: snapshots, count-in, instrument presets)") end
		if not reaper.JS_Window_Find then miss[#miss + 1] = TR("js_ReaScriptAPI (conseillé : fenêtres, synchro)", "js_ReaScriptAPI (recommended: windows, sync)") end
		if #miss > 0 then
			reaper.SetExtState(WIN, "ExtWarned", "1", false)
			reaper.ShowMessageBox(TR("Il manque à StageCC :", "StageCC is missing:") .. "\n\n- " .. table.concat(miss, "\n- ")
				.. TR("\n\nPour les installer : Extensions > ReaPack > Browse packages, chercher le nom, Installer, puis redémarrer REAPER.",
					"\n\nTo install them: Extensions > ReaPack > Browse packages, search for the name, Install, then restart REAPER."),
				"StageCC - extensions", 0)
		end
	end
	-- (06/12/2026) carte son : si REAPER n'arrive pas à ouvrir l'audio, CC le dit en français (une fois par session),
	-- au lieu de laisser seule l'erreur anglaise de REAPER. On tente d'abord de l'ouvrir (Audio_Init), puis on vérifie.
	if reaper.Audio_IsRunning and reaper.GetExtState(WIN, "AudioWarned") ~= "1" and reaper.Audio_IsRunning() == 0 then
		reaper.SetExtState(WIN, "AudioWarned", "1", false)
		if reaper.Audio_Init then reaper.Audio_Init() end
		local tA = reaper.time_precise()
		local function audioCheck()
			if reaper.Audio_IsRunning() ~= 0 then return end
			if reaper.time_precise() - tA < 1.5 then reaper.defer(audioCheck) return end
			if reaper.ShowMessageBox(TR("Le son de REAPER ne fonctionne pas : la carte son n'a pas pu être ouverte.\n\n"
				.. "Choisissez votre interface audio dans les préférences de REAPER, rubrique Audio > Device "
				.. "(ASIO si vous avez une interface audio, sinon DirectSound).\n\nOuvrir les préférences maintenant ?",
				"REAPER has no sound: the audio device could not be opened.\n\n"
				.. "Choose your audio interface in REAPER's preferences, Audio > Device "
				.. "(ASIO if you have an audio interface, otherwise DirectSound).\n\nOpen the preferences now?"),
				TR("StageCC - carte son", "StageCC - audio device"), 4) == 6 then
				reaper.Main_OnCommand(40016, 0) -- Options : Preferences
			end
		end
		reaper.defer(audioCheck)
	end
	-- bouton bascule : relancé (barre d'outils, raccourci) alors qu'il tourne déjà, le script s'arrête
	-- au lieu d'afficher la boîte « ReaScript task control » ; le bouton s'allume / s'éteint
	if reaper.set_action_options then reaper.set_action_options(1) end
	local _, _, liveSec, liveCmd = reaper.get_action_context()
	local function liveToggle(v)
		if liveCmd and liveCmd > 0 then
			reaper.SetToggleCommandState(liveSec, liveCmd, v)
			reaper.RefreshToolbar2(liveSec, liveCmd)
		end
	end
	liveToggle(1)
	StageLiveExit = nil
	reaper.atexit(function()
		liveToggle(0)
		StageTB.cur = nil
		StageSetToolbar(0) -- (04/12/2026) CC fermé : barre normale
		StageTB.view = nil
		StageSetModeView("")
		-- arrêté par la relance : on range la fenêtre comme une fermeture normale
		if StageLiveExit then pcall(function() if gfx.getchar() >= 0 then StageLiveExit() end end) end
	end)
	local PAD, GAP, ICN = 10, 20, 50

	------------------------------------------------------------------------------- PLAYER OBLIGATOIRE
	local function isPlayerFile(fn)
		local n = (fn or ""):match("([^\\/]+)$") or ""
		return n:lower() == PlayerProject:lower()
	end
	local PlayerProj, PlayerFn
	-- le Player de référence : l'onglet actif s'il s'agit d'un Player.rpp,
	-- sinon le premier onglet Player.rpp ouvert (il peut y en avoir plusieurs : xchange, Atelier Funk…)
	local function FindPlayer()
		local cur, curFn = reaper.EnumProjects(-1)
		if cur and isPlayerFile(curFn) then return cur, curFn end
		local i = 0
		while true do
			local p, fn = reaper.EnumProjects(i)
			if not p then break end
			if isPlayerFile(fn) then return p, fn end
			i = i + 1
		end
	end
	PlayerProj, PlayerFn = FindPlayer()
	StageCurPlayer = PlayerProj -- (05/12/2026) le Player de CC, pour StagePlayerProj()
	-- (06/12/2026) ni Player ouvert ni morceau enregistré à l'écran : la fenêtre Régions n'aurait rien à montrer.
	-- Player connu sur ce PC -> il est chargé (comme « Charger Player ») ; sinon -> accueil (création du Player)
	if not PlayerProj and reaper.GetProjectName(0) == "" then
		local known = reaper.GetExtState("Stage", "PlayerPath")
		if known ~= "" and not known:match("^[\\/][\\/]") and reaper.file_exists(known) then
			reaper.SetExtState(WIN, "WantPrep", tostring(reaper.time_precise()), false) -- CC arrive en Préparation
			reaper.Main_OnCommand(41929, 0) -- nouvel onglet (le projet affiché, même non enregistré, n'est pas touché)
			reaper.Main_openProject("noprompt:" .. known)
			return ShowLive()
		end
		StageAccueil = { onCreated = function() return ShowLive() end }
		dofile(StageDir() .. "aide/Stage-Accueil.lua")
		return
	end
	-- (06/12/2026) Premiers pas commencés mais pas finis (« Stage/FirstSteps » = étapes faites) : proposés une fois
	-- par session de REAPER, sur le Player ; un ancien utilisateur (aucune trace) n'est jamais sollicité
	do
		local fs = reaper.GetExtState("Stage", "FirstSteps")
		local pp = StageDir() .. "aide/Stage-PremiersPas.lua"
		if PlayerProj and fs ~= "" and fs ~= "done" and reaper.GetExtState(WIN, "FirstStepsAsked") ~= "1" and reaper.file_exists(pp) then
			reaper.SetExtState(WIN, "FirstStepsAsked", "1", false)
			local n = 0 for _ in fs:gmatch("%d") do n = n + 1 end
			local r = reaper.ShowMessageBox(TR("Premiers pas : " .. n .. " étape(s) sur 4 faites.\n\nReprendre maintenant ?\n(Non : plus tard ; Annuler : ne plus proposer)",
				"First steps: " .. n .. " of 4 step(s) done.\n\nResume now?\n(No: later; Cancel: never ask again)"), "StageCC", 3)
			if r == 6 then
				reaper.SelectProjectInstance(PlayerProj)
				StagePremiersPas = { onDone = function() return ShowLive() end }
				dofile(pp)
				return
			elseif r == 2 then
				reaper.SetExtState("Stage", "FirstSteps", "done", true)
			end
		end
	end
	if not PlayerProj then
		-- pas de Player ouvert : NewRegion se comporte comme l'ancienne Structure du morceau
		StageLiveExit = function()
			SaveWindowPos("RegionsDisplay")
			reaper.SetExtState("RegionsDisplay", "Running", "false", false)
		end
		StageSetToolbar(2) -- (04/12/2026) barre Régions sans Player
		StageSetModeView("regions")
		local sc = StageTBScriptCmd("Snapshots")
		if sc then reaper.SetToggleCommandState(0, sc, 1) reaper.RefreshToolbar2(0, sc) end
		ShowRegions()
		return
	end
	StageFrontTab(PlayerProj) -- (05/12/2026) Player affiché seulement s'il est seul

	-- une seule fenêtre Live à la fois (« Running » = heure du dernier affichage)
	local runStamp = tonumber(reaper.GetExtState(WIN, "Running"))
	if runStamp and reaper.time_precise() - runStamp < 2 then return end
	reaper.SetExtState(WIN, "Running", tostring(reaper.time_precise()), false)

	-- screenset 2 « Stage » : seulement s'il n'est pas déjà en place (le recharger fait sauter la
	-- fenêtre de REAPER, élargie puis remise à sa taille, avec un éclair blanc)
	-- (05/12/2026) plus de changement de screenset à l'ouverture de CC (perturbant)

	------------------------------------------------------------------------------- ÉTAT
	local S = {
		target = nil,          -- projet du morceau écouté (onglet d'arrière-plan)
		decompte = reaper.GetExtState(WIN, "Decompte") == "true",
		currentRegion = nil,
		dirty = true,          -- mise en page à refaire
		width = 0,
		preset = reaper.GetExtState(PresetWindow, "CurrentPreset"),
		chunks = {},
		ddKind = "songs",      -- liste ouverte : "songs" (morceaux), "sets" (jouer un son), "link" (lier un son)
		lsTarget = false,      -- dernier morceau pour lequel le son lié a été chargé
		lastPoll = 0,
		tabsSig = "", stateCount = -1, snapSig = "",
		bpmSync = nil,
		showLane2 = reaper.GetExtState(WIN, "Lane2") ~= "0", -- 2e lane affichée (réglage retenu)
		dd = false,            -- liste déroulante des morceaux ouverte
		showSnaps = reaper.GetExtState(WIN, "Snaps") ~= "0", -- rangée des snapshots du morceau affichée
		note = nil,            -- message temporaire { text, untilT }
		-- bibliothèque (aile gauche) et concerts (aile droite) : ouvertes ou non, largeurs (Stage.ini, [CC])
		libOpen = (function() StageIni.Del("CC", "tiroir") return StageIni.Get("CC", "bibliotheque") == "1" end)(), -- (ancien tiroir : réglage retiré)
		conOpen = StageIniMove("CC", "concerts", "setlists") == "1",
		libW = math.max(160, tonumber(StageIni.Get("CC", "largeur_bibliotheque") or "") or 320),
		conW = math.max(160, tonumber(StageIniMove("CC", "largeur_concerts", "largeur_setlists") or "") or 260),
		libP = 0, conP = 0,    -- glissement des ailes en cours (0 fermée … 1 ouverte)
		libScroll = 0, conScroll = 0, libFold = {},
		grid = nil,            -- fichiers de la grille ([Grille] de Stage.ini ; lue au 1er Build)
		concerts = StageSets.Concerts(),
		concert = StageIniMove("CC", "concert", "setlist"), -- setlist active (celle dont la grille vient)
		-- mode concert : titre, tempo, décompte, remise à zéro et grille, rien d'autre (retenu : [CC] mode)
		concertMode = StageIni.Get("CC", "mode") == "concert",
		songList = nil,        -- liste des morceaux (relue à chaque ouverture de la liste)
		ddScroll = { scroll = 0 },
	}
	if S.preset == "" then S.preset = "Aucun" end
	-- (04/12/2026) demande d'un bouton de barre restée en attente (CC fermé entre-temps) : jetée
	reaper.DeleteExtState(WIN, "TB", false)
	-- (04/12/2026) « Charger Player » : arrivée en Préparation, même si GoStage demande le mode concert
	do
		local wp = tonumber(reaper.GetExtState(WIN, "WantPrep"))
		if wp and math.abs(reaper.time_precise() - wp) < 15 then
			reaper.DeleteExtState(WIN, "WantPrep", false)
			reaper.DeleteExtState(WIN, "GoConcert", false)
			S.concertMode = false
			S.wantPrepUntil = reaper.time_precise() + 10
		end
	end
	-- concert en cours d'édition : sélectionné au démarrage (▶ et crayon visibles) ; mode concert seulement s'il existe
	do
		local k
		for i, c in ipairs(S.concerts or {}) do if c.name == S.concert then k = i end end
		S.conSel = k
		if not k then S.concertMode = false end
	end
	local Trackfilled, TrackPlaying = vert, rose

	local I = {
		Video = LoadIcn("Video.png", 14), SnapShots = LoadIcn("SnapShots.png", 15),
		Quit = LoadIcn("Quit.png", 0), New = LoadIcn("New.png", 1), Del = LoadIcn("Delete.png", 2),
		QSave = LoadIcn("QSave.png", 3), CountIn = LoadIcn("CountIn.png", 4), Metronome = LoadIcn("Metronome.png", 5),
		AutoRepeat = LoadIcn("AutoRepeat.png", 8), PlayStop = LoadIcn("PlayStop.png", 9),
		TSelLeft = LoadIcn("TSelLeft.png", 10), TSelRight = LoadIcn("TSelRight.png", 11),
		All = LoadIcn("All.png", 12), NoOne = LoadIcn("NoOne.png", 13),
		LiveSet = LoadIcn("LiveSet.png", 16), LiveSetOff = LoadIcn("LiveSetOff.png", 17),
		-- versions « barre de titre » : dessin agrandi dans le cadre
		BarNew = LoadIcn("BarNew.png", 19), BarQSave = LoadIcn("BarQSave.png", 20),
		BarDel = LoadIcn("BarDel.png", 21),
		BarClose = LoadIcn("BarClose.png", 32), -- liste des morceaux : fermer l'onglet d'un morceau chargé
		BarEgal = LoadIcn("BarEgal.png", 22), -- égalisation du preset en cours (violet : déjà égalisé)
		Panic = LoadIcn("Panic.png", 18), -- remise à zéro rapide (barre de titre de CC)
		BarEgalTodo = LoadIcn("BarEgalTodo.png", 23), -- idem, rouge : à égaliser (nouveau ou modifié)
		PenDark = LoadIcn("PenDark.png", 33), -- crayon « renommer » (Material edit) sur le preset en cours, encre sombre
		PenLight = LoadIcn("PenLight.png", 34), -- idem, encre claire (fonds foncés)
		LinkDark = LoadIcn("LinkDark.png", 57), LinkLight = LoadIcn("LinkLight.png", 58), -- (Material « link ») preset lié à un morceau
		LinkOff = LoadIcn("LinkOff.png", 59), -- (maillon cassé rouge : délier, en mode liaison)
		PlaySetlist = LoadIcn("LiveConcert.png", 56), -- LIVE orange : jouer la setlist active (centre de la rangée du haut)
		Retour = LoadIcn("Retour.png", 39), -- (Material « arrow_back ») mode concert -> préparation
		-- mode concert (nuit) : Retour, remise à zéro et palette, aux couleurs de chacun des 5 thèmes (Tools\nuit)
		NR = { LoadIcn("nuit/Retour1.png", 41), LoadIcn("nuit/Retour2.png", 42), LoadIcn("nuit/Retour3.png", 43), LoadIcn("nuit/Retour4.png", 44), LoadIcn("nuit/Retour5.png", 45) },
		NP = { LoadIcn("nuit/Panic1.png", 46), LoadIcn("nuit/Panic2.png", 47), LoadIcn("nuit/Panic3.png", 48), LoadIcn("nuit/Panic4.png", 49), LoadIcn("nuit/Panic5.png", 50) },
		NT = { LoadIcn("nuit/Theme1.png", 51), LoadIcn("nuit/Theme2.png", 52), LoadIcn("nuit/Theme3.png", 53), LoadIcn("nuit/Theme4.png", 54), LoadIcn("nuit/Theme5.png", 55) },
		Instruments = LoadIcn("Instruments.png", 26), -- (Material « piano ») choix de l'instrument de Player
		FxSettings = LoadIcn("FxSettings.png", 27), -- (Material « settings ») réglages de l'instrument actif
		Eye = LoadIcn("Eye.png", 25), -- œil de Structure du morceau : afficher / masquer les pistes
		-- va-et-vient en haut à gauche : Player (boutons de presets) = aller à la vue Presets,
		-- boussole = aller à la vue Régions (même pictogramme que le bouton CC d'avant)
		Player = LoadIcn("Player.png", 30), Regions = LoadIcn("Regions.png", 31),
	}
	local play_icon = Theme.loadimg(6, "Play.png")
	local stop_icon = Theme.loadimg(7, "Stop.png")

	------------------------------------------------------------------------------- OUTILS PROJETS
	local function valid(p) return p ~= nil and reaper.ValidatePtr(p, "ReaProject*") end
	local function active() return (reaper.EnumProjects(-1)) end
	local function EnsurePlayer()
		-- (05/12/2026) plus rien à faire : les fonctions travaillent sur Player sans qu'il soit affiché,
		-- et l'onglet affiché est laissé au choix de François
	end

	-- garde-fou lecture : on note les onglets qui jouent ; si une ouverture de projet ou un changement
	-- d'onglet les arrête, on les relance à l'endroit où ils en étaient (surveillé pendant 1 s)
	local function PlayingNow()
		local t, i = {}, 0
		while true do
			local p = reaper.EnumProjects(i)
			if not p then break end
			if (reaper.GetPlayStateEx(p) & 1) == 1 then
				t[#t + 1] = { p = p, pos = reaper.GetPlayPositionEx(p), t = reaper.time_precise(), rate = reaper.Master_GetPlayRate(p) }
			end
			i = i + 1
		end
		return t
	end
	local function ResumePlaying(list)
		for _, e in ipairs(list or {}) do
			if not e.done and reaper.ValidatePtr(e.p, "ReaProject*") and (reaper.GetPlayStateEx(e.p) & 1) == 0 then
				local pos = e.pos + (reaper.time_precise() - e.t) * (e.rate or 1)
				reaper.SetEditCurPos2(e.p, pos, false, false)
				reaper.OnPlayButtonEx(e.p)
				e.done = true
			end
		end
	end
	-- choix d'un morceau : on arrête d'abord la lecture de TOUS les onglets ouverts
	local function StopAllThen(fn)
		local i = 0
		while true do
			local p = reaper.EnumProjects(i)
			if not p then break end
			if (reaper.GetPlayStateEx(p) & 1) == 1 then reaper.OnStopButtonEx(p) end
			i = i + 1
		end
		fn()
	end
	-- certaines actions (play rate, snapshots SWS) ne visent que le projet actif :
	-- on bascule un instant sur le morceau, puis on revient
	-- gèle le dessin de la fenêtre principale de REAPER le temps d'une bascule technique d'onglet :
	-- l'écran garde l'image de Player, puis on redessine une fois revenu sur Player
	local function Frozen(fn)
		local main = reaper.GetMainHwnd()
		local js = reaper.JS_WindowMessage_Send ~= nil
		if js then reaper.JS_WindowMessage_Send(main, "WM_SETREDRAW", 0, 0, 0, 0) end
		reaper.PreventUIRefresh(1)
		local ok, err = pcall(fn)
		reaper.PreventUIRefresh(-1)
		if js then
			reaper.JS_WindowMessage_Send(main, "WM_SETREDRAW", 1, 0, 0, 0)
			if reaper.JS_Window_InvalidateRect then reaper.JS_Window_InvalidateRect(main, 0, 0, 10000, 10000, true) end
		end
		reaper.TrackList_AdjustWindows(false)
		reaper.UpdateArrange()
		reaper.UpdateTimeline()
		if not ok then reaper.ShowConsoleMsg("Stage Live : " .. tostring(err) .. "\n") end
	end
	local function WithProject(proj, fn)
		local cur = active()
		if proj == cur then return fn() end
		local playing = PlayingNow()
		Frozen(function()
			reaper.SelectProjectInstance(proj)
			local ok, err = pcall(fn)
			reaper.SelectProjectInstance(cur)
			if not ok then error(err) end
		end)
		ResumePlaying(playing)
	end
	local function projFile(p)
		local i = 0
		while true do
			local q, fn = reaper.EnumProjects(i)
			if not q then return "" end
			if q == p then return fn or "" end
			i = i + 1
		end
	end
	local function projTitle(p)
		local n = reaper.GetProjectName(p) or ""
		return (n:gsub("%.[Rr][Pp][Pp]$", ""))
	end
	local function NormKey(path) return ((path or ""):gsub("/", "\\")):lower() end
	local function isPlaying(p) return valid(p) and (reaper.GetPlayStateEx(p) & 1) == 1 end -- onglet fermé → faux
	-- (05/12/2026) niveau de sortie de Player : JSFX du master (juste même en arrière-plan), sinon piste 1
	local function PlayerPeak()
		-- (05/12/2026) plus de mesure de secours (Track_GetPeakInfo, figée en arrière-plan : la barre s'affolait
		-- quand REAPER n'est plus l'application active) : sans nouvelles du JSFX, niveau nul
		return (StageMeterRead and StageMeterRead()) or 0
	end
	-- niveau affiché (dB, retombée douce) et rouge (au-delà de -1 dB, resté 2 s), lus une fois par image
	local function PlayerLevel()
		local now = reaper.time_precise()
		if S.meterT ~= now then
			S.meterT = now
			local pk = PlayerPeak()
			local db = pk > 0 and 20 * math.log(pk, 10) or -150
			if db >= -1 then S.clipT = now end
			S.meterDb = math.max(db, (S.meterDb or -150) - 1.2) -- (retombée douce : 36 dB/s environ)
		end
		return S.meterDb, S.clipT and now - S.clipT < 2
	end
	local function curPos(p)
		if not valid(p) then return 0 end
		if isPlaying(p) then return reaper.GetPlayPositionEx(p) end
		return reaper.GetCursorPositionEx(p)
	end
	local function GrossBpm(p)
		local len = reaper.GetProjectLength(p)
		if len > 0 then
			local qn = reaper.TimeMap2_timeToQN(p, len)
			if qn > 0 then return qn / len * 60 end
		end
		local _, _, bpm = reaper.TimeMap_GetTimeSigAtTime(p, 0)
		return (bpm and bpm > 0) and bpm or reaper.Master_GetTempo()
	end
	local function SetRate(p, r)
		r = math.max(0.25, math.min(4, r)) -- (REAPER refuse moins de x0.25)
		WithProject(p, function() reaper.CSurf_OnPlayRateChange(r) end)
		S.bpmSync = nil
	end
	-- les boutons de vitesse agissent sur le morceau écouté, ou sur Player s'il n'y en a pas
	local function BpmProj() return valid(S.target) and S.target or PlayerProj end
	-- vitesse : ± 0,1 (entre 0,25 et 2)
	local function StepRate(step)
		local p = BpmProj()
		SetRate(p, StageRateStep5(roundToStep(GrossBpm(p), 5), reaper.Master_GetPlayRate(p), step))
	end
	-- le morceau contient-il de la vidéo sur une piste non mutée ?
	local function HasVideo(p)
		for i = 0, reaper.CountTracks(p) - 1 do
			local tr = reaper.GetTrack(p, i)
			if reaper.GetMediaTrackInfo_Value(tr, "B_MUTE") ~= 1 then
				for j = 0, reaper.CountTrackMediaItems(tr) - 1 do
					local take = reaper.GetActiveTake(reaper.GetTrackMediaItem(tr, j))
					if take and reaper.GetMediaSourceType(reaper.GetMediaItemTake_Source(take), "") == "VIDEO" then return true end
				end
			end
		end
		return false
	end

	local function ClearSel(p)
		reaper.GetSet_LoopTimeRange2(p, true, false, 0, 0, false)
		reaper.GetSet_LoopTimeRange2(p, true, true, 0, 0, false)
	end
	-- (p : morceau ; par défaut le morceau choisi. Le mode concert passe le morceau de sa bande d'analyse)
	local function PlaySong(p)
		p = p or S.target
		if not valid(p) then return end
		if S.decompte then DoCountInEx(p) else reaper.OnPlayButtonEx(p) end
	end
	local function StopSong(p)
		p = p or S.target
		if valid(p) then reaper.OnStopButtonEx(p) end
	end
	local function ToggleSong(p)
		p = p or S.target
		if not valid(p) then return end
		if isPlaying(p) then StopSong(p) else PlaySong(p) end
	end
	-- toucher une tuile de la frise (Régions et bande d'analyse du mode concert) : 1er toucher = curseur au
	-- début de la région ; 2e toucher = boucle sur la région et lecture (ou arrêt si ça joue)
	local function RegionTap(p, pos, endpos, key)
		reaper.SetEditCurPos2(p, pos, false, true)
		if S.currentRegion == key then
			reaper.GetSet_LoopTimeRange2(p, true, false, pos, endpos, false)
			if isPlaying(p) then StopSong(p) ClearSel(p) else PlaySong(p) end
		else
			ClearSel(p)
			S.currentRegion = key
		end
	end

	-- onglets ouverts (hors Player et onglets jamais enregistrés)
	local function OpenTabs()
		local t, i = {}, 0
		while true do
			local p, fn = reaper.EnumProjects(i)
			if not p then break end
			if p ~= PlayerProj and fn and fn ~= "" then
				t[#t + 1] = { proj = p, fn = fn, name = projTitle(p) }
			end
			i = i + 1
		end
		return t
	end

	-- métronome : propre à chaque projet ; celui du morceau écouté est lu une fois puis suivi
	S.met = {}
	local function MetState(p)
		if p == active() then return reaper.GetToggleCommandState(40364) end
		if S.met[p] == nil then S.met[p] = OnProject(p, function() return reaper.GetToggleCommandState(40364) end) end
		return S.met[p]
	end
	-- ENTRÉES DU MORCEAU COUPÉES (30/11/2026) : on n'entend son jeu que par Player.
	-- CC désélectionne toutes les pistes du morceau (comme un clic sur le master : les pistes en armement
	-- automatique se désarment) et, la 1re fois, désarme aussi les pistes armées à la main. SANS bloc
	-- d'annulation : une modification par l'API hors annulation ne marque pas le projet « modifié »
	-- (REAPER fournit MarkProjectDirty pour ça) -> pas de question « enregistrer ? » à la fermeture.
	-- Si on enregistre le morceau depuis CC, l'armement est d'abord rétabli.
	S.inCut = S.inCut or {}
	local function CutInputs(p)
		if not valid(p) or p == PlayerProj then return end
		local n = reaper.CountTracks(p)
		for i = 0, n - 1 do
			local tr = reaper.GetTrack(p, i)
			if reaper.IsTrackSelected(tr) then reaper.SetTrackSelected(tr, false) end
		end
		local fn = projFile(p)
		local c = S.inCut[p]
		if c and c.fn == fn then return end -- (déjà fait pour ce morceau)
		local armed = {}
		for i = 0, n - 1 do
			local tr = reaper.GetTrack(p, i)
			if reaper.GetMediaTrackInfo_Value(tr, "I_RECARM") == 1 then armed[#armed + 1] = tr end
		end
		S.inCut[p] = { fn = fn, armed = armed }
		for _, tr in ipairs(armed) do reaper.SetMediaTrackInfo_Value(tr, "I_RECARM", 0) end
	end
	-- réarme les pistes désarmées par CC (avant d'enregistrer le morceau)
	local function RestoreInputs(p)
		local c = S.inCut[p]
		S.inCut[p] = nil
		if not (c and valid(p)) then return end
		for _, tr in ipairs(c.armed) do
			if reaper.ValidatePtr2(p, tr, "MediaTrack*") and reaper.GetMediaTrackInfo_Value(tr, "B_AUTO_RECARM") ~= 1 then
				reaper.SetMediaTrackInfo_Value(tr, "I_RECARM", 1)
			end
		end
	end
	local function SetTarget(p)
		if valid(p) and p ~= PlayerProj then CutInputs(p) end
		-- choix d'un morceau : on garde la vue en cours ; depuis le mode Player, on y reste
		-- (seule la bascule en haut à gauche mène aux régions)
		if not valid(S.target) or S.presetView then S.presetView = true end
		S.target = valid(p) and p or nil
		if S.target then S.lastTarget = S.target end -- pour y revenir depuis la vue Presets
		S.currentRegion = nil
		reaper.SetExtState(WIN, "Target", S.target and projFile(S.target) or "", false)
		S.stateCount = -1
		S.bpmSync = nil
		S.dirty = true
	end
	-- on retrouve le morceau choisi la dernière fois s'il est encore ouvert
	do
		-- (04/12/2026) ancienne mémoire entre sessions retirée : LastSong et Target ne restent plus dans
		-- reaper-extstate.ini (Target reste seulement le temps de la session)
		local tv = reaper.GetExtState(WIN, "Target")
		reaper.DeleteExtState(WIN, "LastSong", true)
		reaper.DeleteExtState(WIN, "Target", true)
		if tv ~= "" then reaper.SetExtState(WIN, "Target", tv, false) end
		local last = NormKey(tv)
		if last ~= "" then
			for _, t in ipairs(OpenTabs()) do
				if NormKey(t.fn) == last then S.target = t.proj break end
			end
		end
		-- sinon, si des morceaux sont ouverts : on démarre en Régions, sur l'onglet actif s'il s'agit
		-- d'un morceau, à défaut sur le premier morceau ouvert (Scène seulement si Player est seul)
		if not S.target then
			local tabs = {}
			for _, t in ipairs(OpenTabs()) do if not isPlayerFile(t.fn) then tabs[#tabs + 1] = t end end
			local cur = reaper.EnumProjects(-1)
			for _, t in ipairs(tabs) do if t.proj == cur then S.target = t.proj end end
			if not S.target and tabs[1] then S.target = tabs[1].proj end
		end
		-- lancé depuis la barre principale : CC s'ouvre toujours en mode Player ; le morceau retrouvé
		-- reste choisi, la bascule en haut à gauche mène à ses régions
		S.lastTarget = S.target
		-- (05/12/2026) bouton CC (boussole) : CC s'ouvre en Régions sur le morceau ouvert ; sans morceau, en
		-- Préparation. « Charger Player » demande la Préparation (consigne WantPrep) ; GoStage, le concert.
		S.presetView = S.target ~= nil and S.wantPrepUntil ~= nil
		if S.target and not S.presetView then S.concertMode = false end
		if S.target then CutInputs(S.target) end
	end

	------------------------------------------------------------------------------- MORCEAUX VOISINS
	-- .rpp rangés dans les sous-dossiers du dossier de Player.rpp
	-- et dans les dossiers frères de ce dossier
	local function ScanSongs()
		local dir = PlayerFn:match("^(.*)[\\/][^\\/]+$") or ""
		local parent = dir:match("^(.*)[\\/][^\\/]+$")
		-- pas de balayage d'une racine de disque ou de serveur
		-- (un Player rangé à la racine d'un lecteur réseau ou d'un disque de données, ex. X:\Player, reste permis)
		local sysDrive = (os.getenv("SystemDrive") or "C:"):lower()
		if parent and ((parent:match("^%a:$") and parent:lower() == sysDrive) or parent:match("^\\\\[^\\]+$") or parent == "") then parent = nil end
		local folders, seen = {}, {}
		local function addSubdirs(base, skip)
			pcall(reaper.EnumerateSubdirectories, base, -1)
			local i = 0
			while true do
				local sub = reaper.EnumerateSubdirectories(base, i)
				if not sub then break end
				local path = base .. "\\" .. sub
				if sub:sub(1, 1) ~= "." and NormKey(path) ~= NormKey(skip or "") and not seen[NormKey(path)] then
					seen[NormKey(path)] = true
					folders[#folders + 1] = { name = sub, path = path }
				end
				i = i + 1
			end
		end
		addSubdirs(dir)
		if parent then addSubdirs(parent, dir) end
		table.sort(folders, function(a, b) return a.name:lower() < b.name:lower() end)
		local out = {}
		-- les .rpp sont souvent un niveau plus bas (ex. « Good Times\Good Times Stems\Good Times Stems.rpp ») :
		-- on descend jusqu'à 3 niveaux dans chaque dossier voisin
		local function collect(path, depth, files)
			pcall(reaper.EnumerateFiles, path, -1)
			local i = 0
			while true do
				local fn = reaper.EnumerateFiles(path, i)
				if not fn then break end
				if fn:lower():match("%.rpp$") and not isPlayerFile(fn) then
					files[#files + 1] = { name = fn:gsub("%.[Rr][Pp][Pp]$", ""), path = path .. "\\" .. fn }
				end
				i = i + 1
			end
			if depth >= 3 then return end
			pcall(reaper.EnumerateSubdirectories, path, -1)
			i = 0
			while true do
				local sub = reaper.EnumerateSubdirectories(path, i)
				if not sub then break end
				if sub:sub(1, 1) ~= "." then collect(path .. "\\" .. sub, depth + 1, files) end
				i = i + 1
			end
		end
		for _, f in ipairs(folders) do
			local files = {}
			collect(f.path, 1, files)
			if #files > 0 then
				table.sort(files, function(a, b) return a.name:lower() < b.name:lower() end)
				out[#out + 1] = { folder = f.name, files = files }
			end
		end
		return out
	end

	-- après une ouverture / fermeture d'onglet, REAPER garde le clavier : on le rend à CC
	-- (barre d'espace = lecture / arrêt du morceau), un peu plus tard puis encore une fois
	local function Refocus()
		local now = reaper.time_precise()
		S.refocus = { now + 0.15, now + 0.6 }
	end
	local function OpenSong(path)
		Refocus()
		local key = NormKey(path)
		for _, t in ipairs(OpenTabs()) do
			if NormKey(t.fn) == key then SetTarget(t.proj) return end
		end
		-- REAPER affiche forcément un projet qu'il ouvre : on gèle l'écran pendant l'ouverture
		-- et on revient sur Player avant de le dégeler
		local p
		Frozen(function()
			reaper.Main_OnCommand(41929, 0) -- nouvel onglet vide (sans modèle)
			reaper.Main_openProject("noprompt:" .. path)
			p = active() -- (05/12/2026) le morceau ouvert reste affiché
		end)
		if p and p ~= PlayerProj then SetTarget(p) end
		S.dirty = true
	end

	-- liste des morceaux pour le menu déroulant : un seul niveau, chaque morceau une fois,
	-- à son nom (le dossier n'est ajouté que si deux morceaux portent le même nom)
	local function SongList()
		local list, seen, count = {}, {}, {}
		for _, g in ipairs(ScanSongs()) do
			for _, f in ipairs(g.files) do
				local k = NormKey(f.path)
				if not seen[k] then
					seen[k] = true
					list[#list + 1] = { name = f.name, folder = g.folder, path = f.path }
					count[f.name:lower()] = (count[f.name:lower()] or 0) + 1
				end
			end
		end
		for _, t in ipairs(OpenTabs()) do -- onglets ouverts rangés ailleurs
			local k = NormKey(t.fn)
			if not seen[k] then
				seen[k] = true
				list[#list + 1] = { name = t.name, path = t.fn, proj = t.proj }
				count[t.name:lower()] = (count[t.name:lower()] or 0) + 1
			end
		end
		for _, it in ipairs(list) do
			if count[it.name:lower()] > 1 and it.folder then it.label = it.name .. "  (" .. it.folder .. ")" else it.label = it.name end
		end
		table.sort(list, function(a, b) return a.label:lower() < b.label:lower() end)
		return list
	end

	-- largeur commune de la tirette et de la liste : le nom le plus long (+ coche et ▶)
	local function MenuWidth(W)
		S.songList = S.songList or SongList()
		gfx.setfont(1, Theme.font, 24)
		S.wordW = math.floor(gfx.measurestr("Morceaux") + 64) -- tirette réduite au mot (Scène)
		gfx.setfont(1, Theme.font .. " Semibold", 24)
		local maxw = gfx.measurestr("Morceaux")
		for _, it in ipairs(S.songList) do maxw = math.max(maxw, (gfx.measurestr(it.label .. "  ▶"))) end
		return math.min(W - 2 * PAD, math.max(220, maxw + 70))
	end
	------------------------------------------------------------------- RETOUR À « SCÈNE » (Player seul)
	-- sans rien fermer : on oublie le morceau choisi (sa lecture s'arrête), ses onglets restent ouverts
	local function GoScene()
		if valid(S.target) and isPlaying(S.target) then reaper.OnStopButtonEx(S.target) end
		S.dd = false
		SetTarget(nil)
		EnsurePlayer()
		S.songList = nil
		S.dirty = true
	end
	-- fermer tous les onglets morceaux (Player reste), puis Scène
	-- position + taille propres à chaque présentation (Scène / Régions)
	local function LoadModeRect(mode)
		local v = reaper.GetExtState(WIN, "Rect_" .. mode)
		local x, y, w, h = v:match("^(%-?%d+),(%-?%d+),(%d+),(%d+)$")
		if x then return { tonumber(x), tonumber(y), tonumber(w), tonumber(h) } end
	end
	local function SaveModeRect(mode)
		if not mode or (S.settleUntil and reaper.time_precise() < S.settleUntil) then return end
		local x, y, w, h = Theme.windowRect()
		if not x or w < 100 or h < 100 then return end
		local v = string.format("%d,%d,%d,%d", x, y, w, h)
		S.lastRect = S.lastRect or {}
		if v ~= S.lastRect[mode] then
			S.lastRect[mode] = v
			reaper.SetExtState(WIN, "Rect_" .. mode, v, true)
		end
	end
	-- fermeture silencieuse d'un onglet morceau : s'il a été modifié, on le recharge d'abord
	-- depuis le disque sans question (modifications abandonnées), puis on ferme l'onglet
	local function CloseSilently(p)
		if not valid(p) or p == PlayerProj then return end
		reaper.SelectProjectInstance(p)
		if reaper.IsProjectDirty(p) ~= 0 then
			local fn = projFile(p)
			if fn ~= "" then reaper.Main_openProject("noprompt:" .. fn) end
		end
		reaper.Main_OnCommand(40860, 0)
	end
	-- toucher court du menu : le morceau choisi REMPLACE le morceau affiché, dans le même onglet,
	-- sans question (modifications du morceau remplacé abandonnées)
	local function ReplaceSong(path)
		Refocus()
		local old = S.target
		if not valid(old) or old == PlayerProj then OpenSong(path) return end
		local key = NormKey(path)
		for _, t in ipairs(OpenTabs()) do
			if NormKey(t.fn) == key then -- déjà ouvert ailleurs : on y va et on ferme l'ancien
				if t.proj ~= old then
					SetTarget(t.proj)
					Frozen(function() CloseSilently(old) StageFrontTab(PlayerProj, S.target) end)
					EnsurePlayer()
				end
				S.songList = nil S.dirty = true
				return
			end
		end
		local p
		Frozen(function()
			reaper.SelectProjectInstance(old)
			reaper.Main_openProject("noprompt:" .. path)
			p = reaper.EnumProjects(-1) -- (05/12/2026) le morceau reste affiché
		end)
		if p and p ~= PlayerProj then SetTarget(p) end
		S.lsTarget = nil -- même onglet : forcer le chargement du set lié au nouveau morceau
		S.fitSong = nil -- et la remise à la hauteur du nouveau morceau
		EnsurePlayer()
		S.songList = nil S.dirty = true
	end
	-- fermer l'onglet d'un morceau (icône « − » de la liste) : on propose d'enregistrer ses modifications
	local function CloseSong(p)
		if not valid(p) or p == PlayerProj then return end
		Refocus()
		if reaper.IsProjectDirty(p) ~= 0 then
			local r = reaper.ShowMessageBox("Enregistrer les modifications de « " .. projTitle(p) .. " » avant de le fermer ?",
				"Fermer le morceau", 3)
			if r == 2 then return end -- Annuler
			if r == 6 then RestoreInputs(p) WithProject(p, function() reaper.Main_SaveProject(p, false) end) end
		end
		S.inCut[p] = nil
		if p == S.target then SetTarget(nil) end -- morceau choisi : CC repasse en mode Player
		Frozen(function() CloseSilently(p) StageFrontTab(PlayerProj, S.target) end)
		EnsurePlayer()
		S.songList = nil S.dirty = true
	end
	-- liste LIVE (sets du morceau)
	local function ToggleLive()
		if S.dd and S.ddKind == "link" then S.dd = false
		else S.ddKind = "link" S.dd = true S.ddScroll.scroll = 0 end
		S.dirty = true
	end
	-- menu des sources de BeatFollow (Scène)
	local function ToggleBF()
		if S.dd and S.ddKind == "bf" then S.dd = false
		else S.ddKind = "bf" S.dd = true S.ddScroll.scroll = 0 end
		S.dirty = true
	end
	local function ToggleList()
		if S.dd and S.ddKind ~= "songs" then S.dd = false end
		S.ddKind = "songs"
		S.dd = not S.dd if S.dd then S.songList = nil end S.ddScroll.scroll = 0 S.dirty = true
	end

	------------------------------------------------------------------------------- RÉGIONS DU MORCEAU
	local function GetRegions(proj)
		local len = reaper.GetProjectLength(proj)
		local regions, lane2 = {}, {}
		local n = reaper.CountProjectMarkers(proj)
		local function laneOf(i)
			if not (reaper.GetRegionOrMarker and reaper.GetRegionOrMarkerInfo_Value) then return 0 end
			local _, guid = reaper.GetSetProjectInfo_String(proj, "MARKER_GUID:" .. i, "", false)
			local rm = guid and guid ~= "" and reaper.GetRegionOrMarker(proj, -1, guid)
			if not rm then return 0 end
			return math.floor(reaper.GetRegionOrMarkerInfo_Value(proj, rm, "I_LANENUMBER") or 0)
		end
		local function laneHidden(l)
			return reaper.GetSetProjectInfo(proj, "RULER_LANE_HIDDEN:" .. l, 0, false) == 1
		end
		local used, byIdx = {}, {}
		for i = 0, n - 1 do
			local _, isr, p0, p1 = reaper.EnumProjectMarkers3(proj, i)
			if isr and p1 - p0 > 0.01 then
				local l = laneOf(i)
				byIdx[i] = l
				if not laneHidden(l) then used[l] = true end
			end
		end
		local sorted = {}
		for l in pairs(used) do sorted[#sorted + 1] = l end
		table.sort(sorted)
		local mainLane, secondLane = sorted[1] or 0, sorted[2]
		local function measureLabel(name, pos, rend)
			local m0 = reaper.TimeMap_QNToMeasures(proj, reaper.TimeMap2_timeToQN(proj, pos))
			local m1 = reaper.TimeMap_QNToMeasures(proj, reaper.TimeMap2_timeToQN(proj, rend))
			return name .. "\n" .. m0 .. " - " .. (m1 - 1)
		end
		-- (01/12/2026) tempo moyen de la région : nombre de temps / durée (carte de tempo détaillée) ;
		-- affiché en petit dans le coin bas droit de la tuile
		local function regionBpm(pos, rend)
			if rend <= pos then return nil end
			local q0, q1 = reaper.TimeMap2_timeToQN(proj, pos), reaper.TimeMap2_timeToQN(proj, rend)
			return math.floor((q1 - q0) / (rend - pos) * 60 + 0.5)
		end
		for i = 0, n - 1 do
			local _, isr, pos, rend, name, idx, color = reaper.EnumProjectMarkers3(proj, i)
			local lane = byIdx[i] or 0
			if isr and rend - pos > 0.01 then
				local raw = color == 0 and { 0, 0.5, 1 } or Hex2Rgb(color)
				if secondLane and lane == secondLane then
					lane2[#lane2 + 1] = { index = idx, name = name, rawColor = raw, pos = pos, endpos = rend }
				elseif lane == mainLane then
					regions[#regions + 1] = { index = idx, name = name, rawColor = raw, bgcolor = Theme.soft(raw),
						pos = pos, endpos = rend, label = measureLabel(name, pos, rend), bpm = regionBpm(pos, rend) }
				end
			end
		end
		table.sort(regions, function(a, b) return a.pos < b.pos end)
		-- aucune région : une région virtuelle couvre tout le morceau (rien n'est écrit dans le projet)
		if #regions == 0 and len > 0 then
			local t = projTitle(proj)
			regions[1] = { index = -1, name = t, rawColor = { 0, 0.5, 1 }, bgcolor = Theme.soft({ 0, 0.5, 1 }),
				pos = 0, endpos = len, label = measureLabel(t, 0, len), bpm = regionBpm(0, len) }
		end
		-- trous entre régions : régions grises « No Name »
		local holes = {}
		for i = 1, #regions do
			local e = regions[i].endpos
			local nx = i < #regions and regions[i + 1].pos or len
			if math.floor(e * 1000) < math.floor(nx * 1000) then
				holes[#holes + 1] = { index = -1, name = "No Name", bgcolor = { 0.5, 0.5, 0.5 }, rawColor = { 0.5, 0.5, 0.5 },
					pos = e, endpos = nx, label = measureLabel("No Name", e, nx), bpm = regionBpm(e, nx), isTemp = true }
			end
		end
		for _, h in ipairs(holes) do regions[#regions + 1] = h end
		table.sort(regions, function(a, b) return a.pos < b.pos end)
		return regions, lane2, len
	end

	------------------------------------------------------------------------------- MUSICIENS DU MORCEAU
	local function GetMusicians(proj)
		local list = {}
		local nTr = reaper.CountTracks(proj)
		local function hasContent(lead)
			local seen, todo = {}, { lead }
			local function add(tr) if tr and not seen[tr] then todo[#todo + 1] = tr end end
			while #todo > 0 do
				local tr = table.remove(todo)
				if not seen[tr] then
					seen[tr] = true
					if reaper.CountTrackMediaItems(tr) > 0 then return true end
					local idx = math.floor(reaper.GetMediaTrackInfo_Value(tr, "IP_TRACKNUMBER")) - 1
					if reaper.GetMediaTrackInfo_Value(tr, "I_FOLDERDEPTH") == 1 then
						local depth = 1
						for j = idx + 1, nTr - 1 do
							local c = reaper.GetTrack(proj, j)
							add(c)
							depth = depth + reaper.GetMediaTrackInfo_Value(c, "I_FOLDERDEPTH")
							if depth <= 0 then break end
						end
					end
					for r = 0, reaper.GetTrackNumSends(tr, -1) - 1 do
						add(reaper.GetTrackSendInfo_Value(tr, -1, r, "P_SRCTRACK"))
					end
					for _, g in ipairs({ "MUTE", "SOLO", "VOLUME" }) do
						local lf = reaper.GetSetTrackGroupMembership(tr, g .. "_LEAD", 0, 0)
						if lf ~= 0 then
							for j = 0, nTr - 1 do
								local o = reaper.GetTrack(proj, j)
								if o ~= tr and (reaper.GetSetTrackGroupMembership(o, g .. "_FOLLOW", 0, 0) & lf) ~= 0 then add(o) end
							end
						end
					end
				end
			end
			return false
		end
		for i = 0, nTr - 1 do
			local tr = reaper.GetTrack(proj, i)
			local _, name = reaper.GetTrackName(tr)
			local _, notes = reaper.GetSetMediaTrackInfo_String(tr, "P_NOTES", "", false)
			notes = (notes or ""):lower()
			local isLead = notes:match("lead") and (notes:match("mute") or notes:match("solo"))
			local leader = reaper.GetSetTrackGroupMembership(tr, "MUTE_LEAD", 0, 0) ~= 0
				or reaper.GetSetTrackGroupMembership(tr, "SOLO_LEAD", 0, 0) ~= 0
				or reaper.GetSetTrackGroupMembership(tr, "VOLUME_LEAD", 0, 0) ~= 0
			if (isLead or leader) and hasContent(tr) then
				list[#list + 1] = { track = tr, name = name }
			end
		end
		return list
	end
	local function SetMute(tr, m)
		if reaper.SetTrackUIMute then reaper.SetTrackUIMute(tr, m, 0) else reaper.CSurf_OnMuteChange(tr, m) end
	end

	------------------------------------------------------------------------------- SNAPSHOTS DU MORCEAU
	local function SongSnapshots(proj)
		local key = "Snap" .. (reaper.GetProjectName(proj) or "")
		if reaper.HasExtState(SnapWindow, key) then
			return DeserializeSnaps(reaper.GetExtState(SnapWindow, key)), key
		end
		local list, snaps = {}, {}
		local f = io.open(projFile(proj), "r")
		if f then
			for line in f:lines() do
				if line:find("<SWSSNAPSHOT") then
					local title = line:match('"([^"]*)"')
					local index = line:match('"[^"]*"%s+(%d+)')
					if title and index then list[#list + 1] = { title = title, index = tonumber(index) } end
				end
			end
			f:close()
		end
		table.sort(list, function(a, b) return a.index < b.index end)
		for _, s in ipairs(list) do snaps[#snaps + 1] = { title = s.title } end
		reaper.SetExtState(SnapWindow, key, SerializeSnaps(snaps), false)
		return snaps, key
	end
	-- rappel d'un snapshot sans quitter Player (voir SnapRecallBg) ; si les snapshots du morceau ont été
	-- modifiés sans enregistrer, le fichier n'est plus à jour : rappel SWS avec micro-bascule gelée
	local function RecallSnapshot(proj, i, title)
		if LSnapRecallBg(title, proj) then return end
		WithProject(proj, function()
			if i <= 12 then
				reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_GET1") + i - 1, 0)
			else
				reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_GET12"), 0)
				for _ = 13, i do reaper.Main_OnCommand(reaper.NamedCommandLookup("_SWSSNAPSHOT_GET_NEXT"), 0) end
			end
		end)
	end

	------------------------------------------------------------------------------- PRESETS (PLAYER)
	local function ChangePreset(name)
		S.preset = name
		S.instRef = nil -- (05/12/2026) référence « preset modifié » relevée de nouveau
		reaper.SetExtState(PresetWindow, "CurrentPreset", name, false)
	end
	local function ReloadChunks()
		EnsurePlayer()
		S.chunks = ListChunks() or {}
	end
	ReloadChunks()
	-- renommer un preset (crayon en haut à droite de son bouton, 28/11/2026) : renomme le fichier .chunk ;
	-- le lien avec le morceau est écrit dans le fichier, il suit. Default ne se renomme pas.
	local PEN_ZONE = 50 -- coin de toucher du crayon (ne charge pas le preset)
	local PEN_W = 26 -- taille du crayon dessiné (option A : plein, plus grand)
	-- le titre du bouton devient une zone de saisie (28/11/2026) : Entrée ou toucher ailleurs = valider,
	-- Échap = annuler ; le curseur est à la fin du nom (rien n'est sélectionné)
	local function RenamePreset(file, old)
		if not file or old == "Default" then return end
		S.ren = { file = file, old = old, text = old, cur = utf8.len(old) or #old, t0 = reaper.time_precise(),
			down = (gfx.mouse_cap & 1) == 1 }
		S.dirty = true
	end
	local function RenameCommit()
		local r = S.ren
		if not r then return true end
		if r.kind == "concert" then return S.concertCommit() end -- nom d'un concert (voir ConcertRename)
		local v = r.text:match("^%s*(.-)%s*$") or ""
		if v == "" or v == r.old then S.ren = nil S.dirty = true Refocus() return true end
		for _, f in ipairs(ChunkFiles.List()) do
			if f:lower() == (v .. ".chunk"):lower() and f:lower() ~= r.file:lower() then
				r.err = true
				S.note = { text = "« " .. v .. " » existe déjà", untilT = reaper.time_precise() + 2.5 }
				return false
			end
		end
		local dir = ChunkFiles.Dir()
		local okr, err = os.rename(dir .. r.file, dir .. v .. ".chunk")
		if not okr then
			r.err = true
			S.note = { text = "Impossible de renommer : " .. tostring(err), untilT = reaper.time_precise() + 3 }
			return false
		end
		LiveSet.cache[r.file] = nil
		PresetOrderRename(r.file, v .. ".chunk") -- et sa place dans l'ordre choisi (grille et concerts aussi)
		S.grid = (StageSets.Grid())
		S.concerts = StageSets.Concerts()
		local idx = Egal.LoadIndex() -- les mesures d'égalisation suivent le nouveau nom
		if idx[r.file] then idx[v .. ".chunk"] = idx[r.file] idx[r.file] = nil Egal.SaveIndex(idx) end
		if S.preset == r.old then ChangePreset(v) end
		S.ren = nil
		ReloadChunks()
		S.dirty = true
		Refocus()
		return true
	end
	-- une touche pendant la saisie (gfx.getchar)
	-- texte en caractères (UTF-8) : n premiers caractères / reste
	local function U8len(t) return utf8.len(t) or #t end
	local function U8head(t, n) -- n premiers caractères
		if n <= 0 then return "" end
		local o = utf8.offset(t, n + 1)
		return o and t:sub(1, o - 1) or t
	end
	local function U8tail(t, n) -- à partir du caractère n+1
		local o = utf8.offset(t, n + 1)
		return o and t:sub(o) or ""
	end
	-- une touche pendant la saisie (gfx.getchar) ; r.cur = nombre de caractères avant le curseur
	local K_LEFT, K_RIGHT, K_HOME, K_END, K_DEL = 0x6C656674, 0x72676874, 0x686F6D65, 0x656E64, 0x64656C
	local function RenameKey(c)
		local r = S.ren
		if not r or not c or c <= 0 then return end
		local n = U8len(r.text)
		r.cur = math.max(0, math.min(r.cur or n, n))
		r.t0 = reaper.time_precise() -- le curseur reste visible pendant qu'on tape
		if c == 13 then RenameCommit() return end
		if c == K_LEFT then r.cur = math.max(0, r.cur - 1) return end
		if c == K_RIGHT then r.cur = math.min(n, r.cur + 1) return end
		if c == K_HOME then r.cur = 0 return end
		if c == K_END then r.cur = n return end
		if c == 8 then -- retour arrière : le caractère avant le curseur
			if r.cur > 0 then r.text = U8head(r.text, r.cur - 1) .. U8tail(r.text, r.cur) r.cur = r.cur - 1 end
			r.err = nil
			return
		end
		if c == K_DEL then -- Suppr : le caractère après le curseur
			if r.cur < n then r.text = U8head(r.text, r.cur) .. U8tail(r.text, r.cur + 1) end
			r.err = nil
			return
		end
		local cp
		if c >= 0x75000000 and c < 0x76000000 then cp = c - 0x75000000 -- caractère unicode
		elseif c >= 32 and c < 256 then cp = c end
		if not cp then return end
		local ch = utf8.char(math.floor(cp))
		if ch:match('[\\/:*?"<>|]') then return end -- caractères interdits dans un nom de fichier : ignorés
		r.text = U8head(r.text, r.cur) .. ch .. U8tail(r.text, r.cur)
		r.cur = r.cur + 1
		r.err = nil
	end
	-- zone de saisie dessinée à la place du bouton ; r.geo sert à placer le curseur au doigt / à la souris
	-- case façon Material 3 (« outlined text field ») : contour arrondi, sans libellé
	local function MdField(x, y, w, h, lab, focus, err, hover)
		local C = Theme.C
		local bg = WdwBgDefault
		local ac = err and {0.95, 0.45, 0.40} or (focus and {0.66, 0.78, 0.98} or Theme.mix(bg, C.text or {1, 1, 1}, hover and 0.75 or 0.45))
		gfx.set(ac[1], ac[2], ac[3], 1)
		for k = 0, (focus or err) and 1 or 0 do gfx.roundrect(x + k, y + k, w - 1 - 2 * k, h - 1 - 2 * k, 6 - k, 1) end
		-- (pas de libellé sur le bord : inutile, 29/11/2026)
	end
	local function DrawRenField(b)
		local r = S.ren
		local bg = Theme.mix(b.BgDefault or b.BgColor, {1, 1, 1}, 0.6)
		local tc = BestTextCol(bg)
		local ac = r.err and {0.90, 0.25, 0.25} or (Theme.C.accent or {0.2, 0.6, 0.9})
		-- toujours une case Material : fond de la fenêtre, contour bleu (rouge si erreur), libellé, texte centré
		local md = b.md or (r.kind == "concert" and "Setlist" or "Nom du preset")
		bg = WdwBgDefault
		tc = Theme.C.text or {0.9, 0.9, 0.9}
		gfx.set(bg[1], bg[2], bg[3], 1)
		gfx.roundrect(b.x, b.y, b.width - 1, b.height - 1, 6, 1)
		gfx.rect(b.x + 3, b.y + 3, b.width - 6, b.height - 6, 1)
		MdField(b.x, b.y, b.width, b.height, md, true, r.err)
		local maxw = b.width - 30
		local fs = b.md and 26 or 30
		gfx.setfont(1, Theme.font, fs)
		while fs > (b.md and 18 or 22) and gfx.measurestr(r.text) > maxw do fs = fs - 2 gfx.setfont(1, Theme.font, fs) end
		local n = U8len(r.text)
		r.cur = math.max(0, math.min(r.cur or n, n))
		-- trop long : on cache des caractères à gauche (sans dépasser le curseur), puis à droite
		local first, last = 0, n -- caractères first+1 .. last affichés
		local function vis() return U8tail(U8head(r.text, last), first) end
		while first < r.cur and gfx.measurestr(vis()) > maxw do first = first + 1 end
		while last > r.cur and gfx.measurestr(vis()) > maxw do last = last - 1 end
		local t = vis()
		local _, th = gfx.measurestr("Ag")
		local tx, ty = b.x + 12, b.y + math.floor((b.height - th) / 2)
		tx = b.x + math.floor((b.width - gfx.measurestr(t)) / 2)
		gfx.set(tc[1], tc[2], tc[3], 1)
		gfx.x, gfx.y = tx, ty
		gfx.drawstr(t)
		local cx = tx + gfx.measurestr(U8head(t, r.cur - first))
		if math.floor((reaper.time_precise() - r.t0) * 2) % 2 == 0 then -- curseur clignotant
			gfx.rect(cx, ty + 2, 2, th - 4, 1)
		end
		r.geo = { x = b.x, y = b.y, w = b.width, h = b.height, tx = tx, fs = fs, first = first, last = last }
	end
	-- toucher dans la zone : le curseur va au caractère le plus proche
	local function RenamePlaceCaret(mx)
		local r = S.ren
		local g = r and r.geo
		if not g then return end
		gfx.setfont(1, Theme.font, g.fs)
		local best, bestD = g.first, math.huge
		for k = g.first, g.last do
			local w = gfx.measurestr(U8tail(U8head(r.text, k), g.first))
			local d = math.abs(g.tx + w - mx)
			if d < bestD then best, bestD = k, d end
		end
		r.cur = best
		r.t0 = reaper.time_precise()
	end
	-- crayon « renommer » (icône Material edit, opaque) dans le carré x, y, s ; encre selon le fond
	local function DrawPencil(x, y, s, c)
		local img = (c[1] + c[2] + c[3] > 1.5) and I.PenLight or I.PenDark
		if not img or not img.W or img.W <= 0 then return end
		gfx.set(1, 1, 1, 1)
		gfx.blit(img.Icon, s / img.W, 0, 0, 0, img.W, img.H, x, y)
	end

	------------------------------------------------------------------------------- LIVE SET DU MORCEAU
	-- nom du morceau (= nom de son fichier sans .rpp), clé du lien <LiveSet> des chunks
	local function SongKey(p) return valid(p) and projTitle(p) or nil end
	local function LinkedChunk(p) -- fichier .chunk lié au morceau, ou nil
		local k = SongKey(p)
		if not k then return nil end
		local f = LiveSet.Map()[k:lower()]
		if f then for _, c in ipairs(S.chunks) do if c.file == f then return c end end end
		return nil
	end
	local function PlaySet(c) -- charge un chunk sur la piste instrument de Player
		if not c then return end
		EnsurePlayer()
		local track = reaper.GetTrack(PlayerProj, 0)
		if track and reaper.CountTrackMediaItems(track) ~= 0 and isPlaying(PlayerProj) then reaper.OnStopButtonEx(PlayerProj) end
		StageOnPlayer(function() CloseAllFXWindows() LoadTheChunk(c.file) end) -- une seule bascule vers Player
		ChangePreset(c.Titre)
		S.bpmSync = nil
		S.dirty = true
	end
	-- au choix d'un morceau : son set lié se charge tout seul
	local function AutoLoadSet()
		if S.target == S.lsTarget then return end
		S.lsTarget = S.target
		if not valid(S.target) then return end
		local c = LinkedChunk(S.target)
		if c and c.Titre ~= S.preset then PlaySet(c) end
	end
	-- morceaux connus (liste des dossiers frères + onglets) : sert à repérer les liens vers un morceau introuvable
	local function KnownSongs()
		local known = {}
		S.songList = S.songList or SongList()
		for _, it in ipairs(S.songList) do known[it.name:lower()] = true end
		return known
	end
	-- FRISE EN MODE CONCERT (30/11/2026) : régions du morceau lié au set actif, lues au début de son .rpp
	-- (lignes MARKER avant la 1re piste), sans ouvrir le morceau ; affichage seul, pas de lecture
	local function RppRegions(path)
		local f = path and io.open(path, "r")
		if not f then return nil end
		local bpm, num, den = 120, 4, 4
		local pts, inTempo = {}, false
		local open, regs = {}, {}
		for line in f:lines() do
			if line:match("^%s*<TRACK") then break end
			local t, n, d = line:match("^%s*TEMPO%s+([%d%.]+)%s+(%d+)%s+(%d+)")
			if t then bpm, num, den = tonumber(t), tonumber(n), tonumber(d) end
			if line:match("^%s*<TEMPOENVEX") then inTempo = true
			elseif inTempo then
				local pt, pb, ps, pc = line:match("^%s*PT%s+([%-%d%.eE]+)%s+([%d%.eE]+)%s*(%d*)%s*(%-?%d*)")
				if pt then pts[#pts + 1] = { t = tonumber(pt), bpm = tonumber(pb), shape = tonumber(ps) or 0, sig = tonumber(pc) }
				elseif line:match("^%s*>") then inTempo = false end
			end
			local idx, pos, tail = line:match("^%s*MARKER%s+(%-?%d+)%s+([%-%d%.eE]+)%s*(.*)$")
			if idx then
				local name, after
				local q = tail:sub(1, 1)
				if q == '"' or q == "'" or q == "`" then name, after = tail:match("^" .. q .. "(.-)" .. q .. "%s*(.*)$")
				else name, after = tail:match("^(%S*)%s*(.*)$") end
				local fl = {}
				for w in (after or ""):gmatch("%S+") do fl[#fl + 1] = w end
				if (math.floor(tonumber(fl[1] or "0") or 0) & 1) == 1 then
					if open[idx] then
						local r = open[idx]
						open[idx] = nil
						r.endpos = tonumber(pos) or r.pos
						if r.endpos - r.pos > 0.01 then regs[#regs + 1] = r end
					else
						open[idx] = { name = name or "", pos = tonumber(pos) or 0, color = math.floor(tonumber(fl[2] or "0") or 0),
							lane = math.floor(tonumber(fl[7] or "0") or 0) } -- (… R {GUID} 0 <ligne>)
					end
				end
			end
		end
		f:close()
		if #regs == 0 then return nil end
		-- carte du tempo (points du tempo : carré ou rampe linéaire ; changements de mesure) -> numéro de mesure
		if #pts == 0 or pts[1].t > 0 then table.insert(pts, 1, { t = 0, bpm = bpm, shape = 1 }) end
		local segs, qn, meas, qn0, ml = {}, 0, 1, 0, num * 4 / den
		for i, p in ipairs(pts) do
			if i > 1 then
				local a = pts[i - 1]
				local b1 = (a.shape == 0) and p.bpm or a.bpm
				qn = qn + (p.t - a.t) * (a.bpm + b1) / 2 / 60
			end
			if p.sig and p.sig > 0 then
				local nn, dd = p.sig & 0xFFFF, (p.sig >> 16) & 0xFFFF
				if nn > 0 and dd > 0 then
					meas = meas + math.ceil((qn - qn0) / ml - 1e-6)
					qn0, ml = qn, nn * 4 / dd
				end
			end
			p.qn, p.meas, p.qn0, p.ml = qn, meas, qn0, ml
			segs[#segs + 1] = p
		end
		local function qnAt(t)
			local k = 1
			for i = 2, #segs do if segs[i].t <= t then k = i else break end end
			local a, b = segs[k], segs[k + 1]
			local b1 = (a.shape == 0 and b) and (a.bpm + (b.bpm - a.bpm) * (t - a.t) / (b.t - a.t)) or a.bpm
			return a.qn + (t - a.t) * (a.bpm + b1) / 2 / 60
		end
		local function measureAt(t)
			local k = 1
			for i = 2, #segs do if segs[i].t <= t then k = i else break end end
			local a, b = segs[k], segs[k + 1]
			local b1 = (a.shape == 0 and b) and (a.bpm + (b.bpm - a.bpm) * (t - a.t) / (b.t - a.t)) or a.bpm
			local q = a.qn + (t - a.t) * (a.bpm + b1) / 2 / 60
			return a.meas + math.floor((q - a.qn0) / a.ml) -- (sans tolérance : mêmes numéros que la vue Régions)
		end
		-- lignes de régions : la 1re (frise) et la 2e (tuiles en dessous), comme la vue Régions
		local lane, lane2
		for _, r in ipairs(regs) do if not lane or r.lane < lane then lane = r.lane end end
		for _, r in ipairs(regs) do if r.lane > lane and (not lane2 or r.lane < lane2) then lane2 = r.lane end end
		local second = {}
		for _, r in ipairs(regs) do
			if r.lane == lane2 then
				second[#second + 1] = { name = r.name, rawColor = r.color == 0 and { 0, 0.5, 1 } or Hex2Rgb(r.color), pos = r.pos, endpos = r.endpos }
			end
		end
		local out = {}
		local function add(name, raw, p0, p1)
			-- + tempo moyen de la région (nombre de temps / durée), comme la vue Régions
			local bpm = p1 > p0 and math.floor((qnAt(p1) - qnAt(p0)) / (p1 - p0) * 60 + 0.5) or nil
			out[#out + 1] = { name = name, rawColor = raw, pos = p0, endpos = p1, bpm = bpm,
				label = name .. "\n" .. measureAt(p0) .. " - " .. (measureAt(p1) - 1) }
		end
		local main = {}
		for _, r in ipairs(regs) do if r.lane == lane then main[#main + 1] = r end end
		table.sort(main, function(a, b) return a.pos < b.pos end)
		local len = 0
		for i, r in ipairs(main) do
			add(r.name, r.color == 0 and { 0, 0.5, 1 } or Hex2Rgb(r.color), r.pos, r.endpos)
			local nx = main[i + 1] and main[i + 1].pos
			if nx and math.floor(r.endpos * 1000) < math.floor(nx * 1000) then -- trou : région grise « No Name »
				add("No Name", { 0.5, 0.5, 0.5 }, r.endpos, nx)
			end
			if r.endpos > len then len = r.endpos end
		end
		table.sort(out, function(a, b) return a.pos < b.pos end)
		return out, len, second
	end
	-- (05/12/2026) le .rpp n'est relu qu'au plus toutes les 2 s (Build tourne à chaque image pendant les animations)
	do
		local raw = RppRegions
		RppRegions = function(path)
			if not path then return nil end
			local now = reaper.time_precise()
			S.rppCache = S.rppCache or {}
			local c = S.rppCache[path]
			if c and now - c.t < 2 then return table.unpack(c.r, 1, c.r.n) end
			local r = table.pack(raw(path))
			S.rppCache[path] = { t = now, r = r }
			return table.unpack(r, 1, r.n)
		end
	end
	-- frise du set actif : régions et durée, ou nil (set sans morceau lié, morceau introuvable ou sans régions)
	local function ConcertFrise()
		if not S.preset then return nil end
		local songs = LiveSet.Songs(S.preset .. ".chunk")
		if not (songs and songs[1]) then return nil end
		S.songList = S.songList or SongList()
		for _, name in ipairs(songs) do -- (plusieurs morceaux liés : le 1er qui a des régions)
			name = name:lower()
			for _, it in ipairs(S.songList) do
				if it.name:lower() == name then
					local regs, len, second = RppRegions(it.path)
					if regs then return regs, len, second, it.path end
				end
			end
		end
		return nil
	end
	-- BANDE D'ANALYSE DU MODE CONCERT (03/12/2026) : la boussole (à droite de Retour) charge le morceau lié au
	-- set actif dans un onglet en arrière-plan (seulement à ce moment-là), désarme ses pistes armées (sans le
	-- marquer modifié, voir CutInputs) et déplie sous la frise une bande qui pousse la grille : musiciens,
	-- snapshots, décompte, ▶/■. Bande ouverte, la frise fonctionne comme dans Régions.
	-- Fermeture (boussole, autre set, sortie du mode concert) : lecture arrêtée, boucle effacée. Le morceau
	-- reste ouvert pendant le concert ; ceux que la boussole a ouverts sont fermés sans enregistrer à la
	-- sortie du mode concert.
	S.cmA = S.cmA or { open = false, k = 0, e = 0, opened = {} }
	local function CmAProj()
		local a = S.cmA
		return S.concertMode and a.open and valid(a.proj) and a.proj ~= PlayerProj and a.proj or nil
	end
	local function CmAClose()
		local a = S.cmA
		if valid(a.proj) and a.proj ~= PlayerProj then
			if isPlaying(a.proj) then reaper.OnStopButtonEx(a.proj) end
			ClearSel(a.proj)
		end
		a.open = false
		S.currentRegion = nil
		S.dirty = true
	end
	-- morceaux liés au set actif (le 1er : morceau par défaut) : { name, path }
	CmASongs = function()
		local out = {}
		if not S.preset then return out end
		S.songList = S.songList or SongList()
		for _, name in ipairs(LiveSet.Songs(S.preset .. ".chunk")) do
			for _, it in ipairs(S.songList) do
				if it.name:lower() == name:lower() then out[#out + 1] = { name = it.name, path = it.path } break end
			end
		end
		return out
	end
	-- path : morceau à ouvrir (choix dans la bande) ; sinon le morceau par défaut du set
	local function CmAOpen(path)
		if not path then
			local _, _, _, pp = ConcertFrise()
			path = pp
		end
		if not path then return end
		local a0 = S.cmA
		if a0.open and valid(a0.proj) and a0.proj ~= PlayerProj then -- autre morceau : l'actuel s'arrête
			if isPlaying(a0.proj) then reaper.OnStopButtonEx(a0.proj) end
			ClearSel(a0.proj)
		end
		Refocus()
		local key = NormKey(path)
		local p
		for _, t in ipairs(OpenTabs()) do if NormKey(t.fn) == key then p = t.proj end end
		if not p then
			Frozen(function()
				reaper.Main_OnCommand(41929, 0) -- nouvel onglet vide (sans modèle)
				reaper.Main_openProject("noprompt:" .. path)
				p = active()
				StageFrontTab(PlayerProj, S.target) -- (05/12/2026) Player affiché seulement s'il est seul
			end)
			if not valid(p) or p == PlayerProj then return end
			S.cmA.opened[p] = true
		end
		CutInputs(p)
		S.cmA.proj, S.cmA.open, S.cmA.path = p, true, path
		S.currentRegion = nil
		EnsurePlayer()
		S.songList = nil
		S.dirty = true
	end
	-- sortie du mode concert : bande fermée, morceaux ouverts par la boussole fermés sans enregistrer
	local function CmAEnd()
		local a = S.cmA
		if a.open then CmAClose() end
		local l = {}
		for p in pairs(a.opened) do
			if valid(p) and p ~= PlayerProj and p ~= S.target then l[#l + 1] = p end
		end
		a.opened, a.proj, a.k, a.e = {}, nil, 0, 0
		if #l > 0 then
			Frozen(function()
				for _, p in ipairs(l) do S.inCut[p] = nil CloseSilently(p) end
				if valid(PlayerProj) then StageFrontTab(PlayerProj, S.target) end
			end)
			EnsurePlayer()
			S.songList = nil
		end
		S.dirty = true
	end
	-- lier un set au morceau choisi (le lien précédent du morceau est remplacé) : glisser sur le menu du
	-- morceau, ou toucher l'icône lien en pointillé d'un set suggéré (30/11/2026)
	-- (03/12/2026) le premier morceau de la liste d'un set est son morceau PAR DÉFAUT (celui que la boussole du
	-- mode concert ouvre). Lier un morceau à un set qui en a déjà : petit pop-up des morceaux liés (le nouveau
	-- compris), étoile sur le morceau par défaut ; toucher un morceau le met par défaut et crée le lien ;
	-- toucher à côté (ou Échap) : pas de lien. chosen : nom du morceau choisi dans le pop-up.
	-- (SongNorm, CmASongs, DrawStar, DrawLinkPick : globales, car ShowLive a atteint la limite de 200 locales de Lua)
	SongNorm = function(n) return ((n or ""):gsub("%.[Rr][Pp][Pp]$", "")):lower() end
	local function LinkSetToSong(f, title, chosen)
		local song = valid(S.target) and SongKey(S.target)
		if not (f and song) then return end
		song = song:gsub("%.[Rr][Pp][Pp]$", "")
		-- (03/12/2026) un morceau n'est lié qu'à un seul set : déjà lié ailleurs, il change simplement de set
		-- (ajouté après les morceaux du nouveau set : son morceau par défaut ne change pas) ; le pop-up ne sert
		-- qu'à un morceau encore lié à rien
		local already = LinkedChunk(S.target) or LiveSet.Map()[SongNorm(song)]
		if not chosen and not already then
			local list = {}
			local known = KnownSongs() -- (morceaux absents de ce PC : ignorés, comme s'ils n'étaient pas liés)
			for _, x in ipairs(LiveSet.Songs(f)) do
				if SongNorm(x) ~= SongNorm(song) and known[x:lower()] then list[#list + 1] = x end
			end
			if #list > 0 then
				list[#list + 1] = song
				S.linkPick = { f = f, title = title, list = list, was = true }
				S.dirty = true
				return
			end
		end
		LiveSet.Link(song, f)
		if chosen then -- morceau choisi en tête, les autres dans leur ordre
			local l = { chosen }
			for _, x in ipairs(LiveSet.Songs(f)) do if SongNorm(x) ~= SongNorm(chosen) then l[#l + 1] = x end end
			LiveSet.SetSongs(f, l)
		end
		PresetUpdateSig(f) -- tempo et mesure du morceau dans le set
		ReloadChunks()
		-- le set lié devient le set actif, sans jouer
		EnsurePlayer()
		local tr = PlayerProj and reaper.GetTrack(PlayerProj, 0)
		if tr and reaper.CountTrackMediaItems(tr) ~= 0 and isPlaying(PlayerProj) then reaper.OnStopButtonEx(PlayerProj) end
		LoadTheChunk(f)
		ChangePreset(title or f)
		S.bpmSync = nil
		S.note = { text = "« " .. (title or f) .. " » lié à « " .. song .. " »", untilT = reaper.time_precise() + 2.5 }
		S.dirty, S.pdRelayout = true, true
	end
	-- délier le morceau choisi (son set reste le set actif)
	local function UnlinkSong(title)
		local song = valid(S.target) and SongKey(S.target)
		if not song then return end
		LiveSet.Link(song, nil) -- (aucun fichier : le lien du morceau est seulement retiré)
		ReloadChunks()
		S.note = { text = "« " .. (title or "") .. " » délié de « " .. song .. " »", untilT = reaper.time_precise() + 2.5 }
		S.dirty, S.pdRelayout = true, true
	end
	-- mode liaison : un set touché (grille ou bibliothèque) ; renvoie vrai s'il a été pris en charge
	local function LinkArmTouch(f, title)
		if not S.linkArm then return false end
		S.linkArm = false
		local cur = valid(S.target) and LinkedChunk(S.target)
		if cur and cur.file == f then UnlinkSong(title) else LinkSetToSong(f, title) end
		return true
	end
	local function SetKind(c, known) -- "libre", "morceau" ou "orphelin" (lié à un morceau introuvable)
		local songs = LiveSet.Songs(c.file)
		if #songs == 0 then return "libre" end
		for _, s in ipairs(songs) do if known[s:lower()] then return "morceau" end end
		-- (03/12/2026) morceaux liés tous absents de ce PC : le set est traité comme s'il n'était pas lié
		-- (sa catégorie, suggestions possibles) ; le lien reste dans le fichier pour l'autre PC
		return "libre"
	end

	------------------------------------------------------------------------------- MISE EN PAGE
	local L = {}
	------------------------------------------------------------------------------- ŒIL ET SAUVEGARDE RAPIDE
	-- (repris de Structure du morceau, en haut à gauche)
	local function TracksShown(p)
		-- état de l'œil : la 1re piste non armée est-elle visible ?
		for i = 0, reaper.CountTracks(p) - 1 do
			local tr = reaper.GetTrack(p, i)
			if reaper.GetMediaTrackInfo_Value(tr, "I_RECARM") ~= 1 then
				return reaper.GetMediaTrackInfo_Value(tr, "B_SHOWINTCP") == 1
			end
		end
		return true
	end
	local function LiveShowUI()
		-- comme l'œil de Structure du morceau, sur le morceau choisi (sinon l'onglet affiché)
		local p = valid(S.target) and S.target or active()
		local new_state = not TracksShown(p)
		local status = new_state and 1 or 0
		-- (05/12/2026) plus de changement de screenset (perturbant)
		for i = 0, reaper.CountTracks(p) - 1 do
			local tr = reaper.GetTrack(p, i)
			if reaper.GetMediaTrackInfo_Value(tr, "I_RECARM") ~= 1 then
				reaper.SetMediaTrackInfo_Value(tr, "B_SHOWINTCP", status)
				reaper.SetMediaTrackInfo_Value(tr, "B_SHOWINMIXER", status)
			end
		end
		reaper.TrackList_AdjustWindows(false)
	end
	local function LiveSpecSave()
		-- sauvegarde rapide : le morceau choisi (sinon Player)
		local p = valid(S.target) and S.target or PlayerProj
		if not valid(p) then return end
		reaper.Main_SaveProject(p, false)
		local nm = (projFile(p) or ""):match("([^\\/]-)%.[Rr][Pp][Pp]$")
		S.note = { text = nm and ("Enregistré : " .. nm) or "Enregistré", untilT = reaper.time_precise() + 2 }
	end

	------------------------------------------------------------------------------- CONCERTS ET AILES (29/11/2026)
	-- grille = presets choisis (Stage.ini [Grille]) ; concerts = grilles mémorisées ([Concerts], [Concert <nom>])
	local function SetCopy(t) local c = {} for k, v in ipairs(t or {}) do c[k] = v end return c end
	-- couleur d'un preset = famille de son instrument (29/11/2026 : bleu Fender pour Keyscape, jaune d'œuf
	-- W5 adouci deux fois (jaune sable, peu saturé, 15 h 47) pour HALion, crème pour l'orgue Hanon), avec une nuance propre au preset : plus clair ou
	-- plus foncé à TEINTE CONSTANTE (un jaune assombri vers le noir tourne au kaki) ; la même partout.
	-- Autres instruments : familles suivantes, dans l'ordre (sépia, charbon, puis violet et vert en dernier :
	-- peu appréciés) ; aucun instrument reconnu : gris
	local INST_COLORS = { { "keyscape", {0.24, 0.40, 0.62} }, { "halion", {0.72, 0.63, 0.42} }, { "hanon", {0.80, 0.74, 0.60} } }
	local EXTRA_COLORS = { {0.58, 0.46, 0.30}, {0.30, 0.31, 0.33}, {0.47, 0.38, 0.64}, {0.24, 0.55, 0.37} }
	local function RgbToHsl(c)
		local r, g, b = c[1], c[2], c[3]
		local mx, mn = math.max(r, g, b), math.min(r, g, b)
		local l = (mx + mn) / 2
		if mx == mn then return 0, 0, l end
		local d = mx - mn
		local s = l > 0.5 and d / (2 - mx - mn) or d / (mx + mn)
		local h
		if mx == r then h = ((g - b) / d) % 6 elseif mx == g then h = (b - r) / d + 2 else h = (r - g) / d + 4 end
		return h * 60, s, l
	end
	local function HslToRgb(h, s, l)
		local a = s * math.min(l, 1 - l)
		local function f(n)
			local k = (n + h / 30) % 12
			return l - a * math.max(-1, math.min(k - 3, 9 - k, 1))
		end
		return { f(0), f(8), f(4) }
	end
	-- texte des boutons de presets (façon Material Design, 29/11/2026) : gris foncé, légèrement teinté
	-- de la couleur du bouton (« on-container »), lisible sur les fonds clairs des presets
	local PRESET_TEXT = {0.13, 0.14, 0.16}
	local PRESET_CUR = {0.486, 0.702, 0.259} -- preset en cours : le vert du bouton Nouveau (#7CB342)
	-- mode concert = mode nuit (29/11/2026, choix « U14 » + « T4 ») : tout est sombre et uniforme, sans
	-- couleur d'instrument ; seul le preset en cours ressort, en bleu ardoise (doux pour les yeux dans le noir)
	-- 5 thèmes de nuit à essayer sur scène (bouton palette en bas à gauche ; [CC] theme_nuit de Stage.ini) :
	--   1 encre (fond encre, texte argent, en cours bleu ardoise)   2 bleu nuit (en cours or éteint)
	--   3 ardoise   4 marine / argent (en cours bleu acier)   5 acier / or éteint (30/11/2026)
	local NIGHT = {} -- couleurs du thème de nuit choisi (rempli par SetNight)
	-- (30/11/2026, choix « C ») la nuit est calculée à partir du thème en cours (même teinte, assombrie) ;
	-- k = intensité de 1 (le moins sombre) à 5 (bouton en bas à gauche du mode concert). Les sets, qui
	-- occupent presque tout l'écran, sont nettement assombris ; NIGHT.C : le thème assombri, pour la frise
	local NIGHT_F = { 0.55, 0.63, 0.71, 0.78, 0.85 }
	-- VOLUME DU SET EN MODE CONCERT (30/11/2026) : − / + changent le volume de la piste clavier (piste
	-- instrument de Player) par pas de 1,5 dB ; un 2e appui sur le set actif l'enregistre dans le set.
	-- La valeur affichée est l'écart avec le volume du set au chargement (remise à 0 à chaque set).
	local CM_Z = 80 -- zones de toucher des − / + (coins bas du set actif)
	local function CmGain(step, k)
		local tr = valid(PlayerProj) and reaper.GetTrack(PlayerProj, 0)
		if not tr then return end
		if S.cmGainSet ~= S.preset then S.cmGainSet, S.cmGain = S.preset, 0 end
		local g = math.max(-24, math.min(12, (S.cmGain or 0) + step))
		local v = reaper.GetMediaTrackInfo_Value(tr, "D_VOL") * 10 ^ ((g - (S.cmGain or 0)) / 20)
		S.cmGain = g
		reaper.SetMediaTrackInfo_Value(tr, "D_VOL", v)
		S.cmGainT, S.cmGainK = reaper.time_precise(), k
	end
	local function CmGainRestore() S.cmGain, S.cmGainT, S.cmGainSet = nil, nil, nil end
	-- (01/12/2026) volume réglé et pas enregistré : point rouge en haut à gauche du set actif ; le toucher
	-- (zone de 50 px) enregistre le set. Toucher ailleurs : le volume revient à sa valeur d'avant le réglage.
	-- Revenir au réglage de départ avec − / + éteint aussi le point.
	local function CmGainDirty() return S.cmGainSet == S.preset and math.abs(S.cmGain or 0) > 0.01 end
	local function CmGainRevert()
		if not CmGainDirty() then return end
		local tr = valid(PlayerProj) and reaper.GetTrack(PlayerProj, 0)
		if tr then reaper.SetMediaTrackInfo_Value(tr, "D_VOL", reaper.GetMediaTrackInfo_Value(tr, "D_VOL") * 10 ^ (-S.cmGain / 20)) end
		S.cmGain = 0
	end
	-- (02/12/2026) barres d'effets du mode concert : elles règlent le JSFX « FX Bars » de la piste du set
	-- (piste 1 de Player). Réglages du JSFX : 0-4 positions (0 = effet coupé), 5-9 dernière valeur (pour
	-- remettre l'effet), 20 effets présents (R=1 T=2 C=4 P=8 D=16). Le JSFX calcule lui-même la courbe et
	-- la coupure suivies par les effets. Réglage changé : point rouge du set actif (le toucher : enregistrer).
	local FXB_NAME = { "Reverb", "Tremolo", "Chorus", "Phaser", "Distorsion" }
	local FXB_COL = { { 0.40, 0.73, 0.42 }, { 0.26, 0.65, 0.96 }, { 1.00, 0.93, 0.35 }, { 0.49, 0.34, 0.76 }, { 0.94, 0.33, 0.31 } }
	local function FxBarsFx()
		-- (05/12/2026) recherche dans la chaîne de Player au plus 4 fois par seconde
		local now = reaper.time_precise()
		local c = S.fxbCache
		-- (cache vidé à chaque chargement de set : la chaîne d'effets a changé)
		if c and now - c.t < 0.25 and c.gen == StageChunkGen and c.preset == S.preset then return c.tr, c.i end
		c = { t = now, gen = StageChunkGen, preset = S.preset }
		S.fxbCache = c
		local tr = valid(PlayerProj) and reaper.GetTrack(PlayerProj, 0)
		if not tr then return nil end
		for i = 0, reaper.TrackFX_GetCount(tr) - 1 do
			local _, nm = reaper.TrackFX_GetFXName(tr, i, "")
			if nm:find("FX Bars", 1, true) or nm:find("FXBars", 1, true) then c.tr, c.i = tr, i return tr, i end
		end
	end
	local function CmFxDirty() return S.cmFxSet ~= nil and S.cmFxSet == S.preset end
	local function CmDirty() return CmGainDirty() or CmFxDirty() end
	local function SetNight(k)
		k = math.max(1, math.min(#NIGHT_F, math.floor(tonumber(k) or 1)))
		NIGHT.k = k
		local C, K, f = Theme.C, { 0, 0, 0 }, NIGHT_F[k]
		local mix = Theme.mix
		local tf = 0.18 + f * 0.15 -- texte : à peine atténué
		NIGHT.page = mix(C.bg, K, math.min(0.93, f + 0.12))
		NIGHT.bg = mix(C.btn or C.panel, K, f)
		NIGHT.fg = mix(C.text, K, tf)
		NIGHT.sel = mix(mix(C.accent, NIGHT.bg, 0.55), K, f * 0.5)
		NIGHT.selTx = mix(C.text, K, tf * 0.5)
		NIGHT.name = "Nuit " .. k
		local NC = {}
		for key, v in pairs(C) do NC[key] = v end
		for _, key in ipairs({ "bg", "bg2", "panel", "panel2", "btn", "hover" }) do if C[key] then NC[key] = mix(C[key], K, f) end end
		for _, key in ipairs({ "line", "line2", "btnBorder" }) do if C[key] then NC[key] = mix(C[key], K, f * 0.8) end end
		for _, key in ipairs({ "text", "muted", "dim", "darkText" }) do if C[key] then NC[key] = mix(C[key], K, tf) end end
		for _, key in ipairs({ "accent", "accent2", "amber", "ok", "blue" }) do if C[key] then NC[key] = mix(C[key], K, f * 0.5) end end
		if C.regions then
			NC.regions = {}
			for key, v in pairs(C.regions) do NC.regions[key] = { mix(v[1], K, f * 0.6), mix(v[2], K, tf) } end
		end
		NIGHT.C = NC
		-- icônes du mode concert (Retour, remise à zéro, nuit) recolorées aux couleurs de cette nuit, à partir
		-- de celles de la 1re nuit d'origine (fond 1A1C22 / dessin C9CCD3 ; appuyé : 2A3A4F / CFDCEC)
		local sig = table.concat({ NIGHT.bg[1], NIGHT.bg[2], NIGHT.bg[3], NIGHT.fg[1], NIGHT.sel[1], NIGHT.sel[3] }, ",")
		if NIGHT.iconSig ~= sig and I and I.NR then
			NIGHT.iconSig = sig
			local function recolor(src, slot, nb, nf, sb, sf)
				nb, nf, sb, sf = nb or NIGHT.bg, nf or NIGHT.fg, sb or NIGHT.sel, sf or NIGHT.selTx
				if not src or src.W <= 0 then return nil end
				local w, h = src.W, src.H
				local d0, m0, a0 = gfx.dest, gfx.mode, gfx.a
				gfx.setimgdim(slot, 0, 0)
				gfx.setimgdim(slot, w, h)
				gfx.dest, gfx.mode, gfx.a = slot, 0, 1
				gfx.blit(src.Icon, 1, 0, 0, 0, w, h, 0, 0, w, h)
				local fw = math.floor(w / 3)
				local function map(x0, ww, ob, of, nb, nf)
					local mul, add = {}, {}
					for c = 1, 3 do
						local o0, o1 = ob[c] / 255, of[c] / 255
						mul[c] = (nf[c] - nb[c]) / (o1 - o0)
						add[c] = nb[c] - o0 * mul[c]
					end
					gfx.muladdrect(x0, 0, ww, h, mul[1], mul[2], mul[3], 1, add[1], add[2], add[3], 0)
				end
				map(0, 2 * fw, { 26, 28, 34 }, { 201, 204, 211 }, nb, nf) -- normal et survol
				map(2 * fw, w - 2 * fw, { 42, 58, 79 }, { 207, 220, 236 }, sb, sf) -- appuyé
				gfx.dest, gfx.mode, gfx.a = d0, m0, a0
				return { Icon = slot, W = w, H = h }
			end
			-- (02/12/2026) remise à zéro : rouge discret (fond rouge sombre, dessin rosé), assombri avec la nuit
			local rb = mix({ 0.50, 0.16, 0.17 }, K, f * 0.6)
			local rf = mix({ 0.93, 0.76, 0.72 }, K, tf)
			NIGHT.icons = { NR = recolor(I.NR[1], 1010),
				NP = recolor(I.NP[1], 1011, rb, rf, mix(rb, { 1, 1, 1 }, 0.12), mix(rf, { 1, 1, 1 }, 0.3)),
				NT = recolor(I.NT[1], 1012) }
		end
	end
	SetNight(StageIni.Get("CC", "theme_nuit") or 1)
	local CONCERT_BG = {0.76, 0.78, 0.82} -- concerts : gris bleuté clair (le concert actif : PRESET_CUR)
	local function PresetText(bg)
		if type(bg) ~= "table" or not RgbToHsl then return PRESET_TEXT end
		local hu, sa = RgbToHsl(bg)
		return HslToRgb(hu, math.min(sa, 0.30), 0.15)
	end
	-- icône lien en pointillé (set suggéré), en haut à gauche d'un bouton ; zone de toucher : SUGG_Z px
	local function DrawSuggest(x, y, bg)
		local tc = PresetText(bg)
		local img = (tc[1] + tc[2] + tc[3] > 1.5) and I.LinkLight or I.LinkDark
		if img.W > 0 then -- icône lien en transparence (sans cadre)
			local sz = 20
			gfx.a = 0.35
			gfx.blit(img.Icon, 1, 0, 0, 0, img.W, img.H, x + 8, y + 5, sz, math.floor(sz * img.H / img.W))
			gfx.a = 1
		end
	end
	-- icône lien du set lié au morceau du menu : collée devant le nom (30/11/2026 : les coins sont pris par
	-- l'égalisation et le crayon) ; mode liaison + survol : maillon cassé rouge (toucher = délier)
	local LINK_SZ, LINK_GAP = 20, 16
	local function DrawLinkMark(b, bg, unlink)
		local face = (b.label == S.preset) and (Theme.font .. " Semibold") or Theme.font -- (même police que le nom)
		gfx.setfont(1, face, b.FtSize or 20)
		local name = ((type(b.label) == "string" and b.label) or ""):gsub("\n.*", "") -- (gsub rend 2 valeurs)
		local tw = gfx.measurestr(name)
		local tx = b.x + (b.width - tw) / 2
		local x = math.max(b.x + 6, math.floor(tx - LINK_GAP - LINK_SZ))
		local y = math.floor(b.y + (b.height - LINK_SZ) / 2)
		if unlink then -- maillon cassé rouge (#B3261E, rouge « erreur » de Material), comme la maquette
			local o = I.LinkOff
			if o and o.W > 0 then
				gfx.a = 1
				gfx.blit(o.Icon, 1, 0, 0, 0, o.W, o.H, x - 2, y - 2, LINK_SZ + 4, LINK_SZ + 4)
				return
			end
		end
		local tc = PresetText(bg)
		local img = (tc[1] + tc[2] + tc[3] > 1.5) and I.LinkLight or I.LinkDark
		if img.W > 0 then
			gfx.a = 0.8
			gfx.blit(img.Icon, 1, 0, 0, 0, img.W, img.H, x, y, LINK_SZ, math.floor(LINK_SZ * img.H / img.W))
			gfx.a = 1
		end
	end
	local function PresetColor(file)
		local inst = (ChunkInstrument(file) or ""):lower()
		local base
		for _, ic in ipairs(INST_COLORS) do if inst:find(ic[1], 1, true) then base = ic[2] end end
		if not base and inst ~= "" then
			if not S.instExtra then -- autres instruments présents, par ordre alphabétique -> couleurs suivantes
				local names, seen = {}, {}
				for _, c in ipairs(S.chunks or {}) do
					local n = (ChunkInstrument(c.file) or ""):lower()
					local known = n == ""
					for _, ic in ipairs(INST_COLORS) do if n:find(ic[1], 1, true) then known = true end end
					if not known and not seen[n] then seen[n] = true names[#names + 1] = n end
				end
				table.sort(names)
				S.instExtra = {}
				for k, n in ipairs(names) do S.instExtra[n] = EXTRA_COLORS[(k - 1) % #EXTRA_COLORS + 1] end
			end
			base = S.instExtra[inst] or EXTRA_COLORS[1]
		end
		base = base or {0.45, 0.47, 0.50}
		local h = 0
		for i = 1, #file do h = (h * 31 + file:byte(i)) % 1000003 end
		local t = ((h % 7) - 3) / 3 * 0.07 -- 7 nuances : luminosité de -0,07 à +0,07, même teinte
		-- façon Material Design (« container » tonal) : fond clair de la teinte de l'instrument, texte foncé
		-- de la même teinte (« on-container ») ; saturation modérée (pas de couleurs criardes)
		local hu, sa = RgbToHsl(base)
		local tone, smax = 0.74, 0.50
		if inst:find("halion", 1, true) then tone, smax = 0.70, 0.55 -- jaune sable un peu plus soutenu
		elseif inst:find("hanon", 1, true) then tone, smax = 0.85, 0.30 end -- crème : plus clair (≠ HALion)
		return HslToRgb(hu, math.min(sa, smax), tone + t)
	end
	local function SameList(a, b)
		if #a ~= #b then return false end
		for k = 1, #a do if a[k] ~= b[k] then return false end end
		return true
	end
	local function ConcertIndex(name)
		if not name or name == "" then return nil end
		for i, c in ipairs(S.concerts) do if c.name == name then return i end end
	end
	-- grille changée depuis que son concert a été rappelé ou mémorisé (sans concert : dès qu'elle n'est pas vide)
	local function GridDirty()
		local i = ConcertIndex(S.concert)
		if not i then return #(S.grid or {}) > 0 end
		return not SameList(S.concerts[i].files, S.grid or {})
	end
	local function SetGrid(list)
		S.grid = list
		StageSets.SaveGrid(list)
		S.dirty, S.pdRelayout = true, true
	end
	local function SetActiveConcert(name)
		S.concert = name
		StageIni.Set("CC", "setlist", name or "")
	end
	local function ConcertsSave() StageSets.SaveConcerts(S.concerts) end
	-- BROUILLONS DES SETLISTS (01/12/2026) : une setlist modifiée dans la grille mais pas enregistrée garde
	-- son état en cours quand on passe à une autre setlist (plus de question « Remplacer la grille ? ») ; on
	-- la retrouve telle quelle en y revenant, marquée « * ». Enregistrée : 2e appui sur la setlist. Les
	-- brouillons ne vivent que le temps de la session (perdus à la fermeture de CC).
	S.drafts = S.drafts or {}
	local function KeepDraft() -- la grille en cours, non enregistrée, devient le brouillon de sa setlist
		if S.concert and S.concert ~= "" and ConcertIndex(S.concert) then
			S.drafts[S.concert] = GridDirty() and SetCopy(S.grid or {}) or nil
		end
	end
	-- un concert dans la grille (elle prend ses presets, dans l'ordre mémorisé, ou son brouillon)
	local function ConcertLoad(i)
		local c = S.concerts[i]
		if not c then return end
		if c.name ~= S.concert then KeepDraft() end
		SetGrid(SetCopy(S.drafts[c.name] or c.files))
		SetActiveConcert(c.name)
		S.conSel = i
	end
	-- une setlist dans la grille (toucher, ou dépôt d'un preset sur elle)
	local function ShowSetlist(i)
		if not S.concerts[i] then return end
		if S.concert == S.concerts[i].name then S.conSel = i
		else
			S.previewFiles = nil
			ConcertLoad(i)
		end
		S.dirty, S.pdRelayout = true, true
	end
	local function ConcertUniqueName(base)
		local function taken(x)
			for _, c in ipairs(S.concerts) do if c.name:lower() == x:lower() then return true end end
		end
		local k, n = 1, base .. " 1"
		while taken(n) do k = k + 1 n = base .. " " .. k end
		return n
	end
	-- saisie du nom d'un concert dans sa case (mêmes touches que pour un preset ; voir RenameKey)
	local function ConcertRename(i, isNew)
		local c = S.concerts[i]
		if not c then return end
		S.ren = { kind = "concert", idx = i, old = c.name, text = c.name, cur = utf8.len(c.name) or #c.name,
			t0 = reaper.time_precise(), down = (gfx.mouse_cap & 1) == 1, isNew = isNew }
		S.dirty = true
	end
	S.concertCommit = function()
		local r = S.ren
		local v = r.text:match("^%s*(.-)%s*$") or ""
		if v == "" then v = r.old end
		if v:find("[%[%]=]") then
			r.err = true
			S.note = { text = "Pas de [ ] ni de = dans un nom de setlist", untilT = reaper.time_precise() + 2.5 }
			return false
		end
		for k, c in ipairs(S.concerts) do
			if k ~= r.idx and c.name:lower() == v:lower() then
				r.err = true
				S.note = { text = "« " .. v .. " » existe déjà", untilT = reaper.time_precise() + 2.5 }
				return false
			end
		end
		local c = S.concerts[r.idx]
		if c then
			if S.concert == c.name then SetActiveConcert(v) end
			S.drafts[v], S.drafts[c.name] = S.drafts[c.name], nil -- (le brouillon suit le nouveau nom)
			c.name = v
			ConcertsSave()
		end
		S.ren = nil
		S.dirty = true
		Refocus()
		return true
	end
	-- Échap pendant la saisie du nom d'un concert tout neuf : il n'est pas créé
	S.concertCancel = function()
		local r = S.ren
		if r and r.isNew and S.concerts[r.idx] then
			local name = S.concerts[r.idx].name
			table.remove(S.concerts, r.idx)
			ConcertsSave()
			if S.concert == name then SetActiveConcert(r.prevConcert) end
			S.conSel = nil
		end
	end
	-- enregistrer le preset de la grille : un générique est protégé (D2, 29/11/2026) -> on enregistre le son
	-- dans une copie (preset custom à nommer) qui prend sa place dans la grille ; le générique ne change pas
	local function SavePreset(file, renameOnly)
		-- renameOnly (crayon sur un générique) : copie du fichier tel quel, sans y enregistrer le son actuel
		S.instRef = nil -- (05/12/2026) enregistré : le réglage actuel devient la référence
		if PresetType(file) ~= "generique" then SaveTheChunk(file) return file end
		local base = file:gsub("%.chunk$", "")
		local taken = {}
		for _, x in ipairs(ChunkFiles.List()) do taken[x:lower()] = true end
		local n, name = 2, base .. " 2"
		while taken[(name .. ".chunk"):lower()] do n = n + 1 name = base .. " " .. n end
		local dst = name .. ".chunk"
		if not ChunkCopyAs(file, dst, "custom") then return nil end
		if not renameOnly then SaveTheChunk(dst) end -- le son actuel, dans la copie
		ChunkSetType(dst, "custom")
		Egal.Inherit(dst, file)
		if S.grid then
			local l = SetCopy(S.grid)
			for k, x in ipairs(l) do if x == file then l[k] = dst end end
			SetGrid(l)
		end
		ReloadChunks()
		ChangePreset(name)
		S.ren = { file = dst, old = name, text = name, cur = utf8.len(name) or #name,
			t0 = reaper.time_precise(), down = false, isNew = true, replaced = file }
		S.note = { text = renameOnly and "Générique protégé : nouveau preset à son nom (tape-le) ; le générique reste dans la bibliothèque"
			or "Générique protégé : réglage enregistré dans un nouveau preset (tape son nom)", untilT = reaper.time_precise() + 3 }
		S.dirty = true
		return dst
	end
	-- écouter un preset de la bibliothèque (Player le charge ; la grille ne change pas)
	local function PlayPreset(file)
		local c
		for _, x in ipairs(S.chunks) do if x.file == file then c = x end end
		if not c then return end
		EnsurePlayer()
		local track = reaper.GetTrack(PlayerProj, 0)
		if not track then return end
		if reaper.CountTrackMediaItems(track) ~= 0 and isPlaying(PlayerProj) then reaper.OnStopButtonEx(PlayerProj) end
		StageOnPlayer(function() CloseAllFXWindows() LoadTheChunk(c.file) end) -- une seule bascule vers Player
		ChangePreset(c.Titre)
		S.bpmSync = nil
		S.dirty = true
	end
	-- ▶ d'un concert : mode concert avec ce concert (sa grille, si la grille actuelle n'a rien de non mémorisé)
	-- mode concert en plein écran (29/11/2026) : la fenêtre prend tout l'écran où elle se trouve ; en sortant,
	-- elle reprend sa place et sa taille d'avant (retenues dans Stage.ini, même si REAPER a été fermé entre-temps)
	-- (05/12/2026) barre du bas de l'aile Setlists : 1 nouvelle setlist vide, 2 enregistrer la setlist active,
	-- 3 supprimer la setlist active (confirmation habituelle)
	S.conBarAct = function(k)
		local now = reaper.time_precise()
		local function newOne(files)
			KeepDraft() -- (la grille en cours, non enregistrée, reste en brouillon de sa setlist)
			local name = ConcertUniqueName("Setlist")
			S.concerts[#S.concerts + 1] = { name = name, files = SetCopy(files) }
			ConcertsSave()
			S.previewFiles = nil
			SetGrid(SetCopy(files))
			SetActiveConcert(name)
			S.conSel = #S.concerts
			ConcertRename(#S.concerts, true)
		end
		if k == 1 then
			newOne({})
		elseif k == 2 then
			local i = ConcertIndex(S.concert)
			if i and not S.previewFiles then
				S.concerts[i].files = SetCopy(S.grid or {})
				S.drafts[S.concerts[i].name] = nil
				ConcertsSave()
				S.conSel = i
				S.conFlash = { idx = i, t = now }
			else
				newOne(S.grid or {}) -- (aucune setlist active : une setlist avec la grille, à nommer)
			end
		elseif k == 3 then
			if ConcertIndex(S.concert) then S.delAsk = { kind = "concert", name = S.concert } end
		end
		S.dirty, S.pdRelayout = true, true
	end
	local function ConcertFullscreen(on)
		if on then
			local prev = StageIni.Get("CC", "fenetre_preparation")
			local x, y, w, h = Theme.windowRect()
			if not x then return end
			if not prev then StageIni.Set("CC", "fenetre_preparation", table.concat({ x, y, w, h }, ",")) end
			if not reaper.my_getViewport then return end
			local l, t, r, b = reaper.my_getViewport(0, 0, 0, 0, x, y, x + w, y + h, false)
			if l and r and r > l then
				Theme.hideBriefly()
				Theme.setInsets(0, 0, true, true) -- (ailes retirées : la fenêtre entière devient l'écran)
				Theme.placeAt(l, t, r - l, b - t - Theme.barH)
			end
		else
			local prev = StageIni.Get("CC", "fenetre_preparation")
			if not prev then return end
			local p = {}
			for v in prev:gmatch("[^,]+") do p[#p + 1] = tonumber(v) end
			if #p == 4 then Theme.hideBriefly() Theme.placeAt(p[1], p[2], p[3], p[4]) end
			StageIni.Del("CC", "fenetre_preparation")
		end
	end
	local function ConcertPlay(i)
		local c = S.concerts[i]
		if not c then return end
		if c.name ~= S.concert then ConcertLoad(i) end -- (grille non enregistrée : gardée en brouillon)
		S.concertMode = true
		StageIni.Set("CC", "mode", "concert")
		S.dirty = true
	end

	-- SUPPRESSIONS par glisser sur la poubelle de la barre du bas (29/11/2026), après confirmation :
	--   un preset de la bibliothèque (seulement « Autres » : ni générique ni attribué) : fichier effacé,
	--   retiré de la grille, des concerts et de l'égalisation ; un concert : retiré (ses presets restent)
	local function DeleteAsked()
		local d = S.delAsk
		S.delAsk = nil
		if not d then return end
		if d.kind == "preset" then
			os.remove(ChunkFiles.Dir() .. d.file)
			if S.grid then
				local l = {}
				for _, x in ipairs(S.grid) do if x ~= d.file then l[#l + 1] = x end end
				SetGrid(l)
			end
			local ch = false
			for _, c in ipairs(S.concerts) do
				local l = {}
				for _, x in ipairs(c.files) do if x ~= d.file then l[#l + 1] = x else ch = true end end
				c.files = l
			end
			if ch then ConcertsSave() end
			for name, l in pairs(S.drafts) do -- (et des brouillons)
				local m = {}
				for _, x in ipairs(l) do if x ~= d.file then m[#m + 1] = x end end
				S.drafts[name] = m
			end
			local idx = Egal.LoadIndex()
			if idx[d.file] then idx[d.file] = nil Egal.SaveIndex(idx) end
			if S.preset == d.title then ChangePreset("Aucun") end
			ReloadChunks()
		elseif d.kind == "concert" then
			local i = ConcertIndex(d.name)
			if i then
				table.remove(S.concerts, i)
				S.drafts[d.name] = nil
				ConcertsSave()
				S.conSel, S.owConfirm = nil, nil
				if S.concert == d.name then
					-- la setlist affichée est supprimée : la grille montre sa voisine (celle qui prend sa place,
					-- sinon la précédente) ; plus aucune setlist : grille vide
					S.previewFiles, S.pend = nil, nil
					local k = math.min(i, #S.concerts)
					if k >= 1 then ConcertLoad(k)
					else SetActiveConcert(nil) SetGrid({}) end
				end
				S.pdRelayout = true
			end
		end
		S.dirty = true
	end

	-- AILES : mise en page (coordonnées de l'aile, y depuis le haut de la fenêtre, sans le défilement)
	local WPAD, ROWH, HDRH, CROWH, GRIPW = 10, 58, 36, 58, 16
	local EDGEW = 10 -- bord gauche de la bibliothèque : bande de prise pour l'élargir (avant les groupes) -- (presets de la bibliothèque : 58 px, comme la grille)
	local function LibLayout(w)
		local out, y = {}, WPAD
		local cw = w - GRIPW - 2 * WPAD
		local nc = math.max(1, math.floor((cw + 6) / (140 + 6))) -- colonnes d'au moins 140 px
		local iw = (cw - (nc - 1) * 6) / nc
		-- titre dans la barre du haut (fixe, même teinte que celle du milieu) : le contenu commence dessous
		out[#out + 1] = { kind = "title", title = "Bibliothèque", x = WPAD, y = 0, w = cw, h = Theme.barH }
		y = Theme.barH + WPAD
		for _, sec in ipairs(L.lib or {}) do
			out[#out + 1] = { kind = "hdr", key = sec.key, title = sec.title, n = #sec.items, x = WPAD, y = y, w = cw, h = 52 }
			y = y + 52
			if not S.libFold[sec.key] then
				for k, it in ipairs(sec.items) do
					local c, r = (k - 1) % nc, math.floor((k - 1) / nc)
					out[#out + 1] = { kind = "item", sec = sec.key, file = it.file, title = it.title, inGrid = it.inGrid, linked = it.linked, suggest = it.suggest,
						x = WPAD + c * (iw + 6), y = y + r * (ROWH + 6), w = math.floor(iw), h = ROWH }
				end
				y = y + math.ceil(#sec.items / nc) * (ROWH + 6)
			end
			y = y + 16 -- (groupes séparés : bas du fond + écart)
		end
		return out, y + WPAD
	end
	local function ConLayout(w)
		local out, y = {}, WPAD
		local cw = w - GRIPW - 2 * WPAD
		out[#out + 1] = { kind = "hdr", title = "Setlists", n = #S.concerts, x = GRIPW + WPAD, y = 0, w = cw, h = Theme.barH }
		y = Theme.barH + WPAD
		for i in ipairs(S.concerts) do
			out[#out + 1] = { kind = "row", idx = i, x = GRIPW + WPAD, y = y, w = cw, h = CROWH }
			y = y + CROWH + 8
		end
		return out, y + WPAD + 74 -- (place de la barre du bas : la dernière setlist peut défiler au-dessus)
	end
	local function WingColors()
		local C = Theme.C
		local panel = Theme.mix(C.bg or {0.15, 0.15, 0.15}, C.text or {1, 1, 1}, 0.06)
		return panel, {
			g = Theme.mix(C.panel or {0.3, 0.3, 0.3}, C.text or {1, 1, 1}, 0.18), -- génériques
			a = C.btn or {0.25, 0.4, 0.6},                                          -- attribués
			o = Theme.mix(C.btn or {0.25, 0.4, 0.6}, C.bg or {0.15, 0.15, 0.15}, 0.45), -- autres
		}
	end
	-- texte dans un rectangle (coupé avec « … » s'il est trop long)
	local function WingText(t, x, y, w, h, col, size, center)
		gfx.setfont(1, Theme.font, size)
		local s = t or ""
		if gfx.measurestr(s) > w - 12 then
			while #s > 1 and gfx.measurestr(s .. "…") > w - 12 do
				local ok, o = pcall(utf8.offset, s, -1)
				s = s:sub(1, ((ok and o) or #s) - 1)
			end
			s = s .. "…"
		end
		local tw, th = gfx.measurestr(s)
		gfx.set(col[1], col[2], col[3], 1)
		gfx.x = center and math.floor(x + (w - tw) / 2) or (x + 10)
		gfx.y = math.floor(y + (h - th) / 2)
		gfx.drawstr(s)
	end
	-- poignée de largeur (bord intérieur de l'aile), seulement quand l'aile est entièrement ouverte
	-- poignée de largeur (29/11/2026, « comme Excel ») : une ligne fine au bord du volet ; au survol
	-- (ou pendant le glisser) elle passe en bleu, plus épaisse, et le curseur devient ↔ (voir DrawMain)
	-- barre du haut d'une aile : même teinte et même filet que la barre du milieu (une seule barre continue)
	local function WingBar(x0, w0, title, tx)
		local C = Theme.C
		local B = Theme.barH
		gfx.set(C.panel2[1], C.panel2[2], C.panel2[3], 1)
		gfx.rect(x0, 0, w0, B, 1)
		gfx.set(C.line[1], C.line[2], C.line[3], 1)
		gfx.line(x0, B - 1, x0 + w0 - 1, B - 1)
		WingText(title, tx, 0, math.max(0, x0 + w0 - tx), B, C.text or {0.9, 0.9, 0.9}, 24)
	end
	local function WingGrip(gx, H, active, side)
		local C = Theme.C
		local panel = WingColors()
		local tx = C.text or {0.9, 0.9, 0.9}
		local B = Theme.barH -- (sous la barre du haut : elle reste continue, sans séparation)
		gfx.set(panel[1], panel[2], panel[3], 1)
		gfx.rect(gx, B, GRIPW, H - B, 1)
		local lx = side == "L" and (gx + GRIPW - 1) or gx -- côté du milieu
		if active then
			local hc = Theme.mix(panel, {0.66, 0.78, 0.98}, 0.45) -- bleu atténué
			gfx.set(hc[1], hc[2], hc[3], 1)
			gfx.rect(side == "L" and (lx - 1) or lx, B, 2, H - B, 1)
		else
			local lc = Theme.mix(panel, tx, 0.22)
			gfx.set(lc[1], lc[2], lc[3], 1)
			gfx.rect(lx, B, 1, H - B, 1)
		end
	end
	-- dessin des ailes (appelé par Theme, en coordonnées de la fenêtre entière ; le milieu les recouvre ensuite)
	local function DrawWings(IL, IR, FW, H, W, key)
		local C = Theme.C
		local panel, col = WingColors()
		local BAR = Theme.barH
		local g = S.g
		-- glissement : l'aile sort de dessous le milieu ; la partie pas encore couverte est transparente
		-- (couleur-clé magenta) ou, sans couleur-clé, au fond de l'aile
		-- (la fenêtre peut garder à gauche plus que la largeur de la bibliothèque : bord gauche saisi, voir
		-- « edgeL » ; le surplus est transparent)
		local vL = math.floor(math.min(IL, S.libW) * (S.libE or 1) + 0.5)
		local vR = math.floor(IR * (S.conE or 1) + 0.5)
		local outside = key and Theme.KEY or panel
		local X0, X1 = IL - vL, IL + W + vR
		if X0 > 0 then gfx.set(outside[1], outside[2], outside[3], 1) gfx.rect(0, 0, X0, H, 1) end
		if X1 < FW then gfx.set(outside[1], outside[2], outside[3], 1) gfx.rect(X1, 0, FW - X1, H, 1) end
		if IL > 0 and vL > 0 then
			local ox = IL - vL -- origine du contenu (bord gauche de l'aile)
			gfx.set(panel[1], panel[2], panel[3], 1)
			gfx.rect(ox, 0, vL, H, 1)
			local lay = LibLayout(S.libW)
			local sy = math.floor(S.libScroll or 0)
			-- groupes (30/11/2026) : chaque rubrique sur un fond à peine plus clair que le volet ; la ligne du titre
			-- un cran plus claire encore (et davantage au survol ou quand on la glisse)
			do
				local tx = C.text or {0.9, 0.9, 0.9}
				local gbg, hbg = Theme.mix(panel, tx, 0.05), Theme.mix(panel, tx, 0.09)
				local function rr(x0, y0, w0, h0, r0, c, topOnly)
					r0 = math.floor(math.max(0, math.min(r0, w0 / 2, h0 / 2)))
					gfx.set(c[1], c[2], c[3], 1)
					gfx.rect(x0 + r0, y0, w0 - 2 * r0, h0, 1)
					gfx.rect(x0, y0 + r0, w0, h0 - (topOnly and r0 or 2 * r0), 1)
					gfx.circle(x0 + r0, y0 + r0, r0, 1, 1) gfx.circle(x0 + w0 - r0 - 1, y0 + r0, r0, 1, 1)
					if not topOnly then gfx.circle(x0 + r0, y0 + h0 - r0 - 1, r0, 1, 1) gfx.circle(x0 + w0 - r0 - 1, y0 + h0 - r0 - 1, r0, 1, 1) end
				end
				local i = 1
				while i <= #lay do
					local h0 = lay[i]
					if h0.kind == "hdr" then
						local bottom = h0.y + h0.h
						local j = i + 1
						while j <= #lay and lay[j].kind == "item" do bottom = math.max(bottom, lay[j].y + lay[j].h) j = j + 1 end
						local gx, gw = ox + h0.x - 6, h0.w + 12
						local gy, gh = h0.y - sy, bottom - h0.y + (j > i + 1 and 6 or 0)
						if gy + gh > 0 and gy < H then
							-- preset glissé vers cette rubrique depuis une autre : le cadre s'éclaire légèrement
							local dest = g and g.on and g.kind == "lib" and g.to and g.to.sec == h0.key and g.hit and g.hit.sec ~= h0.key
							rr(gx, gy, gw, gh, 14, dest and Theme.mix(panel, tx, 0.10) or gbg)

							local hc = hbg
							if g and g.on and g.kind == "sec" and g.hit and g.hit.key == h0.key then hc = gbg -- soulevée : sa place se creuse
							elseif S.libHdrHover == h0.key then hc = Theme.mix(panel, tx, 0.14) end
							rr(gx, gy, gw, h0.h - 4, 14, hc, j > i + 1)
							if dest then -- (contour posé par-dessus la ligne du titre)
								gfx.set(0.52, 0.72, 0.92, 0.55)
								gfx.roundrect(gx, gy, gw - 1, gh - 1, 14, 1)
								gfx.a = 1
							end
						end
						i = j
					else i = i + 1 end
				end
			end
			for _, r0 in ipairs(lay) do
				local r = { kind = r0.kind, key = r0.key, title = r0.title, n = r0.n, sec = r0.sec, file = r0.file,
					inGrid = r0.inGrid, linked = r0.linked, suggest = r0.suggest, x = ox + r0.x, y = r0.y, w = r0.w, h = r0.h }
				local y = r.y - sy
				if y + r.h > 0 and y < H then
					if r.kind == "title" then -- (dessiné dans la barre, plus bas)
					elseif r.kind == "hdr" then
						-- style « M7 » (30/11/2026) : grand titre léger, chevron discret à droite (∧ ouvert, ∨ plié)
						local folded = S.libFold[r.key]
						local tx = C.text or {0.9, 0.9, 0.9}
						local tc = Theme.mix(panel, tx, folded and 0.62 or 0.82)
						gfx.setfont(1, Theme.font, 26)
						local _, th = gfx.measurestr(r.title)
						gfx.set(tc[1], tc[2], tc[3], 1)
						gfx.x, gfx.y = r.x + 2, y + math.floor((r.h - th) / 2)
						gfx.drawstr(r.title)
						local cc = Theme.mix(panel, tx, 0.45)
						gfx.set(cc[1], cc[2], cc[3], 1)
						local cx, cy = r.x + r.w - 14, y + r.h / 2
						for d = -1, 1 do
							if folded then -- ∨
								gfx.line(cx - 7, cy - 3 + d, cx, cy + 4 + d, 1) gfx.line(cx, cy + 4 + d, cx + 7, cy - 3 + d, 1)
							else -- ∧
								gfx.line(cx - 7, cy + 3 + d, cx, cy - 4 + d, 1) gfx.line(cx, cy - 4 + d, cx + 7, cy + 3 + d, 1)
							end
						end
					else
						-- même bouton que dans la grille (couleur du preset, police, taille)
						local bg = PresetColor(r.file)
						if r.inGrid then bg = Theme.mix(bg, panel, 0.35) end -- déjà dans la grille : estompé (opaque)
						if g and g.on and g.kind == "lib" and g.hit and g.hit.file == r.file then bg = Theme.mix(bg, panel, 0.8) end
						S.libBtns = S.libBtns or {}
						local c = S.libBtns[r.file]
						if not c or c.w ~= r.w or c.title ~= r.title then
							c = { w = r.w, title = r.title, b = createButton(0, 0, r.w, r.h, r.title, bg, PresetText(bg),
								Text2Width(r.title, r.w - 16, nil, 38), FlagHVCent, nil) }
							S.libBtns[r.file] = c
						end
						local b = c.b
						b.x, b.y, b.width, b.height = r.x, y, r.w, r.h
						b.roundR = 14 -- coins plus arrondis que la grille (29/11/2026)
						b.BgColor, b.BgDefault, b.FtColor = bg, bg, PresetText(bg)
						b.IsHovered, b.offset = false, 1
						b:draw()
						if r.linked and L.songLink == r.file then -- lié au morceau du menu : icône lien en haut à gauche
							-- (souris, coordonnées de la fenêtre entière : les ailes sont dessinées en fin d'image, quand
							-- gfx.mouse_y est déjà remis à la valeur brute de la fenêtre, barre comprise ; gfx.mouse_x reste
							-- celui du milieu). Avant : + BAR en trop, le maillon cassé s'allumait une rangée plus haut.
							local hx, hy = gfx.mouse_x + IL, gfx.mouse_y
							local hov = hx >= r.x and hx < r.x + r.w and hy >= y and hy < y + r.h
							DrawLinkMark(b, bg, S.linkArm and hov and L.songLink == r.file)
						elseif r.suggest then DrawSuggest(r.x, y, bg) -- set suggéré pour le morceau choisi
						end
					end
				end
			end
			if g and g.on and g.kind == "lib" and g.to and g.to.hdr then -- dépôt sur l'en-tête de l'autre section
				for _, r0 in ipairs(lay) do
					if r0.kind == "hdr" and r0.key == g.to.sec then
						gfx.set(0.52, 0.72, 0.92, 1)
						gfx.rect(ox + r0.x - 3, r0.y - sy + r0.h - 4, r0.w + 6, 5, 1)
					end
				end
			end
			if g and g.on and g.kind == "sec" and g.to and g.to.sec then -- nouvelle place d'une section
				local k, yb, lastY = 0, nil, nil
				for _, r0 in ipairs(lay) do
					if r0.kind == "hdr" then k = k + 1 if k == g.to.idx then yb = r0.y - 6 end end
					lastY = math.max(lastY or 0, r0.y + r0.h)
				end
				yb = yb or ((lastY or 0) + 4)
				gfx.set(0.52, 0.72, 0.92, 1)
				gfx.rect(ox + WPAD - 3, math.floor(yb - sy), S.libW - GRIPW - 2 * WPAD + 6, 5, 1)
			end
			if g and g.on and g.kind == "lib" and g.to and g.to.lib and g.to.file then -- trait d'insertion dans la bibliothèque
				for _, r0 in ipairs(lay) do
					if r0.kind == "item" and r0.file == g.to.file then
						local rx, ry = ox + r0.x, r0.y - sy
						gfx.set(0.52, 0.72, 0.92, 1)
						if g.to.multi then gfx.rect(math.floor(g.to.after and (rx + r0.w + 1) or (rx - 5)), ry - 3, 5, r0.h + 6, 1)
						else gfx.rect(rx - 3, math.floor(g.to.after and (ry + r0.h + 1) or (ry - 5)), r0.w + 6, 5, 1) end
					end
				end
			end
			WingBar(ox, vL, "Bibliothèque", ox + WPAD + 26) -- (après la poignée à 6 points)
			if IL >= S.libW and S.libP >= 1 then WingGrip(IL - GRIPW, H, (g and g.src == "gripL") or S.gripHover == "L", "L") end
		end
		if IR > 0 and vR > 0 then
			local ox = IL + W + vR - S.conW -- origine du contenu (l'aile sort de dessous le milieu)
			gfx.set(panel[1], panel[2], panel[3], 1)
			gfx.rect(IL + W, 0, vR, H, 1)
			local lay = ConLayout(S.conW)
			local sy = math.floor(S.conScroll or 0)
			local tgt = g and g.on and g.to
			local barY, vBar
			for _, r in ipairs(lay) do
				local x, y = ox + r.x, r.y - sy
				if r.kind == "hdr" then -- (dessiné dans la barre, plus bas)
				else
					local c = S.concerts[r.idx]
					local isAct = c.name == S.concert
					local bg = Theme.mix(panel, C.text or {1, 1, 1}, (S.conSel == r.idx) and 0.16 or 0.08)
					if tgt and tgt.ow == r.idx then bg = {0.73, 0.46, 0.09} end -- écraser : surligné
					if g and g.on and g.kind == "concert" and g.hit and g.hit.idx == r.idx then bg = Theme.mix(bg, panel, 0.7) end
					if tgt and tgt.vrow then
						if tgt.vrow == r.idx then vBar = { x = tgt.vafter and (x + r.w + 1) or (x - 7), y = y - 3, h = r.h + 6 } end
					elseif tgt and tgt.ins == r.idx then barY = y - 7 end
					if y + r.h > 0 and y < H then
						if S.ren and S.ren.kind == "concert" and S.ren.idx == r.idx then
							DrawRenField({ x = x, y = y, width = r.w, height = r.h, BgDefault = bg, BgColor = bg })
							S.ren.zone = { x = x - IL, y = y - BAR + Theme.scrollY(), width = r.w, height = r.h }
						else
							if false then -- (ancienne confirmation dans la case : remplacée par la fenêtre de dialogue)
								gfx.set(bg[1], bg[2], bg[3], 1)
								-- Material : case en conteneur d'erreur, deux boutons-icônes ronds tonals
								-- (✕ annuler à gauche, ✓ écraser tout à droite)
								local rr = 14
								gfx.roundrect(x, y, r.w - 1, r.h - 1, rr, 1)
								gfx.rect(x + rr, y, r.w - 2 * rr, r.h, 1)
								gfx.rect(x, y + rr, r.w, r.h - 2 * rr, 1)
								for _, p in ipairs({ {x + rr, y + rr}, {x + r.w - rr - 1, y + rr}, {x + rr, y + r.h - rr - 1}, {x + r.w - rr - 1, y + r.h - rr - 1} }) do
									gfx.circle(p[1], p[2], rr, 1, 1)
								end
								local tc = {1.000, 0.855, 0.839}
								WingText("Écraser « " .. c.name .. " » ?", x + 8, y, r.w - 2 * (ICN + 6) - 8, r.h, tc, 20)
								for k, d in ipairs({ { "✓", {1.000, 0.706, 0.671}, {0.412, 0.000, 0.020} }, { "✕", {0.231, 0.294, 0.365}, {0.843, 0.890, 0.973} } }) do
									local bx = x + r.w - k * (ICN + 6) + 3
									local cx, cy = bx + ICN / 2, y + r.h / 2
									gfx.set(d[2][1], d[2][2], d[2][3], 1)
									gfx.circle(cx, cy, 20, 1, 1)
									WingText(d[1], bx, y, ICN, r.h, d[3], 24, true)
								end
							else
								-- bouton comme ceux de la bibliothèque : fond clair, texte foncé ; concert actif = vert
								-- du preset en cours ; sélectionné : ▶ à droite (mode concert)
								local cb = isAct and PRESET_CUR or CONCERT_BG
								local owHi = tgt and tgt.ow == r.idx
								if owHi then cb = {0.576, 0.000, 0.039} end -- écraser : surligné (conteneur d'erreur)
								local addHi = tgt and tgt.addTo == r.idx
								if addHi then cb = Theme.mix(cb, {0.52, 0.72, 0.92}, 0.45) end -- ajouter ici : surligné bleu
								local fl = S.conFlash -- setlist enregistrée : clignotement
								if fl and fl.idx == r.idx then
									-- comme pour un set (FlashAmount) : 8 phases de 0,1 s, phases impaires éclaircies de +0,3
									local e = reaper.time_precise() - fl.t
									if e < 0.8 then
										if math.floor(e / 0.1) % 2 == 1 then
											cb = { math.min(1, cb[1] + 0.3), math.min(1, cb[2] + 0.3), math.min(1, cb[3] + 0.3) }
										end
										S.dirty = true
									else S.conFlash = nil end
								end
								if g and g.on and g.kind == "concert" and g.hit and g.hit.idx == r.idx then cb = Theme.mix(cb, panel, 0.7) end
								local sel = S.conSel == r.idx
								local bw = r.w -- (un seul bouton : ▶ et crayon sont dedans, choix 1 du 29/11/2026)
								-- non enregistrée (grille affichée modifiée, ou brouillon) : point rouge en haut à gauche (01/12/2026)
								local unsaved = (isAct and GridDirty()) or (not isAct and S.drafts[c.name] ~= nil)
								local label = c.name
								S.conBtns = S.conBtns or {}
								local cc = S.conBtns[r.idx]
								if not cc or cc.label ~= label or cc.w ~= bw then
									cc = { label = label, w = bw, b = createButton(0, 0, bw, r.h, label, cb, PresetText(cb),
										Text2Width(label, bw - 16, nil, 34), FlagHVCent, nil) }
									S.conBtns[r.idx] = cc
								end
								local cbt = cc.b
								cbt.x, cbt.y, cbt.width, cbt.height = x, y, bw, r.h
								cbt.roundR = 14 -- (comme la bibliothèque)
								cbt.BgColor, cbt.BgDefault, cbt.FtColor = cb, cb, owHi and {1.000, 0.855, 0.839} or PresetText(cb)
								cbt.IsHovered, cbt.offset = false, 1
								cbt:draw()
								if unsaved then
									gfx.set(0.80, 0.27, 0.24, 1)
									gfx.circle(x + 13, y + 13, 6, 1, 1)
								end
								if sel and not owHi and S.owConfirm ~= r.idx then -- crayon (renommer), comme dans la grille
									DrawPencil(x + bw - PEN_W - 6, y + 4, PEN_W, PresetText(cb))
								end
								if false then -- (▶ retiré de la setlist : il est au centre de la rangée du haut, 30/11/2026)
									local pc = Theme.mix(cb, {0, 0, 0}, 0.14)
									local cx, cy, rr = x + 8 + 17, y + r.h / 2, 17
									gfx.set(pc[1], pc[2], pc[3], 1)
									gfx.circle(cx, cy, rr, 1, 1)
									local tc = PresetText(cb)
									gfx.set(tc[1], tc[2], tc[3], 1)
									gfx.triangle(cx - 5, cy - 8, cx - 5, cy + 8, cx + 8, cy)
								end
							end
						end
					end
					if tgt and not tgt.vrow and tgt.ins == r.idx + 1 and r.idx == #S.concerts then barY = y + r.h + 1 end
				end
			end
			if tgt and tgt.ins and #S.concerts == 0 then barY = WPAD + HDRH - sy end
			if barY then
				local ac = Theme.C.accent or {0.33, 0.6, 0.9}
				gfx.set(0.52, 0.72, 0.92, 1)
				gfx.rect(ox + GRIPW + WPAD - 2, barY, S.conW - GRIPW - 2 * WPAD + 4, 6, 1)
			end
			if vBar then gfx.set(0.52, 0.72, 0.92, 1) gfx.rect(math.floor(vBar.x), vBar.y, 6, vBar.h, 1) end
			do -- (05/12/2026) barre du bas : nouvelle setlist vide, enregistrer, supprimer (comme celle des presets)
				local bs, gp = 50, 10
				local by = H - bs - 12
				gfx.set(panel[1], panel[2], panel[3], 1)
				gfx.rect(ox + GRIPW, by - 12, S.conW - GRIPW, H - by + 12, 1)
				local tot = 3 * bs + 2 * gp
				local bx = math.floor(ox + GRIPW + (S.conW - GRIPW - tot) / 2)
				local defs = { { I.New, vert_clair }, { I.QSave, bleu_clair }, { I.Del, jaune_clair } }
				S.conBarB = S.conBarB or {}
				local geom = { y = by, s = bs, x = {} }
				for k, d in ipairs(defs) do
					local b = S.conBarB[k]
					if not b then
						b = createButton(0, 0, bs, bs, { Icon = d[1].Icon, frames = 3 }, d[2], ButTxtCol, 30, FlagHVCent, nil)
						S.conBarB[k] = b
					end
					b.x, b.y = bx + (k - 1) * (bs + gp), by
					b.IsHovered, b.offset = false, 1
					geom.x[k] = b.x - (IL + W) -- (repère de l'aile, comme conLocal)
					local to = g and g.on and g.to
					if k == 3 and to and to.trash and to.wing then
						-- comme la poubelle du milieu : elle double de taille vers le haut, cadre rouge (possible)
						-- ou gris (refusé), texte au-dessus
						local now2 = reaper.time_precise()
						S.wTrashK = math.min(2, (S.wTrashK or 1) + (now2 - (S.wTrashT or now2)) * 8)
						S.wTrashT = now2
						local kk = S.wTrashK
						local x0, y0 = b.x, b.y
						local w2 = math.floor(bs * kk)
						b.x, b.y, b.width, b.height = math.floor(x0 + bs / 2 - w2 / 2), y0 + bs - w2, w2, w2
						b.offset = 2
						b:draw()
						local tx, ty = b.x, b.y
						b.x, b.y, b.width, b.height = x0, y0, bs, bs
						local fc = to.ok and {0.90, 0.30, 0.25} or {0.5, 0.5, 0.5}
						gfx.set(fc[1], fc[2], fc[3], 1)
						for t2 = 0, 2 do gfx.rect(tx - 5 - t2, ty - 5 - t2, w2 + 10 + 2 * t2, w2 + 10 + 2 * t2, 0) end
						gfx.setfont(1, Theme.font, 20)
						local t = to.ok and "supprimer" or "impossible : générique ou attribué"
						if g.kind == "grid" and to.ok then t = "retirer de la grille" end
						local tw, th = gfx.measurestr(t)
						gfx.set(to.ok and 0.95 or 0.7, to.ok and 0.6 or 0.7, to.ok and 0.6 or 0.7, 1)
						gfx.x = math.max(ox + GRIPW + 4, math.min(ox + S.conW - tw - 4, tx + w2 / 2 - tw / 2))
						gfx.y = ty - th - 12
						gfx.drawstr(t)
					else
						if k == 3 then S.wTrashK, S.wTrashT = nil, nil end
						b:draw()
					end
				end
				S.conBarGeom = geom
			end
			WingBar(IL + W, vR, "Setlists", ox + GRIPW + WPAD)
			if IR >= S.conW and S.conP >= 1 then WingGrip(FW - S.conW, H, (g and g.src == "gripR") or S.gripHover == "R", "R") end
		end
		-- objet glissé : aussi au-dessus des ailes (le milieu redessine par-dessus sa propre partie)
		if S.ghost and g and g.on then pcall(S.ghost.fn, S.ghost.x + IL, S.ghost.y + BAR - Theme.scrollY()) end
		return X0, X1
	end

	-- MUSICIENS ET SNAPSHOTS d'un morceau : vue Régions et bande d'analyse du mode concert (mêmes boutons,
	-- mêmes gestes : voir MusicGesture). o (bande du concert) : { gap, snapY, snapW, maxY, night }
	--   snapY : rangée des snapshots à une hauteur fixe ; snapW : largeur des snapshots (place à droite pour
	--   d'autres boutons) ; maxY : rangées plus basses pas encore dépliées ; night : couleurs assombries
	local function BuildMusSnaps(p, x0, y, w, o)
		o = o or {}
		local gap = o.gap or GAP
		local function nc(c)
			if not o.night then return c end
			return Theme.mix(c, { 0, 0, 0 }, (NIGHT_F[NIGHT.k or 1] or 0.6) * 0.6)
		end
		local mus = GetMusicians(p)
		if #mus > 0 and (not o.maxY or y + ICN <= o.maxY) then
			local sp = 5
			local bw = (w - 2 * (ICN + sp) - (#mus - 1) * sp) / #mus
			L.musicTools[1] = createButton(x0, y, ICN, ICN, { Icon = I.All.Icon, frames = 3 }, bleu_clair, ButTxtCol, 30, FlagHVCent,
				function() for _, b in ipairs(L.musicians) do SetMute(b.track, 0) end end)
			for i, m in ipairs(mus) do
				local col = nc(MusicOn)
				-- (toucher et glisser : MusicGesture, dans DrawMain ; le bouton lui-même ne fait rien)
				local b = createButton(x0 + ICN + sp + (i - 1) * (bw + sp), y, bw, ICN, m.name, col, BestTextCol(col),
					Text2Width(m.name, bw, Theme.font), FlagHVCent, function() end)
				b.kind, b.name, b.track = "musician", m.name, m.track
				b.offCol = nc(MusicOff)
				L.musicians[#L.musicians + 1] = b
			end
			L.musicTools[2] = createButton(x0 + w - ICN, y, ICN, ICN, { Icon = I.NoOne.Icon, frames = 3 }, bleu_clair, ButTxtCol, 30, FlagHVCent,
				function() for _, b in ipairs(L.musicians) do SetMute(b.track, 1) end end)
		end
		if #mus > 0 and not o.snapY then y = y + ICN + gap end
		local snaps, snapKey = SongSnapshots(p)
		L.snapKey = snapKey
		L.snapProj = p
		S.snapSig = reaper.GetExtState(SnapWindow, snapKey)
		L.snapCount = #snaps
		local sy = o.snapY or y
		if #snaps > 0 and (not o.maxY or sy + 60 <= o.maxY) then
			local sp = 5
			local sw = o.snapW or w
			local bw = (sw - (#snaps - 1) * sp) / #snaps
			for i, s in ipairs(snaps) do
				local col = nc(randomPastelColor(i))
				local b = createButton((o.snapX or x0) + (i - 1) * (bw + sp), sy, bw, 60, s.title, col, BestTextCol(col),
					Text2Width(s.title, bw - 16, Theme.font, 34, 10), FlagHVCent,
					function()
						reaper.SetExtState(SnapWindow, "CurrSnap" .. (reaper.GetProjectName(p) or ""), i, false)
						RecallSnapshot(p, i, s.title)
					end)
				L.snaps[#L.snaps + 1] = b
			end
		end
		if #snaps > 0 and not o.snapY then y = y + 60 + gap end
		return y
	end

	local function Build()
		if S.concertMode then SetNight(NIGHT.k) end -- (nuit recalculée : le thème a pu changer)
		S.instExtra = nil -- (couleurs des autres instruments : recalculées)
		if not S.dd then S.ddFg0 = nil end -- liste fermée : la prochaine repartira du premier plan du moment
		local W = (gfx.w and gfx.w > 0) and gfx.w or S.width
		S.width = W
		S.dirty = false
		L = { tabs = {}, regions = {}, lane2 = {}, musicians = {}, musicTools = {}, snaps = {}, presets = {},
			bottom = {} }
		local y = PAD

		---------------------------------------------------------------- LIGNE DU HAUT (une rangée de 50 px)
		-- [Revenir sur Player] [Morceau ▼ bpm x rate] [▼][▲][x1] [Lane 2]   << < [mesure / temps] > >>
		local target = valid(S.target) and S.target or nil
		-- vue Presets demandée : le morceau reste choisi, mais CC montre la vue Scène (presets de Player)
		local song = (target and not S.presetView) and target or nil
		local x = PAD
		-- œil et sauvegarde rapide, en haut à gauche comme dans Structure du morceau (mode Régions seulement)
		L.eye, L.qsave, L.swap = nil, nil, nil
		-- (04/12/2026) va-et-vient Régions <-> Préparation : bouton des barres d'outils de contexte (plus dans CC)
		if song and active() ~= PlayerProj then -- œil et sauvegarde : seulement quand le morceau est affiché
			L.eye = createButton(x, y, ICN, ICN, { Icon = I.Eye.Icon, frames = 2 }, bleu_clair, ButTxtCol, 30, FlagHVCent, LiveShowUI)
			L.qsave = createButton(x + ICN + 10, y, ICN, ICN, { Icon = I.QSave.Icon, frames = 3 }, bleu_clair, ButTxtCol, 30, FlagHVCent, LiveSpecSave)
			L.qsave.tip = "Enregistrer le morceau"
			x = x + 2 * ICN + 10 + PAD
		end
		-- (plus de bouton « Revenir sur Player » : en mode Player, REAPER y revient tout seul, cf. Poll)
		local SP, CNT_W = 4, 110
		local navW = 4 * ICN + CNT_W + 4 * SP
		local RP = ICN + PAD -- remise à zéro rapide, tout à droite de la rangée (28/11/2026)
		local rateW = 2 * ICN + SP
		local l2W = Theme.framelessOn() and -PAD or 80 -- Lane 2 : dans la barre de titre Stage si elle existe
		local RBW = 165 -- afficheur LCD « bpm réel » + multiplicateur (séparé du titre)
		local inBar = Theme.framelessOn() -- la tirette du morceau est dans la barre de titre Stage
		S.menuW = MenuWidth(W)
		local LSW = ICN -- menu déroulant LiveSet : une icône (seulement quand un morceau est choisi)
		local lsLinked = song and LinkedChunk(song)
		local menuW = W - x - RBW - SP - rateW - PAD - PAD - RP
		if song then menuW = menuW - (l2W + PAD) - (navW + PAD) - (LSW + PAD)
		else menuW = menuW - (2 * ICN + SP + PAD) end -- Scène : place pour Métronome et Décompte à droite
		local wrap = song and menuW < 260 -- fenêtre étroite : le compteur passe sur une 2e rangée
		if wrap then menuW = menuW + navW + PAD end
		if inBar then wrap = false menuW = -SP end
		if not song and not inBar then menuW = math.max(menuW, 60) end -- fenêtre étroite : la case bpm rétrécit à la place
		-- titre du morceau, aligné à gauche : ouvre la liste des morceaux
		L.menu = nil
		if not inBar then
			L.menu = createButton(x, y, menuW, ICN, "", bleu_clair, blanc, 26, FlagVCenter, ToggleList)
			L.menu.dd = true
		end
		x = x + menuW + SP
		-- fenêtre réduite (Scène) : la case bpm rétrécit pour ne pas passer sous Métronome / Décompte
		if not song then
			local avail = (W - PAD - (2 * ICN + SP) - PAD) - x
			if RBW + SP + rateW > avail then RBW = math.max(56, avail - SP - rateW) end
		end
		-- case bpm / vitesse : la toucher remet la vitesse d'origine (x1)
		L.rateBox = createButton(x, y, RBW, ICN, "", bleu_clair, blanc, 24, FlagHVCent, function() SetRate(BpmProj(), 1) end)
		L.rateBox.tip = "Tempo (vitesse) ; toucher = revenir à x1.0"
		x = x + RBW + SP
		L.rate = {
			createButton(x, y, ICN, ICN, "", bleu_clair, ButTxtCol, 20, FlagHVCent, function() StepRate(-0.1) end),
			createButton(x + ICN + SP, y, ICN, ICN, "", bleu_clair, ButTxtCol, 20, FlagHVCent, function() StepRate(0.1) end),
		}
		L.rate[1].arrow, L.rate[2].arrow = "down", "up"
		L.rate[1].tip, L.rate[2].tip = "Ralentir", "Accélérer"
		-- bpm et flèches centrés dans la fenêtre (Scène, et Régions si la place le permet
		-- sans chevaucher les boutons de navigation à droite)
		local gW = RBW + SP + rateW
		local cx = math.floor((W - gW) / 2)
		if not song then cx = math.min(cx, W - PAD - (2 * ICN + SP) - PAD - gW) end -- Scène : jamais sous Métronome / Décompte
		local fits = not song or wrap or (cx >= L.rateBox.x and cx + gW <= W - PAD - navW - PAD)
		if fits and cx >= L.rateBox.x then
			L.rateBox.x = cx
			L.rate[1].x = cx + RBW + SP
			L.rate[2].x = cx + RBW + SP + ICN + SP
		end
		-- Scène : plus de case bpm ni de flèches de vitesse ; à leur place, BeatFollow (extension) en deux parties :
		-- à gauche le tempo du groupe (toucher = menu des sources), à droite le voyant (toucher = écoute en marche / arrêt)
		L.bfBox, L.bfLight = nil, nil
		if not song then
			local gx, gw = L.rateBox.x, gW
			L.rateBox, L.rate = nil, {}
			local LW = math.max(80, math.min(110, gw - ICN - 4)) -- afficheur LED : 3 chiffres
			local bx = gx + math.floor((gw - (LW + 4 + ICN)) / 2)
			if StageCfg.On("f_beatfollow") then -- (05/12/2026) BeatFollow désactivable (Réglages)
			L.bfBox = createButton(bx, y, LW, ICN, "", bleu_clair, blanc, 26, FlagHVCent, ToggleBF)
			L.bfBox.dd = true -- reste actif quand son menu est ouvert (le retoucher le ferme)
			L.bfLight = createButton(bx + LW + 4, y, ICN, ICN, "", bleu_clair, blanc, 20, FlagHVCent, function()
				local on = reaper.GetExtState("BeatFollow", "enabled") ~= "0"
				reaper.SetExtState("BeatFollow", "enabled", on and "0" or "1", true)
			end)
			L.bfBox.tip = "Tempo du groupe (BeatFollow) : choisir la source"
			L.bfLight.tip = "BeatFollow : écoute en marche / à l'arrêt"
			end
		end
		x = x + rateW + PAD
		L.l2, L.nav, L.timeBtn = nil, {}, nil
		if song and not Theme.framelessOn() then
			L.l2 = createButton(x, y, l2W, ICN, "Lane 2", bleu_clair, ButTxtCol, 20, FlagHVCent, function()
				S.showLane2 = not S.showLane2
				reaper.SetExtState(WIN, "Lane2", S.showLane2 and "1" or "0", true)
				S.dirty = true
			end)
		end
		-- menu déroulant LiveSet : le son du morceau ; la liste permet de jouer un set ou de le lier au morceau
		L.lsBtn, L.lsAnchor = nil, nil
		S.lsIcon = lsLinked and I.LiveSet or I.LiveSetOff
		if song and inBar then
			-- barre de titre Stage : l'icône LIVE est dessinée à droite du menu des morceaux (Theme.setBarIcon)
			local ix, isz = Theme.barIconRect()
			if ix then L.lsAnchor = { x = ix, y = -ICN - 4, width = isz } end
		elseif song and false then -- (retiré le 30/11/2026, comme l'icône LIVE de la barre)
			local lx = x + (L.l2 and (l2W + PAD) or 0)
			local maxW = (wrap and W - PAD or (W - PAD - navW - PAD)) - lx
			local w = LSW
			local col = bleu_clair -- même couleur que les autres boutons de la barre
			-- icône « setlist » ; barrée si le morceau n'a pas encore de son
			local ic = lsLinked and I.LiveSet or I.LiveSetOff
			L.lsBtn = createButton(lx, y, w, ICN, { Icon = ic.Icon, frames = 3 }, col, ButTxtCol, 30, FlagHVCent, ToggleLive)
			L.lsBtn.tip = "Preset lié au morceau (LIVE)"
			L.lsBtn.dd = true
			L.lsBtn.barred = not lsLinked -- piano barré : le morceau n'a pas encore de son
		end
		if song then
			local nx, ny = W - PAD - navW - RP, y
			if wrap then nx, ny = math.floor((W - navW) / 2), y + ICN + PAD end
			-- déplacement d'une ou dix mesures (avec extension de la time selection en mode sélection)
			local function step(n)
				local old = curPos(song)
				local _, meas = reaper.TimeMap2_timeToBeats(song, old)
				local mStart = reaper.TimeMap2_beatsToTime(song, 0, meas)
				local target
				if n > 0 then target = reaper.TimeMap2_beatsToTime(song, 0, meas + n)
				else
					local back = (old - mStart > 0.01) and (-n - 1) or -n
					target = reaper.TimeMap2_beatsToTime(song, 0, math.max(0, meas - back))
				end
				target = math.max(0, target)
				reaper.SetEditCurPos2(song, target, false, true)
				if L.timeBtn.SelMode then
					local s0, s1 = reaper.GetSet_LoopTimeRange2(song, false, false, 0, 0, false)
					if s0 == s1 then s0, s1 = math.min(old, target), math.max(old, target)
					else s0, s1 = math.min(s0, target), math.max(s1, target) end
					reaper.GetSet_LoopTimeRange2(song, true, false, s0, s1, false)
				end
			end
			L.nav = {
				createButton(nx, ny, ICN, ICN, "<<", bleu_clair, ButTxtCol, 26, FlagHVCent, function() step(-10) end),
				createButton(nx + ICN + SP, ny, ICN, ICN, "<", bleu_clair, ButTxtCol, 26, FlagHVCent, function() step(-1) end),
				createButton(nx + 2 * (ICN + SP) + CNT_W + SP, ny, ICN, ICN, ">", bleu_clair, ButTxtCol, 26, FlagHVCent, function() step(1) end),
				createButton(nx + 3 * (ICN + SP) + CNT_W + SP, ny, ICN, ICN, ">>", bleu_clair, ButTxtCol, 26, FlagHVCent, function() step(10) end),
			}
			L.timeBtn = createButton(nx + 2 * (ICN + SP), ny, CNT_W, ICN, "", bleu_clair, ButTxtCol, 30, FlagHVCent,
				function(self)
					self.SelMode = not self.SelMode
					if not self.SelMode then ClearSel(song) end
				end)
			L.timeBtn.SelMode = false
			L.timeBtn.tip = "Position (mesure / temps) ; toucher = mode sélection"
			L.nav[1].tip, L.nav[2].tip = "Reculer de 10 mesures", "Mesure précédente"
			L.nav[3].tip, L.nav[4].tip = "Mesure suivante", "Avancer de 10 mesures"
			if wrap then y = y + ICN + PAD end
		end
		-- Scène (Player seul) : métronome et décompte de Player, tout au bout à droite de la rangée
		-- (repris de la Liste des presets)
		L.sceneCnt = nil
		if not song then
			L.sceneCnt = createButton(W - PAD - ICN - RP, y, ICN, ICN, { Icon = I.CountIn.Icon, frames = 3 }, rouge_clair, ButTxtCol, 30, FlagHVCent,
				function()
					-- décompte immédiat sur Player (ou arrêt s'il joue déjà)
					-- (05/12/2026) sur Player lui-même, même s'il n'est pas l'onglet affiché
					if isPlaying(PlayerProj) then
						reaper.OnStopButtonEx(PlayerProj)
					else
						local m = OnProject(PlayerProj, function() return reaper.GetToggleCommandState(40364) end)
						DoCountInEx(PlayerProj, m == 0)
					end
				end)
			-- (plus de métronome ici : bouton Métronome de la Main toolbar)
		end
		-- remise à zéro rapide (ex-Reset + ex-Audio Reset) : au bout à droite de la rangée du haut, dans toutes les vues
		-- (04/12/2026) pas en vue Régions
		L.panic = nil
		if not song then
		L.panic = createButton(W - PAD - ICN, y, ICN, ICN, { Icon = I.Panic.Icon, frames = 3 }, bleu_clair, ButTxtCol, 30, FlagHVCent,
			function()
				StagePanic()
				EnsurePlayer()
				S.dirty = true
				Refocus()
			end)
		L.panic.tip = "Remise à zéro rapide : son, lecture, affichage, carte son"
		end
		-- Player (sans morceau), 29/11/2026 :
		--   préparation : [boussole] [Bibliothèque] … nom du concert … [Concerts] ; le tempo du groupe, le
		--     décompte et la remise à zéro passent en mode concert
		--   mode concert : [Retour] nom du concert, tempo du groupe, décompte, remise à zéro ; la grille seule
		L.libBtn, L.conBtn, L.cmBack, L.titleX, L.cpBtn, L.cmTheme = nil, nil, nil, nil, nil, nil
		L.cmFx = nil
		L.meterRow = nil
		L.cmReg, L.cmCnt, L.cmPlay, L.cmSongs = nil, nil, nil, nil
		if not song then
			if S.concertMode then
				L.swap = nil
				L.cmBack = createButton(PAD, y, ICN, ICN, { Icon = I.Retour.Icon, frames = 3 }, bleu_clair, ButTxtCol, 30, FlagHVCent,
					function() S.concertMode = false StageIni.Set("CC", "mode", "preparation") S.dirty = true end)
				L.cmBack.tip = "Revenir à la préparation (Échap)"
				L.titleX = nil -- (le nom du concert est dans la barre de titre, centré)
				-- plein écran (29/11/2026) : tout tient dans l'écran, sans ascenseur.
				--   titre (barre) / une hauteur de bouton / icônes (×4/3) / une hauteur de bouton / grille
				--   grille : 2 colonnes (3 si écran large et plus de 8 presets) ; écart = 25 % de la hauteur d'un
				--   bouton ; marges gauche, droite et basse = 12,5 % de la largeur d'un bouton
				local vh = Theme.viewHeight()
				-- (02/12/2026) nombre de sets réellement affichés : la grille peut citer des fichiers absents
				-- (ils comptaient dans les rangées : une rangée vide en bas de l'écran)
				local have = {}
				for _, c in ipairs(S.chunks or {}) do have[c.file] = true end
				local n = 0
				for _, f in ipairs(S.previewFiles or S.grid or {}) do if have[f] then n = n + 1 end end
				n = math.max(1, n)
				local C = (W >= 1.5 * vh and n > 8) and 3 or (n == 1 and 1 or 2)
				local R = math.ceil(n / C)
				local IB = math.floor(ICN * 4 / 3 + 0.5) -- tempo
				local IB2 = 2 * IB                        -- Retour et remise à zéro : deux fois plus grands
				-- (02/12/2026) commandes collées sous la barre de titre (marge PAD au lieu de ICN)
				local TY = PAD
				local gridTop = TY + IB2 + math.floor(ICN / 2)
				-- frise du morceau lié au set actif : sous les commandes, la grille descend d'autant
				-- (02/12/2026 : frise un tiers plus haute, 64 -> 85 ; 2e ligne 50 -> 66)
				local FH = 85
				-- (03/12/2026) marges divisées par deux : 2e ligne ramenée à 40 px pour tenir dans SP
				local FH2 = 40
				local SP = 45 -- espace sous la frise = espace au-dessus des barres d'effets
				local fRegs, fLen, fLane2, fPath = ConcertFrise()
				-- (03/12/2026) bande d'analyse ouverte : frise du morceau chargé, qui fonctionne comme dans Régions
				local aP = CmAProj()
				if aP then
					local regs, l2, len = GetRegions(aP)
					if len and len > 0 and #regs > 0 then fRegs, fLane2, fLen = regs, l2, len end
				end
				local hasL2 = fLane2 and #fLane2 > 0
				-- toucher la frise : présentation suivante, comme le bouton des styles en Régions
				-- (avec la 2e ligne, puis sans, puis style suivant ; seulement un réglage d'affichage)
				local function cycle()
					if hasL2 then
						local on = S.showLane2
						S.showLane2 = not on
						reaper.SetExtState(WIN, "Lane2", S.showLane2 and "1" or "0", true)
						if not on then Theme.cycleStyle() end
					else
						Theme.cycleStyle()
					end
					S.dirty = true
				end
				if not (S.showLane2 and fLane2 and #fLane2 > 0) then fLane2 = nil end -- (2e ligne : selon le réglage de la vue Régions)
				L.cmFrise = nil
				-- place de la frise à 2 lignes toujours réservée : la grille ne bouge pas (présentation changée,
				-- 2e ligne masquée, set sans morceau lié)
				-- (place de la 2e ligne : 4 + FH2 = 44 px, comprise dans SP)
				gridTop = gridTop + FH + SP
				-- (03/12/2026) bande d'analyse (boussole) : sous la frise ; en se dépliant, elle pousse la grille
				--   musiciens / snapshots + décompte + ▶/■
				local bandTop, BG, BB = gridTop, 12, 60
				local bandH = math.floor((ICN + BG + BB + SP) * (S.cmA.e or 0) + 0.5)
				gridTop = gridTop + bandH
				-- (02/12/2026) en bas : barres d'effets (FX Bars du set actif), sur la rangée du bouton des thèmes
				-- (03/12/2026) à 60 px du bord bas : un toucher trop bas faisait sortir la barre des tâches de Windows
				local fxH = 44
				local fxY = vh - 60 - fxH
				local hAvail = fxY - SP - gridTop
				-- écart entre les sets : 12,5 % de leur hauteur (25 % avant le 03/12/2026)
				local bh = hAvail / (R + 0.125 * (R - 1))
				local gap = 0.125 * bh
				local bw = (W - gap * (C - 1)) / (C + 0.25)
				local m = 0.125 * bw
				S.cmLay = { C = C, R = R, bh = math.floor(bh), bw = math.floor(bw), gap = math.floor(gap), m = math.floor(m), top = gridTop }
				-- (03/12/2026) bouton des nuits passé dans la barre de titre (lune) : barres alignées sur la grille
				L.cmFx = { x = math.floor(m), y = fxY, w = W - 2 * math.floor(m), h = fxH }
				if fRegs and fLen > 0 then
					-- bande fermée : affichage seul (toucher change seulement la présentation) ;
					-- bande ouverte : tuiles de la vue Régions (L.regions / L.lane2, dessinées et glissées comme là-bas)
					L.cmFrise = {}
					local fx0, fw = math.floor(m), W - 2 * math.floor(m)
					local fy = TY + IB2 + math.floor(ICN / 2)
					if aP then
						L.RegObj = { x = fx0, y = fy, width = fw, height = FH, Name = "RegObj" }
						L.regionList, L.len = fRegs, fLen
					end
					for _, r in ipairs(fRegs) do
						local x = fx0 + fw * r.pos / fLen
						local w = fw * (r.endpos - r.pos) / fLen
						local key = string.format("%.3f", r.pos)
						-- dessinées comme les tuiles de la vue Régions (même style : bouton des styles)
						local b = createButton(x, fy, math.max(4, w - 2), FH, r.label, Theme.soft(r.rawColor), blanc,
							Text2Width(r.label, w - 10, Theme.font, 33, 8), FlagHCenter,
							aP and function() RegionTap(aP, r.pos, r.endpos, key) end or cycle)
						b.kind, b.regionColor, b.regionName, b.bpm = "region", r.rawColor, r.name, r.bpm
						b.rpos, b.rend = r.pos, r.endpos
						if aP then L.regions[#L.regions + 1] = b else L.cmFrise[#L.cmFrise + 1] = b end
					end
					for _, r in ipairs(fLane2 or {}) do -- 2e ligne, comme en Régions
						local x2 = fx0 + fw * r.pos / fLen
						local w2 = math.max(8, fw * (r.endpos - r.pos) / fLen - 2)
						local col = Theme.soft(r.rawColor)
						local key = "l2" .. string.format("%.3f", r.pos)
						local b = createButton(x2, fy + FH + 4, w2, FH2, r.name, col, BestTextCol(col),
							Text2Width(r.name, w2 - 8, Theme.font, 22, 8), FlagHVCent,
							aP and function() RegionTap(aP, r.pos, r.endpos, key) end or cycle)
						b.kind, b.rpos, b.rend = "lane2", r.pos, r.endpos
						if aP then
							L.lane2[#L.lane2 + 1] = b
							L.RegObj.lane2Bottom = fy + FH + 4 + FH2
						else
							L.cmFrise[#L.cmFrise + 1] = b
						end
					end
					if aP then L.cmFrise = nil end
				end
				-- boussole : seulement si le set actif a un morceau lié (avec des régions)
				if fPath then
					L.cmReg = createButton(0, 0, IB2, IB2, "", NIGHT.bg or bleu_clair, ButTxtCol, 30, FlagHVCent,
						function() if S.cmA.open then CmAClose() else CmAOpen() end end)
				end
				-- contenu de la bande : les rangées apparaissent quand elle est assez dépliée
				if aP and bandH > 0 then
					local bx0, bw0 = math.floor(m), W - 2 * math.floor(m)
					local maxY = bandTop + bandH
					local snapY = bandTop + ICN + BG
					-- (03/12/2026) plusieurs morceaux liés : un bouton par morceau en tête de la rangée des snapshots
					-- (étoile : morceau par défaut ; allumé : celui qui est chargé ; toucher = charger celui-là)
					local songs = CmASongs()
					local sx, chipsW = bx0, 0
					L.cmSongs = nil
					if #songs >= 2 and snapY + BB <= maxY then
						L.cmSongs = {}
						local cw = math.floor(math.min(260, (bw0 * 0.4 - (#songs - 1) * 8) / #songs))
						for i, sg in ipairs(songs) do
							local b = createButton(bx0 + (i - 1) * (cw + 8), snapY, cw, BB, "", NIGHT.bg or bleu_clair, ButTxtCol, 22, FlagHVCent,
								function() if sg.path ~= S.cmA.path then CmAOpen(sg.path) end end)
							b.songName, b.songPath, b.isDefault = sg.name, sg.path, i == 1
							L.cmSongs[#L.cmSongs + 1] = b
						end
						chipsW = #songs * (cw + 8) + 4
						sx = bx0 + chipsW
					end
					BuildMusSnaps(aP, bx0, bandTop, bw0, { gap = BG, snapY = snapY, snapX = sx, snapW = bw0 - chipsW - 2 * (BB + 10), maxY = maxY, night = true })
					if snapY + BB <= maxY then
						L.cmCnt = createButton(bx0 + bw0 - 2 * BB - 10, snapY, BB, BB, { Icon = I.CountIn.Icon, frames = 3 }, bleu_clair, ButTxtCol, 30, FlagHVCent,
							function()
								S.decompte = not S.decompte
								reaper.SetExtState(WIN, "Decompte", tostring(S.decompte), false)
							end)
						L.cmPlay = createButton(bx0 + bw0 - BB, snapY, BB, BB, { Icon = I.PlayStop.Icon, frames = 3 }, bleu_clair, ButTxtCol, 30, FlagHVCent,
							function() ToggleSong(aP) end)
					end
				end
				local ty = TY
				local function place(b, x, w, h) if b then h = h or IB b.x, b.y, b.width, b.height = math.floor(x), math.floor(ty + (IB2 - h) / 2), w or h, h end end
				L.sceneCnt = nil -- (pas de décompte sur scène)
				place(L.cmBack, m, IB2, IB2)
				place(L.cmReg, m + IB2 + math.floor(ICN / 2), IB2, IB2)
				place(L.panic, W - m - IB2, IB2, IB2)
				local k = NIGHT.k or 1
				local ni = NIGHT.icons or {}
				if ni.NR then L.cmBack.label = { Icon = ni.NR.Icon, frames = 3 } end
				if L.panic and ni.NP then L.panic.label = { Icon = ni.NP.Icon, frames = 3 } end
				if L.bfBox and L.bfLight then -- tempo du groupe : centré
					local lw = math.floor(L.bfBox.width * IB / ICN)
					local gw = lw + 8 + IB
					local bx = math.floor((W - gw) / 2)
					place(L.bfBox, bx, lw)
					place(L.bfLight, bx + lw + 8)
				end
				-- (03/12/2026) changer de nuit : lune dans la barre de titre (Theme.setStyleOverride), plus en bas à gauche
			else
				L.bfBox, L.bfLight, L.sceneCnt, L.panic = nil, nil, nil, nil
				-- (bibliothèque / setlists : plus de boutons ici, triangles discrets dans la barre du haut, 30/11/2026)
				-- ▶ au centre de la rangée : jouer la setlist active (mode concert), s'il y en a une
				if ConcertIndex(S.concert) and not GridDirty() and not S.cpFlash then
					-- (05/12/2026) plus de LIVE au centre : il est dans la barre d'outils
				elseif ConcertIndex(S.concert) then
					-- (01/12/2026, choix « B ») setlist en cours modifiée : à la place du ▶, son bouton (couleur de la
					-- setlist active, hauteur du ▶) avec une disquette rouge ; le toucher l'enregistre : clignotement,
					-- puis le ▶ revient
					local name = S.concert
					gfx.setfont(1, Theme.font, 24)
					local tw = gfx.measurestr(name)
					local bw = math.max(2 * ICN, math.min(W - 2 * PAD, math.floor(tw + 2 * 46)))
					L.cpBtn = createButton(math.floor((W - bw) / 2), y, bw, ICN, name, PRESET_CUR, PresetText(PRESET_CUR),
						Text2Width(name, bw - 92, nil, 24), FlagHVCent,
						function()
							local k = ConcertIndex(S.concert)
							local c = k and S.concerts[k]
							if not c then return end
							c.files = SetCopy(S.grid or {})
							S.drafts[c.name] = nil
							ConcertsSave()
							local now = reaper.time_precise()
							S.conFlash = { idx = k, t = now } -- (la setlist clignote aussi dans la liste)
							S.cpFlash = now
							S.dirty, S.pdRelayout = true, true
						end)
					L.cpBtn.floppy = true
					L.cpBtn.roundR = 10
					L.cpBtn.tip = "Enregistrer la setlist « " .. name .. " »"
				end
				L.titleX = nil -- (plus de case du concert : le concert actif est celui en vert dans Concerts)
				L.meterRow = { x = PAD, y = y, w = W - 2 * PAD, h = ICN } -- (05/12/2026) niveau de Player
			end
			L.titleY = y
		end
		L.sceneTitleY = nil -- (titre « Preset : … » retiré : la ligne du tempo reste aussi en Scène)
		y = y + ICN + GAP
		-- mode concert : une hauteur de bouton entre la rangée d'icônes et les presets (éviter les erreurs)
		if S.concertMode and not song and S.cmLay then y = S.cmLay.top end

		---------------------------------------------------------------- FRISE DU MORCEAU
		if song then
			local regions, lane2, len = GetRegions(song)
			S.hasLane2 = #lane2 > 0
			L.hasVideo = HasVideo(song)
			L.len = len
			y = y + 12 -- place pour la ligne de time selection
			local DrawW = W - 2 * GAP
			L.RegObj = { x = GAP, y = y, width = 0, height = 64, Name = "RegObj" }
			L.regionList = regions
			if len > 0 then
				local bx = GAP
				for _, r in ipairs(regions) do
					local w = DrawW / len * (r.endpos - r.pos)
					local key = string.format("%.3f", r.pos)
					local b = createButton(bx, y, w - 2, 64, r.label, r.bgcolor, blanc,
						Text2Width(r.label, w - 10, Theme.font, 25, 8), FlagHCenter,
						function() RegionTap(song, r.pos, r.endpos, key) end)
					b.kind, b.regionColor, b.rpos, b.rend = "region", r.rawColor or r.bgcolor, r.pos, r.endpos
					b.regionName, b.bpm = r.name, r.bpm
					L.regions[#L.regions + 1] = b
					bx = bx + w
					L.RegObj.width = L.RegObj.width + w
				end
				y = y + 64
				if #lane2 > 0 and S.showLane2 then
					local y2 = y + 4
					for _, r in ipairs(lane2) do
						local x2 = GAP + DrawW / len * r.pos
						local w2 = math.max(8, DrawW / len * (r.endpos - r.pos) - 2)
						local col = Theme.soft(r.rawColor)
						local key = "l2" .. string.format("%.3f", r.pos)
						local b = createButton(x2, y2, w2, ICN, r.name, col, BestTextCol(col),
							Text2Width(r.name, w2 - 8, Theme.font, 20, 8), FlagHVCent,
							function() RegionTap(song, r.pos, r.endpos, key) end)
						b.rpos, b.rend, b.kind = r.pos, r.endpos, "lane2"
						L.lane2[#L.lane2 + 1] = b
					end
					L.RegObj.lane2Bottom = y2 + ICN
					y = y2 + ICN
				end
			else
				L.emptySong = { y = y }
				y = y + 64
			end
			y = y + GAP

			------------------------------------------------------------ MUSICIENS ET SNAPSHOTS
			y = BuildMusSnaps(song, GAP, y, DrawW)
		end

		---------------------------------------------------------------- PRESETS DE PLAYER
		L.ptools = {}
		local ptools = {
			{ I.New, vert_clair, function()
				EnsurePlayer()
				local src = S.preset
				local srcType = src and PresetType(src .. ".chunk") or "generique"
				if srcType == "archive" then srcType = "custom" end -- (un nouveau preset ne naît pas archivé)
				local np = SaveTrackChunk()
				if np then
					Egal.Inherit(np .. ".chunk", (src or "") .. ".chunk")
					ChunkSetType(np .. ".chunk", srcType) -- même type que le preset d'origine
					-- (01/12/2026) le nouveau set apparaît dans la zone centrale, juste après le set d'origine
					-- (à la fin s'il n'y est pas) ; sans setlist, une setlist est créée avec la grille
					local f = np .. ".chunk"
					local l = SetCopy(S.grid)
					local pos = #l + 1
					for k, x in ipairs(l) do if x == (src or "") .. ".chunk" then pos = k + 1 end end
					table.insert(l, pos, f)
					SetGrid(l)
					if #S.concerts == 0 then
						local name = ConcertUniqueName("Setlist")
						S.concerts[1] = { name = name, files = SetCopy(l) }
						ConcertsSave()
						SetActiveConcert(name)
						S.conSel = 1
						if not S.conOpen then S.conOpen = true StageIni.Set("CC", "setlists", "1") end
						ConcertRename(1, true)
					end
					ChangePreset(np) ReloadChunks() S.dirty, S.pdRelayout = true, true
				end
			end },
			{ I.QSave, bleu_clair, function(self)
				local found
				for _, b in ipairs(L.presets) do if b.label == S.preset then found = b end end
				if not found then FlashButton(self) return end
				EnsurePlayer()
				local f = S.preset .. ".chunk"
				if SavePreset(f) == f then FlashButton(found) end -- comme l'ancienne Liste des presets : le set enregistré clignote
			end },
			{ I.Del, jaune_clair, function()
				if S.preset == "Default" or S.preset == "Aucun" then return end
				EnsurePlayer()
				if DelChunk(S.preset) then ChangePreset("Aucun") ReloadChunks() S.dirty = true end
			end },
		}
		local MINBTN, BH = 200, 58 -- (58 de haut : place pour la police de 38)
		L.lsRow = nil
		local linked = lsLinked -- (morceau choisi : sa gestion est dans le menu LiveSet de la ligne du haut)
		local cols = math.max(1, math.floor((W - PAD) / (MINBTN + PAD)))
		local cellW = MINBTN -- largeur utile d'un bouton de preset (le plus long nom)
		if not song then
			-- Scène : pas de largeur minimale fixe ; un bouton doit juste contenir le plus long nom de set
			-- (en gras, coche comprise) ; autant de colonnes que la largeur le permet
			gfx.setfont(1, Theme.font .. " Semibold", 38) -- police des sets : 38 (28/11/2026)
			local maxw = 0
			for _, c in ipairs(S.chunks) do
				local w = gfx.measurestr("✓ " .. (c.Titre or ""))
				if w > maxw then maxw = w end
			end
			cellW = maxw + 30 + 2 * PEN_W -- + place du crayon de chaque côté (titre centré)
			cols = math.max(1, math.floor((W - PAD) / (cellW + PAD)))
		end
		local bw = (W - (cols + 1) * PAD) / cols
		-- grille : sons libres d'abord, puis les sets liés à un morceau
		local known = KnownSongs()
		local ordered, kinds = {}, {}
		for _, kind in ipairs({ "libre", "orphelin", "morceau" }) do
			for _, c in ipairs(S.chunks) do
				local k = SetKind(c, known)
				if k == kind then ordered[#ordered + 1] = c kinds[c.file] = k end
			end
		end
		-- suggestions (30/11/2026) : vue des presets avec un morceau choisi qui n'a pas encore de set ; les sets
		-- libres dont le nom ressemble à celui du morceau portent une icône lien en pointillé (toucher = lier)
		L.suggest = {}
		local slc = valid(S.target) and LinkedChunk(S.target)
		L.songLink = slc and slc.file or nil -- set lié au morceau choisi
		if not valid(S.target) or S.concertMode or not S.presetView then S.linkArm = false end
		if valid(S.target) and S.presetView and not slc then
			local sk = SongKey(S.target)
			for _, c in ipairs(S.chunks) do
				if kinds[c.file] == "libre" and LiveSet.Similar(sk, c.Titre) then L.suggest[c.file] = true end
			end
		end
		-- Player (sans morceau), 29/11/2026 : la grille montre les presets choisis ([Grille] de Stage.ini) ;
		-- la bibliothèque (aile gauche) range TOUS les presets : génériques, attribués (liés à un morceau), autres.
		-- La grille ne change que par un glisser depuis la bibliothèque, un retrait vers elle, ou un concert déposé.
		local gridChunks = {}
		local gridPend = {} -- sets à égaliser (nouveaux ou modifiés)
		L.lib = nil
		if not song then
			if StageCfg.On("f_egal") then for _, f in ipairs(Egal.Pending()) do gridPend[f] = true end end
			if not S.grid then
				local g, found = StageSets.Grid()
				if not found then -- 1re fois : la grille reprend les presets custom, dans l'ancien ordre
					local tmp = {}
					for _, c in ipairs(S.chunks) do
						if PresetType(c.file) == "custom" and kinds[c.file] ~= "orphelin" then tmp[#tmp + 1] = c end
					end
					table.sort(tmp, PresetOrderLess(PresetOrder()))
					for _, c in ipairs(tmp) do g[#g + 1] = c.file end
					StageSets.SaveGrid(g)
				end
				S.grid = g
			end
			local byFile = {}
			for _, c in ipairs(S.chunks) do byFile[c.file] = c end
			for _, f in ipairs(S.previewFiles or S.grid) do if byFile[f] then gridChunks[#gridChunks + 1] = byFile[f] end end
			-- bibliothèque : trois sections, noms par ordre alphabétique
			-- (30/11/2026 : plus de rubrique « Attribués » ; un preset lié à un morceau va dans « Autres »,
			-- marqué d'une icône lien en haut à gauche)
			-- « Archives » (30/11/2026) : presets mis de côté (type « archive »), glissés depuis Génériques ou Autres
			local secs = { { key = "g", title = "Génériques", items = {} }, { key = "o", title = "Autres", items = {} },
				{ key = "r", title = "Archives", items = {} } }
			local inGrid = {}
			for _, f in ipairs(S.grid) do inGrid[f] = true end
			local all = {}
			for _, c in ipairs(S.chunks) do all[#all + 1] = c end
			table.sort(all, PresetOrderLess(PresetOrder())) -- ordre choisi (glisser dans la bibliothèque), sinon alphabétique
			for _, c in ipairs(all) do
				-- (30/11/2026) un preset déjà dans la grille n'est pas montré dans la bibliothèque : il y réapparaît,
				-- dans sa catégorie et à sa place, dès qu'il sort de la grille (sa catégorie est dans le preset lui-même)
				if inGrid[c.file] then goto suivant end
				do
				local linked = kinds[c.file] == "morceau" or kinds[c.file] == "orphelin"
				local pt = (not linked) and PresetType(c.file) or nil
				local k = (pt == "generique") and 1 or ((pt == "archive") and 3 or 2)
				local it = secs[k].items
				it[#it + 1] = { file = c.file, title = c.Titre or c.file, inGrid = inGrid[c.file], linked = linked, suggest = L.suggest[c.file] }
				end
				::suivant::
			end
			-- ordre des sections choisi (glisser un en-tête de section) : [CC] ordre_bibliotheque, ex. « o,g,a »
			local byKey, ordered2 = {}, {}
			for _, sc in ipairs(secs) do byKey[sc.key] = sc end
			for key in (StageIni.Get("CC", "ordre_bibliotheque") or "g,o,r"):gmatch("[gor]") do
				if byKey[key] then ordered2[#ordered2 + 1] = byKey[key] byKey[key] = nil end
			end
			for _, sc in ipairs(secs) do if byKey[sc.key] then ordered2[#ordered2 + 1] = sc end end
			L.lib = ordered2
		end
		local function presetAction(chunk)
			return function(self)
						if Egal.IsRunning() then return end -- égalisation en cours : on ne touche à rien
						if S.ren and S.ren.file == self.file then return end -- en saisie : rien
						-- mode liaison (icône lien de la barre) : ce set est lié au morceau, ou délié s'il l'était
						if not S.concertMode and LinkArmTouch(self.file, self.label) then return end
						if S.concertMode then -- mode concert : pas de coins (égalisation, crayon)
							-- coins bas du set actif : − / + du gain général du concert
							if self.label == S.preset and gfx.mouse_y >= self.y + self.height - CM_Z then
								if gfx.mouse_x < self.x + CM_Z then CmGain(-1.5, 1) return end
								if gfx.mouse_x >= self.x + self.width - CM_Z then CmGain(1.5, 2) return end
							end
							-- point rouge (coin haut gauche) : le set est enregistré avec son volume
							if self.label == S.preset and CmDirty() and gfx.mouse_x < self.x + 50 and gfx.mouse_y < self.y + 50 then
								EnsurePlayer()
								if SavePreset(self.file) == self.file then FlashButton(self) end
								S.cmGain, S.cmFxSet = 0, nil
								return
							end
						elseif self.label == S.preset and StageCfg.On("f_egal") and gfx.mouse_x < self.x + PEN_ZONE and gfx.mouse_y <= self.y + PEN_ZONE then
							if Egal.IsRunning() then return end
							-- sans confirmation ni résumé (28/11/2026) : la barre montre la mesure, l'icône repasse au violet
							EnsurePlayer()
							Egal.Run({ self.file }, function(resume)
								if resume and resume:find("PAS DE SON MESURÉ", 1, true) then -- seul cas signalé
									S.note = { text = "Égalisation : aucun son mesuré", untilT = reaper.time_precise() + 3 }
								end
								S.dirty = true
								Refocus()
							end)
							return
						end
						-- (05/12/2026) volume réglé par − / + (point rouge à la place du crayon) : toucher le preset
						-- actif l'enregistre, comme d'habitude (clignotement) ; passe avant la lecture de ses items
						if not S.concertMode and self.label == S.preset and CmGainDirty() then
							EnsurePlayer()
							if SavePreset(self.file) == self.file then FlashButton(self) end
							S.cmGain, S.cmGainSet = 0, nil
							return
						end
						-- coin du crayon (preset en cours seulement) : renommer
						if not S.concertMode and self.label == S.preset and self.label ~= "Default" and gfx.mouse_x >= self.x + self.width - PEN_ZONE
							and gfx.mouse_y <= self.y + PEN_ZONE then
							-- générique : le crayon en fait un nouveau preset (copie à nommer) ; le générique
							-- de la bibliothèque ne change pas (Échap : il reprend sa place dans la grille)
							if PresetType(self.file) == "generique" then SavePreset(self.file, true)
							else RenamePreset(self.file, self.label) end
							return
						end
						EnsurePlayer()
						local track = reaper.GetTrack(PlayerProj, 0) -- (05/12/2026) Player, même s'il n'est pas affiché
						if not track then return end
						CloseAllFXWindows()
						local items = reaper.CountTrackMediaItems(track)
						if self.label == S.preset then BFSendSetTempoOf(self.file) end -- re-choix du set en place : BeatFollow repart de son tempo
						if self.label ~= S.preset then
							if items ~= 0 then reaper.OnStopButtonEx(PlayerProj) end -- stop (Player)
							LoadTheChunk(self.file) -- (fenêtres de plugins déjà fermées juste au-dessus)
							ChangePreset(self.label)
							S.bpmSync = nil
							S.dirty = true
						elseif items ~= 0 then
							if isPlaying(PlayerProj) then reaper.OnStopButtonEx(PlayerProj) else reaper.OnPlayButtonEx(PlayerProj) end
						elseif not S.concertMode then -- (mode concert : on enregistre par le point rouge, 01/12/2026)
							-- 2e appui sur un preset sans items : on l'enregistre (un générique : dans une copie)
							if SavePreset(self.file) == self.file then FlashButton(self) end -- clignote comme l'ancienne Liste des presets
						end
					end
		end
		local function MakePresetBtn(chunk, x, by, w, col, zone, bh, maxFs)
			local b = createButton(x, by, w, bh or BH, chunk.Titre, col, PresetText(col),
				Text2Width(chunk.Titre, w - 16 - 2 * PEN_W, nil, maxFs or 38), FlagHVCent, presetAction(chunk))
			b.file = chunk.file
			b.roundR = 14 -- même arrondi que la bibliothèque et les concerts
			b.pending = gridPend[chunk.file] or false
			b.orphan = kinds[chunk.file] == "orphelin"
			b.suggest = L.suggest[chunk.file] or nil
			b.linkedSet = (L.songLink == chunk.file) or nil -- (seul le set lié au morceau du menu porte l'icône lien)
			b.zone = zone
			L.presets[#L.presets + 1] = b
			return b
		end
		local rowsH = 0
		L.gridZone = nil
		if not song then
			-- grille sur toute la largeur ; mode concert (plein écran) : la grille remplit l'écran, 2 colonnes
			-- (3 sur un écran large avec beaucoup de presets), boutons et police aussi grands que possible
			local gbh = BH
			local avail = W - 2 * PAD
			local maxFs
			if S.concertMode and S.cmLay then
				local c = S.cmLay
				cols, gbh = c.C, c.bh
				maxFs = math.floor(math.max(30, gbh * 0.55)) -- le nom remplit le bouton (réduit s'il est trop long)
				for i, chunk in ipairs(gridChunks) do
					local b = MakePresetBtn(chunk, c.m + ((i - 1) % cols) * (c.bw + c.gap), y + math.floor((i - 1) / cols) * (c.bh + c.gap),
						c.bw, NIGHT.bg, "grid", c.bh, maxFs)
					b.FtColor = NIGHT.fg
				end
				rowsH = c.R * (c.bh + c.gap)
			else
				cols = math.max(1, math.floor((avail + PAD) / (cellW + PAD)))
				local gbw = (avail - (cols - 1) * PAD) / cols
				for i, chunk in ipairs(gridChunks) do
					-- couleur de l'instrument du preset, nuance propre au preset (la même dans la bibliothèque)
					MakePresetBtn(chunk, PAD + ((i - 1) % cols) * (gbw + PAD), y + math.floor((i - 1) / cols) * (gbh + PAD),
						gbw, PresetColor(chunk.file), "grid", gbh, maxFs)
				end
				rowsH = math.ceil(#gridChunks / cols) * (gbh + PAD)
			end
			-- zone de la grille (cible des dépôts ; appui long sur un vide = saisir toute la grille) :
			-- jusqu'à la barre du bas (au moins 2 rangées)
			local bottom = S.concertMode and (gfx.h - PAD) or (gfx.h - ICN - 2 * PAD)
			L.gridZone = { x = 0, y = y - math.floor(GAP / 2), width = W, height = math.max(rowsH + GAP, 2 * (gbh + PAD), bottom - y + math.floor(GAP / 2)) }
			-- remplacement en attente (concert déposé sur une grille modifiée et non mémorisée) : ✓ / ✕
			L.pendYes, L.pendNo = nil, nil
			if S.pend and S.concerts[S.pend] then
				local py = math.max(y + rowsH, bottom - ICN - PAD)
				L.pendYes = createButton(W - PAD - 2 * ICN - PAD, py, ICN, ICN, "✓", vert, ButTxtCol, 30, FlagHVCent, function()
					local i = S.pend
					S.pend, S.previewFiles = nil, nil
					ConcertLoad(i)
				end)
				L.pendNo = createButton(W - PAD - ICN, py, ICN, ICN, "✕", rouge_clair, ButTxtCol, 30, FlagHVCent, function()
					S.pend, S.previewFiles = nil, nil
					S.dirty = true
				end)
				L.pendY = py
			end
			-- écraser un concert avec la grille (dépôt au milieu d'un concert) : même fenêtre de dialogue
			L.owYes, L.owNo = nil, nil
			if S.owConfirm and S.concerts[S.owConfirm] and not L.pendYes then
				L.owYes = createButton(0, 0, ICN, ICN, "✓", vert, ButTxtCol, 30, FlagHVCent, function()
					local i = S.owConfirm
					local c = i and S.concerts[i]
					if c then c.files = SetCopy(S.grid) S.drafts[c.name] = nil ConcertsSave() SetActiveConcert(c.name) S.conSel = i end
					S.owConfirm = nil
					S.dirty, S.pdRelayout = true, true
				end)
				L.owNo = createButton(0, 0, ICN, ICN, "✕", bleu_clair, ButTxtCol, 30, FlagHVCent, function()
					S.owConfirm = nil
					S.dirty = true
				end)
			end
			-- suppression demandée (glisser sur la poubelle) : ✓ / ✕
			L.delYes, L.delNo = nil, nil
			if S.delAsk and not L.pendYes then
				local py = math.max(y + rowsH, bottom - ICN - PAD)
				L.delYes = createButton(W - PAD - 2 * ICN - PAD, py, ICN, ICN, "✓", rouge_clair, ButTxtCol, 30, FlagHVCent, DeleteAsked)
				L.delNo = createButton(W - PAD - ICN, py, ICN, ICN, "✕", bleu_clair, ButTxtCol, 30, FlagHVCent, function()
					S.delAsk = nil
					S.dirty = true
				end)
				L.pendY = py
			end
		end
		-- (Nouveau / Enregistrer / Supprimer : en Scène, dans la barre du bas)
		if not song then y = y + rowsH + GAP end

		---------------------------------------------------------------- BARRE DU BAS (celle de Structure du morceau)
		local function onSong(cmd)
			-- vidéo et fenêtre Snapshots ne montrent que le projet affiché : on passe sur l'onglet du morceau
			-- (le bouton « Revenir sur Player » ramène ensuite sur Player)
			if valid(S.target) then reaper.SelectProjectInstance(S.target) S.dirty = true end
			reaper.Main_OnCommand(cmd, 0)
		end
		local defs = {
			{ I.Video, function() onSong(50125) end, "video" },
			-- (Snapshots : bouton de la Main toolbar, qui suit le morceau choisi dans CC)
			-- (04/12/2026) métronome du morceau : barre d'outils Régions (Stage-SongMetro.lua)
			{ I.CountIn, function()
				S.decompte = not S.decompte
				reaper.SetExtState(WIN, "Decompte", tostring(S.decompte), false)
			end, "count" },
			{ I.AutoRepeat, function()
				if valid(S.target) then reaper.GetSetRepeatEx(S.target, reaper.GetSetRepeatEx(S.target, -1) == 1 and 0 or 1) end
			end, "repeat" },
			{ I.PlayStop, function() ToggleSong() end, "play" },
			-- (plus de bouton Quitter : la croix de la barre de titre ou le bouton CC de la Main toolbar)
		}
		if not song and S.concertMode then
			defs = {} -- mode concert : pas de barre du bas
		elseif not song then
			-- configuration « Scène » (Player seul) : les boutons du morceau sont cachés,
			-- remplacés par la gestion des sets (mêmes icônes que le menu LIVE)
			defs = {
				{ I.BarNew, ptools[1][3], "new" },
				{ I.BarQSave, ptools[2][3], "save" },
				{ I.BarDel, ptools[3][3], "del" },
			}
		end
		-- (04/12/2026) Instruments et Réglages : barres d'outils de contexte (avec Player)
		for k, d in ipairs(defs) do
			local b = createButton(SpreadBtn(k, #defs, ICN, W), y, ICN, ICN, { Icon = d[1].Icon, frames = 3 }, bleu_clair, ButTxtCol, 30, FlagHVCent, d[2])
			b.role = d[3]
			L.bottom[#L.bottom + 1] = b
		end
		y = y + ICN + PAD
		L.contentH = y
		if S.concertMode and not song then L.contentH = Theme.viewHeight() end -- plein écran : jamais d'ascenseur
		Theme.setContentHeight(L.contentH)

		---------------------------------------------------------------- TAILLE AUTOMATIQUE : RÉGIONS / SCÈNE
		-- au passage d'un mode à l'autre, la fenêtre prend la taille de ce mode :
		--   Régions (morceau choisi) : largeur gardée du dernier passage, hauteur = tout le contenu
		--   Scène (Player seul) : carré, de la largeur de l'ancienne Liste des presets
		-- (la largeur de chaque mode est mémorisée quand on le quitte : tes réglages à la main sont gardés)
		local mode = song and "regions" or "scene"
		-- Scène et Régions se comportent comme deux fenêtres distinctes : chacune garde sa
		-- position et sa taille (mémorisées en continu par TrackModeRect, dans la boucle)
		-- et les retrouve quand on y revient. Première fois : Scène carrée, Régions = tout le contenu.
		if S.mode ~= mode then
			-- passage Scène <-> Régions : fenêtre cachée le temps de prendre sa nouvelle place et sa nouvelle taille
			-- (sinon l'ancienne image s'affiche un instant décalée, avec des zones noires)
			if S.mode then SaveModeRect(S.mode) Theme.hideBriefly(true) end
			S.mode = mode
			local r = LoadModeRect(mode)
			if r then
				Theme.placeAt(r[1], r[2], r[3], r[4])
				S.fitAfter = mode == "regions" -- Régions : la hauteur suit ensuite le contenu du morceau
			elseif mode == "regions" then
				Theme.resizeTo(tonumber(reaper.GetExtState(WIN, "RegW")) or math.floor((GetWSize() or 1200) * 2 / 3), L.contentH)
				S.fitAfter = true
			else
				local pw = Theme.savedSize("Liste des presets")
				local nw = tonumber(reaper.GetExtState(WIN, "SceneW")) or pw or math.floor((GetWSize() or 1200) / 3 - 50)
				Theme.resizeTo(nw, tonumber(reaper.GetExtState(WIN, "SceneH")) or math.max(nw, L.contentH))
				S.fitAfter = nil
			end
			S.settleUntil = reaper.time_precise() + 0.8 -- laisser la fenêtre se placer avant de mémoriser
			S.dirty = true -- nouvelle mise en page à la nouvelle taille
		elseif S.fitAfter then
			-- 2e passage, à la nouvelle largeur : la hauteur suit exactement le contenu (Régions, 1re fois)
			S.fitAfter = nil
			if mode == "regions" and math.abs((Theme.viewHeight() or 0) - L.contentH) > 4 then Theme.resizeTo(gfx.w, L.contentH) end
			S.settleUntil = reaper.time_precise() + 0.8
		elseif mode == "regions" and S.fitSong ~= song then
			-- changement de morceau en Régions : même largeur, hauteur = tout le contenu du nouveau morceau
			if math.abs((Theme.viewHeight() or 0) - L.contentH) > 4 then
				Theme.resizeTo(gfx.w, L.contentH)
				S.settleUntil = reaper.time_precise() + 0.8
				S.dirty = true
			end
		end
		if mode == "regions" then S.fitSong = song end

		---------------------------------------------------------------- LISTE DÉROULANTE DES MORCEAUX
		L.dd = nil
		local LA = L.lsBtn or L.lsAnchor -- bouton LIVE (dans la fenêtre ou dans la barre de titre)
		if S.dd and S.ddKind == "link" and not (song and LA) then S.dd = false end
		if S.dd and S.ddKind == "bf" and not L.bfBox then S.dd = false end
		if S.dd and S.ddKind == "bf" then
			-- sources publiées par l'extension : "id\tgroupe\tnom\tdispo" ; choix gardé dans BeatFollow/source
			local cur = reaper.GetExtState("BeatFollow", "source")
			local rows = {}
			S.bfSrcSig = reaper.GetExtState("BeatFollow", "sources")
			for line in S.bfSrcSig:gmatch("[^\n]+") do
				local id, grp, name, ok = line:match("^([^\t]*)\t([^\t]*)\t([^\t]*)\t(%d)")
				if id then rows[#rows + 1] = { id = id, grp = grp, name = name, ok = ok == "1" } end
			end
			local C = Theme.C
			local headCol = C and C.panel2 or { 0.3, 0.3, 0.3, 1 }
			local HH, RH, MW = 52, ICN + 6, 6 * 9 + 24
			local BF_FS = 26 -- taille du texte des sources (les en-têtes : 24) -- en-tête, ligne, place des vu-mètres
			-- largeur fixe et raisonnable : les noms trop longs passent sur deux lignes
			local dw = math.min(W - 2 * PAD, math.max(L.bfBox.width + L.bfLight.width + 4, 460))
			local IND = 0 -- liste simple (sources Windows), sans retrait
			local TW = dw - 12 - IND - 14 - MW - 8 -- place du texte dans une ligne
			gfx.setfont(1, Theme.font, BF_FS)
			local function wrap2(t)
				if gfx.measurestr(t) <= TW then return { t } end
				local words, l1 = {}, ""
				for w in t:gmatch("%S+") do words[#words + 1] = w end
				local k = 1
				while k <= #words do
					local try = (l1 == "") and words[k] or (l1 .. " " .. words[k])
					if l1 ~= "" and gfx.measurestr(try) > TW then break end
					l1 = try
					k = k + 1
				end
				local l2 = table.concat(words, " ", k)
				if l2 == "" then return { l1 } end
				-- 2e ligne trop longue : coupée avec « … »
				if gfx.measurestr(l2) > TW then
					while #l2 > 1 and gfx.measurestr(l2 .. "…") > TW do
						l2 = l2:sub(1, (utf8 and utf8.offset(l2, -1) or #l2) - 1)
					end
					l2 = l2 .. "…"
				end
				return { l1, l2 }
			end
			local dx = math.max(PAD, math.min(L.bfBox.x, W - PAD - dw))
			local dy = L.bfBox.y + ICN + 4
			L.dd = { x = dx, y = dy, w = dw, btns = {} }
			local yy, last = 0, nil
			-- plage de tempo : trois cases côte à côte, en tête (le plus utile en concert). Case en couleur = plage
			-- utilisée : préremplie d'après le tempo du set, ou touchée à la main ; aucune = recherche libre.
			-- Retoucher la case active la retire (BeatFollow cherche alors librement)
			do
				local CASES = { { "Lent", "60 – 110" }, { "Moyen", "100 – 150" }, { "Rapide", "140 – 200" } }
				local user = reaper.GetExtState("BeatFollow", "plage")
				local cur = tonumber(user) or tonumber((reaper.GetExtState("BeatFollow", "plage_eff")):match("^(%d)")) or 0
				local cw = math.floor((dw - 12 - 2 * 6) / 3)
				local chh = RH + 10
				for i, c in ipairs(CASES) do
					local col = (cur == i) and ButHighlight or bleu_clair
					local b = createButton(dx + 6 + (i - 1) * (cw + 6), 0, cw, chh, "", col, BestTextCol(col), 20, FlagHVCent, function()
						reaper.SetExtState("BeatFollow", "plage", (cur == i) and "0" or tostring(i), false)
						S.dirty = true -- la liste reste ouverte
					end)
					b.dd, b.baseY, b.kind, b.noSelCheck, b.noLoadedCheck = true, yy, "bfcase", true, true
					b.bfCase = c
					L.dd.btns[#L.dd.btns + 1] = b
				end
				yy = yy + chh + 10
			end
			-- chapitres dépliables (état gardé) : toucher l'en-tête plie / déplie
			S.bfFold = S.bfFold or {}
			local function folded(g)
				if S.bfFold[g] == nil then S.bfFold[g] = reaper.GetExtState("BeatFollow", "plie_" .. g) == "1" end
				return S.bfFold[g]
			end
			local count = {}
			for _, r in ipairs(rows) do count[r.grp] = (count[r.grp] or 0) + 1 end
			local function head(t, g)
				local f = g and folded(g)
				local lbl = g and (((f and "▶  " or "▼  ") .. t) .. (f and ("  (" .. count[g] .. ")") or "")) or t
				local h = createButton(dx + 6, 0, dw - 12, HH, lbl, headCol, BestTextCol(headCol), 24, FlagVCenter, function()
					if not g then return end
					S.bfFold[g] = not folded(g)
					reaper.SetExtState("BeatFollow", "plie_" .. g, S.bfFold[g] and "1" or "0", true)
					S.dirty = true -- la liste reste ouverte, refaite pliée / dépliée
				end)
				h.dd, h.baseY, h.kind, h.noSelCheck, h.noLoadedCheck = true, yy, "bfhead", true, true
				L.dd.btns[#L.dd.btns + 1] = h
				yy = yy + HH + 2
			end
			if #rows == 0 then head("Recherche des sources…") end
			for _, r in ipairs(rows) do
				if r.grp ~= last and r.grp ~= "" then
					-- titres courts : sans le nom du pilote, pour rester lisibles en grand
					local t = r.grp:gsub(" – .*$", ""):gsub("^Pistes REAPER avec l'effet BeatFollow Input$", "Pistes avec l'effet BeatFollow")
					head(t, r.grp) last = r.grp
				end
				if folded(r.grp) then goto suivante end
				local sel = r.id == cur
				local col = sel and ButHighlight or bleu_clair
				local lines = wrap2(r.name ~= "" and (r.name .. (r.ok and "" or " (débranché)")) or "(sans nom)")
				local h = (#lines > 1) and 84 or RH
				local b = createButton(dx + 6 + IND, 0, dw - 12 - IND, h, "", col, BestTextCol(col), 20, FlagVCenter, function()
						reaper.SetExtState("BeatFollow", "source", r.id, true)
						-- (l'écoute ne démarre pas ici : seul le voyant à droite de l'afficheur la met en marche)
						S.dd = false S.dirty = true
					end)
				b.dd, b.baseY, b.kind, b.bfId, b.noSelCheck, b.noLoadedCheck = true, yy, "bfsrc", r.id, true, true
				b.bfLines, b.bfGrey = lines, not r.ok
				L.dd.btns[#L.dd.btns + 1] = b
				yy = yy + h + 4
				::suivante::
			end
			L.dd.contentH = yy + 8
		elseif S.dd and S.ddKind == "link" then
			-- liste LiveSet : le set du morceau (coché), puis les sets libres (suggestions en tête), puis les sets liés ailleurs
			-- toucher un set = le jouer et le lier au morceau ; retoucher le set du morceau = l'enregistrer (clignotement)
			local sname = SongKey(song)
			local known = KnownSongs()
			local items, used = {}, {}
			local function add(c, state, suffix)
				if used[c.file] then return end
				used[c.file] = true
				items[#items + 1] = { c = c, label = c.Titre .. (suffix or ""), state = state,
					col = (state == "here") and ButHighlight or bleu_clair }
			end
			-- ordre fixe : alphabétique (le set du morceau reste à sa place, signalé par sa coche)
			local sorted = {}
			for _, c in ipairs(S.chunks) do sorted[#sorted + 1] = c end
			table.sort(sorted, PresetOrderLess(PresetOrder())) -- même ordre que la grille des presets
			for _, c in ipairs(sorted) do add(c, (linked and linked.file == c.file) and "here" or "free") end
			-- largeur : juste celle du nom le plus long, plus la place de la coche
			gfx.setfont(1, Theme.font .. " Semibold", 24)
			local tw = 0
			for _, it in ipairs(items) do tw = math.max(tw, (gfx.measurestr(it.label))) end
			-- jamais plus haute que la fenêtre : au besoin, les sets se répartissent sur plusieurs colonnes
			local inTitle = L.lsAnchor ~= nil -- icône LIVE dans la barre de titre : outils dans la barre, liste juste dessous
			local HDR = inTitle and 0 or 1 -- rangée d'outils en tête de liste (seulement hors barre de titre)
			local sy = Theme.scrollY()
			local dy = inTitle and sy or math.max(0, LA.y)
			local WH = sy + ((Theme.viewHeight() or 0) > 0 and Theme.viewHeight() or 600) -- bas de la partie visible
			-- hauteur des lignes adaptée à la fenêtre : une seule colonne si possible (lignes de 36 à 50 px),
			-- sinon plusieurs colonnes
			local avail = WH - dy - 8 - 4
			local MINRH, CG = 44, 14 -- ligne la plus basse acceptable au doigt ; écart entre colonnes
			local CAP = ICN + 6 -- hauteur de ligne idéale
			local n = #items
			local perCol, cols, RH
			local fitCap = math.floor(avail / (CAP + 4)) - HDR -- sets par colonne à la hauteur idéale
			local RH1 = math.floor(avail / (n + HDR)) - 4 -- hauteur si tout tient en une colonne
			if fitCap >= n then
				perCol, cols, RH = n, 1, CAP
			elseif RH1 >= MINRH then
				perCol, cols, RH = n, 1, RH1 -- une colonne, lignes un peu plus basses
			else
				-- plusieurs colonnes : on remplit chaque colonne jusqu'en bas avant de passer à la suivante
				perCol = math.max(1, fitCap)
				cols = math.ceil(n / perCol)
				RH = math.min(CAP, math.floor(avail / (perCol + HDR)) - 4)
			end
			RH = math.max(36, RH)
			gfx.setfont(1, Theme.font .. " Semibold", 32)
			tw = 0
			for _, it in ipairs(items) do tw = math.max(tw, (gfx.measurestr(it.label))) end
			-- largeur mini : assez pour que les 4 icônes (barre de titre) tiennent au-dessus de la liste
			local S2b = Theme.barH - 7
			local minBW = inTitle and (LA.width + 8 + 3 * S2b + 2 * 8) or (4 * RH + 3 * PAD)
			local bw = math.max(math.floor(tw + 24 + 50), minBW)
			local dw = math.min(W - 2 * PAD, cols * bw + (cols - 1) * CG + 12)
			if dw < cols * bw + (cols - 1) * CG + 12 then bw = math.floor((dw - 12 - (cols - 1) * CG) / cols) end
			local dx = math.max(PAD, math.min(inTitle and LA.x - 6 or (LA.x + LA.width + 4), W - PAD - dw))
			L.dd = { x = dx, y = dy, w = dw, btns = {} }
			for k, it in ipairs(items) do
				local col, row = math.floor((k - 1) / perCol), (k - 1) % perCol + HDR
				local b = createButton(dx + 6 + col * (bw + CG), 0, bw, RH, it.label, it.col, BestTextCol(it.col), 32, FlagVCenter,
					function(self)
						if it.save then
							EnsurePlayer()
							local src = S.preset
							local file = sname .. ".chunk"
							SaveTheChunk(file)
							Egal.Inherit(file, (src or "") .. ".chunk")
							ChunkSetType(file, "custom")
							LiveSet.Link(sname, file)
							PresetUpdateSig(file) -- lien fait : tempo du morceau
							ReloadChunks()
							ChangePreset(sname)
							S.lsTarget = S.target
						elseif it.state == "here" then
							-- set du morceau (déjà sélectionné) : le toucher l'enregistre et le fait clignoter,
							-- comme dans l'ancienne Liste des presets
							EnsurePlayer()
							SaveTheChunk(it.c.file)
							FlashButton(self)
							S.lsTarget = S.target
						else
							if it.state ~= "here" then LiveSet.Link(sname, it.c.file) end
							S.lsTarget = S.target
							PlaySet(it.c)
						end
						S.dirty = true -- la liste reste ouverte (on la ferme avec LIVE ou en touchant ailleurs)
					end)
				b.dd, b.baseY, b.baseLabel, b.kind, b.linkState = true, row * (RH + 4), it.label, "set", it.state
				b.noSelCheck = true
				L.dd.btns[k] = b
			end
			-- barre d'outils en tête de liste (fonctions de l'ancienne Liste des presets)
			-- [+] nouveau set (nommé), lié au morceau ; [disquette] enregistrer le son du morceau ; [poubelle] supprimer le set chargé
			-- précédés de [piano] fenêtre Instruments et [engrenage] réglages de l'instrument actif de Player
			local tools = {
				{ I.Instruments, function()
					EnsurePlayer() -- la fenêtre Instruments agit sur le projet affiché : Player (comme Nouveau / Enregistrer)
					local cmd = StageEnsureScript("Stage-Instruments.lua") or DoUserCd("Stage-Instruments", false) -- (06/12/2026)
					if cmd then reaper.Main_OnCommand(cmd, 0) end
				end },
				{ I.FxSettings, function()
					-- fenêtre de l'instrument actif de Player (piste 1) : ouvre / ferme
					local tr = PlayerProj and reaper.GetTrack(PlayerProj, 0)
					if not tr then return end
					local _, fx = ActiveInst(tr)
					if not fx then return end
					reaper.TrackFX_Show(tr, fx, reaper.TrackFX_GetOpen(tr, fx) and 2 or 3)
				end },
				{ I.New, function()
					EnsurePlayer()
					local src = S.preset
					local np = SaveTrackChunk()
					if np then
						Egal.Inherit(np .. ".chunk", (src or "") .. ".chunk") -- reprend les mesures du set d'origine
						ChunkSetType(np .. ".chunk", "custom") -- créé pour un morceau : preset de scène
						LiveSet.Link(sname, np .. ".chunk")
						PresetUpdateSig(np .. ".chunk") -- lien fait : tempo du morceau
						ReloadChunks()
						ChangePreset(np)
						S.lsTarget = S.target
					end
				end },
				{ I.QSave, function()
					EnsurePlayer()
					local src = S.preset
					local file = sname .. ".chunk"
					SaveTheChunk(file)
					Egal.Inherit(file, (src or "") .. ".chunk")
					ChunkSetType(file, "custom")
					LiveSet.Link(sname, file)
					PresetUpdateSig(file) -- lien fait : tempo du morceau
					ReloadChunks()
					ChangePreset(sname)
					S.lsTarget = S.target
					-- le set enregistré clignote dans la liste
					for _, c in ipairs(S.chunks or {}) do if c.file == file then FlashLabel(c.Titre) end end
				end },
				{ I.Del, function()
					if S.preset == "Default" or S.preset == "Aucun" or S.preset == "" then return end
					EnsurePlayer()
					if DelChunk(S.preset) then
						ChangePreset("Aucun")
						ReloadChunks()
						S.lsTarget = S.target
					end
				end },
			}
			-- barre de titre : les outils s'affichent à droite de l'icône LIVE tant que la liste est ouverte
			S.lsTools = {}
			local barImg = { [I.New] = I.BarNew, [I.QSave] = I.BarQSave, [I.Del] = I.BarDel }
			do
				local S2 = Theme.barH - 7
				local tot = #tools * S2 + (#tools - 1) * 8
				local x0 = LA.x + LA.width + 8
				local zone = (dx + dw) - x0
				S.lsToolsX = (inTitle and zone > tot) and math.floor(x0 + (zone - tot) / 2) or nil
			end
			for _, t in ipairs(tools) do
				S.lsTools[#S.lsTools + 1] = { img = (barImg[t[1]] or t[1]).Icon, badge = t[3], click = function() t[2]() S.dirty = true end } -- la liste reste ouverte
			end
			local ty = 0 -- en tête de liste : toujours visible, même si la liste défile
			for k, t in ipairs(inTitle and {} or tools) do
				local b = createButton(dx + 6 + (k - 1) * (RH + PAD), 0, RH, RH, { Icon = t[1].Icon, frames = 3 }, bleu_clair, ButTxtCol, 30, FlagHVCent,
					function() t[2]() S.dd = false S.dirty = true end)
				b.dd, b.baseY, b.kind = true, ty, "tool"
				L.dd.btns[#L.dd.btns + 1] = b
			end
			L.dd.contentH = (perCol + HDR) * (RH + 4) + 8
		elseif S.dd then
			local open = {}
			for _, t in ipairs(OpenTabs()) do open[NormKey(t.fn)] = t.proj end
			local items = {}
			S.songList = S.songList or SongList()
			for _, it in ipairs(S.songList) do
				local p = open[NormKey(it.path)]
				-- toucher le nom : charge et REMPLACE le morceau affiché (dans le même onglet)
				-- toucher l'icône au bout : charge EN PLUS (nouvel onglet, les autres restent ouverts)
				items[#items + 1] = { label = it.label, open = p ~= nil, sel = p ~= nil and p == S.target, proj = p,
					act = function() ReplaceSong(it.path) end,
					add = function() OpenSong(it.path) end }
			end
			-- largeur : celle du plus long titre de la liste, tel qu'il est écrit (▶ s'il joue), + les marges du bouton
			local maxw, anyPastille = 0, false
			for _, it in ipairs(items) do
				gfx.setfont(1, Theme.font, SONG_FS)
				local t = it.label .. ((it.proj and isPlaying(it.proj)) and "  ▶" or "")
				maxw = math.max(maxw, (gfx.measurestr(t)))
				if it.open or valid(S.target) then anyPastille = true end
			end
			-- (police fixe : pas de réserve ; 6 + 6 autour du bouton, 10 de marge à gauche du texte, 4 à droite)
			-- (la pastille ne compte pas : elle se pose par-dessus la fin du titre)
			local dw = math.ceil(maxw) + 12 + 10 + 4
			local bx = Theme.barMenuRect()
			local dx = bx or (L.menu and L.menu.x) or PAD
			dw = math.max(80, math.min(dw, gfx.w - dx - 6)) -- fenêtre étroite : la liste reste dans la fenêtre
			local dy = bx and 0 or (L.menu.y + ICN + 4)
			-- liste plus haute que la fenêtre : 2 colonnes (ou plus), plus étroites, au lieu de titres cachés en bas
			local STEPY = ICN + 4
			local perCol = math.max(1, math.floor(((Theme.viewHeight() or gfx.h) - dy - 14) / STEPY))
			local nCols = math.max(1, math.ceil(#items / perCol))
			local colW = dw
			-- assez de place : les icônes d'avant, au bout de chaque ligne (la liste s'élargit d'autant) ;
			-- sinon, des pastilles à peine teintées posées sur la fin du titre
			local ICW = anyPastille and (ICN - 8 + 6) or 0
			local icons = anyPastille and (nCols * (dw + ICW) <= gfx.w - 12) and (nCols > 1 or dx + dw + ICW <= gfx.w - 6)
			if icons then colW = dw + ICW end
			if nCols > 1 then
				colW = math.max(80, math.min(colW, math.floor((gfx.w - 12) / nCols)))
				dx = math.max(6, math.min(dx, gfx.w - 6 - nCols * colW))
			end
			local rowsN = math.ceil(#items / nCols)
			L.dd = { x = dx, y = dy, w = colW * nCols, btns = {}, icons = icons }
			for k, it in ipairs(items) do
				-- couleur : seul le morceau choisi ressort ; « chargé / à charger » est montré par une icône à droite
				-- bleu = chargé (onglet ouvert), gris = disponible ; le morceau choisi ressort
				-- (pas de mise en avant du morceau choisi : la pastille orange et le menu du titre l'indiquent déjà)
				-- chargé = plus clair (« allumé »), disponible = plus sombre, quel que soit le thème
				local cLoad, cFree = bleu_clair, Theme.mix(Theme.C.panel2, Theme.C.line2, 0.5)
				local function lum(c) return 0.299 * c[1] + 0.587 * c[2] + 0.114 * c[3] end
				if lum(cLoad) < lum(cFree) then cLoad, cFree = cFree, cLoad end
				if math.abs(lum(cLoad) - lum(cFree)) < 0.06 then cFree = Theme.mix(cFree, Theme.C.bg, 0.45) end
				local col = it.open and cLoad or cFree
				local ci, ri = (k - 1) // rowsN, (k - 1) % rowsN
				local b = createButton(dx + ci * colW + 6, 0, colW - 12, ICN, it.label, col, ButTxtCol, SONG_FS, FlagVCenter, -- justifié à gauche
					function(self)
						-- icône « en plus » au bout de la ligne (morceau pas encore ouvert, un morceau déjà affiché)
						local onIcon = gfx.mouse_x >= self.x + self.width - (self.height - 8) - 4
						if self.canClose and onIcon then CloseSong(self.proj) S.dd = false S.dirty = true return end
						local onAdd = self.canAdd and onIcon
						StopAllThen(onAdd and it.add or it.act) S.dd = false S.dirty = true
					end)
				b.dd, b.baseY, b.proj, b.baseLabel, b.loaded = true, ri * STEPY, it.proj, it.label, it.open
				-- titre trop long : on garde la grande police et on coupe la fin (« … »), sans passer sous l'icône
				-- toute la largeur du bouton (marge du texte à gauche et à droite), moins l'icône s'il y en a une
				-- (texte à 10 px du bord gauche ; il peut aller jusqu'au bord de l'icône, placée à 4 px du bord droit)
				b.fitW = (colW - 12) - 10 - ((icons and (it.open or valid(S.target))) and ((ICN - 8) + 4 + 2) or 4)
				b.fixedFs = true -- police fixe : c'est le texte qui est raccourci, pas la police qui rétrécit
				b.fitFace = Theme.font
				b.canAdd = not it.open and valid(S.target)
				b.canClose = it.open -- morceau chargé : icône « − » pour fermer son onglet
				b.noSelCheck = true -- pas de coche devant le nom
				b.noLoadedCheck = true -- ni à droite : la couleur dit « chargé » (bleu) ou « disponible » (gris)
				L.dd.btns[k] = b
			end
			L.dd.contentH = rowsN * STEPY + 8
		end
	end

	------------------------------------------------------------------------------- SURVEILLANCE
	local function Poll()
		local now = reaper.time_precise()
		if now - S.lastPoll < 0.3 then return end
		S.lastPoll = now
		-- un autre Player.rpp est devenu l'onglet actif (ex. celui de xchange) : on le suit
		local cur, curFn = reaper.EnumProjects(-1)
		if cur and cur ~= PlayerProj and isPlayerFile(curFn) then
			PlayerProj, PlayerFn = cur, curFn
			StageCurPlayer = PlayerProj
			S.songList = nil
			S.dirty = true
		elseif not valid(PlayerProj) then
			local p, fn = FindPlayer()
			if p then PlayerProj, PlayerFn = p, fn StageCurPlayer = p S.songList = nil S.dirty = true end
		end
		if S.target and not valid(S.target) then SetTarget(nil) end
		-- bouton Thème de la Main toolbar : script enregistré dans la liste des actions au besoin
		if not S.themeChecked then S.themeChecked = true StageEnsureScript("Stage-Theme.lua") StageEnsureBackgroundRun() end
		-- (05/12/2026) plus de bascule automatique vers / depuis Player : l'onglet affiché reste celui choisi
		if S.target ~= S.lsTarget then AutoLoadSet() S.dirty = true end
		-- onglets ouverts / fermés
		local sig = {}
		for _, t in ipairs(OpenTabs()) do sig[#sig + 1] = t.fn end
		sig = table.concat(sig, "|")
		-- onglet ouvert ou fermé hors de Stage (menu Fichier de REAPER…) : la liste des morceaux est refaite
		if sig ~= S.tabsList then S.tabsList = sig S.songList = nil end
		sig = sig .. (active() == PlayerProj and "#P" or "#X")
		if sig ~= S.tabsSig then S.tabsSig = sig S.dirty = true end
		if valid(S.target) then
			-- morceau modifié (régions, pistes…)
			local sc = reaper.GetProjectStateChangeCount(S.target)
			if sc ~= S.stateCount then
				if S.stateCount ~= -1 then S.dirty = true end
				S.stateCount = sc
			end
			-- liste des snapshots changée par la fenêtre Snapshots
			if L.snapKey and reaper.GetExtState(SnapWindow, L.snapKey) ~= S.snapSig then S.dirty = true end
		end
	end

	------------------------------------------------------------------------------- DESSIN
	local function drawText(txt, size, x, y, w, col)
		gfx.setfont(1, Theme.font, size)
		local tw = gfx.measurestr(txt)
		gfx.set(table.unpack(col or BestTextCol(WdwBgDefault)))
		gfx.x = w and (x + (w - tw) / 2) or x
		gfx.y = y
		gfx.drawstr(txt)
	end
	local function run(b)
		-- survol souris : seulement les éléments actifs (liste ouverte = seuls ses choix réagissent)
		b.IsHovered = (not L.dd or b.dd) and IsHovered(b) or false
		if (S.pend or S.delAsk or S.owConfirm or S.linkPick) and not b.modal then -- question en attente : seule sa fenêtre répond
			b.IsHovered = false
			b:draw()
			b.ClicStarted = false
			return
		end
		b:draw()
		if L.dd and not b.dd then return end -- liste ouverte : le reste de la fenêtre ne répond pas
		if b:Clicked() then
			b.action(b)
		end
	end
	-- BeatFollow (extension reaper_beatfollow.dll) : tempo du groupe, en Scène.
	-- L'extension publie BeatFollow/live = "tempo;état;lumière;écart;tempo REAPER;source"
	-- (état 0 arrêt, 1 pas de son, 2 recherche, 3 calé, 4 perdu ; lumière 2 = éclair sur le temps),
	-- BeatFollow/sources (liste du menu) et BeatFollow/levels (crêtes des sources, menu ouvert).
	-- CC signale sa présence (cc_alive : l'écoute tourne tant que la case est affichée) et son menu ouvert (cc_menu).
	local bfAliveT, bfMenuT, bfLvSig = 0, 0, nil
	S.bfLv = S.bfLv or {}
	local function DrawBFMeter(b)
		if b.bfLines then -- nom de la source, sur une ou deux lignes
			gfx.setfont(1, Theme.font, 26)
			local c = b.bfGrey and { 0.55, 0.55, 0.55 } or BestTextCol(b.BgColor)
			gfx.set(c[1], c[2], c[3], 1)
			local _, th = gfx.measurestr("Ag")
			local n = #b.bfLines
			local y = math.floor(b.y + (b.height - n * th - (n - 1) * 2) / 2)
			for i, t in ipairs(b.bfLines) do
				gfx.x, gfx.y = b.x + 14, y + (i - 1) * (th + 2)
				gfx.drawstr(t)
			end
		end
		local l = S.bfLv[b.bfId]
		local n = 0
		if l and l > 0 then n = math.max(0, math.min(6, math.floor((20 * math.log(l, 10) + 54) / 9 + 0.5))) end
		local bw, bh, sp = 6, 16, 3
		local x0 = b.x + b.width - 12 - 6 * (bw + sp)
		local y0 = math.floor(b.y + (b.height - bh) / 2)
		for k = 1, 6 do
			if l == nil or l < 0 then gfx.set(0.4, 0.4, 0.4, 0.5)
			elseif k <= n then if k <= 4 then gfx.set(0.24, 0.81, 0.42, 1) else gfx.set(0.89, 0.70, 0.25, 1) end
			else gfx.set(0.3, 0.3, 0.32, 1) end
			gfx.rect(x0 + (k - 1) * (bw + sp), y0, bw, bh, 1)
		end
	end
	-- case de plage BeatFollow : nom en grand, plage en dessous
	local function DrawBFCase(b)
		local c = BestTextCol(b.BgColor)
		gfx.setfont(1, Theme.font, 24)
		local w1, h1 = gfx.measurestr(b.bfCase[1])
		gfx.setfont(1, Theme.font, 17)
		local w2, h2 = gfx.measurestr(b.bfCase[2])
		local y = math.floor(b.y + (b.height - h1 - h2) / 2)
		gfx.setfont(1, Theme.font, 24)
		gfx.set(c[1], c[2], c[3], 1)
		gfx.x, gfx.y = math.floor(b.x + (b.width - w1) / 2), y
		gfx.drawstr(b.bfCase[1])
		gfx.setfont(1, Theme.font, 17)
		gfx.set(c[1], c[2], c[3], 0.75)
		gfx.x, gfx.y = math.floor(b.x + (b.width - w2) / 2), y + h1
		gfx.drawstr(b.bfCase[2])
	end
	local function DrawBeatFollow(b, light)
		local now = reaper.time_precise()
		if now - bfAliveT > 1 then
			bfAliveT = now
			reaper.SetExtState("BeatFollow", "cc_alive", string.format("%.3f", now), false)
		end
		local menu = S.dd and S.ddKind == "bf"
		if menu then
			if now - bfMenuT > 0.5 then
				bfMenuT = now
				reaper.SetExtState("BeatFollow", "cc_menu", string.format("%.3f", now), false)
			end
			-- vu-mètres : crête avec retombée douce
			local lv = reaper.GetExtState("BeatFollow", "levels")
			if lv ~= bfLvSig then
				bfLvSig = lv
				local seen = {}
				for id, v in lv:gmatch("([^\t\n]+)\t([%-%d%.]+)") do
					v = tonumber(v) or -1
					local old = S.bfLv[id]
					S.bfLv[id] = (v >= 0 and old and old > v) and old * 0.8 or v
					seen[id] = true
				end
				for id in pairs(S.bfLv) do if not seen[id] then S.bfLv[id] = nil end end
			end
			-- liste changée (micro branché, piste ajoutée…) : on la refait
			if reaper.GetExtState("BeatFollow", "sources") ~= S.bfSrcSig then S.dirty = true end
		end
		local live = reaper.GetExtState("BeatFollow", "live")
		if live == "" then return end -- extension absente : pas de case
		local t, st, li = live:match("^([%d%.%-]+);(%d);(%d)")
		t, st, li = tonumber(t) or 0, tonumber(st) or 0, tonumber(li) or 0
		-- couleurs du thème : écran = texte du thème teinté de son accent ; chiffres = fond du thème
		local C = Theme.C
		local lcd = Theme.mix(C.text, C.accent, 0.14)
		if menu then lcd = Theme.mix(lcd, C.accent, 0.25) end
		if st == 0 then lcd = Theme.mix(lcd, C.dim, 0.45) end -- à l'arrêt : écran plus grisé (plus de mot « oFF »)
		if S.concertMode then lcd = NIGHT.bg end -- mode concert (nuit) : comme les boutons
		b.label = ""
		b.BgColor = lcd
		run(b)
		local dig = S.concertMode and NIGHT.fg or C.bg
		local text, dimmed
		if st == 0 then text, dimmed = (t > 0) and tostring(math.floor(t + 0.5)) or "", true -- à l'arrêt : dernier tempo, atténué
		elseif st == 1 then text = nil
		elseif st == 2 then text, dimmed = (math.floor(now * 2) % 2 == 0) and "---" or "", true
		elseif st == 4 then text = "" -- perdu : rien (pas de tempo douteux), voyant ambre
		else text = tostring(math.floor(t + 0.5)) end
		-- petit « BPM » en haut à gauche
		gfx.setfont(1, Theme.font .. " Semibold", 11)
		gfx.set(dig[1], dig[2], dig[3], 0.65)
		gfx.x, gfx.y = b.x + 8, b.y + 4
		gfx.drawstr("BPM")
		if not text then -- pas de son : message court à la place des chiffres
			gfx.setfont(1, Theme.font .. " Semibold", 16)
			local m = "sans son"
			local tw, th = gfx.measurestr(m)
			gfx.set(dig[1], dig[2], dig[3], 1)
			gfx.x, gfx.y = b.x + (b.width - tw) / 2, b.y + (b.height - th) / 2 + 4
			gfx.drawstr(m)
		else
			-- 3 chiffres à 7 segments, en italique, calés à droite ; seuls les segments allumés sont dessinés
			local SEG = { ["0"] = "abcdef", ["1"] = "bc", ["2"] = "abged", ["3"] = "abgcd", ["4"] = "fgbc", ["5"] = "afgcd",
				["6"] = "afgedc", ["7"] = "abc", ["8"] = "abcdefg", ["9"] = "abcdfg", ["-"] = "g", ["o"] = "cdeg", ["F"] = "afge" }
			local DH = math.floor(b.height * 0.64 + 0.5) -- hauteur d'un chiffre
			local DW = math.floor(DH * 0.62 + 0.5)
			local TK = math.max(3, math.floor(DH * 0.15 + 0.5)) -- épaisseur des segments
			local GP = math.floor(DH * 0.2 + 0.5)                -- écart entre chiffres
			local SK, G = 0.06, 0.8                              -- inclinaison ; petit jour entre segments
			local x0 = b.x + b.width - 9 - 3 * DW - 2 * GP
			local y0 = math.floor(b.y + (b.height - DH) / 2) + 2
			text = string.rep(" ", math.max(0, 3 - #text)) .. text
			-- couleur pleine : une couleur transparente laissait des traits plus foncés là où les triangles se recouvrent
			local dc = dimmed and Theme.mix(b.BgColor, dig, 0.45) or dig
			gfx.set(dc[1], dc[2], dc[3], 1)
			local function poly(pts) -- hexagone convexe : triangles en éventail
				for k = 2, #pts - 1 do
					gfx.triangle(pts[1][1], pts[1][2], pts[k][1], pts[k][2], pts[k + 1][1], pts[k + 1][2])
				end
			end
			for i = 1, 3 do
				local ch = text:sub(i, i)
				local on = SEG[ch] or ""
				local x = x0 + (i - 1) * (DW + GP)
				local function P(px, py) return { px + (y0 + DH - py) * SK, py } end
				local m, h = y0 + DH / 2, TK / 2
				local function hs(yy) return { P(x + h + G, yy + h), P(x + TK + G, yy), P(x + DW - TK - G, yy), P(x + DW - h - G, yy + h), P(x + DW - TK - G, yy + TK), P(x + TK + G, yy + TK) } end
				local function vs(xx, ya, yb) return { P(xx + h, ya + G), P(xx + TK, ya + h + G), P(xx + TK, yb - h - G), P(xx + h, yb - G), P(xx, yb - h - G), P(xx, ya + h + G) } end
				local segs = { a = hs(y0), g = hs(m - h), d = hs(y0 + DH - TK),
					f = vs(x, y0 + h, m), b = vs(x + DW - TK, y0 + h, m), e = vs(x, m, y0 + DH - h), c = vs(x + DW - TK, m, y0 + DH - h) }
				for sg in on:gmatch(".") do poly(segs[sg]) end
			end
		end
		if light then -- voyant plein : couleur « ok » du thème si calé (plus vive sur le temps), ambre en recherche
			light.label = ""
			if st == 3 then light.BgColor = (li == 2) and Theme.mix(C.ok, C.white, 0.35) or C.ok
			elseif st == 0 then light.BgColor = C.dim
			else light.BgColor = C.amber end
			if S.concertMode then light.BgColor = Theme.mix(NIGHT.bg, light.BgColor, 0.55) end -- nuit : voyant tamisé
			run(light)
		end
	end
	-- liste déroulante dessinée par-dessus la fenêtre (même style que les autres boutons)
	local function DrawDropdown()
		local D = L.dd
		local top = D.y
		local bottom = math.min(gfx.h - 2, top + D.contentH)
		ScrollArea(S.ddScroll, top, bottom, D.contentH, D.x, D.x + D.w)
		local C = Theme.C
		gfx.set(0, 0, 0, 0.25) -- ombre
		gfx.rect(D.x + 3, top + 4, D.w, bottom - top, 1)
		local bg = C and C.panel2 or { 0.3, 0.3, 0.3 }
		gfx.set(bg[1], bg[2], bg[3], 1)
		gfx.rect(D.x, top, D.w, bottom - top, 1)
		local ln = C and C.line2 or { 0.5, 0.5, 0.5 }
		gfx.set(ln[1], ln[2], ln[3], 1)
		gfx.rect(D.x, top, D.w, bottom - top, 0)
		local sc = math.floor(S.ddScroll.scroll or 0)
		-- titres de section : petite police grise et filet, sans fond (Material Design)
		for _, t in ipairs(D.titles or {}) do
			local ty = top + 4 + t.baseY - sc
			if ty >= top and ty + 30 <= bottom then
				local mu = C and C.muted or { 0.7, 0.7, 0.7 }
				gfx.setfont(16, Theme.font, 19, string.byte("b"))
				gfx.set(mu[1], mu[2], mu[3], 1)
				gfx.x, gfx.y = D.x + 14, ty + 6
				gfx.drawstr(t.t)
				local lx = D.x + 14 + gfx.measurestr(t.t) + 10
				local l2 = C and C.line2 or { 0.5, 0.5, 0.5 }
				gfx.set(l2[1], l2[2], l2[3], 1)
				gfx.line(lx, ty + 16, D.x + D.w - 12, ty + 16)
			end
		end
		local tip -- bulle d'aide à afficher (survol prolongé d'une icône)
		for _, b in ipairs(D.btns) do
			b.y = top + 4 + b.baseY - sc
			if b.y >= top and b.y + b.height <= bottom then
				if b.baseLabel then
					local t = b.baseLabel .. ((b.proj and isPlaying(b.proj)) and "  ▶" or "")
					if b.fitW then t = FitText(t, b.fitW, b.fitFace, SONG_FS) end
					b.label = t
				end
				if b.kind == "tool" then b.offset = IsHovered(b) and 2 or 1 end
				run(b)
				if b.kind == "bfsrc" then DrawBFMeter(b) end
				if b.kind == "bfcase" then DrawBFCase(b) end
				-- icône à droite : pastille pleine = déjà chargé (onglet ouvert), anneau = à charger
				local cx, cy, r = b.x + b.width - 22, b.y + b.height / 2, 8
				if b.kind == "set" or b.kind == "tool" then r = 0 end
				local tc = BestTextCol(b.BgColor)
				if r == 0 then
					-- liste LiveSet : icône lien à droite (barrée si le set est déjà lié)
					-- set lié au morceau : signalé par son fond « sélectionné » (Material Design), sans coche
				elseif (b.canAdd or b.canClose) and D.icons then
					-- assez de place : icône d'avant (verte = charger en plus, orange = fermer l'onglet)
					local img = b.canClose and I.BarClose.Icon or I.BarNew.Icon
					local iw, ih = gfx.getimgdim(img)
					if iw > 0 then
						local sz = math.floor(b.height - 8)
						local ix, iy = b.x + b.width - sz - 4, b.y + 4
						local hov = gfx.mouse_x >= ix and gfx.mouse_x < ix + sz and gfx.mouse_y >= iy and gfx.mouse_y < iy + sz
						local fw = iw / 3
						gfx.blit(img, 1, 0, fw * ((hov and 2 or 1) - 1), 0, fw, ih, ix, iy, sz, sz)
						if hov then tip = { x = ix, y = iy, w = sz, h = sz, key = (b.canClose and "close" or "add") .. b.baseLabel,
							text = b.canClose and "Fermer ce morceau (son onglet)" or "Ouvrir en plus (nouvel onglet)" } end
					end
				elseif b.canAdd or b.canClose then
					-- pastille transparente au bout à droite, par-dessus le nom, de la taille de l'ancienne icône :
					-- verte = charger en plus (nouvel onglet), orange = fermer l'onglet du morceau
					local sz = math.floor(b.height - 8)
					local ix, iy = b.x + b.width - sz - 4, b.y + 4
					local hov = gfx.mouse_x >= ix and gfx.mouse_x < ix + sz and gfx.mouse_y >= iy and gfx.mouse_y < iy + sz
					local pc = b.canClose and { 0.96, 0.55, 0.13 } or { 0.49, 0.70, 0.26 }
					-- carré à peine teinté : le texte du titre se lit au travers (un peu plus marqué au survol)
					gfx.set(pc[1], pc[2], pc[3], hov and 0.4 or 0.24)
					local r = 8
					gfx.rect(ix + r, iy, sz - 2 * r, sz, 1)
					gfx.rect(ix, iy + r, r, sz - 2 * r, 1) gfx.rect(ix + sz - r, iy + r, r, sz - 2 * r, 1)
					for _, c in ipairs({ { ix + r, iy + r }, { ix + sz - r - 1, iy + r }, { ix + r, iy + sz - r - 1 }, { ix + sz - r - 1, iy + sz - r - 1 } }) do
						-- quarts de disque aux coins (un disque par coin, rogné par les rectangles déjà posés : pas de double teinte)
						for dy = -r, r - 1 do
							local dx = math.floor(math.sqrt(math.max(0, r * r - (dy + 0.5) ^ 2)))
							local yy = c[2] + dy
							local inside = (yy >= iy + r and yy < iy + sz - r)
							if not inside then
								local left = c[1] < ix + sz / 2
								if left then gfx.rect(c[1] - dx, yy, dx, 1, 1) else gfx.rect(c[1] + 1, yy, dx, 1, 1) end
							end
						end
					end
					gfx.a = 1
					if hov then tip = { x = ix, y = iy, w = sz, h = sz, key = (b.canClose and "close" or "add") .. b.baseLabel,
						text = b.canClose and "Fermer ce morceau (son onglet)" or "Ouvrir en plus (nouvel onglet)" } end
				elseif b.loaded and not b.noLoadedCheck then
					-- morceau chargé (onglet ouvert) : une coche ; à charger : rien
					gfx.set(tc[1], tc[2], tc[3], 1)
					local x0, y0 = math.floor(cx - 9), math.floor(cy)
					for d = -1, 1 do
						gfx.line(x0, y0 + d, x0 + 6, y0 + 6 + d, 1)
						gfx.line(x0 + 6, y0 + 6 + d, x0 + 18, y0 - 7 + d, 1)
					end
				end
			end
		end
		DrawScrollHint(S.ddScroll, top, bottom, D.contentH)
		-- bulle d'aide : après 0,5 s de survol, à gauche de l'icône
		if tip then
			if S.tipKey ~= tip.key then S.tipKey, S.tipT = tip.key, reaper.time_precise() end
			if reaper.time_precise() - S.tipT > 0.5 then
				local C = Theme.C
				gfx.setfont(1, Theme.font, 20)
				local tw, th = gfx.measurestr(tip.text)
				local bw, bh = tw + 20, th + 12
				local bx = math.max(4, tip.x - bw - 8)
				local by = tip.y + (tip.h - bh) / 2
				local bg = C and C.panel or { 0.15, 0.15, 0.15 }
				gfx.set(0, 0, 0, 0.3) gfx.rect(bx + 2, by + 3, bw, bh, 1)
				gfx.set(bg[1], bg[2], bg[3], 1) gfx.rect(bx, by, bw, bh, 1)
				local ln = C and C.line2 or { 0.5, 0.5, 0.5 }
				gfx.set(ln[1], ln[2], ln[3], 1) gfx.rect(bx, by, bw, bh, 0)
				local tc = BestTextCol(bg)
				gfx.set(tc[1], tc[2], tc[3], 1)
				gfx.x, gfx.y = bx + 10, by + 6
				gfx.drawstr(tip.text)
			end
		else
			S.tipKey = nil
		end
		-- toucher en dehors de la liste (et du titre) : on la referme
		-- (bouton lu aussi directement : après un glissé, gfx.mouse_cap peut rester en retard d'un appui)
		local down = (gfx.mouse_cap & 1) == 1
		-- (écran tactile : Windows ne signale pas toujours le doigt à cette lecture directe ; on garde les deux)
		if not down and reaper.JS_Mouse_GetState then down = (reaper.JS_Mouse_GetState(1) & 1) == 1 end
		local inside = gfx.mouse_x >= D.x and gfx.mouse_x < D.x + D.w and gfx.mouse_y >= top and gfx.mouse_y < bottom
		-- dans la barre de titre, seul le menu (qui la referme lui-même) compte ; le reste de la barre ferme la liste
		local onBarMenu = false
		if gfx.mouse_y < 0 then
			local bx, bw = Theme.barMenuRect()
			onBarMenu = bx and gfx.mouse_x >= bx and gfx.mouse_x < bx + bw
		end
		local onMenu = (L.menu and IsHovered(L.menu)) or (L.lsBtn and IsHovered(L.lsBtn)) or (L.bfBox and IsHovered(L.bfBox)) or onBarMenu
		-- simple toucher (appui puis relâcher sans bouger) : la liste se ferme au relâcher ;
		-- un glissé (fenêtre déplacée, redimensionnée, contenu qui défile) la laisse ouverte
		-- (mouvement mesuré à l'écran : un appui sur la barre de titre qui ne déplace pas la fenêtre est un clic)
		if down and not S.ddWas and not inside and not onMenu then
			local sx, sy = reaper.GetMousePosition()
			S.ddOut = { x = sx, y = sy }
		end
		if S.ddOut then
			local sx, sy = reaper.GetMousePosition()
			if Theme.resizing() or math.abs(sx - S.ddOut.x) > 8 or math.abs(sy - S.ddOut.y) > 8 then
				S.ddOut = nil -- c'est un glissé
			elseif not down then
				S.ddOut = nil
				S.dd = false S.dirty = true
			end
		end
		-- clic hors de CC (REAPER, autre fenêtre) : la fenêtre au premier plan change, la liste se ferme
		if S.dd and reaper.JS_Window_GetForeground then
			local fg = reaper.JS_Window_GetForeground()
			if S.ddFg0 == nil then S.ddFg0 = fg or false
			elseif fg and fg ~= S.ddFg0 then S.dd = false S.dirty = true end
		end
		if not S.dd then S.ddFg0 = nil end
		S.ddWas = down
	end

	-- flèches ▼ ▲ tracées ligne par ligne (identiques, en miroir)
	local function DrawArrow(b)
		local c = BestTextCol(b.BgColor)
		gfx.set(c[1], c[2], c[3], 1)
		local H = math.max(8, math.floor(b.height * 0.3))
		local Wd = 2 * math.floor(H * 0.9)
		local x0 = math.floor(b.x + (b.width - Wd) / 2 + 0.5)
		local y0 = math.floor(b.y + (b.height - H) / 2 + 0.5)
		for k = 0, H - 1 do
			local inset = math.floor(k * (Wd / 2) / H + 0.5)
			local yy = (b.arrow == "down") and (y0 + k) or (y0 + H - 1 - k)
			gfx.rect(x0 + inset, yy, Wd - 2 * inset, 1, 1)
		end
	end


	-- étoile pleine (Material « star »), ambre : morceau par défaut d'un set
	DrawStar = function(cx, cy, R, col)
		local pts = {}
		for k = 0, 9 do
			local a = -math.pi / 2 + k * math.pi / 5
			local r = (k % 2 == 0) and R or R * 0.42
			pts[#pts + 1] = { cx + r * math.cos(a), cy + r * math.sin(a) }
		end
		gfx.set(col[1], col[2], col[3], 1)
		for k = 1, 10 do
			local p1, p2 = pts[k], pts[k % 10 + 1]
			gfx.triangle(cx, cy, p1[1], p1[2], p2[1], p2[2])
		end
	end
	STAR_COL = { 0.94, 0.62, 0.15 }
	-- contenu d'un bouton de morceau lié : icône lien, nom, étoile si morceau par défaut
	function DrawSongChip(x, y, w, h, name, fg, isDef, lightText, fs)
		local img = lightText and I.LinkLight or I.LinkDark
		local isz = 22
		if img and img.W > 0 then
			gfx.a = 0.85
			gfx.blit(img.Icon, 1, 0, 0, 0, img.W, img.H, x + 12, math.floor(y + (h - isz) / 2), isz, math.floor(isz * img.H / img.W))
			gfx.a = 1
		end
		local tx = x + 12 + isz + 10
		local right = isDef and 40 or 12
		local t = FitText(name or "", math.max(10, x + w - right - tx), Theme.font, fs or 24)
		gfx.setfont(1, Theme.font, fs or 24)
		local _, th = gfx.measurestr("Ag")
		gfx.set(fg[1], fg[2], fg[3], 1)
		gfx.x, gfx.y = tx, math.floor(y + (h - th) / 2)
		gfx.drawstr(t)
		if isDef then DrawStar(x + w - 22, y + h / 2, 11, STAR_COL) end
	end
	-- POP-UP DU MORCEAU PAR DÉFAUT (liaison d'un morceau à un set qui en a déjà) : les morceaux liés, boutons
	-- de la taille du menu des morceaux ; étoile sur le morceau par défaut ; toucher un morceau : l'étoile
	-- y passe, puis (0,6 s) le lien est créé avec ce morceau par défaut ; toucher à côté : pas de lien
	DrawLinkPick = function()
		local lp = S.linkPick
		if not lp then return end
		local W = gfx.w
		local vy, vh = Theme.scrollY(), Theme.viewHeight()
		gfx.set(0, 0, 0, 0.45)
		gfx.rect(0, vy, W, vh, 1)
		local m = L.menu
		local bw = math.floor(math.min(W - 40, math.max(260, m and m.width or 300)))
		local bh = math.max(50, m and m.height or ICN)
		local P, G = 12, 8
		local n = #lp.list
		local pw, ph = bw + 2 * P, n * bh + (n - 1) * G + 2 * P
		local px, py = math.floor((W - pw) / 2), math.floor(vy + math.max(PAD, (vh - ph) / 2))
		local function fill(x0, y0, w0, h0, r0, c)
			gfx.set(c[1], c[2], c[3], 1)
			gfx.rect(x0 + r0, y0, w0 - 2 * r0, h0, 1)
			gfx.rect(x0, y0 + r0, w0, h0 - 2 * r0, 1)
			for _, q in ipairs({ { x0 + r0, y0 + r0 }, { x0 + w0 - r0 - 1, y0 + r0 }, { x0 + r0, y0 + h0 - r0 - 1 }, { x0 + w0 - r0 - 1, y0 + h0 - r0 - 1 } }) do
				gfx.circle(q[1], q[2], r0, 1, 1)
			end
		end
		local C = Theme.C
		local panel = C.panel2 or C.panel or WdwBgDefault
		fill(px, py, pw, ph, 12, panel)
		local bg = (m and m.BgDefault) or bleu_clair
		local fg = BestTextCol(bg)
		local light = (fg[1] + fg[2] + fg[3]) > 1.5
		local mx, my = gfx.mouse_x, gfx.mouse_y
		local down = (gfx.mouse_cap & 1) == 1
		local def = lp.sel or 1
		local hitI
		for i, name in ipairs(lp.list) do
			local x, y = px + P, py + P + (i - 1) * (bh + G)
			local hov = mx >= x and mx < x + bw and my >= y and my < y + bh
			if hov then hitI = i end
			local c = bg
			if lp.sel == i then c = Theme.mix(bg, { 1, 1, 1 }, 0.10)
			elseif hov then c = Theme.mix(bg, fg, down and 0.12 or 0.06) end
			fill(x, y, bw, bh, 6, c)
			local bc = Theme.mix(c, fg, 0.25)
			gfx.set(bc[1], bc[2], bc[3], 1)
			gfx.roundrect(x, y, bw - 1, bh - 1, 6, 1)
			DrawSongChip(x, y, bw, bh, name, fg, i == def, light, 24)
		end
		local inPanel = mx >= px and mx < px + pw and my >= py and my < py + ph
		if not lp.sel then
			if down and not lp.was then lp.press = { i = hitI, inPanel = inPanel } end
			if not down and lp.was and lp.press then
				if lp.press.i and lp.press.i == hitI then lp.sel, lp.t = hitI, reaper.time_precise()
				elseif not lp.press.inPanel and not inPanel then S.linkPick = nil end -- toucher à côté : pas de lien
				lp.press = nil
			end
		elseif reaper.time_precise() - lp.t >= 0.6 then
			S.linkPick = nil
			LinkSetToSong(lp.f, lp.title, lp.list[lp.sel])
		end
		lp.was = down
		S.dirty = S.dirty or S.linkPick == nil
	end

	local function DrawMain()
		local song = valid(S.target) and S.target or nil
		if S.concertMode and not song then -- mode concert (nuit) : fond très sombre
			gfx.set(NIGHT.page[1], NIGHT.page[2], NIGHT.page[3], 1)
			gfx.rect(0, 0, gfx.w, gfx.h, 1)
		end

		-- ligne du haut
		local bp = BpmProj()
		local rate = reaper.Master_GetPlayRate(bp)
		local name = song and projTitle(song) or "Morceaux"
		local playing = song and isPlaying(song)
		S.menuLabel = (playing and "▶ " or "") .. name
		if L.menu then
		L.menu.label = S.menuLabel .. "        " -- espaces : place pour le ▼ à droite
		local mw = L.menu.width
		L.menu:draw()
		if L.menu:Clicked() then L.menu.action(L.menu) end
		do -- ▼ à droite du titre
			local c = BestTextCol(L.menu.BgColor)
			gfx.set(c[1], c[2], c[3], 1)
			local H = 9
			local x0, y0 = math.floor(L.menu.x + mw - 32), math.floor(L.menu.y + (L.menu.height - H) / 2)
			for k = 0, H - 1 do gfx.rect(x0 + k, y0 + k, 2 * (H - k), 1, 1) end
		end
		end
		-- case bpm / vitesse : toucher = retour à x1, molette = vitesse ± 0.1
		if L.sceneTitleY then -- Scène : le set chargé, en titre (comme l'ancienne Liste des presets)
			local t = "Preset : " .. ((S.preset and S.preset ~= "") and S.preset or "Aucun")
			gfx.setfont(1, Theme.font, 40)
			local tw, th = gfx.measurestr(t)
			local tc = BestTextCol(WdwBgDefault)
			gfx.set(tc[1], tc[2], tc[3], 1)
			gfx.x, gfx.y = (gfx.w - tw) / 2, L.sceneTitleY + (ICN - th) / 2
			gfx.drawstr(t)
		end
		if L.rateBox then local real = math.floor(roundToStep(GrossBpm(bp), 5) * rate + 0.5)
			-- afficheur LCD, comme celui de BeatFollow en mode Player : tempo réel, et la vitesse si elle n'est pas x1
			StageDrawLCD(L.rateBox, real, false, StageRateText(rate), run)
		end
		if L.rateBox and gfx.mouse_wheel ~= 0 and IsHovered(L.rateBox) then -- molette : vitesse ± 0.1
			local st = gfx.mouse_wheel > 0 and 0.1 or -0.1
			gfx.mouse_wheel = 0
			StepRate(st)
		end
		for _, b in ipairs(L.rate) do
			run(b)
			if b.arrow then DrawArrow(b) end
		end
		if L.bfBox then DrawBeatFollow(L.bfBox, L.bfLight) end
		if L.swap then -- va-et-vient (enfoncé en vue Régions)
			-- l'icône montre où mène l'appui : Player depuis les régions, boussole depuis les presets
			local inRegions = valid(S.target) and not S.presetView
			L.swap.label.Icon = inRegions and I.Player.Icon or I.Regions.Icon
			L.swap.offset = IsHovered(L.swap) and 2 or 1
			run(L.swap)
		end
		if L.eye then -- œil (ouvert = pistes visibles) et sauvegarde rapide
			L.eye.offset = TracksShown(valid(S.target) and S.target or active()) and 1 or 2
			run(L.eye)
			L.qsave.offset = IsHovered(L.qsave) and 2 or 1
			run(L.qsave)
		end
		if L.libBtn then -- bibliothèque / concerts : enfoncés quand leur aile est ouverte
			L.libBtn.toggle = S.libOpen and true or false
			run(L.libBtn)
		end
		if L.meterRow and not S.concertMode then
			-- (05/12/2026) Préparation : vumètre de sortie de Player, façon REAPER (maquette validée) :
			-- [−] [barre graduée -60..0 dB : bleu, orange à partir de -12, rouge au-delà de -3] [crête] [+]
			-- − / + : volume du preset actif par pas de 1,5 dB (comme en concert, CmGain) ; point rouge du
			-- preset actif (à la place du crayon) = enregistrer ; toucher ailleurs = volume d'avant
			local r = L.meterRow
			local now = reaper.time_precise()
			local d = PlayerLevel()
			if not S.pkHold or d > S.pkHold or now - (S.pkHoldT or 0) > 2 then S.pkHold, S.pkHoldT = d, now end
			local BS, GP = r.h, 10 -- boutons carrés (hauteur de la rangée), écart
			L.pmMinus = L.pmMinus or createButton(0, 0, BS, BS, "−", bleu_clair, ButTxtCol, 30, FlagHVCent,
				function() CmGain(-1.5, 1) end)
			L.pmPlus = L.pmPlus or createButton(0, 0, BS, BS, "+", bleu_clair, ButTxtCol, 30, FlagHVCent,
				function() CmGain(1.5, 2) end)
			L.pmMinus.x, L.pmMinus.y, L.pmMinus.width, L.pmMinus.height = r.x, r.y, BS, BS
			L.pmPlus.x, L.pmPlus.y, L.pmPlus.width, L.pmPlus.height = r.x + r.w - BS, r.y, BS, BS
			L.pmMinus.tip, L.pmPlus.tip = "Volume du preset : −1,5 dB", "Volume du preset : +1,5 dB"
			local x0 = r.x + BS + GP
			local x1 = r.x + r.w - BS - GP -- (zone de valeur retirée : le vumètre va jusqu'au +)
			local w0, y0, h0 = x1 - x0, r.y, r.h
			if w0 > 60 then
				local function px(db) return x0 + math.floor((math.max(-60, math.min(0, db)) + 60) / 60 * w0 + 0.5) end
				local function rr(x, y, w, h, rad) -- rectangle plein à coins arrondis
					if w <= 0 then return end
					rad = math.max(0, math.min(rad, math.floor(w / 2), math.floor(h / 2)))
					if rad > 0 then
						gfx.circle(x + rad, y + rad, rad, 1, 1) gfx.circle(x + w - rad - 1, y + rad, rad, 1, 1)
						gfx.circle(x + rad, y + h - rad - 1, rad, 1, 1) gfx.circle(x + w - rad - 1, y + h - rad - 1, rad, 1, 1)
					end
					gfx.rect(x + rad, y, w - 2 * rad, h, 1)
					gfx.rect(x, y + rad, w, h - 2 * rad, 1)
				end
				local rail = Theme.mix(WdwBgDefault, { 1, 1, 1 }, 0.08)
				gfx.set(rail[1], rail[2], rail[3], 1)
				rr(x0, y0, w0, h0, 6)
				local gainView = S.cmGainT and now - S.cmGainT < 1 and S.cmGainSet == S.preset -- (1 s en Préparation)
				if gainView then
					-- (05/12/2026) 1 s après − / + : le réglage, centré sur 0 (±12 dB), comme le preset en mode
					-- concert : vers la droite en orange (plus fort), vers la gauche en bleu, valeur au bout
					local g = S.cmGain or 0
					local xc = x0 + math.floor(w0 / 2)
					local xg = xc + math.floor(math.max(-12, math.min(12, g)) / 12 * (w0 / 2) + 0.5)
					local col = g >= 0 and { 0.95, 0.60, 0.17 } or { 0.36, 0.56, 0.78 }
					gfx.set(col[1], col[2], col[3], 1)
					if xg > xc then gfx.rect(xc, y0, xg - xc, h0, 1) elseif xg < xc then gfx.rect(xg, y0, xc - xg, h0, 1) end
					local mid = BestTextCol(WdwBgDefault)
					gfx.set(mid[1], mid[2], mid[3], 1)
					gfx.rect(xc - 1, y0, 2, h0, 1)
					gfx.setfont(1, Theme.font, 18)
					local txt = (g > 0 and "+" or (g < 0 and "−" or "")) .. string.format("%.1f", math.abs(g)) .. " dB"
					local tw, th = gfx.measurestr(txt)
					local tx = g >= 0 and (xg + 10) or (xg - 10 - tw)
					tx = math.max(x0 + 4, math.min(x1 - tw - 4, tx))
					gfx.set(col[1], col[2], col[3], 1)
					gfx.x, gfx.y = tx, y0 + (h0 - th) / 2
					gfx.drawstr(txt)
					gfx.setfont(1, Theme.font, 12)
					local gc = Theme.mix(WdwBgDefault, { 1, 1, 1 }, 0.45)
					gfx.set(gc[1], gc[2], gc[3], 1)
					local lw, lh = gfx.measurestr("+12")
					gfx.x, gfx.y = x0 + 6, y0 + h0 - lh - 2 gfx.drawstr("-12")
					gfx.x, gfx.y = x1 - lw - 6, y0 + h0 - lh - 2 gfx.drawstr("+12")
				else
				-- partie remplie, par zones (comme le vumètre de REAPER)
				local xe = px(d)
				local zones = { { -60, -12, { 0.36, 0.56, 0.78 } }, { -12, -3, { 0.95, 0.60, 0.17 } }, { -3, 0, { 0.89, 0.27, 0.24 } } }
				for _, z in ipairs(zones) do
					local a, b = px(z[1]), math.min(px(z[2]), xe)
					if b > a then
						gfx.set(z[3][1], z[3][2], z[3][3], 1)
						if a == x0 then rr(a, y0, b - a, h0, 6) else gfx.rect(a, y0, b - a, h0, 1) end
					end
				end
				-- crête maintenue 2 s : trait blanc
				if S.pkHold > -60 then
					gfx.set(1, 1, 1, 0.85)
					gfx.rect(math.min(px(S.pkHold), x1 - 2), y0, 2, h0, 1)
				end
				-- graduations tous les 6 dB, avec leur valeur (sombre sur la partie remplie, grise ailleurs)
				gfx.setfont(1, Theme.font, 13)
				local dark, grey = { 0.06, 0.07, 0.10 }, Theme.mix(WdwBgDefault, { 1, 1, 1 }, 0.45)
				for db = -54, -6, 6 do
					local x = px(db)
					local c = (x <= xe) and dark or grey
					gfx.set(c[1], c[2], c[3], 1)
					gfx.line(x, y0, x, y0 + 8) gfx.line(x, y0 + h0 - 9, x, y0 + h0 - 1)
					local t = tostring(db)
					local tw, th = gfx.measurestr(t)
					if x - tw / 2 > x0 + 2 and x + tw / 2 < x1 - 2 then
						gfx.x, gfx.y = x - tw / 2, y0 + (h0 - th) / 2
						gfx.drawstr(t)
					end
				end
				end -- (fin du vumètre ; plus de zone de valeur à droite)
			end
			-- toucher ailleurs que sur − / + et sur le preset actif : le volume revient à sa valeur d'avant
			local down = (gfx.mouse_cap & 1) == 1
			if down and not S.pmDownWas and CmGainDirty() then
				local mx, my = gfx.mouse_x, gfx.mouse_y
				local function inb(b) return b and mx >= b.x and mx < b.x + b.width and my >= b.y and my < b.y + b.height end
				-- (05/12/2026) toucher le preset actif = l'enregistrer (voir son action) : pas d'annulation
				local onActive = false
				for _, b in ipairs(L.presets or {}) do
					if b.label == S.preset and inb(b) then onActive = true end
				end
				if not onActive and not (inb(L.pmMinus) or inb(L.pmPlus)) then CmGainRevert() S.dirty = true end
			end
			S.pmDownWas = down
			run(L.pmMinus)
			run(L.pmPlus)
		end
		if L.cpBtn then
			local cb = L.cpBtn
			if cb.floppy then -- bouton « enregistrer la setlist » : clignote après le toucher, puis le ▶ revient
				local col = PRESET_CUR
				if S.cpFlash then
					local e = reaper.time_precise() - S.cpFlash
					if e < 0.8 then
						if math.floor(e / 0.1) % 2 == 1 then col = { math.min(1, col[1] + 0.3), math.min(1, col[2] + 0.3), math.min(1, col[3] + 0.3) } end
					else S.cpFlash = nil S.dirty, S.pdRelayout = true, true end
				end
				cb.BgColor, cb.BgDefault = col, col
			end
			cb.offset = IsHovered(cb) and 2 or 1
			run(cb)
			if cb.floppy then -- disquette rouge à gauche
				local s0, bx = 28, cb.x + 10
				local by = math.floor(cb.y + (cb.height - s0) / 2)
				gfx.set(0.80, 0.27, 0.24, 1)
				local r = 6
				gfx.circle(bx + r, by + r, r, 1, 1) gfx.circle(bx + s0 - r - 1, by + r, r, 1, 1)
				gfx.circle(bx + r, by + s0 - r - 1, r, 1, 1) gfx.circle(bx + s0 - r - 1, by + s0 - r - 1, r, 1, 1)
				gfx.rect(bx + r, by, s0 - 2 * r, s0, 1) gfx.rect(bx, by + r, s0, s0 - 2 * r, 1)
				-- dessin de la disquette (blanc) : contour, volet en haut, étiquette en bas
				local fx, fy, fs = bx + 6, by + 6, s0 - 12
				gfx.set(1, 1, 1, 1)
				gfx.rect(fx, fy, fs, fs, 0)
				gfx.rect(fx + 1, fy + 1, fs - 2, 2, 1)
				gfx.rect(fx + 4, fy + 1, fs - 8, 5, 1)
				gfx.rect(fx + 3, fy + fs - 7, fs - 6, 5, 1)
			end
		end
		if L.conBtn then
			L.conBtn.toggle = S.conOpen and true or false
			run(L.conBtn)
		end
		if L.cmBack then
			L.cmBack.offset = IsHovered(L.cmBack) and 2 or 1
			run(L.cmBack)
		end
		if L.cmReg then -- boussole (bande d'analyse) : allumée quand la bande est ouverte
			local b, on = L.cmReg, S.cmA.open
			b.BgColor = on and (NIGHT.sel or ButHighlight) or (NIGHT.bg or b.BgDefault)
			b.offset = IsHovered(b) and 2 or 1
			run(b)
			local cx, cy = b.x + b.width / 2, b.y + b.height / 2
			local r = math.floor(math.min(b.width, b.height) * 0.27)
			local fg = (on and NIGHT.selTx or NIGHT.fg) or ButTxtCol
			gfx.set(fg[1], fg[2], fg[3], 1)
			for i = 0, 2 do gfx.circle(cx, cy, r - i, 0, 1) end
			local n, wN = r * 0.78, r * 0.26
			-- aiguille : moitié nord pleine, moitié sud en creux
			gfx.triangle(cx, cy - n, cx - wN, cy, cx + wN, cy)
			gfx.set(fg[1], fg[2], fg[3], 0.45)
			gfx.triangle(cx, cy + n, cx - wN, cy, cx + wN, cy)
			gfx.set(fg[1], fg[2], fg[3], 1)
			gfx.circle(cx, cy, math.max(2, wN * 0.45), 1, 1)
		end
		for _, b in ipairs(L.cmSongs or {}) do -- bande d'analyse : morceaux du set (lien, nom, étoile du défaut)
			local cur = b.songPath == S.cmA.path
			b.BgColor = cur and (NIGHT.sel or ButHighlight) or (NIGHT.bg or b.BgDefault)
			b.offset = IsHovered(b) and 2 or 1
			run(b)
			local fg = (cur and NIGHT.selTx or NIGHT.fg) or ButTxtCol
			DrawSongChip(b.x, b.y, b.width, b.height, b.songName, fg, b.isDefault, (fg[1] + fg[2] + fg[3]) > 1.5, 22)
		end
		for _, b in ipairs({ L.cmCnt, L.cmPlay }) do -- bande d'analyse : décompte, ▶/■ (enfoncés quand actifs)
			local aP = CmAProj()
			if b == L.cmCnt then -- décompte : allumé quand actif, sombre sinon
				b.toggle = S.decompte and true or false
			else
				b.offset = (aP and isPlaying(aP)) and 3 or (IsHovered(b) and 2 or 1)
			end
			run(b)
		end
		if L.cmTheme then
			L.cmTheme.offset = IsHovered(L.cmTheme) and 2 or 1
			run(L.cmTheme)
		end
		if S.titleHit then S.titleHit.on = false end -- (redéfinie plus bas si la case est affichée)
		if L.titleX then -- nom du concert (avec * si la grille a changé depuis)
			local t = (S.concert and S.concert ~= "") and S.concert or (S.concertMode and "" or "Sans setlist")
			if not S.concertMode and GridDirty() and S.concert and S.concert ~= "" then t = t .. " *" end
			local x0, x1 = L.titleX[1], L.titleX[2]
			-- centré dans la fenêtre : zone symétrique autour du milieu
			local W = gfx.w
			local half = math.min(W / 2 - x0, x1 - W / 2)
			if half > 20 then x0, x1 = math.floor(W / 2 - half), math.floor(W / 2 + half) end
			local ci = (not S.concertMode) and ConcertIndex(S.concert)
			local ren = S.ren and S.ren.kind == "concert" and S.ren.where == "title"
			if S.concertMode then
				if x1 - x0 > 40 then WingText(t, x0, L.titleY, x1 - x0, ICN, BestTextCol(WdwBgDefault), 32, true) end
			elseif x1 - x0 > 60 then
				-- préparation : case Material « Concert » centrée ; la toucher = renommer le concert en cours
				gfx.setfont(1, Theme.font, 26)
				local fw = math.max(240, math.min(x1 - x0, gfx.measurestr(ren and S.ren.text or t) + 80))
				if ren and S.ren.fw then fw = math.max(fw, S.ren.fw) end
				fw = math.min(fw, x1 - x0)
				local fx, fy, fh = math.floor(W / 2 - fw / 2), L.titleY + 2, ICN - 4
				if ren then
					S.ren.fw = fw
					local zb = { x = fx, y = fy, width = fw, height = fh, BgDefault = WdwBgDefault, md = "Setlist" }
					DrawRenField(zb)
					S.ren.zone = zb
				else
					S.titleHit = S.titleHit or {}
					local th = S.titleHit
					th.x, th.y, th.width, th.height, th.on = fx, fy, fw, fh, true
					local dragging = false
					local free = ci and not (S.g and S.g.on) and not S.ren and not S.pend and not S.delAsk and not S.linkPick and not L.dd
					local hov = free and IsHovered(th)
					MdField(fx, fy, fw, fh, nil, false, false, hov)
					local tc = (ci and not dragging) and (Theme.C.text or {0.9, 0.9, 0.9}) or Theme.mix(WdwBgDefault, Theme.C.text or {1, 1, 1}, 0.45)
					WingText(t, fx + 10, fy, fw - 20, fh, tc, 26, true)
					if free and IsClicked(th) then
						ConcertRename(ci)
						if S.ren then S.ren.where = "title" end
					end
				end
			end
		end
		if L.sceneCnt then -- Scène : décompte (enfoncé pendant la lecture) ; dessiné même sans métronome (28/11/2026)
			L.sceneCnt.offset = isPlaying(PlayerProj) and 3 or (IsHovered(L.sceneCnt) and 2 or 1)
			run(L.sceneCnt)
		end
		if L.panic then -- remise à zéro rapide
			L.panic.offset = IsHovered(L.panic) and 2 or 1
			run(L.panic)
		end
		if L.lsBtn then -- menu LiveSet (icône enfoncée quand la liste est ouverte)
			L.lsBtn.toggle = (S.dd and S.ddKind == "link") and true or false
			run(L.lsBtn)
		end
		if L.l2 then
			L.l2.BgColor = S.showLane2 and ButHighlight or L.l2.BgDefault
			run(L.l2)
		end
		if song and L.timeBtn then
			local s0, s1 = reaper.GetSet_LoopTimeRange2(song, false, false, 0, 0, false)
			L.timeBtn.SelMode = s0 ~= s1 or L.timeBtn.SelMode
			L.timeBtn.BgColor = L.timeBtn.SelMode and ButHighlight or L.timeBtn.BgDefault
			run(L.timeBtn)
			for _, b in ipairs(L.nav) do run(b) end
			local pos = curPos(song)
			local beats, measures = reaper.TimeMap2_timeToBeats(song, pos)
			local tb = L.timeBtn
			gfx.set(table.unpack(BestTextCol(tb.BgColor)))
			gfx.setfont(1, Theme.font, 26)
			local m = string.format("%d.%d", measures + 1, math.floor(beats) + 1)
			local w1, h1 = gfx.measurestr(m)
			gfx.setfont(1, Theme.font, 17)
			local t = string.format("%02d:%02d", math.floor(pos / 60), math.floor(pos % 60))
			local w2, h2 = gfx.measurestr(t)
			local ty = tb.y + (tb.height - h1 - h2) / 2
			gfx.setfont(1, Theme.font, 26)
			gfx.x, gfx.y = tb.x + (tb.width - w1) / 2, ty
			gfx.drawstr(m)
			gfx.setfont(1, Theme.font, 17)
			gfx.x, gfx.y = tb.x + (tb.width - w2) / 2, ty + h1
			gfx.drawstr(t)
		end

		-- frise
		-- (03/12/2026) aussi en mode concert, bande d'analyse ouverte : frise du morceau chargé, même fonctionnement
		local fs = song or CmAProj()
		local C0 = Theme.C
		if fs and not song and NIGHT.C then Theme.C = NIGHT.C end
		if fs and L.RegObj and L.len and L.len > 0 then
			local song = fs
			local R = L.RegObj
			local pos = curPos(song)
			-- time selection
			local s0, s1 = reaper.GetSet_LoopTimeRange2(song, false, false, 0, 0, false)
			if s0 ~= s1 then
				local x1 = R.x + R.width / L.len * s0
				local x2 = R.x + R.width / L.len * s1
				gfx.set(gris[1], gris[2], gris[3], 1)
				gfx.rect(x1, R.y - 10, x2 - x1, 4, 1)
				gfx.blit(I.TSelLeft.Icon, 1, 0, 0, 0, I.TSelLeft.W, I.TSelLeft.H, x1, R.y - 10)
				gfx.blit(I.TSelRight.Icon, 1, 0, 0, 0, I.TSelRight.W, I.TSelRight.H, x2 - I.TSelRight.W, R.y - 10)
			end
			-- tuiles (glisser le doigt sur plusieurs tuiles = time selection)
			local drag = (not L.dd) and DraggedBox(R)
			local first, last
			for i, b in ipairs(L.regions) do
				b.isCurrent = pos >= b.rpos and pos < b.rend
				run(b)
				if drag then
					if b.x < drag.start then first = i end
					if first and not last and drag.finish < b.x + b.width then last = i end
				end
			end
			if first then
				last = last or #L.regions
				local a, z = L.regionList[first].pos, L.regionList[last].endpos
				reaper.GetSet_LoopTimeRange2(song, true, false, a, z, false)
				reaper.SetEditCurPos2(song, a, false, false)
			end
			for _, b in ipairs(L.lane2) do
				b.isCurrent = pos >= b.rpos and pos < b.rend
				run(b)
				if b.isCurrent then
					gfx.set(ButHighlight[1], ButHighlight[2], ButHighlight[3], 1)
					gfx.roundrect(b.x, b.y, b.width, b.height, 6, 1)
					gfx.roundrect(b.x + 1, b.y + 1, b.width - 2, b.height - 2, 5, 1)
				end
			end
			-- curseur de lecture
			local px = R.x + R.width / L.len * pos
			local yEnd = R.lane2Bottom or (R.y + R.height)
			local lc = ButTxtCol
			for _, b in ipairs(L.regions) do
				if px >= b.x and px <= b.x + b.width then lc = BestTextCol(b.BgColor) break end
			end
			gfx.set(table.unpack(lc))
			for i = -2, 0 do gfx.line(px + i, R.y, px + i, yEnd) end
			Theme.C = C0
		elseif song and L.emptySong then
			drawText("Morceau vide (aucun item)", 26, 0, L.emptySong.y + 18, gfx.w)
		end
		-- mode concert : frise du morceau lié au set actif (affichage seul)
		if S.concertMode and L.cmFrise then -- (dessinée avec le thème assombri, comme le reste de l'écran)
			local C0 = Theme.C
			Theme.C = NIGHT.C or C0
			for _, b in ipairs(L.cmFrise) do run(b) end
			Theme.C = C0
		end

		Theme.C = C0
		-- musiciens (toucher / glisser : voir MusicGesture ; mêmes gestes en Régions et en mode concert)
		local preview = #L.musicians > 0 and MusicGesture(L.musicians, SetMute, L.dd or S.pend or S.delAsk or S.owConfirm or S.linkPick) or nil
		for _, b in ipairs(L.musicians) do
			b.isMuted = reaper.GetMediaTrackInfo_Value(b.track, "B_MUTE") == 1
			local m = b.isMuted
			if preview then m = preview[b.track] end
			b:setColor(m and (b.offCol or MusicOff) or b.BgDefault)
			run(b)
		end
		for _, b in ipairs(L.musicTools) do b.offset = IsHovered(b) and 2 or 1 run(b) end

		-- snapshots
		if valid(L.snapProj) and #L.snaps > 0 then
			local cur = tonumber(reaper.GetExtState(SnapWindow, "CurrSnap" .. (reaper.GetProjectName(L.snapProj) or "")))
			for i, b in ipairs(L.snaps) do
				b.BgColor = (cur == i) and ButHighlight or b.BgDefault
				run(b)
			end
		end

		-- presets
		for _, b in ipairs(L.ptools) do
			b.offset = IsHovered(b) and 2 or 1
			run(b)
			if b.glyph then LiveSet.DrawGlyph(b, b.glyph) end
		end
		if L.lsRow then -- morceau choisi : rangée unique du set
			run(L.lsRow.icon)
			LiveSet.DrawKeys(L.lsRow.icon, L.lsRow.barred)
			if L.lsRow.main then run(L.lsRow.main) end
		end
		local track = reaper.GetTrack(PlayerProj, 0)
		local items = track and reaper.CountTrackMediaItems(track) or 0
		local pPlaying = isPlaying(PlayerProj)
		-- AILES (29/11/2026) : bibliothèque à gauche, concerts à droite ; elles élargissent la fenêtre
		-- (glissement de 0,45 s ; seulement en préparation, sans morceau)
		do
			local now = reaper.time_precise()
			local dt = math.min(0.1, now - (S.wingT or now))
			S.wingT = now
			-- (vue Presets : aussi quand un morceau est choisi mais que CC montre les presets)
			local prep = not (valid(S.target) and not S.presetView) and not S.concertMode
			local function step(p, open)
				local t = open and 1 or 0
				if p < t then return math.min(t, p + dt / 0.45) elseif p > t then return math.max(t, p - dt / 0.45) end
				return p
			end
			S.libP = step(S.libP or 0, prep and S.libOpen)
			S.conP = step(S.conP or 0, prep and S.conOpen)
			-- mode concert : ailes retirées d'un coup (pas de glissement pendant le passage en plein écran)
			if S.concertMode then S.libP, S.conP = 0, 0 end
			local function ease(p) return p < 0.5 and 2 * p * p or 1 - (-2 * p + 2) ^ 2 / 2 end
			-- la fenêtre prend sa largeur d'un coup (au début de l'ouverture, à la fin de la fermeture) :
			-- l'aile glisse ensuite DANS la fenêtre (DrawWings), sans la déplacer à chaque image
			S.libE, S.conE = ease(S.libP), ease(S.conP)
			local grip = S.g and (S.g.src == "gripL" or S.g.src == "gripR")
			if S.concertMode then
				-- mode concert : plus d'ailes du tout ; la fenêtre ne bouge pas ici (le plein écran la place).
				-- (au passage en plein écran, c'est ConcertFullscreen qui les retire, APRÈS avoir noté la
				-- fenêtre de préparation : sinon elle serait notée avec la largeur des ailes, et grandirait)
				if S.fsState then Theme.setInsets(0, 0, true, true) end
			elseif grip then
				-- poignée : la frontière aile / milieu se déplace, la fenêtre reste où elle est
				Theme.setInsets(S.libP > 0 and S.libW or Theme.insets(), S.conP > 0 and S.conW or select(2, Theme.insets()), true, true)
			elseif Theme.colorKey() then
				-- couleur-clé : la fenêtre garde la place des deux ailes en permanence (transparente quand elles
				-- sont fermées) ; ouvrir / fermer ne change plus sa taille : ni éclair ni tremblement
				-- bord gauche de la bibliothèque saisi : la fenêtre prend d'un coup toute la place possible à
				-- gauche (transparente) et ne bouge plus pendant le geste (sinon elle tremble) ; elle reprend
				-- la largeur exacte au lâcher
				local edge = S.g and S.g.src == "edgeL"
				Theme.setInsets(edge and math.max(S.libW, 1200) or S.libW, S.conW, true)
			else
				Theme.setInsets(S.libP > 0 and S.libW or 0, S.conP > 0 and S.conW or 0)
			end
		end
		local IL, IR = Theme.insets()
		local libFull = IL > 0 and IL >= S.libW and S.libP >= 1
		local conFull = IR > 0 and IR >= S.conW and S.conP >= 1
		local BAR = Theme.barH
		local mx, my = gfx.mouse_x, gfx.mouse_y
		local wy = my - Theme.scrollY() + BAR -- y de la souris dans la fenêtre entière
		local libLay, libH = LibLayout(S.libW)
		local conLay, conH = ConLayout(S.conW)
		local winH = Theme.viewHeight() + BAR
		S.libScroll = math.max(0, math.min(S.libScroll or 0, libH - winH))
		S.conScroll = math.max(0, math.min(S.conScroll or 0, conH - winH))
		local function inLib() return libFull and mx < 0 and mx >= -S.libW end
		local function inCon() return conFull and mx >= gfx.w and mx < gfx.w + IR end
		local function libLocal() return mx + S.libW, wy + S.libScroll end
		local function conLocal() return mx - gfx.w, wy + S.conScroll end
		local function hitIn(lay, lx, ly)
			for _, r in ipairs(lay) do
				if lx >= r.x and lx < r.x + r.w and ly >= r.y and ly < r.y + r.h then return r end
			end
		end
		-- survol d'un titre de groupe de la bibliothèque : ligne éclaircie et curseur « main » (il se glisse)
		do
			local hv
			if inLib() and not (S.g and S.g.on) then
				local lx, ly = libLocal()
				local r = hitIn(libLay, lx, ly)
				if r and r.kind == "hdr" then hv = r.key end
			end
			if hv then gfx.setcursor(32649)
			elseif S.libHdrHover and not S.gripHover then gfx.setcursor(0) end
			if hv ~= S.libHdrHover then S.libHdrHover = hv end
		end
		local function overGrid()
			local z = L.gridZone
			return z and mx >= 0 and mx < gfx.w and my >= z.y and my < z.y + z.height
		end
		-- GESTES (29/11/2026) :
		--   bibliothèque : glisser vertical = défiler ; glisser horizontal d'un preset = le poser dans la grille
		--     (le preset lui-même : rien n'est copié ; un générique se copie seulement s'il est enregistré)
		--     toucher un titre = replier ; toucher un preset = l'écouter
		--   (dans chacune des trois zones, glisser un bouton change son ordre ; bibliothèque : dans sa section,
		--    en le saisissant par un glisser horizontal)
		--   grille : glisser un preset vers la bibliothèque = le retirer ; dans la grille = nouvel ordre ;
		--     glisser depuis un vide = saisir toute la grille -> déposée dans les concerts :
		--     entre deux concerts = nouveau concert, au milieu d'un concert = l'écraser (après confirmation)
		--   concerts : glisser vertical = défiler ; glisser horizontal = saisir un concert
		--     -> sur la grille : la grille prend ce concert (aperçu pendant le survol) ; dans la liste : nouvel ordre ;
		--     toucher = sélectionner (▶ = mode concert)
		--   poignées (bord intérieur des ailes ouvertes) : largeur
		do
			if S.pdClear then -- le relâcher a été bloqué à l'image précédente : les clics redeviennent possibles
				if DraggedThing == S.pdClear then DraggedThing = nil end
				S.pdClear = nil
			end
			local down = (gfx.mouse_cap & 1) == 1
			local now = reaper.time_precise()
			local g = S.g
			if Theme.resizing() then -- redimensionnement par un bord : pas de glisser en même temps
				if g then S.g, g, Theme.noTouchScroll, S.dirty = nil, nil, false, true end
				down = false
			end
			-- mode liaison : un appui ailleurs que sur un set (ou sur l'icône lien elle-même) l'annule
			if S.linkArm and down and not S.armWas then
				local onSet = false
				local irx, _, irw = Theme.iconRect()
				if irx and wy < BAR and mx >= irx and mx < irx + irw then onSet = true end -- (l'icône : elle bascule)
				for _, b in ipairs(L.presets or {}) do
					if mx >= b.x and mx < b.x + b.width and my >= b.y and my < b.y + b.height then onSet = true break end
				end
				if not onSet and inLib() and wy >= BAR then
					local r = hitIn(libLay, libLocal())
					if r and r.kind == "item" then onSet = true end
				end
				if not onSet then S.linkArm = false S.dirty = true end
			end
			S.armWas = down
			local busy = L.dd or S.ren or Egal.IsRunning() or S.pend or S.delAsk or S.owConfirm or S.linkPick or (valid(S.target) and not S.presetView)
			if gfx.mouse_wheel ~= 0 and (inLib() or inCon()) then -- molette sur une aile : une rangée par cran
				local d = (gfx.mouse_wheel > 0 and -1 or 1) * (ROWH + 6)
				if inLib() then S.libScroll = S.libScroll + d S.libV = 0 else S.conScroll = S.conScroll + d S.conV = 0 end
				gfx.mouse_wheel = 0
			end
			if down and not S.gWas and not g and not busy then
				g = { x0 = mx, y0 = my, t0 = now }
				if wy < BAR and (inLib() or inCon()) then
					-- barre du haut au-dessus d'une aile : elle déplace la fenêtre (Theme), rien d'autre
				elseif inLib() then
					local lx, ly = libLocal()
					if lx >= S.libW - GRIPW then g.src, g.w0, g.sx0, g.cc0 = "gripL", S.libW, reaper.GetMousePosition(), gfx.w
					elseif lx < EDGEW then g.src, g.w0, g.sx0 = "edgeL", S.libW, reaper.GetMousePosition() -- bord gauche
					else
						g.lx0, g.ly0 = lx, ly -- (position du toucher dans la bibliothèque)
						g.src, g.hit = "lib", (wy >= BAR) and hitIn(libLay, lx, ly) or nil -- (barre : rien dessous)
					end
					S.libV = 0
				elseif inCon() then
					local lx, ly = conLocal()
					local cbg = S.conBarGeom
					if lx < GRIPW then g.src, g.w0, g.sx0, g.cc0 = "gripR", S.conW, reaper.GetMousePosition(), gfx.w
					elseif cbg and wy >= cbg.y - 12 then -- (05/12/2026) barre du bas de l'aile
						g.src = "conBar"
						for k, bx in ipairs(cbg.x) do
							if lx >= bx and lx < bx + cbg.s and wy >= cbg.y and wy < cbg.y + cbg.s then g.barK = k end
						end
					else
						g.src, g.hit = "con", (wy >= BAR) and hitIn(conLay, lx, ly) or nil
						local r = g.hit
						if r and r.kind == "row" then -- boutons de la case : ▶ (sélectionnée) ou ✓ / ✕ (écraser ?)
							local bx = r.x + r.w - ICN - 3
							if S.conSel == r.idx and lx >= r.x + r.w - PEN_ZONE and ly <= r.y + PEN_ZONE then
								g.btn = "pen" -- crayon du concert sélectionné : le renommer
							end
						end
					end
					S.conV = 0
				elseif not S.concertMode and mx >= 0 and mx < gfx.w and overGrid() then
					local zb
					for _, b in ipairs(L.presets) do
						if mx >= b.x and mx < b.x + b.width and my >= b.y and my < b.y + b.height then zb = b break end
					end
					if zb then
						-- coins de l'égalisation et du crayon (preset en cours) : pas de glisser
						local corner = zb.label == S.preset and my <= zb.y + PEN_ZONE
							and (mx < zb.x + PEN_ZONE or mx >= zb.x + zb.width - PEN_ZONE)
						if not corner then g.src, g.b = "grid", zb end
					elseif #(S.grid or {}) > 0 and not (L.pendYes) then
						g.src = "empty"
					end
				end
				if g.src then S.g = g Theme.noTouchScroll = true else g = nil end
			end
			if g and down then
				local dx, dy = mx - g.x0, my - g.y0
				local far = math.abs(dx) > 10 or math.abs(dy) > 10
				if g.src == "gripL" or g.src == "gripR" then
					-- poignée = frontière entre l'aile et le milieu : vers l'intérieur, l'aile s'élargit et le
					-- milieu se resserre (la fenêtre ne bouge pas) ; en coordonnées d'écran (le milieu se décale)
					local sdx = (reaper.GetMousePosition()) - g.sx0
					local maxW = math.max(160, g.w0 + g.cc0 - 320) -- le milieu garde au moins 320 px
					local nw = math.max(160, math.min(maxW, math.floor(g.w0 + (g.src == "gripL" and sdx or -sdx))))
					if g.src == "gripL" then S.libW = nw else S.conW = nw end
					S.dirty, S.pdRelayout = true, true
				elseif g.src == "edgeL" then
					-- bord gauche de la bibliothèque : elle s'élargit vers la gauche, le milieu ne bouge pas
					local sdx = (reaper.GetMousePosition()) - g.sx0
					S.libW = math.max(160, math.min(1200, math.floor(g.w0 - sdx)))
					S.dirty, S.pdRelayout = true, true
				elseif not g.on and not g.scroll then
					if g.src == "lib" and far then
						if g.hit and g.hit.kind == "hdr" then g.on, g.kind = true, "sec" -- en-tête : déplacer toute la section
						-- preset : on le saisit dans tous les sens quand la bibliothèque tient sans défiler ; sinon un
						-- glisser vertical fait défiler (et un glisser de côté saisit le preset)
						elseif not (g.hit and g.hit.kind == "item") or (libH > winH and math.abs(dy) >= math.abs(dx)) then g.scroll, g.s0 = true, S.libScroll
						else g.on, g.kind = true, "lib" end
					elseif g.src == "con" and far then
						-- setlist : saisie dans tous les sens quand la liste tient sans défiler ; sinon un glisser
						-- vertical fait défiler (et un glisser de côté saisit la setlist)
						if not (g.hit and g.hit.kind == "row") or g.btn or (conH > winH and math.abs(dy) >= math.abs(dx)) then g.scroll, g.s0 = true, S.conScroll
						else g.on, g.kind = true, "concert" end
					-- (05/12/2026) plus d'appui long pour saisir un preset ou une setlist (il ne marche pas au doigt) :
					-- un petit glisser de côté les saisit
					elseif g.src == "grid" and far then
						g.on, g.kind = true, "grid"
					elseif g.src == "empty" then
						-- vide de la grille : un simple glisser emporte tout le set (plus d'appui long : il ne
						-- marche pas au doigt sous Windows)
						if far then g.on, g.kind = true, "set" end
					end
					if g.on then
						g.token = { ready = true }
						DraggedThing = g.token -- plus aucun clic de bouton tant qu'on glisse
					end
				end
				-- (01/12/2026) set de la grille glissé vers la gauche, bibliothèque fermée : elle s'ouvre le temps du
				-- geste dès que le quart du set (sous le doigt) dépasse à gauche de la zone centrale ; elle se
				-- referme si le set revient entièrement dans la zone centrale, si le curseur quitte la fenêtre CC,
				-- et au lâcher (dépôt réussi ou non). Réglage « bibliothèque » du Stage.ini non touché.
				-- même chose à droite avec les setlists (déposer le set dans une autre setlist que celle en cours)
				if g.on and g.kind == "grid" and g.b then
					local left = mx - (g.x0 - g.b.x) -- bord gauche du set sous le doigt
					local right = left + g.b.width
					-- (les places de la bibliothèque et des setlists comptent comme dans la fenêtre : on y va
					-- pour les ouvrir)
					local outWin = mx < -S.libW or mx >= gfx.w + S.conW or wy < 0 or wy >= winH
					if not S.libOpen and not outWin and left < -0.25 * g.b.width then
						S.libOpen, S.libAuto = true, true
						S.dirty, S.pdRelayout = true, true
					elseif S.libAuto and S.libOpen and (left >= 0 or outWin) then
						S.libOpen, S.libAuto = false, nil
						S.dirty, S.pdRelayout = true, true
					end
					if not S.conOpen and not outWin and right > gfx.w + 0.25 * g.b.width then
						S.conOpen, S.conAuto = true, true
						S.dirty, S.pdRelayout = true, true
					elseif S.conAuto and S.conOpen and (right <= gfx.w or outWin) then
						S.conOpen, S.conAuto = false, nil
						S.dirty, S.pdRelayout = true, true
					end
				end
				-- preset ou section saisi dans la bibliothèque : près du haut / du bas, la bibliothèque défile toute seule
				if g.on and (g.kind == "lib" or g.kind == "sec") and inLib() and libH > winH then
					local _, yy = mx, wy
					local edge = 60
					if yy < BAR + edge then S.libScroll = math.max(0, S.libScroll - 8)
					elseif yy > winH - edge then S.libScroll = math.min(libH - winH, S.libScroll + 8) end
				end
				if g.scroll then -- le contenu suit le doigt ; l'élan est doux (plafonné, freiné)
					g.v = math.max(-8, math.min(8, -(my - (g.ly or g.y0))))
					g.ly, g.lt = my, now
					if g.src == "lib" then S.libScroll = g.s0 - dy else S.conScroll = g.s0 - dy end
				end
				Theme.setMenuDrop(false)
				if g.on then -- cible sous le doigt
					g.to = nil
					-- poubelle de la barre du bas : un preset de la bibliothèque (« Autres » seulement) ou un concert
					local trash
					for _, b in ipairs(L.bottom or {}) do if b.role == "del" then trash = b end end
					local tm = g.onTrash and (trash and trash.width / 2 + 10) or 10 -- poubelle agrandie : zone agrandie aussi
					local tUp = g.onTrash and trash and trash.height or 0
					g.onTrash = false
					-- (05/12/2026) poubelle du bas de l'aile Setlists : mêmes règles que celle du milieu
					local cbg = S.conBarGeom
					local onWTrash = false
					if cbg and cbg.x[3] and inCon() and (g.kind == "lib" or g.kind == "concert" or g.kind == "grid") then
						local wlx = mx - gfx.w
						local wm = g.onTrashW and (cbg.s / 2 + 10) or 10
						local wUp = g.onTrashW and cbg.s or 0
						onWTrash = wlx >= cbg.x[3] - wm and wlx < cbg.x[3] + cbg.s + wm and wy >= cbg.y - wUp - 10 and wy < cbg.y + cbg.s + 10
					end
					g.onTrashW = false
					-- un set déposé sur le menu du morceau (barre du haut) : il est lié à ce morceau (30/11/2026)
					local mrx, _, mrw = Theme.menuRect()
					local irx, _, irw = Theme.iconRect()
					if mrx and irx then mrw = irx + irw - mrx end -- (le menu et l'icône lien juste à droite)
					local onMenu = mrx and (g.kind == "lib" or g.kind == "grid") and valid(S.target) and S.presetView
						and mx >= mrx and mx < mrx + mrw and my < 0 and my >= -Theme.barH
					if onMenu then
						g.to = { linkSong = true }
						Theme.setMenuDrop(true)
					elseif onWTrash then
						g.onTrashW = true
						g.to = { trash = true, wing = true, ok = g.kind == "concert" or g.kind == "grid" or (g.hit and g.hit.sec == "o") }
						if g.pv then g.pv = false S.previewFiles = nil S.dirty, S.pdRelayout = true, true end
					elseif trash and (g.kind == "lib" or g.kind == "concert" or g.kind == "grid") and mx >= trash.x - tm and mx < trash.x + trash.width + tm
						and my >= trash.y - tUp - 10 and my < trash.y + trash.height + 10 then
						g.onTrash = true
						g.to = { trash = true, ok = g.kind == "concert" or g.kind == "grid" or (g.hit and g.hit.sec == "o") }
						if g.pv then g.pv = false S.previewFiles = nil S.dirty, S.pdRelayout = true, true end
					elseif g.kind == "lib" and inCon() and g.hit and g.hit.file then
						-- un preset de la bibliothèque vers les setlists : sur une setlist = l'y ajouter ; ailleurs = nouvelle setlist
						local _, ly = conLocal()
						local t = { ins = #S.concerts + 1, newSet = true }
						for _, r in ipairs(conLay) do
							if r.kind == "row" then
								if ly >= r.y and ly < r.y + r.h then t = { addTo = r.idx } break end
								if ly < r.y then t = { ins = r.idx, newSet = true } break end
							end
						end
						g.to = t
					elseif g.kind == "lib" then
						if overGrid() then
							local best, bd
							for _, b in ipairs(L.presets) do
								local d = (b.x + b.width / 2 - mx) ^ 2 + (b.y + b.height / 2 - my) ^ 2
								if not bd or d < bd then best, bd = b, d end
							end
							local horiz, after = false, false
							if best then -- trait vertical ou horizontal selon le bord le plus proche (rapporté à la taille)
								local dx = (mx - (best.x + best.width / 2)) / (best.width / 2)
								local dy = (my - (best.y + best.height / 2)) / (best.height / 2)
								horiz = math.abs(dy) > math.abs(dx)
								after = (horiz and dy or dx) > 0
							end
							g.to = { grid = true, b = best, after = after, horiz = horiz }
						elseif inLib() and g.hit then
							-- dans la bibliothèque : nouvelle place dans sa section ; entre « Génériques » et « Autres »,
							-- le preset change aussi de type (« Attribués » reste à part : la section suit le morceau)
							local lx, ly = libLocal()
							local function okSec(k)
								if g.hit.linked then return k == "o" end -- lié à un morceau : reste dans « Autres »
								return k == "g" or k == "o" or k == "r"
							end
							-- rubrique sous le doigt : la dernière dont le titre est au-dessus ; si le preset ne peut pas y
							-- aller (ex. preset lié au-dessus de « Génériques »), pas de cible : il reste à sa place
							local under
							for _, r in ipairs(libLay) do
								if r.kind == "hdr" and ly >= r.y then under = r end
							end
							local hdrHit
							if under and okSec(under.key) and under.key ~= g.hit.sec and ly < under.y + under.h then hdrHit = under end
							local best, bd
							for _, r in ipairs(libLay) do
								if under and okSec(under.key) and not hdrHit and r.kind == "item" and r.sec == under.key and r.file ~= g.hit.file then
									local d = (r.x + r.w / 2 - lx) ^ 2 + (r.y + r.h / 2 - ly) ^ 2
									if not bd or d < bd then best, bd = r, d end
								end
							end
							-- rubrique vide (ou seulement ce preset) : on vise son titre
							if not best and not hdrHit and under and okSec(under.key) and under.key ~= g.hit.sec then hdrHit = under end
							if best then
								-- trait vertical (à gauche / à droite du bouton) ou horizontal (au-dessus / au-dessous),
								-- selon le bord dont le doigt est le plus proche, rapporté à la taille du bouton
								local dx = (lx - (best.x + best.w / 2)) / (best.w / 2)
								local dy = (ly - (best.y + best.h / 2)) / (best.h / 2)
								local vert = math.abs(dx) >= math.abs(dy)
								g.to = { lib = true, file = best.file, sec = best.sec, after = (vert and dx or dy) > 0, multi = vert }
							elseif hdrHit then -- sur l'en-tête de l'autre section : à la fin de celle-ci
								g.to = { lib = true, sec = hdrHit.key, hdr = true }
							end
						end
					elseif g.kind == "sec" then
						if inLib() then -- nouvelle place de la section : avant l'en-tête le plus proche (ou tout à la fin)
							local _, ly = libLocal()
							local idx, k = nil, 0
							for _, r in ipairs(libLay) do
								if r.kind == "hdr" then
									k = k + 1
									if not idx and ly < r.y + r.h / 2 then idx = k end
								end
							end
							g.to = { sec = true, idx = idx or (k + 1) }
						end
					elseif g.kind == "grid" then
						local px, pw = Theme.panelX("R")
						if not S.conOpen and mx >= px and mx < px + pw and my < 0 then
							S.conOpen = true -- survol du triangle des setlists (barre du haut) : la liste s'ouvre
							StageIni.Set("CC", "setlists", "1")
						end
						if inCon() then
							-- un preset de la grille vers les setlists (30/11/2026) : sur une setlist = l'y ajouter ;
							-- ailleurs (entre deux, en dessous) = nouvelle setlist avec ce seul preset
							local _, ly = conLocal()
							local t = { ins = #S.concerts + 1, newSet = true }
							for _, r in ipairs(conLay) do
								if r.kind == "row" then
									if ly >= r.y and ly < r.y + r.h then t = { addTo = r.idx } break end
									if ly < r.y then t = { ins = r.idx, newSet = true } break end
								end
							end
							g.to = t
						elseif libFull and mx < 0 then g.to = { remove = true }
						elseif overGrid() then -- nouvelle place dans la grille
							local best, bd
							for _, b in ipairs(L.presets) do
								if b.file ~= g.b.file then
									local d = (b.x + b.width / 2 - mx) ^ 2 + (b.y + b.height / 2 - my) ^ 2
									if not bd or d < bd then best, bd = b, d end
								end
							end
							if best then -- trait vertical ou horizontal selon le bord le plus proche (rapporté à la taille)
								local dx = (mx - (best.x + best.width / 2)) / (best.width / 2)
								local dy = (my - (best.y + best.height / 2)) / (best.height / 2)
								local vert = math.abs(dx) >= math.abs(dy)
								g.to = { grid = true, b = best, after = (vert and dx or dy) > 0, horiz = not vert }
							end
						end
					elseif g.kind == "set" then
						local px, pw = Theme.panelX("R")
						if not S.conOpen and mx >= px and mx < px + pw and my < 0 then
							S.conOpen = true -- survol du triangle des setlists (barre du haut) : la liste s'ouvre
							StageIni.Set("CC", "setlists", "1")
						end
						if inCon() then
							local _, ly = conLocal()
							local t = { ins = #S.concerts + 1 }
							for _, r in ipairs(conLay) do
								if r.kind == "row" then
									local q = r.h * 0.25
									if ly < r.y + q then t = { ins = r.idx } break end
									if ly <= r.y + r.h - q then t = { ow = r.idx } break end
								end
							end
							g.to = t
						end
					elseif g.kind == "concert" then
						if overGrid() then
							g.to = { grid = true } -- (la grille ne change qu'au lâcher : ici, seulement un cadre)
						else
							if inCon() then
								-- concert le plus proche ; trait horizontal (au-dessus / au-dessous) ou vertical
								-- (à gauche / à droite) selon le bord le plus proche, rapporté à la taille du bouton
								local lx, ly = conLocal()
								local best, bd
								for _, r in ipairs(conLay) do
									if r.kind == "row" and r.idx ~= g.hit.idx then
										local d = (r.x + r.w / 2 - lx) ^ 2 + (r.y + r.h / 2 - ly) ^ 2
										if not bd or d < bd then best, bd = r, d end
									end
								end
								if best then
									local dx = (lx - (best.x + best.w / 2)) / (best.w / 2)
									local dy = (ly - (best.y + best.h / 2)) / (best.h / 2)
									local vert = math.abs(dx) >= math.abs(dy)
									local after = (vert and dx or dy) > 0
									g.to = { ins = after and best.idx + 1 or best.idx, vrow = vert and best.idx or nil, vafter = after }
								end
							end
						end
					end
				end
			elseif g and not down then
				local t = g.to
				Theme.setMenuDrop(false)
				if g.on and t and t.linkSong then
					-- set déposé sur le menu du morceau : lié à ce morceau (le lien précédent du morceau est remplacé)
					local f = (g.kind == "grid" and g.b and g.b.file) or (g.kind == "lib" and g.hit and g.hit.file)
					LinkSetToSong(f, (g.kind == "grid" and g.b and g.b.label) or (g.hit and g.hit.title))
				elseif g.on and t and t.trash then
					if not t.ok then
						S.note = { text = "Les génériques et les presets attribués à un morceau ne se suppriment pas ici", untilT = now + 3 }
					elseif g.kind == "lib" and g.hit then
						S.delAsk = { kind = "preset", file = g.hit.file, title = g.hit.title }
					elseif g.kind == "concert" and g.hit and S.concerts[g.hit.idx] then
						S.delAsk = { kind = "concert", name = S.concerts[g.hit.idx].name }
					elseif g.kind == "grid" and g.b then
						-- preset de la grille sur la poubelle : il quitte la grille (le preset lui-même reste dans la
						-- bibliothèque ; pas de question : il suffit de le reglisser). La setlist en cours n'est pas
						-- enregistrée (01/12/2026) : elle devient « modifiée » (point rouge, disquette) jusqu'au save
						local f = g.b.file
						local l = {}
						for _, x in ipairs(S.grid) do if x ~= f then l[#l + 1] = x end end
						SetGrid(l)
						S.dirty, S.pdRelayout = true, true
					end
					t = nil
					g.to = nil
				end
				if g.src == "gripL" or g.src == "edgeL" then
					StageIni.Set("CC", "largeur_bibliotheque", S.libW)
				elseif g.src == "gripR" then StageIni.Set("CC", "largeur_setlists", S.conW)
				elseif g.scroll then
					local v = (now - (g.lt or 0) > 0.08) and 0 or (g.v or 0) -- doigt arrêté avant de lâcher : pas d'élan
					if g.src == "lib" then S.libV = v else S.conV = v end
				elseif not g.on then -- toucher simple
					local r = g.hit
					if g.src == "conBar" then
						if g.barK and S.conBarAct then S.conBarAct(g.barK) end
					elseif g.src == "lib" and r then
						if r.kind == "hdr" then S.libFold[r.key] = not S.libFold[r.key]
						elseif r.kind == "item" and LinkArmTouch(r.file, r.title) then -- mode liaison : lier / délier
						elseif r.kind == "item" then PlayPreset(r.file) end
					elseif g.src == "con" and r and r.kind == "row" then
						local i = r.idx
						if g.btn == "play" then ConcertPlay(i)
						elseif g.btn == "yes" then -- écraser : le concert prend la grille
							local c = S.concerts[i]
							if c then c.files = SetCopy(S.grid) S.drafts[c.name] = nil ConcertsSave() SetActiveConcert(c.name) S.conSel = i end
							S.owConfirm = nil
						elseif g.btn == "no" or S.owConfirm then S.owConfirm = nil
						elseif g.btn == "pen" then ConcertRename(i)
						elseif S.concerts[i] and S.concerts[i].name == S.concert and not S.previewFiles then
							-- 2e appui sur la setlist affichée : la grille y est enregistrée (clignotement), comme pour un set
							S.concerts[i].files = SetCopy(S.grid or {})
							S.drafts[S.concerts[i].name] = nil
							ConcertsSave()
							S.conSel = i
							S.conFlash = { idx = i, t = now }
							S.dirty, S.pdRelayout = true, true
						elseif S.concerts[i] then ShowSetlist(i) end
					end
				elseif g.kind == "lib" and t and t.grid and g.hit then
					local f = g.hit.file
					local pos = #S.grid + 1
					if t.b then
						for k, x in ipairs(S.grid) do if x == t.b.file then pos = t.after and k + 1 or k end end
					end
					do -- (29/11/2026 : on ajoute le preset lui-même, générique compris ; rien n'est copié)
						local already = false
						for _, x in ipairs(S.grid) do if x == f then already = true end end
						if already then
							S.note = { text = "Déjà dans la grille", untilT = now + 2 }
						else
							local l = SetCopy(S.grid)
							table.insert(l, math.min(pos, #l + 1), f)
							SetGrid(l)
							if #S.concerts == 0 then
								-- aucune setlist : on en crée une avec la grille (elle devient la setlist active)
								local name = ConcertUniqueName("Setlist")
								S.concerts[1] = { name = name, files = SetCopy(l) }
								ConcertsSave()
								SetActiveConcert(name)
								S.conSel = 1
								if not S.conOpen then S.conOpen = true StageIni.Set("CC", "setlists", "1") end
								ConcertRename(1, true)
								S.dirty, S.pdRelayout = true, true
							end
						end
					end
				elseif (g.kind == "grid" or g.kind == "lib") and t and t.addTo and S.concerts[t.addTo]
					and ((g.kind == "grid" and g.b) or (g.kind == "lib" and g.hit and g.hit.file)) then -- ajouté à une setlist
					local c = S.concerts[t.addTo]
					local f = g.kind == "grid" and g.b.file or g.hit.file
					local has = false
					-- (set venu de la grille vers une autre setlist : il entre dans son brouillon, non enregistré :
					-- point rouge ; 2e appui sur elle pour l'enregistrer)
					local toDraft = g.kind == "grid" and c.name ~= S.concert
					for _, x in ipairs(toDraft and (S.drafts[c.name] or c.files) or c.files) do if x == f then has = true end end
					if has then S.note = { text = "Déjà dans « " .. c.name .. " »", untilT = reaper.time_precise() + 2 }
					elseif toDraft then
						local l = SetCopy(S.drafts[c.name] or c.files)
						l[#l + 1] = f
						S.drafts[c.name] = l
					else
						-- setlist affichée dans la grille (et grille à jour) : la grille suit
						local follow = c.name == S.concert and not GridDirty()
						c.files[#c.files + 1] = f
						ConcertsSave()
						if follow then local l = SetCopy(S.grid or {}) l[#l + 1] = f SetGrid(l) end
					end
					-- la setlist concernée s'affiche dans la grille ; pas pour un set venu de la grille (01/12/2026) :
					-- c'est une copie, la grille en cours reste affichée
					if g.kind ~= "grid" then ShowSetlist(t.addTo) end
					if g.kind == "grid" and not has then S.note = { text = "Copié dans « " .. c.name .. " »", untilT = reaper.time_precise() + 2 } end
					S.dirty, S.pdRelayout = true, true
				elseif (g.kind == "grid" or g.kind == "lib") and t and t.newSet
					and ((g.kind == "grid" and g.b) or (g.kind == "lib" and g.hit and g.hit.file)) then -- nouvelle setlist avec ce preset
					local name = ConcertUniqueName("Setlist")
					local k = math.max(1, math.min(t.ins, #S.concerts + 1))
					table.insert(S.concerts, k, { name = name, files = { g.kind == "grid" and g.b.file or g.hit.file } })
					ConcertsSave()
					S.conSel = k
					if g.kind ~= "grid" then ShowSetlist(k) end -- (set venu de la grille : copie, la grille reste)
					ConcertRename(k, true)
					S.dirty, S.pdRelayout = true, true
				elseif g.kind == "grid" and t and t.remove then
					local l = {}
					for _, x in ipairs(S.grid) do if x ~= g.b.file then l[#l + 1] = x end end
					SetGrid(l)
				elseif g.kind == "grid" and t and t.grid and t.b then -- nouvel ordre de la grille
					local l = {}
					for _, x in ipairs(S.grid) do if x ~= g.b.file then l[#l + 1] = x end end
					local pos = #l + 1
					for k, x in ipairs(l) do if x == t.b.file then pos = t.after and k + 1 or k end end
					table.insert(l, pos, g.b.file)
					SetGrid(l)
				elseif g.kind == "lib" and t and t.lib and g.hit then -- nouvel ordre dans la bibliothèque
					-- (changement de section Génériques <-> Autres : le preset change de type)
					if t.sec and t.sec ~= g.hit.sec and (t.sec == "g" or t.sec == "o" or t.sec == "r") then
						ChunkSetType(g.hit.file, ({ g = "generique", o = "custom", r = "archive" })[t.sec])
					end
					local list, lastOfSec = {}, nil
					for _, sec in ipairs(L.lib or {}) do
						for _, it in ipairs(sec.items) do
							if it.file ~= g.hit.file then
								list[#list + 1] = it.file
								if sec.key == t.sec then lastOfSec = it.file end
							end
						end
					end
					local pos = #list + 1
					local ref, after = t.file, t.after
					if t.hdr then ref, after = lastOfSec, true end -- (section vide : en fin de liste)
					for k, x in ipairs(list) do if x == ref then pos = after and k + 1 or k end end
					table.insert(list, pos, g.hit.file)
					PresetOrderSave(list)
					S.dirty, S.pdRelayout = true, true
				elseif g.kind == "sec" and t and t.sec and g.hit then -- nouvel ordre des sections
					local keys = {}
					for _, sc in ipairs(L.lib or {}) do keys[#keys + 1] = sc.key end
					local from
					for k, key in ipairs(keys) do if key == g.hit.key then from = k end end
					if from then
						local to = t.idx
						if to > from then to = to - 1 end
						table.remove(keys, from)
						table.insert(keys, math.max(1, math.min(#keys + 1, to)), g.hit.key)
						StageIni.Set("CC", "ordre_bibliotheque", table.concat(keys, ","))
						S.dirty, S.pdRelayout = true, true
					end
				elseif g.kind == "set" and t then
					if t.ow then S.owConfirm = t.ow S.conSel = t.ow
					else
						local name = ConcertUniqueName("Setlist")
						local k = math.max(1, math.min(t.ins, #S.concerts + 1))
						local prev = S.concert
						table.insert(S.concerts, k, { name = name, files = SetCopy(S.grid) })
						ConcertsSave()
						SetActiveConcert(name)
						S.conSel, S.owConfirm = k, nil
						ConcertRename(k, true)
						if S.ren then S.ren.prevConcert = prev end -- (Échap : le concert actif d'avant revient)
					end
				elseif g.kind == "concert" and g.hit then
					local i = g.hit.idx
					if t and t.grid then
						S.previewFiles = nil
						ConcertLoad(i) -- (grille non enregistrée : gardée en brouillon de sa setlist)
					else
						if g.pv then S.previewFiles = nil end
						if t and t.ins and t.ins ~= i and t.ins ~= i + 1 then
							local selName = S.conSel and S.concerts[S.conSel] and S.concerts[S.conSel].name
							local c = table.remove(S.concerts, i)
							local k = t.ins > i and t.ins - 1 or t.ins
							table.insert(S.concerts, k, c)
							ConcertsSave()
							S.conSel = selName and ConcertIndex(selName) or nil
							S.owConfirm = nil
						end
					end
				end
				if g.token then S.pdClear = g.token end -- le relâcher de cette image ne doit pas charger un preset
				if S.libAuto then S.libOpen, S.libAuto = false, nil end -- (bibliothèque ouverte par le geste : refermée)
				if S.conAuto then S.conOpen, S.conAuto = false, nil end -- (setlists ouvertes par le geste : refermées)
				S.g = nil
				g = nil
				Theme.noTouchScroll = false
				S.dirty = true
			end
			S.gWas = down
			-- élan après un glisser vertical : doux, il s'arrête vite
			if not (g and g.scroll and g.src == "lib") and math.abs(S.libV or 0) > 0.4 then
				S.libScroll = S.libScroll + S.libV S.libV = S.libV * 0.86
			end
			if not (g and g.scroll and g.src == "con") and math.abs(S.conV or 0) > 0.4 then
				S.conScroll = S.conScroll + S.conV S.conV = S.conV * 0.86
			end
			-- jamais au-delà du début ni de la fin (pendant le glisser comme pendant l'élan)
			local lMax, cMax = math.max(0, libH - winH), math.max(0, conH - winH)
			if S.libScroll < 0 or S.libScroll > lMax then S.libScroll = math.max(0, math.min(S.libScroll, lMax)) S.libV = 0 end
			if S.conScroll < 0 or S.conScroll > cMax then S.conScroll = math.max(0, math.min(S.conScroll, cMax)) S.conV = 0 end
		end
		-- survol des poignées de largeur : curseur ↔ (comme pour élargir une colonne dans Excel)
		do
			local hx, hy = gfx.mouse_x, gfx.mouse_y
			local IL, IR = Theme.insets()
			local hv
			if S.g and (S.g.src == "gripL" or S.g.src == "gripR") then hv = S.g.src == "gripL" and "L" or "R"
			elseif S.g and S.g.src == "edgeL" then hv = "E"
			elseif not (S.g and S.g.on) and hy >= 0 then
				if S.libOpen and (S.libP or 0) >= 1 and IL >= S.libW and hx >= -GRIPW and hx < 0 then hv = "L"
				elseif S.libOpen and (S.libP or 0) >= 1 and IL >= S.libW and hx >= -S.libW and hx < -S.libW + EDGEW then hv = "E"
				elseif S.conOpen and (S.conP or 0) >= 1 and IR >= S.conW and hx >= gfx.w and hx < gfx.w + GRIPW then hv = "R" end
			end
			if hv then gfx.setcursor(32644) -- flèche gauche-droite de Windows
			elseif S.gripHover then gfx.setcursor(0) end
			if hv ~= S.gripHover then S.gripHover = hv S.wingsRedraw = true end
		end
		-- une saisie commence (nom d'un preset, d'un concert…) : clavier tactile de Windows
		if S.ren ~= S.renKb then
			if S.ren then pcall(ShowTouchKeyboard) end
			S.renKb = S.ren
		end
		-- en quittant la vue Régions (vue des presets, mode Player, mode concert…), la vidéo affichée est cachée
		do
			local inRegion = valid(S.target) and not S.presetView and not S.concertMode
			if S.wasRegion and not inRegion and reaper.GetToggleCommandState(50125) == 1 then
				reaper.Main_OnCommand(50125, 0) -- Video: Show/hide video window
			end
			S.wasRegion = inRegion
		end
		-- entrée / sortie du mode concert : plein écran, puis retour à la fenêtre d'avant
		if S.concertMode ~= S.fsState then
			pcall(ConcertFullscreen, S.concertMode)
			S.fsState = S.concertMode
			if not S.concertMode then CmGainRestore() end
			-- entrée en mode concert : le 1er set de la setlist (dans l'ordre choisi) devient le set actif
			if S.concertMode then
				local f = (S.previewFiles or S.grid or {})[1]
				for _, c in ipairs(f and S.chunks or {}) do
					if c.file == f then
						if c.Titre ~= S.preset then PlaySet(c) end
						break
					end
				end
			end
			S.dirty, S.pdRelayout = true, true
		end
		local gd = S.g and S.g.on and S.g or nil -- glisser en cours (dessiné par-dessus tout, voir DrawOverlay)
		if not gd then S.ghost = nil end
		-- dessin d'un bouton de preset de la grille
		local function drawPreset(b)
			if gd and gd.kind == "grid" and gd.b and b.file == gd.b.file then return end -- dessiné plus bas, sous le doigt
			-- preset en cours : le vert du bouton Nouveau (en lecture : couleur de lecture), texte foncé
			b.selFill, b.selText = PRESET_CUR, PresetText(PRESET_CUR)
			if b.label == S.preset then
				if items ~= 0 then
					b.BgColor = pPlaying and TrackPlaying or PRESET_CUR
					b.icon = pPlaying and stop_icon or play_icon
				else
					b.BgColor, b.icon = ButHighlight, nil
				end
			elseif not b.Blinking then
				b.BgColor, b.icon = b.BgDefault, nil
			end
			if S.concertMode then -- nuit : tous pareils, le preset en cours en bleu ardoise
				local on = b.label == S.preset
				b.BgColor = on and NIGHT.sel or NIGHT.bg
				b.FtColor = on and NIGHT.selTx or NIGHT.fg
				b.selFill, b.selText = NIGHT.sel, NIGHT.selTx
				b.icon = nil
			end
			if S.ren and S.ren.file == b.file then DrawRenField(b) return end
			run(b)
			local cur = b.label == S.preset and not S.concertMode
			if not S.concertMode then
				if b.linkedSet then
					DrawLinkMark(b, b.BgColor or b.BgDefault, S.linkArm and L.songLink == b.file and IsHovered(b))
				elseif b.suggest and not cur then DrawSuggest(b.x, b.y, b.BgColor or b.BgDefault) end
			end
			local pg = Egal.progress
			if pg and pg.file == b.file then -- égalisation en cours : barre fine en bas + secondes restantes
				local el = reaper.time_precise() - pg.t0
				local fr = math.max(0, math.min(1, el / math.max(0.1, pg.total)))
				local bh = 6
				-- couleur très tranchée : teinte opposée à celle du bouton, saturée, claire sur fond foncé et inversement
				local bg = b.BgColor or {0.5, 0.5, 0.5}
				local r0, g0, b0
				if type(bg) == "table" then r0, g0, b0 = bg[1], bg[2], bg[3]
				else r0, g0, b0 = ((bg >> 16) & 0xFF) / 255, ((bg >> 8) & 0xFF) / 255, (bg & 0xFF) / 255 end
				local mx, mn = math.max(r0, g0, b0), math.min(r0, g0, b0)
				local hue = 0
				if mx > mn then
					if mx == r0 then hue = ((g0 - b0) / (mx - mn)) % 6
					elseif mx == g0 then hue = (b0 - r0) / (mx - mn) + 2
					else hue = (r0 - g0) / (mx - mn) + 4 end
					hue = hue * 60
				else hue = 220 end -- bouton gris : bleu vif
				hue = (hue + 180) % 360
				local light = (0.299 * r0 + 0.587 * g0 + 0.114 * b0) > 0.5
				local L, Sat = light and 0.38 or 0.68, 1
				local C = (1 - math.abs(2 * L - 1)) * Sat
				local X = C * (1 - math.abs((hue / 60) % 2 - 1))
				local m = L - C / 2
				local rr, gg, bb
				if hue < 60 then rr, gg, bb = C, X, 0 elseif hue < 120 then rr, gg, bb = X, C, 0
				elseif hue < 180 then rr, gg, bb = 0, C, X elseif hue < 240 then rr, gg, bb = 0, X, C
				elseif hue < 300 then rr, gg, bb = X, 0, C else rr, gg, bb = C, 0, X end
				if light then gfx.set(0, 0, 0, 0.25) else gfx.set(1, 1, 1, 0.25) end -- rail
				gfx.rect(b.x, b.y + b.height - bh, b.width, bh, 1)
				gfx.set(rr + m, gg + m, bb + m, 1)
				gfx.rect(b.x, b.y + b.height - bh, math.floor(b.width * fr + 0.5), bh, 1)
				local tc = BestTextCol(b.BgColor)
				gfx.setfont(1, Theme.font, 20)
				local txt = math.max(0, math.ceil(pg.total - el)) .. " s"
				local tw, th = gfx.measurestr(txt)
				gfx.set(tc[1], tc[2], tc[3], 1)
				gfx.x, gfx.y = b.x + b.width - tw - 8, b.y + b.height - bh - th - 3
				gfx.drawstr(txt)
			end
			-- (plus de « ? » pour un preset lié à un morceau introuvable : retiré à la demande, 30/11/2026)
			if cur and StageCfg.On("f_egal") then -- égalisation en haut à gauche : violet (égalisé) ou rouge (à égaliser)
				local ic = b.pending and I.BarEgalTodo or I.BarEgal
				local iw, ih = gfx.getimgdim(ic.Icon)
				if iw > 0 then
					local fw, sz = iw / 3, PEN_W + 6
					local hov = gfx.mouse_x >= b.x and gfx.mouse_x < b.x + PEN_ZONE and gfx.mouse_y >= b.y and gfx.mouse_y < b.y + PEN_ZONE
					gfx.set(1, 1, 1, 1)
					gfx.blit(ic.Icon, 1, 0, fw * (hov and 1 or 0), 0, fw, ih, b.x + 4, b.y + 4, sz, sz)
				end
			end
			if cur and not S.concertMode and CmGainDirty() then
				-- (05/12/2026) volume réglé par − / + et pas enregistré : point rouge à la place du crayon
				local cx, cy = b.x + b.width - 6 - PEN_W / 2, b.y + 4 + PEN_W / 2
				gfx.set(1, 1, 1, 1) gfx.circle(cx, cy, 10, 1, 1)
				gfx.set(0.88, 0.31, 0.25, 1) gfx.circle(cx, cy, 8, 1, 1)
			elseif cur and b.label ~= "Default" then -- crayon : renommer, sur le preset en cours seulement
				DrawPencil(b.x + b.width - PEN_W - 6, b.y + 4, PEN_W, BestTextCol(b.BgColor))
			end
			if b.icon then
				local iw, ih = gfx.getimgdim(b.icon)
				if iw > 0 and ih > 0 then
					local sc = math.min(b.height / ih, b.width / iw)
					gfx.blit(b.icon, sc, 0, 0, 0, iw, ih, b.x + b.width - iw * sc, b.y + b.height - ih * sc)
				end
			end
		end
		for _, b in ipairs(L.presets) do drawPreset(b) end
		-- mode concert : niveau de la piste clavier (piste instrument de Player) au bas du set actif (30/11/2026)
		--   [−] [barre] [+] : bleu jusqu'à -6 dB, orange de -6 à -1 dB, rouge au-delà de -1 dB (resté 2 s) ;
		--   − / + (zones de CM_Z px dans les coins bas) : volume du set, voir CmGain
		if S.concertMode and valid(PlayerProj) then
			local tr = reaper.GetTrack(PlayerProj, 0)
			local act
			for _, b in ipairs(L.presets) do if b.label == S.preset then act = b break end end
			if tr and act then
				local now = reaper.time_precise()
				local d, red = PlayerLevel() -- (05/12/2026) mesure du JSFX du master de Player
				local frac = math.max(0, math.min(1, (d + 48) / 48)) -- échelle de -48 à 0 dB
				local col = red and { 0.89, 0.27, 0.24 } or (d >= -6 and { 0.95, 0.60, 0.17 } or { 0.36, 0.56, 0.78 })
				local fg = NIGHT.selTx or NIGHT.fg
				local function fillRR(x, y, w, h, r) -- rectangle plein à coins arrondis (couleur en cours)
					r = math.max(0, math.min(r, math.floor(w / 2), math.floor(h / 2)))
					if r > 0 then
						gfx.circle(x + r, y + r, r, 1, 1) gfx.circle(x + w - r - 1, y + r, r, 1, 1)
						gfx.circle(x + r, y + h - r - 1, r, 1, 1) gfx.circle(x + w - r - 1, y + h - r - 1, r, 1, 1)
					end
					gfx.rect(x + r, y, w - 2 * r, h, 1)
					gfx.rect(x, y + r, w, h - 2 * r, 1)
				end
				local bs, mg = 72, 8 -- boutons − / + : 72 px, dans les coins bas, à 8 px des bords
				local by = act.y + act.height - bs - mg
				-- barre entre les deux boutons, en bas (alignée sur le bas des boutons)
				local bh = 10
				local x0 = act.x + mg + bs + 10
				local w0 = act.width - 2 * (mg + bs + 10)
				local y0 = by + bs - bh
				-- fond de la barre : couleur opaque (un noir transparent se superposait aux bouts arrondis : boules sombres)
				local tc = Theme.mix(NIGHT.sel or act.BgColor, { 0, 0, 0 }, 0.12) -- (fond adouci, choix « B »)
				gfx.set(tc[1], tc[2], tc[3], 1)
				fillRR(x0, y0, w0, bh, 5)
				-- (01/12/2026, choix « A ») pendant 2 s après un toucher de − / + : la barre montre le réglage,
				-- centrée sur 0 (réglage de départ) : vers la droite en orange (plus fort), vers la gauche en bleu
				-- (moins fort), sur ±12 dB, avec la valeur au bout ; puis elle redevient la barre de niveau
				local gainMode = S.cmGainT and now - S.cmGainT < 2 and S.cmGainSet == S.preset
				if gainMode then
					local g = S.cmGain or 0
					local cx = x0 + math.floor(w0 / 2)
					local half = math.floor(w0 / 2)
					local gw = math.floor(half * math.min(1, math.abs(g) / 12))
					if gw > 0 then
						if g > 0 then gfx.set(0.91, 0.60, 0.23, 1) fillRR(cx, y0, math.max(gw, bh), bh, 5)
						else gfx.set(0.36, 0.56, 0.78, 1) fillRR(cx - math.max(gw, bh), y0, math.max(gw, bh), bh, 5) end
					end
					gfx.set(fg[1], fg[2], fg[3], 0.8)
					gfx.rect(cx - 1, y0 - 5, 2, bh + 10, 1) -- repère du 0
					local t = (g > 0 and "+" or (g < 0 and "−" or "")) .. string.format("%.1f dB", math.abs(g))
					gfx.setfont(1, Theme.font, 22)
					local tw, th = gfx.measurestr(t)
					local tx = g > 0 and (cx + gw) or (g < 0 and (cx - gw) or cx)
					gfx.set(fg[1], fg[2], fg[3], 1)
					gfx.x = math.floor(math.max(x0, math.min(x0 + w0 - tw, tx - tw / 2)))
					gfx.y = math.floor(y0 - 8 - th)
					gfx.drawstr(t)
				else
					local fw = math.floor(w0 * (red and 1 or frac))
					if fw > 0 then
						gfx.set(col[1], col[2], col[3], 1)
						fillRR(x0, y0, math.max(fw, bh), bh, 5)
					end
				end
				-- boutons : la teinte du set, assombrie ; un peu éclaircie juste après un toucher
				local lit = S.cmGainT and now - S.cmGainT < 0.25
				local base = NIGHT.sel or act.BgColor -- (fond du set actif en mode concert)
				for k = 1, 2 do
					local on = lit and S.cmGainK == k
					local bx = k == 1 and (act.x + mg) or (act.x + act.width - mg - bs)
					local bc = on and Theme.mix(base, fg, 0.18) or Theme.mix(base, { 0, 0, 0 }, 0.15) -- (discret, choix « B »)
					gfx.set(bc[1], bc[2], bc[3], 1)
					fillRR(bx, by, bs, bs, 10)
					-- − / + dessinés (traits de 26 × 4 px) : le texte sortait minuscule
					local L2, T2 = 26, 4
					local cx, cy = bx + math.floor(bs / 2), by + math.floor(bs / 2)
					gfx.set(fg[1], fg[2], fg[3], 1)
					gfx.rect(cx - L2 / 2, cy - T2 / 2, L2, T2, 1)
					if k == 2 then gfx.rect(cx - T2 / 2, cy - L2 / 2, T2, L2, 1) end
				end
				-- volume réglé, pas enregistré : point rouge en haut à gauche (le toucher : enregistrer)
				if CmDirty() then -- (volume ou effets réglés, 02/12/2026)
					gfx.set(0.88, 0.31, 0.25, 1)
					gfx.circle(act.x + 14, act.y + 14, 7, 1, 1)
				end
				-- toucher ailleurs que sur le point et sur − / + : le volume revient à sa valeur d'avant
				local down = (gfx.mouse_cap & 1) == 1
				if down and not S.cmDownWas and CmGainDirty() then
					local mx3, my3 = gfx.mouse_x, gfx.mouse_y
					local onAct = mx3 >= act.x and mx3 < act.x + act.width and my3 >= act.y and my3 < act.y + act.height
					local onDot = onAct and mx3 < act.x + 50 and my3 < act.y + 50
					local onPM = onAct and my3 >= act.y + act.height - CM_Z and (mx3 < act.x + CM_Z or mx3 >= act.x + act.width - CM_Z)
					local z = L.cmFx -- (les barres d'effets ne ramènent pas le volume)
					local onFx = z and mx3 >= z.x and mx3 < z.x + z.w and my3 >= z.y - 6 and my3 < z.y + z.h + 6
					-- (03/12/2026) ni la boussole, ni la frise et la bande d'analyse ouverte
					local rb = L.cmReg
					local onA = (rb and mx3 >= rb.x and mx3 < rb.x + rb.width and my3 >= rb.y and my3 < rb.y + rb.height)
						or (CmAProj() and L.RegObj and S.cmLay and my3 >= L.RegObj.y - 12 and my3 < S.cmLay.top)
					if not onDot and not onPM and not onFx and not onA then CmGainRevert() end
				end
				S.cmDownWas = down
				gfx.a = 1
			end
		end
		-- (02/12/2026) mode concert : barres d'effets en bas (JSFX « FX Bars » du set actif), voir FxBarsFx
		--   toucher / glisser : dosage ; tout à gauche : effet coupé (barre grise) ;
		--   toucher le bout rond sans glisser : coupe l'effet, ou le remet à sa dernière valeur
		if S.concertMode and L.cmFx then
			local z = L.cmFx
			local tr, fx = FxBarsFx()
			local list = {}
			if tr then
				local mask = math.floor((reaper.TrackFX_GetParam(tr, fx, 20)) + 0.5)
				for e = 0, 4 do if mask & (1 << e) ~= 0 then list[#list + 1] = e end end
			end
			local function pill(x, y, w, h) -- pilule pleine, bords lissés (couleur en cours)
				if w <= 0 or h <= 0 then return end
				local a0, r = gfx.a, h / 2
				for yy = 0, math.ceil(h) - 1 do
					local dy = yy + 0.5 - r
					local dx = math.sqrt(math.max(0, r * r - dy * dy))
					local l, rt = x + r - dx, x + w - r + dx
					local li, ri = math.ceil(l), math.floor(rt)
					gfx.a = a0
					if ri > li then gfx.rect(li, y + yy, ri - li, 1, 1) end
					gfx.a = a0 * (li - l) gfx.rect(li - 1, y + yy, 1, 1, 1)
					gfx.a = a0 * (rt - ri) gfx.rect(ri, y + yy, 1, 1, 1)
				end
				gfx.a = a0
			end
			local n = #list
			local pad = 18
			local bw = n > 0 and (z.w - pad * (n - 1)) / n or 0
			local h = z.h
			local page = NIGHT.page or { 0, 0, 0 }
			local fg = NIGHT.fg or { 0.8, 0.8, 0.8 }
			local trk = NIGHT.bg or { 0.1, 0.1, 0.1 }
			local rects = {}
			gfx.setfont(1, Theme.font, math.floor(h * 0.42))
			for k, e in ipairs(list) do
				local x = math.floor(z.x + (k - 1) * (bw + pad))
				local v = reaper.TrackFX_GetParam(tr, fx, e)
				local on = v > 0
				rects[k] = { e = e, x = x, w = bw }
				gfx.set(trk[1], trk[2], trk[3], 1)
				pill(x, z.y, bw, h)
				local c = on and Theme.mix(FXB_COL[e + 1], page, 0.6) or Theme.mix(trk, fg, 0.10)
				gfx.set(c[1], c[2], c[3], 1)
				pill(x, z.y, h + (bw - h) * v, h)
				local tc = on and fg or Theme.mix(fg, trk, 0.5)
				gfx.set(tc[1], tc[2], tc[3], 1)
				local val = on and string.format("%d %%", math.floor(v * v * 100 + 0.5)) or "arrêt"
				local tw1, th = gfx.measurestr(FXB_NAME[e + 1])
				local tw2 = gfx.measurestr(val)
				local mg = math.floor(h * 0.45)
				gfx.y = math.floor(z.y + (h - th) / 2)
				if tw1 + tw2 + h + mg + 10 <= bw then
					gfx.x = x + h + 2 gfx.drawstr(FXB_NAME[e + 1])
					gfx.x = math.floor(x + bw - mg - tw2) gfx.y = math.floor(z.y + (h - th) / 2) gfx.drawstr(val)
				else
					gfx.x = x + h + 2 gfx.drawstr(FXB_NAME[e + 1])
				end
			end
			-- toucher / glisser
			local down = (gfx.mouse_cap & 1) == 1
			local mx, my = gfx.mouse_x, gfx.mouse_y
			if tr and down and not S.cmFxWas then
				for _, r in ipairs(rects) do
					if mx >= r.x and mx < r.x + r.w and my >= z.y - 6 and my < z.y + h + 6 then
						S.cmFxDrag = { e = r.e, x = r.x, w = r.w, sx = mx, sy = my,
							start = reaper.TrackFX_GetParam(tr, fx, r.e), tap = mx < r.x + h }
						break
					end
				end
			end
			local d = S.cmFxDrag
			if d and tr then
				if down then
					if d.tap and math.abs(mx - d.sx) + math.abs(my - d.sy) > 6 then d.tap = false end
					if not d.tap then
						local v = math.max(0, math.min(1, (mx - d.x - h / 2) / (d.w - h)))
						if math.abs(v - reaper.TrackFX_GetParam(tr, fx, d.e)) > 0.0005 then
							reaper.TrackFX_SetParam(tr, fx, d.e, v)
							S.cmFxSet = S.preset
						end
					end
				else
					local v = reaper.TrackFX_GetParam(tr, fx, d.e)
					if d.tap then -- bout rond : coupe, ou remet la dernière valeur
						if v > 0 then
							reaper.TrackFX_SetParam(tr, fx, 5 + d.e, v)
							reaper.TrackFX_SetParam(tr, fx, d.e, 0)
						else
							local mem = reaper.TrackFX_GetParam(tr, fx, 5 + d.e)
							reaper.TrackFX_SetParam(tr, fx, d.e, mem > 0 and mem or 0.5)
						end
						S.cmFxSet = S.preset
					elseif v > 0 then
						reaper.TrackFX_SetParam(tr, fx, 5 + d.e, v)
					elseif d.start > 0 then -- glissé jusqu'à 0 : on retient la valeur d'avant le geste
						reaper.TrackFX_SetParam(tr, fx, 5 + d.e, d.start)
					end
					S.cmFxDrag = nil
				end
				S.dirty = true
			end
			if not down then S.cmFxDrag = nil end
			S.cmFxWas = down
		end
		-- par-dessus tout : grille saisie / aperçu d'un concert, trait d'insertion, objet sous le doigt
		local function DrawOverlay()
			local z = L.gridZone
			local function frame(c, x, y, w, h, t)
				gfx.set(c[1], c[2], c[3], 1)
				for k = 0, (t or 3) - 1 do gfx.rect(x + k, y + k, w - 2 * k, h - 2 * k, 0) end
			end
			local over = gd and gd.on and gd.kind == "concert" and gd.to and gd.to.grid
			if z and (S.previewFiles or over) then -- concert au-dessus de la grille, ou confirmation en attente (aperçu)
				frame({0.49, 0.70, 0.26}, z.x + 2, z.y, z.width - 4, z.height)
				local i = (over and gd.hit and gd.hit.idx) or S.pend
				local c = i and S.concerts[i]
				if c then
					gfx.setfont(1, Theme.font, 18)
					local t = (over and "charger : « " or "aperçu : « ") .. c.name .. " »"
					local tw, th = gfx.measurestr(t)
					local bg = WdwBgDefault
					gfx.set(bg[1], bg[2], bg[3], 1)
					gfx.rect(z.x + 12, z.y - th / 2 - 2, tw + 12, th + 4, 1)
					gfx.set(0.75, 0.87, 0.59, 1)
					gfx.x, gfx.y = z.x + 18, z.y - th / 2
					gfx.drawstr(t)
				end
			end
			-- question en attente (remplacer la grille, supprimer) : petite fenêtre façon Material 3 (choix A,
			-- 29/11/2026) au milieu de CC, ajustée à sa phrase, par-dessus un voile ; deux boutons tonaux centrés
			-- « Annuler » / « Supprimer » (ou « Remplacer »). Les boutons dessinés sont petits, mais chacun
			-- réagit sur 50 px de haut (zone invisible autour). Le reste de CC ne répond plus (Échap = Annuler).
			local qTitle, qSub, qOk, qYes, qNo, qVeil, qOkBg, qOkTx
			if L.pendYes and S.pend and S.concerts[S.pend] then
				qTitle = "Remplacer la grille par « " .. S.concerts[S.pend].name .. " » ?"
				qSub = "La grille actuelle n'est pas mémorisée."
				qOk, qYes, qNo, qVeil = "Remplacer", L.pendYes, L.pendNo, 0.35 -- (voile léger : l'aperçu reste visible)
				qOkBg, qOkTx = nil, {0.66, 0.78, 0.98} -- (bleu, comme Annuler)
			elseif L.owYes and S.owConfirm and S.concerts[S.owConfirm] then
				qTitle = "Écraser « " .. S.concerts[S.owConfirm].name .. " » ?"
				qSub = "Elle prendra les presets de la grille."
				qOk, qYes, qNo, qVeil = "Écraser", L.owYes, L.owNo, 0.55
				qOkBg, qOkTx = nil, {1.000, 0.706, 0.671}
			elseif L.delYes and S.delAsk then
				local d = S.delAsk
				if d.kind == "preset" then
					qTitle, qSub = "Supprimer « " .. (d.title or "") .. " » ?", "C'est définitif."
				else
					qTitle, qSub = "Supprimer la setlist « " .. (d.name or "") .. " » ?", "Ses presets restent dans la bibliothèque."
				end
				qOk, qYes, qNo, qVeil = "Supprimer", L.delYes, L.delNo, 0.55
				qOkBg, qOkTx = nil, {1.000, 0.706, 0.671} -- rouge d'erreur clair
			end
			if qTitle then
				local W = gfx.w
				local vy, vh = Theme.scrollY(), Theme.viewHeight()
				gfx.set(0, 0, 0, qVeil)
				gfx.rect(0, vy, W, vh, 1)
				local function pill(x0, y0, w0, h0, r0, c)
					r0 = math.floor(math.max(0, math.min(r0, (w0 - 1) / 2, (h0 - 1) / 2)))
					gfx.set(c[1], c[2], c[3], 1)
					gfx.rect(x0 + r0, y0, w0 - 2 * r0, h0, 1)
					gfx.rect(x0, y0 + r0, w0, h0 - 2 * r0, 1)
					for _, p in ipairs({ {x0 + r0, y0 + r0}, {x0 + w0 - r0 - 1, y0 + r0}, {x0 + r0, y0 + h0 - r0 - 1}, {x0 + w0 - r0 - 1, y0 + h0 - r0 - 1} }) do
						gfx.circle(p[1], p[2], r0, 1, 1)
					end
				end
				local P, BH2, BF, BG = 20, 31, 19, 8 -- marge, hauteur et police des boutons, écart
				local FT, FS = 34, 28 -- titre et précision : tailles des textes de la zone centrale
				-- largeurs : la fenêtre prend celle de sa phrase (sans dépasser CC)
				gfx.setfont(1, Theme.font, FT)
				local tw = gfx.measurestr(qTitle)
				gfx.setfont(1, Theme.font, FS)
				local sw = gfx.measurestr(qSub)
				gfx.setfont(1, Theme.font, BF)
				local bw1 = math.max(68, gfx.measurestr("Annuler") + 24)
				local bw2 = math.max(68, gfx.measurestr(qOk) + 24)
				local maxTW = W - 2 * PAD - 2 * P
				local inner = math.min(maxTW, math.max(tw, sw, bw1 + BG + bw2))
				local function wrap(t, size, flags)
					gfx.setfont(1, Theme.font, size, flags or 0)
					local out, cur = {}, ""
					for w in t:gmatch("%S+") do
						local c = cur == "" and w or (cur .. " " .. w)
						if gfx.measurestr(c) > inner and cur ~= "" then out[#out + 1] = cur cur = w else cur = c end
					end
					out[#out + 1] = cur
					return out
				end
				local tl, sl = wrap(qTitle, FT), wrap(qSub, FS)
				gfx.setfont(1, Theme.font, FT)
				local _, th = gfx.measurestr("Ag")
				gfx.setfont(1, Theme.font, FS)
				local _, sh = gfx.measurestr("Ag")
				local bw, bh = inner + 2 * P, P - 4 + #tl * th + 2 + #sl * sh + 14 + BH2 + 14
				local bx = math.floor((W - bw) / 2)
				local by = math.floor(vy + math.max(PAD, (vh - bh) / 2))
				local C = Theme.C
				local bg = C.panel2 or C.panel or Theme.mix(WdwBgDefault, C.text or {1, 1, 1}, 0.08) -- couleurs du thème
				pill(bx, by, bw, bh, 20, bg)
				local yy = by + P - 4
				local tc = C.text or {0.9, 0.93, 0.95}
				gfx.set(tc[1], tc[2], tc[3], 1)
				gfx.setfont(1, Theme.font, FT)
				for _, l in ipairs(tl) do gfx.x, gfx.y = bx + P, yy gfx.drawstr(l) yy = yy + th end
				yy = yy + 2
				local sc = Theme.mix(tc, bg, 0.25)
				gfx.set(sc[1], sc[2], sc[3], 1)
				gfx.setfont(1, Theme.font, FS)
				for _, l in ipairs(sl) do gfx.x, gfx.y = bx + P, yy gfx.drawstr(l) yy = yy + sh end
				yy = yy + 14
				-- boutons centrés ; zone de toucher : 50 px de haut au moins
				local x1 = math.floor(bx + (bw - (bw1 + BG + bw2)) / 2)
				local hitH = math.max(50, BH2)
				local defs = {
					-- fonds légers : la couleur du texte, très diluée dans le fond de la fenêtre
					{ b = qNo, x = x1, w = bw1, txt = "Annuler", bg = Theme.mix(bg, {0.66, 0.78, 0.98}, 0.16), fg = {0.66, 0.78, 0.98} },
					{ b = qYes, x = x1 + bw1 + BG, w = bw2, txt = qOk, bg = Theme.mix(bg, qOkTx, 0.18), fg = qOkTx },
				}
				for _, d in ipairs(defs) do
					local b2 = d.b
					b2.modal = true
					b2.x, b2.y, b2.width, b2.height = d.x - BG / 2, yy - (hitH - BH2) / 2, d.w + BG, hitH
					local hov = IsHovered(b2)
					local down = hov and (gfx.mouse_cap & 1) == 1
					local c = d.bg
					if hov then c = Theme.mix(c, d.fg, down and 0.12 or 0.08) end -- calque d'état Material
					-- même forme que les boutons de la grille : rectangle arrondi (14 px pour 58 de haut, à l'échelle)
					-- et fin contour plus sombre
					local yb = yy + (down and 1 or 0)
					local rr = math.max(4, math.floor(14 * BH2 / 58 + 0.5))
					local bc = Theme.mix(c, {0, 0, 0}, 0.35)
					pill(d.x, yb, d.w, BH2, rr, bc)
					pill(d.x + 1, yb + 1, d.w - 2, BH2 - 2, rr - 1, c)
					gfx.set(d.fg[1], d.fg[2], d.fg[3], 1)
					gfx.setfont(1, Theme.font, BF)
					local lw, lh = gfx.measurestr(d.txt)
					gfx.x, gfx.y = d.x + (d.w - lw) / 2, yy + (BH2 - lh) / 2 + (down and 1 or 0)
					gfx.drawstr(d.txt)
					if b2:Clicked() then b2.action(b2) end
				end
			end
			if not gd then return end
			local mx2, my2 = gfx.mouse_x, gfx.mouse_y
			if gd.kind == "set" and z then frame({0.81, 0.58, 0.85}, z.x + 2, z.y, z.width - 4, z.height) end
			local ac = {0.52, 0.72, 0.92}
			if (gd.kind == "lib" or gd.kind == "grid") and gd.to and gd.to.grid then -- trait d'insertion dans la grille
				local tb = gd.to.b
				gfx.set(ac[1], ac[2], ac[3], 1)
				if tb and gd.to.horiz then
					local ly = gd.to.after and (tb.y + tb.height + PAD / 2 - 3) or (tb.y - PAD / 2 - 3)
					gfx.rect(tb.x - 4, math.floor(ly), tb.width + 8, 6, 1)
				elseif tb then
					local lx = gd.to.after and (tb.x + tb.width + PAD / 2 - 3) or (tb.x - PAD / 2 - 3)
					gfx.rect(math.floor(lx), tb.y - 4, 6, tb.height + 8, 1)
				elseif z then
					gfx.rect(PAD, z.y + GAP / 2, 6, 58, 1)
				end
			end
			if not (gd.to and gd.to.trash and not gd.to.wing) then gd.trashK, gd.trashT = nil, nil end
			if gd.to and gd.to.trash and not gd.to.wing then -- au-dessus de la poubelle : cadre rouge (possible) ou gris (refusé)
				local trash
				for _, b in ipairs(L.bottom or {}) do if b.role == "del" then trash = b end end
				if trash then
					-- la poubelle visée double de taille (en grandissant vers le haut, centrée sur elle-même)
					local now2 = reaper.time_precise()
					gd.trashK = math.min(2, (gd.trashK or 1) + (now2 - (gd.trashT or now2)) * 8)
					gd.trashT = now2
					local k = gd.trashK
					local x0, y0, w0, h0 = trash.x, trash.y, trash.width, trash.height
					local w2, h2 = math.floor(w0 * k), math.floor(h0 * k)
					trash.x, trash.y, trash.width, trash.height = math.floor(x0 + w0 / 2 - w2 / 2), y0 + h0 - h2, w2, h2
					trash.offset = 2
					trash:draw()
					local tx, ty, tw2, th2 = trash.x, trash.y, trash.width, trash.height
					trash.x, trash.y, trash.width, trash.height = x0, y0, w0, h0
					frame(gd.to.ok and {0.90, 0.30, 0.25} or {0.5, 0.5, 0.5}, tx - 5, ty - 5, tw2 + 10, th2 + 10)
					gfx.setfont(1, Theme.font, 20)
					local t = gd.to.ok and "supprimer" or "impossible : générique ou attribué"
					if gd.kind == "grid" and gd.to.ok then t = "retirer de la grille" end
					local tw, th = gfx.measurestr(t)
					gfx.set(gd.to.ok and 0.95 or 0.7, gd.to.ok and 0.6 or 0.7, gd.to.ok and 0.6 or 0.7, 1)
					gfx.x, gfx.y = math.max(4, math.min(gfx.w - tw - 4, tx + tw2 / 2 - tw / 2)), ty - th - 12
					gfx.drawstr(t)
				end
			end
			-- (vers la bibliothèque : plus de texte « retirer de la grille », inutile — 29/11/2026)
			-- l'objet sous le doigt (dessiné ici sur le milieu, et aussi par les ailes : visible partout)
			local function ghost(mx2, my2)
			if gd.kind == "grid" and gd.b then
				local db = gd.b
				local ox, oy = db.x, db.y
				db.x, db.y = mx2 - (gd.x0 - ox), my2 - (gd.y0 - oy)
				db.IsHovered = false
				db:draw()
				db.x, db.y = ox, oy
			elseif gd.kind == "lib" or gd.kind == "concert" then
				local title = gd.kind == "lib" and (gd.hit and gd.hit.title or "")
					or (gd.hit and S.concerts[gd.hit.idx] and S.concerts[gd.hit.idx].name or "")
				-- le bouton d'origine lui-même (même taille, couleur, police, coins), sous le doigt
				local c = S.concerts[gd.hit and gd.hit.idx or 0]
				local bg = gd.kind == "lib" and PresetColor(gd.hit.file)
					or ((c and c.name == S.concert) and PRESET_CUR or CONCERT_BG)
				local cache = gd.kind == "lib" and S.libBtns and S.libBtns[gd.hit.file]
					or (gd.kind == "concert" and S.conBtns and S.conBtns[gd.hit.idx])
				local w = cache and cache.b.width or (gd.hit.w or 200)
				local h = cache and cache.b.height or (gd.kind == "lib" and ROWH or CROWH)
				local x, y = mx2 - w / 2, my2 - h / 2
				if cache then
					local b = cache.b
					local ox, oy, oc, ofc = b.x, b.y, b.BgColor, b.FtColor
					b.x, b.y = x, y
					b.BgColor, b.BgDefault, b.FtColor = bg, bg, PresetText(bg)
					b.IsHovered, b.offset = false, 1
					b:draw()
					b.x, b.y, b.BgColor, b.BgDefault, b.FtColor = ox, oy, oc, oc, ofc
				else
					gfx.set(bg[1], bg[2], bg[3], 1)
					gfx.roundrect(x, y, w, h, 14, 1)
					WingText(title, x, y, w, h, PresetText(bg), 30, true)
				end
			elseif gd.kind == "sec" and gd.hit then -- la ligne de titre elle-même, telle qu'affichée, sous le doigt
				local panel = WingColors()
				local tx = Theme.C.text or {0.9, 0.9, 0.9}
				local w = (S.libW or 320) - GRIPW - 2 * WPAD + 12
				local h = 48
				local x, y = mx2 - w / 2, my2 - h / 2
				gfx.set(0, 0, 0, 0.35) -- ombre : la ligne est soulevée
				gfx.roundrect(x + 3, y + 5, w, h, 14, 1)
				local hc = Theme.mix(panel, tx, 0.14)
				gfx.set(hc[1], hc[2], hc[3], 1)
				gfx.rect(x + 14, y, w - 28, h, 1) gfx.rect(x, y + 14, w, h - 28, 1)
				for _, p in ipairs({ {x + 14, y + 14}, {x + w - 15, y + 14}, {x + 14, y + h - 15}, {x + w - 15, y + h - 15} }) do gfx.circle(p[1], p[2], 14, 1, 1) end
				local tc = Theme.mix(panel, tx, 0.82)
				gfx.setfont(1, Theme.font, 26)
				local _, th = gfx.measurestr(gd.hit.title or "")
				gfx.set(tc[1], tc[2], tc[3], 1)
				gfx.x, gfx.y = x + 8, y + math.floor((h - th) / 2)
				gfx.drawstr(gd.hit.title or "")
				local cc = Theme.mix(panel, tx, 0.45)
				gfx.set(cc[1], cc[2], cc[3], 1)
				local cx, cy = x + w - 20, y + h / 2
				local folded = S.libFold[gd.hit.key]
				for d = -1, 1 do
					if folded then gfx.line(cx - 7, cy - 3 + d, cx, cy + 4 + d, 1) gfx.line(cx, cy + 4 + d, cx + 7, cy - 3 + d, 1)
					else gfx.line(cx - 7, cy + 3 + d, cx, cy - 4 + d, 1) gfx.line(cx, cy - 4 + d, cx + 7, cy + 3 + d, 1) end
				end
			elseif gd.kind == "set" then -- miniature de la grille
				local n = #(S.grid or {})
				local w, cw2, ch2 = 110, 47, 11
				local rows = math.ceil(math.min(n, 8) / 2)
				local h = 10 + rows * (ch2 + 3) + 18
				local x, y = mx2 - w / 2, my2 - 20
				local bg = WdwBgDefault
				gfx.set(bg[1], bg[2], bg[3], 1)
				gfx.rect(x, y, w, h, 1)
				frame({0.81, 0.58, 0.85}, x, y, w, h, 2)
				gfx.set(0.24, 0.40, 0.60, 1)
				for k = 0, math.min(n, 8) - 1 do
					gfx.rect(x + 6 + (k % 2) * (cw2 + 4), y + 6 + math.floor(k / 2) * (ch2 + 3), cw2, ch2, 1)
				end
				gfx.setfont(1, Theme.font, 14)
				local t = n .. " presets"
				local tw = gfx.measurestr(t)
				local tc = BestTextCol(bg)
				gfx.set(tc[1], tc[2], tc[3], 1)
				gfx.x, gfx.y = x + (w - tw) / 2, y + h - 17
				gfx.drawstr(t)
			end
			end
			ghost(mx2, my2)
			S.ghost = { fn = ghost, x = mx2, y = my2 }
		end

		-- barre du bas, toujours collée en bas
		local rep = song and reaper.GetSetRepeatEx(song, -1) == 1
		local snapOpen = LSnapAlive()
		if S.note then
			if reaper.time_precise() > S.note.untilT then S.note = nil
			else -- « snackbar » Material : bandeau sombre inversé, centré au-dessus de la barre du bas
				gfx.setfont(1, Theme.font, 20)
				local t = S.note.text
				local maxw = gfx.w - 2 * PAD - 32
				while #t > 4 and gfx.measurestr(t) > maxw do
					local ok, o = pcall(utf8.offset, t, -2)
					t = t:sub(1, ((ok and o) or #t) - 1) .. "…"
				end
				local tw, th = gfx.measurestr(t)
				local w0, h0 = tw + 32, math.max(44, th + 20)
				local x0 = math.floor((gfx.w - w0) / 2)
				local y0 = math.floor(gfx.h - (S.concertMode and 0 or (ICN + PAD)) - PAD - h0 - 8)
				local sb = {0.890, 0.886, 0.902} -- surface inverse (thème sombre)
				gfx.set(0, 0, 0, 0.3)
				gfx.roundrect(x0 + 1, y0 + 3, w0 - 1, h0 - 1, 6, 1)
				gfx.set(sb[1], sb[2], sb[3], 1)
				gfx.roundrect(x0, y0, w0 - 1, h0 - 1, 6, 1)
				gfx.rect(x0 + 3, y0 + 3, w0 - 6, h0 - 6, 1)
				gfx.set(0.184, 0.188, 0.200, 1)
				gfx.x, gfx.y = x0 + 16, y0 + (h0 - th) / 2
				gfx.drawstr(t)
			end
		end
		for _, b in ipairs(L.bottom) do
			b.y = gfx.h - b.height - PAD
			local on = (b.role == "repeat" and rep) or (b.role == "play" and song and isPlaying(song))
				or (b.role == "met" and MetState(BpmProj()) == 1)
				or (b.role == "count" and S.decompte) or (b.role == "snap" and snapOpen)
				or (b.role == "fx" and (function() -- fenêtre de l'instrument de Player ouverte
					local tr = reaper.GetTrack(PlayerProj, 0)
					local fx
					if tr then local _ _, fx = ActiveInst(tr) end
					return fx and reaper.TrackFX_GetOpen(tr, fx) or false
				end)())
			-- (03/12/2026) bascules (règle de la Main toolbar) : clair + cadre si actif, sombre sans cadre sinon ;
			-- ▶/■ et vidéo gardent leurs vues (l'icône de lecture change d'elle-même)
			-- (04/12/2026) seules les vraies bascules ; les actions (nouveau, enregistrer, supprimer…) restent normales
			local tg = b.role == "met" or b.role == "count" or b.role == "repeat" or b.role == "snap" or b.role == "fx"
			if not tg then
				b.toggle = nil
				b.offset = (on and 3) or (IsHovered(b) and 2) or 1
			else
				b.toggle = on and true or false
			end
			if b.role == "video" then
				if song and L.hasVideo then run(b) end -- comme avant : visible seulement s'il y a de la vidéo
			elseif (b.role == "repeat" or b.role == "play") and not song then
				b:draw() -- pas de morceau : bouton voilé
				gfx.set(WdwBgDefault[1], WdwBgDefault[2], WdwBgDefault[3], 0.6)
				gfx.rect(b.x, b.y, b.width, b.height, 1)
			else
				run(b)
			end
		end
		DrawOverlay()
	end

	------------------------------------------------------------------------------- FENÊTRE
	local MainW = GetWSize() or 1200
	local width = math.floor(MainW * 2 / 3)
	local savedW, savedH = Theme.savedSize(KEY)
	if not savedW then savedW, savedH = Theme.savedSize("Live") end -- taille gardée de l'ancien nom « Live »
	if savedW then width = savedW end
	local wx, wy = LoadWindowPos(WIN)
	gfx.w = width
	S.width = width
	gfx.clear = rgbToHex(WdwBgDefault)
	-- créée minuscule (1 × 1) : Windows la montre d'abord blanche le temps de la créer (« fantôme blanc ») ;
	-- elle est rendue invisible, puis prend sa vraie taille (REAPER ramène une position hors de l'écran à (0, 0) :
	-- créer hors de l'écran ne marchait pas)
	-- 2e essai (30/11/2026) : créée loin hors de l'écran (20000, 20000 ; -32000 est la position réservée aux
	-- fenêtres réduites, REAPER la ramenait en (0, 0)), puis amenée à sa place à la 1re image, déjà invisible
	-- (30/11/2026 : REAPER ramène aussi 20000 dans l'écran ; le petit carré de Windows naît donc au CENTRE de la
	-- place de CC, et l'animation d'ouverture part de lui)
	-- (la taille et la place définitives ne sont données qu'à la 1re image de la boucle, quand la fenêtre est
	-- vraiment invisible : les donner tout de suite l'agrandissait alors qu'elle était encore visible, en noir)
	-- (né au centre de la place qu'il va prendre : celle de sa présentation, mémorisée, sinon la position et la
	-- taille enregistrées ; le carré grandit alors sur place)
	local fx, fy, fw, fh = wx, wy, width, savedH or 800
	do
		local v = reaper.GetExtState(WIN, "Rect_" .. ((valid(S.target) and not S.presetView) and "regions" or "scene"))
		local a, b2, c, d = v:match("^(%-?%d+),(%-?%d+),(%d+),(%d+)$")
		if a then fx, fy, fw, fh = tonumber(a), tonumber(b2), tonumber(c), tonumber(d) end
	end
	local initX, initY = math.floor(fx + fw / 2 - 65), math.floor(fy + (fh + Theme.barH) / 2 - 65)
	gfx.init(KEY, 1, 1, 0, initX, initY)
	Theme.hideBriefly()
	Theme.resizable(KEY, 300, 300) -- largeur mini réelle : celle de la barre (Theme.barMinW)
	Theme.setWings(DrawWings) -- bibliothèque et concerts (ailes qui élargissent la fenêtre)
	Theme.hideBriefly() -- invisible dès sa création : elle n'apparaît qu'une fois placée (voir la boucle, S.openN)
	Theme.setNoLeftResize(true) -- bord gauche : largeur de la bibliothèque (voir les gestes, « edgeL »)
	-- triangles de la barre du haut : déplier / replier la bibliothèque (à gauche) et les setlists (à droite)
	Theme.setBarPanels({
		visible = function() return not (valid(S.target) and not S.presetView) and not S.concertMode end,
		L = { open = function() return S.libOpen end, progress = function() return S.libE or 0 end,
			toggle = function() S.libOpen = not S.libOpen StageIni.Set("CC", "bibliotheque", S.libOpen and "1" or "0") S.dirty = true end },
		R = { open = function() return S.conOpen end, progress = function() return S.conE or 0 end,
			toggle = function() S.conOpen = not S.conOpen StageIni.Set("CC", "setlists", S.conOpen and "1" or "0") S.dirty = true end },
	})
	-- premier affichage immédiat (fond + barre) : sinon la fenêtre reste blanche le temps de préparer
	-- les boutons (Build), d'où un « fantôme » blanc à l'ouverture
	gfx.update()
	-- zone vide (aucun bouton, aucune frise, liste fermée) : glisser déplace la fenêtre
	local function hitAny(t, x, y, depth)
		for _, v in pairs(t) do
			if type(v) == "table" then
				if type(v.x) == "number" and type(v.y) == "number" and type(v.width) == "number" and type(v.height) == "number" then
					if x >= v.x and x < v.x + v.width and y >= v.y and y < v.y + v.height then return true end
				elseif depth < 2 and hitAny(v, x, y, depth + 1) then
					return true
				end
			end
		end
		return false
	end
	Theme.setBodyDrag(function(x, y)
		if L.dd or S.dd then return false end
		return not hitAny(L, x, y, 0)
	end)
	-- tirette du morceau dans la barre de titre Stage (à la place du titre « Live »)
	-- Échap : referme d'abord une liste ouverte ; sinon, ferme CC (comme la croix)
	Theme.setEscape(function()
		if S.ren then -- saisie du nom : annulée (une copie toute neuve est supprimée)
			if S.ren.kind == "concert" then S.concertCancel()
			elseif S.ren.isNew then
				os.remove(ChunkFiles.Dir() .. S.ren.file)
				if S.grid then -- (et retirée de la grille ; copie d'un générique : le générique reprend sa place)
					local l, rp = {}, S.ren.replaced
					for _, x in ipairs(S.grid) do
						if x ~= S.ren.file then l[#l + 1] = x elseif rp then l[#l + 1] = rp end
					end
					S.grid = l
					StageSets.SaveGrid(l)
					if rp then ChangePreset((rp:gsub("%.chunk$", ""))) end
				end
				ReloadChunks()
			end
			S.ren = nil S.dirty = true return true
		end
		if S.dd then S.dd = false S.dirty = true return true end
		if S.pend then S.pend, S.previewFiles = nil, nil S.dirty = true return true end -- remplacement : annulé
		if S.delAsk then S.delAsk = nil S.dirty = true return true end -- suppression : annulée
		if S.linkPick then S.linkPick = nil S.dirty = true return true end -- liaison : annulée
		if S.owConfirm then S.owConfirm = nil S.dirty = true return true end -- écrasement : annulé
		if S.concertMode then S.concertMode = false StageIni.Set("CC", "mode", "preparation") S.dirty = true return true end -- mode concert : retour
	end)
	Theme.setBarMenu({
		label = function() return S.menuLabel or "Morceaux" end,
		-- Scène (aucun morceau) : la tirette se réduit au mot « Morceaux »
		width = function()
			-- un tiers plus étroite qu'avant, puis + 20 % (28/11/2026) ; un titre trop long est coupé avec « … »
			if valid(S.target) then return math.floor((S.menuW or 300) * 2 / 3 * 1.2) end
			return S.wordW or 150
		end,
		click = ToggleList,
		-- mode concert : plus de tirette, le nom du concert, centré dans la barre
		titleOnly = function() if S.concertMode then return S.concert or "" end end,
	})
	-- icône LIVE à droite du menu des morceaux (seulement quand un morceau est choisi)
	-- icône lien à droite du menu des morceaux (30/11/2026, remplace l'icône LIVE et sa liste) : atténuée
	-- quand le morceau n'a pas de set ; la toucher = mode liaison (fond ambre) : toucher un set le lie (il
	-- devient le set actif, sans jouer), toucher le set déjà lié le délie, retoucher l'icône annule.
	-- On peut aussi y déposer un set (comme sur le menu).
	Theme.setBarIcon({
		img = function() return I.LinkLight.Icon end, frames = 1,
		-- (01/12/2026) pas en vue Régions : seulement avec les sets à l'écran (vue des presets)
		visible = function() return valid(S.target) and not S.concertMode and S.presetView end,
		tip = function() return S.linkArm and "Cliquer sur un preset pour lier" or "Lier un preset à ce morceau" end,
		active = function() return S.linkArm == true end,
		-- mode liaison : le fond ne change pas, l'icône (couleur du texte) pulse
		alpha = function()
			if S.linkArm then return 0.65 + 0.35 * math.cos(reaper.time_precise() * 2 * math.pi / 1.2) end
			-- (05/12/2026) au plus 4 fois par seconde : LinkedChunk relit le dossier des presets
			local now = reaper.time_precise()
			if S.linkAlphaT == nil or now - S.linkAlphaT > 0.25 or S.linkAlphaTgt ~= S.target then
				S.linkAlphaT, S.linkAlphaTgt = now, S.target
				S.linkAlphaV = LinkedChunk(S.target) and 1 or 0.4
			end
			return S.linkAlphaV
		end,
		click = function()
			S.linkArm = not S.linkArm
			if S.linkArm and not S.presetView then S.presetView = true end -- (les sets sont dans la vue des presets)
			S.dirty = true
		end,
	})
	-- (05/12/2026) bouton Réglages ⚙ dans la barre de titre de CC : ouvre la fenêtre Réglages (script à part)
	Theme.setGear({ click = function()
		local id = reaper.AddRemoveReaScript(true, 0, StageDir() .. "Stage-Reglages.lua", true)
		if id and id > 0 then reaper.Main_OnCommand(id, 0) end
	end })
	-- mode Player : pas de bouton Disposition (demandé le 27/11/2026 ; le clic droit garde le menu)
	Theme.setStyleHidden(function() return not (valid(S.target) and not S.presetView) end)
	-- (03/12/2026) mode concert : à la place du bouton Disposition, une lune discrète (Material « dark_mode ») ;
	-- la toucher : nuit suivante (plus sombre ; après la plus sombre, retour à la plus claire)
	Theme.setStyleOverride({
		visible = function() return S.concertMode end,
		draw = function(x, y, w, h, hot)
			local C = Theme.C
			if hot then gfx.set(C.hover[1], C.hover[2], C.hover[3], 1) gfx.rect(x, y, w, h - 1, 1) end
			local fg = Theme.mix(C.text, C.panel or C.bg, 0.45) -- (discret)
			gfx.set(fg[1], fg[2], fg[3], 1)
			-- croissant : disque de rayon r moins un disque décalé en haut à droite
			local cx, cy, r = x + w / 2, y + h / 2, 11
			local ox, oy, r2 = cx + 6, cy - 5, 9.5
			for yy = math.floor(cy - r), math.ceil(cy + r) do
				local dy = yy + 0.5 - cy
				if math.abs(dy) < r then
					local dx = math.sqrt(r * r - dy * dy)
					local a, b = cx - dx, cx + dx
					local dy2 = yy + 0.5 - oy
					if math.abs(dy2) < r2 then
						local dx2 = math.sqrt(r2 * r2 - dy2 * dy2)
						local c1, c2 = ox - dx2, ox + dx2
						if c1 > a then gfx.rect(math.floor(a + 0.5), yy, math.floor(math.min(b, c1) - a + 0.5), 1, 1) end
						if c2 < b then gfx.rect(math.floor(c2 + 0.5), yy, math.floor(b - c2 + 0.5), 1, 1) end
					else
						gfx.rect(math.floor(a + 0.5), yy, math.floor(b - a + 0.5), 1, 1)
					end
				end
			end
		end,
		click = function()
			SetNight((NIGHT.k or 1) % #NIGHT_F + 1)
			StageIni.Set("CC", "theme_nuit", tostring(NIGHT.k))
			S.dirty = true
		end,
	})
	-- (remise à zéro rapide : sous la barre, au bout à droite de la rangée du haut — voir Build)
	-- bouton Lane 2 dans la barre de titre Stage : affiche / masque la 2e lane
	Theme.setBarToggle({ label = "Lane 2", inStyle = true, available = function() return S.hasLane2 end,
		get = function() return S.showLane2 end,
		toggle = function()
			S.showLane2 = not S.showLane2
			reaper.SetExtState(WIN, "Lane2", S.showLane2 and "1" or "0", true)
			S.dirty = true
		end })
	-- (6) CC garde le clavier : Échap ferme CC, l'espace est traité par CC (voir SpaceKey)
	-- la 1re mise en page (Build, ~0,2 s) se fait au 1er tour de boucle, APRÈS avoir rendu la main
	-- à REAPER : sinon REAPER reste bloqué pendant Build et Windows montre la nouvelle fenêtre
	-- toute blanche (le « fantôme »), avant même qu'elle soit rendue transparente
	S.dirty = true
	local firstBuild = true

	-- Touche espace dans CC (numéros du récap du 28/11/2026) :
	-- (5) si quelque chose joue (Player ou un morceau), l'espace arrête tout ;
	-- (1)(2) sinon, avec un morceau choisi : lecture du morceau (avec décompte s'il est activé) ;
	-- (4) sans morceau choisi : lecture de Player au tempo du preset, métronome forcé pendant l'écoute
	--     puis remis comme avant à l'arrêt (quelle que soit la façon d'arrêter ; voir MetRestore)
	local function MetSet(on)
		OnProject(PlayerProj, function()
			if (reaper.GetToggleCommandState(40364) == 1) ~= on then reaper.Main_OnCommand(40364, 0) end
		end)
		S.met[PlayerProj] = nil -- l'icône du métronome relit l'état
		S.dirty = true
	end
	local function MetRestore()
		if S.metForced and reaper.time_precise() - S.metForced > 0.3 -- (laisse à la lecture le temps de démarrer)
			and not (valid(PlayerProj) and isPlaying(PlayerProj)) then
			S.metForced = nil
			if valid(PlayerProj) then MetSet(false) end
		end
	end
	local function SpaceKey()
		local aP = CmAProj() -- (03/12/2026) mode concert, bande ouverte : comme ▶/■ de la bande
		if aP then ToggleSong(aP) return end
		local stopped, i = false, 0
		while true do
			local p = reaper.EnumProjects(i)
			if not p then break end
			if (reaper.GetPlayStateEx(p) & 1) == 1 then reaper.OnStopButtonEx(p) stopped = true end
			i = i + 1
		end
		if stopped then return end
		if valid(S.target) then PlaySong()
		elseif valid(PlayerProj) then
			if OnProject(PlayerProj, function() return reaper.GetToggleCommandState(40364) end) ~= 1 then
				MetSet(true) S.metForced = reaper.time_precise()
			end
			reaper.OnPlayButtonEx(PlayerProj)
		end
	end

	local function Quit()
		if S.metForced and valid(PlayerProj) then S.metForced = nil MetSet(false) end
		SaveWindowPos(WIN)
		reaper.SetExtState(WIN, "Running", "false", false)
		reaper.SetExtState(WIN, "PresetDirty", "", false)
		CloseAllFXWindows()
		gfx.quit()
		liveToggle(0)
	end
	StageLiveExit = Quit
	-- (05/12/2026) croix de la fenêtre CC : fermeture + déchargement du Player de CC, comme le retour en mode normal
	local function QuitClose()
		Quit()
		local ok, err = pcall(dofile, StageDir() .. "Stage-ToNormal.lua")
		if not ok then reaper.ShowConsoleMsg("Stage : " .. tostring(err) .. "\n") end
	end

	local function Loop()
		local char = gfx.getchar()
		if char == -1 then QuitClose() return end
		if S.quit then Quit() return end
		if S.ren then -- saisie du nom d'un preset : toutes les touches vont à la zone (l'espace aussi)
			local c = char
			while c and c > 0 and S.ren do RenameKey(c) c = gfx.getchar() end
			if c == -1 then QuitClose() return end
			char = 0
			-- toucher ailleurs que dans la zone : valider
			local dn = (gfx.mouse_cap & 1) == 1
			if S.ren and dn and not S.ren.down then
				local zb = S.ren.kind == "concert" and S.ren.zone or nil -- (case du concert, dans l'aile droite)
				if not zb then for _, b in ipairs(L.presets or {}) do if b.file == S.ren.file then zb = b end end end
				if not zb or not (gfx.mouse_x >= zb.x and gfx.mouse_x < zb.x + zb.width
					and gfx.mouse_y >= zb.y and gfx.mouse_y < zb.y + zb.height) then RenameCommit()
				elseif S.ren.kind ~= "concert" then RenamePlaceCaret(gfx.mouse_x) end -- toucher dans la zone : place le curseur
			end
			if S.ren then S.ren.down = dn end
		end
		if not valid(PlayerProj) then Quit() return end
		reaper.SetExtState(WIN, "Running", tostring(reaper.time_precise()), false)
		Poll()
		if S.metForced then MetRestore() end
		if S.refocus and S.refocus[1] and reaper.time_precise() >= S.refocus[1] then
			table.remove(S.refocus, 1)
			local h = Theme.hwnd()
			if h and reaper.JS_Window_SetFocus then reaper.JS_Window_SetFocus(h) end
		end
		if not Theme.resizing() and gfx.w and gfx.w > 0 and math.abs(gfx.w - S.width) > 2 then S.dirty = true end
		-- Scène : le nombre de colonnes dépend aussi de la hauteur
		if not Theme.resizing() and S.mode == "scene" then
			local vh = math.floor(Theme.viewHeight() or 0)
			if S.viewH and math.abs(vh - S.viewH) > 2 then S.dirty = true end
			S.viewH = vh
		end
		-- (03/12/2026) action GoStage (démarrage de Player) : écran Scène, directement en mode concert
		-- (Stage-GoStage.lua pose la demande ; CC déjà ouvert ou qui démarre)
		-- (04/12/2026) barres d'outils de contexte : la barre suit la vue ; demandes de ses boutons
		StageSetToolbar(S.concertMode and 4 or ((valid(S.target) and not S.presetView) and 3 or 1)) -- (05/12/2026) 4 = barre vide (concert)
		StageSetModeView((valid(S.target) and not S.presetView) and "regions" or "prep")
		local tbCmd = reaper.GetExtState(WIN, "TB")
		if tbCmd ~= "" then
			reaper.DeleteExtState(WIN, "TB", false)
			if tbCmd == "regions" and not S.concertMode then
				if valid(S.target) then S.presetView = false
				elseif valid(S.lastTarget) and S.lastTarget ~= PlayerProj then SetTarget(S.lastTarget) S.presetView = false
				else ToggleList() end -- (aucun morceau : la liste des morceaux s'ouvre)
				S.dirty = true
			elseif tbCmd == "prep" and not S.concertMode then
				if valid(S.target) then S.presetView = true end
				S.dd = false
				S.dirty = true
			elseif tbCmd == "live" then
				-- (04/12/2026) comme le LIVE de CC : setlist modifiée non enregistrée -> pas de départ, le bouton
				-- « enregistrer » (disquette) clignote ; aucune setlist active -> la première
				if ConcertIndex(S.concert) and GridDirty() then
					S.cpFlash = reaper.time_precise()
					S.dirty = true
				else
					local k = ConcertIndex(S.concert) or (S.concerts and S.concerts[1] and 1)
					if k then
						if valid(S.target) then GoScene() end
						ConcertPlay(k)
					end
				end
			elseif tbCmd == "savepreset" and not S.concertMode and (S.presetDirty or "") ~= "" then
				-- (05/12/2026) icône « enregistrer le preset de CC » de la fenêtre Instruments
				local found
				for _, b in ipairs(L.presets or {}) do if b.label == S.preset then found = b end end
				EnsurePlayer()
				local f = S.preset .. ".chunk"
				if SavePreset(f) == f and found then FlashButton(found) end
				S.dirty = true
			elseif tbCmd == "revertpreset" and not S.concertMode and (S.presetDirty or "") ~= "" then
				-- (05/12/2026) Instruments fermé sans mise à jour : Player reprend le son du preset enregistré
				local f
				for _, c in ipairs(S.chunks or {}) do if c.Titre == S.preset then f = c.file end end
				EnsurePlayer()
				local track = reaper.GetTrack(PlayerProj, 0)
				if f and track then
					if reaper.CountTrackMediaItems(track) ~= 0 and isPlaying(PlayerProj) then reaper.OnStopButtonEx(PlayerProj) end
					CloseAllFXWindows()
					LoadTheChunk(f)
					S.instRef = nil
				end
				S.dirty = true
			elseif tbCmd == "met" then -- métronome du morceau écouté (ou de Player)
				local p = BpmProj()
				S.met[p] = OnProject(p, function()
					if reaper.GetToggleCommandState(40364) == 1 then reaper.Main_OnCommand(41746, 0) else reaper.Main_OnCommand(41745, 0) end
					return reaper.GetToggleCommandState(40364)
				end)
			end
		end
		-- boutons « métronome du morceau » et « réglages » des barres : allumés selon leur état
		if not S.tbT or reaper.time_precise() - S.tbT > 0.25 then
			S.tbT = reaper.time_precise()
			-- morceau choisi publié pour Snapshots (aussi celui retrouvé au démarrage) ; bouton Snapshots
			-- des barres : grisé sans morceau (Snapshots ne montre jamais ceux de Player)
			-- (04/12/2026) sécurité : déroulant vide, set actuel lié à un morceau ouvert -> le déroulant le prend
			-- (plusieurs liés et ouverts : le premier, c'est-à-dire le morceau par défaut).
			-- Seulement au démarrage de CC, au changement de set et au retour du mode concert (pendant 5 s) :
			-- un déroulant vidé à la main (morceau fermé, Scène) reste vide.
			local nowA = reaper.time_precise()
			if S.autoPreset ~= S.preset then S.autoPreset = S.preset S.autoTgtUntil = nowA + 5 end
			if S.prevCM and not S.concertMode then S.autoTgtUntil = nowA + 5 end
			S.prevCM = S.concertMode
			if valid(S.target) then S.autoTgtUntil = nil end
			if S.autoTgtUntil and nowA > S.autoTgtUntil then S.autoTgtUntil = nil end
			if S.autoTgtUntil and not S.concertMode and not valid(S.target) then
				local open = {}
				for _, t in ipairs(OpenTabs()) do open[NormKey(t.fn)] = t.proj end
				for _, sg in ipairs(CmASongs()) do
					local p = open[NormKey(sg.path)]
					if p and p ~= PlayerProj then SetTarget(p) break end
				end
			end
			-- (05/12/2026) preset actif modifié par la fenêtre Instruments : réglage d'instrument de Player
			-- différent de celui relevé au chargement (ou à l'enregistrement) du preset
			do
				local pr = (not S.concertMode and S.preset and S.preset ~= "" and S.preset ~= "Aucun") and S.preset or nil
				local tr = pr and valid(PlayerProj) and reaper.GetTrack(PlayerProj, 0)
				local iv = tr and select(2, reaper.GetSetMediaTrackInfo_String(tr, "P_EXT:StageInstPreset", "", false)) or ""
				if pr and not (S.instRef and S.instRef.preset == pr) then S.instRef = { preset = pr, val = iv } end
				local pd = (pr and S.instRef and iv ~= S.instRef.val) and pr or ""
				if S.presetDirty ~= pd then
					S.presetDirty = pd
					reaper.SetExtState(WIN, "PresetDirty", pd, false)
					S.dirty = true
				end
			end
			if S.tbPlayerFn ~= PlayerFn then
				S.tbPlayerFn = PlayerFn StageRememberPlayer(PlayerFn)
				if StageMeterEnsure then pcall(StageMeterEnsure, PlayerProj) end -- (05/12/2026) JSFX de niveau
				reaper.SetExtState(WIN, "PlayerFile", PlayerFn or "", false) -- (05/12/2026) pour la sortie de CC (Stage-ToNormal)
			end
			local tf = valid(S.target) and S.target ~= PlayerProj and projFile(S.target) or ""
			if S.tbTgt ~= tf then S.tbTgt = tf reaper.SetExtState(WIN, "Target", tf, false) end
			local sc = StageTBScriptCmd("Snapshots")
			local ss = tf ~= "" and 1 or 0
			if sc and S.tbSnap ~= ss then S.tbSnap = ss reaper.SetToggleCommandState(0, sc, ss) reaper.RefreshToolbar2(0, sc) end
			-- (05/12/2026) LIVE des barres : en couleur seulement si la setlist active est enregistrée
			local lc = StageTBScriptCmd("GoLive")
			local ls = (ConcertIndex(S.concert) and not GridDirty()) and 1 or 0
			if lc and S.tbLive ~= ls then S.tbLive = ls reaper.SetToggleCommandState(0, lc, ls) reaper.RefreshToolbar2(0, lc) end
			local mc, fc = StageTBScriptCmd("SongMetro"), StageTBScriptCmd("ToggleFX")
			local ms = MetState(BpmProj()) == 1 and 1 or 0
			if mc and S.tbMet ~= ms then S.tbMet = ms reaper.SetToggleCommandState(0, mc, ms) reaper.RefreshToolbar2(0, mc) end
			local tr = reaper.GetTrack(PlayerProj, 0)
			local fx
			if tr then local _ _, fx = ActiveInst(tr) end
			local fs = (fx and reaper.TrackFX_GetOpen(tr, fx)) and 1 or 0
			if fc and S.tbFx ~= fs then S.tbFx = fs reaper.SetToggleCommandState(0, fc, fs) reaper.RefreshToolbar2(0, fc) end
		end
		if reaper.GetExtState(WIN, "GoConcert") == "1" and S.wantPrepUntil and reaper.time_precise() < S.wantPrepUntil then
			reaper.DeleteExtState(WIN, "GoConcert", false) -- (04/12/2026) « Charger Player » : on reste en Préparation
		end
		if reaper.GetExtState(WIN, "GoConcert") == "1" then
			reaper.DeleteExtState(WIN, "GoConcert", false)
			if valid(S.target) then GoScene() end
			local k = ConcertIndex(S.concert) or (S.concerts and S.concerts[1] and 1)
			if k then ConcertPlay(k) end
		end
		Theme.noTips = S.concertMode -- (mode concert : pas de bulles d'aide)
		-- mode concert : la frise suit le set actif (autre set : autre morceau)
		if S.concertMode and S.preset ~= S.cmFrisePreset then
			S.cmFrisePreset = S.preset
			S.dirty = true
			if S.cmA.open then CmAClose() end -- (03/12/2026) autre set : la bande d'analyse se ferme
			-- et tout morceau qui joue s'arrête (lancé par la bande, l'espace ou REAPER) ; Player continue
			local i = 0
			while true do
				local pj = reaper.EnumProjects(i)
				if not pj then break end
				if pj ~= PlayerProj and (reaper.GetPlayStateEx(pj) & 1) == 1 then reaper.OnStopButtonEx(pj) end
				i = i + 1
			end
		end
		-- bande d'analyse : fermée à la sortie du mode concert (morceaux ouverts par la boussole refermés),
		-- ou si son morceau a été fermé ; dépliage animé (0,3 s), la grille est poussée à chaque image
		if not S.concertMode and (S.cmA.proj or next(S.cmA.opened)) then CmAEnd() end
		if S.cmA.open and not CmAProj() then S.cmA.open = false S.dirty = true end
		do
			local a = S.cmA
			local now = reaper.time_precise()
			local dt = math.min(0.1, now - (a.t or now))
			a.t = now
			local tgt = (S.concertMode and a.open) and 1 or 0
			if a.k ~= tgt then
				a.k = tgt > a.k and math.min(1, a.k + dt / 0.3) or math.max(0, a.k - dt / 0.3)
				a.e = a.k < 0.5 and 2 * a.k * a.k or 1 - (-2 * a.k + 2) ^ 2 / 2
				S.dirty, S.pdRelayout = true, true
			end
		end
		local idleSkip = false -- (05/12/2026) mode repos retiré : un toucher bref au repos pouvait être perdu
		-- (pendant un glisser de preset, le tiroir qui s'ouvre / se ferme au survol demande une mise en page)
		if (S.dirty and ((gfx.mouse_cap & 1) == 0 or S.pdRelayout)) or firstBuild then
			S.pdRelayout = nil
			Build()
			if firstBuild then
				firstBuild = false
				if not savedH and L.contentH then Theme.resizeTo(width, L.contentH) end
			end
		end
		if idleSkip then
			gfx.clear = -1 -- (image précédente gardée telle quelle)
		else
			gfx.clear = rgbToHex(WdwBgDefault)
			DrawMain()
			if L.dd and S.dd then DrawDropdown() end -- fermée : elle disparaît tout de suite (sans attendre la reconstruction)
			if S.linkPick then DrawLinkPick() end -- (par-dessus tout)
		end
		-- (Échap : referme la liste si elle est ouverte, sinon ferme CC ; voir Theme.setEscape)
		if char == 32 then SpaceKey() end -- espace : voir SpaceKey (1, 2, 3, 5)
		if not idleSkip then gfx.update() end
		-- ouverture : la fenêtre reste invisible tant qu'elle se place (ailes, position, taille : les premières
		-- images la déplacent) ; sinon elle apparaît vide à un endroit puis saute ailleurs (« hoquet »)
		-- (pendant les ~3 premières secondes : à chaque déplacement / changement de taille, elle reste cachée et
		-- n'apparaît qu'une fois immobile depuis 5 images)
		S.openN = (S.openN or 0) + 1
		if S.openN == 1 then
			-- taille et place définitives (si la mise en page ne les a pas déjà données)
			Theme.hideBriefly()
			local x0, y0, w0, h0 = Theme.windowRect()
			if w0 and (w0 < 100 or h0 < 100) then Theme.resizeTo(width, savedH or 800) end -- (toujours minuscule)
			if x0 and math.abs(x0 - initX) < 4 and math.abs(y0 - initY) < 4 then -- toujours là où elle est née
				local hw = Theme.hwnd()
				if hw and reaper.JS_Window_Move then reaper.JS_Window_Move(hw, math.floor(wx - (Theme.insets())), math.floor(wy)) end
			end

		end
		if (gfx.mouse_cap & 1) == 1 then S.openTouched = true end
		-- (plus après le 1er geste de l'utilisateur : son redimensionnement faisait disparaître la fenêtre un instant)
		if S.openN <= 90 and not S.openTouched then
			local x, y, w, h = Theme.windowRect()
			local il, ir = Theme.insets()
			local sig = table.concat({ tostring(x), tostring(y), tostring(w), tostring(h), il, ir }, ",")
			if S.openN == 1 or sig ~= S.openSig then Theme.hideBriefly() end
			S.openSig = sig
		end
		SaveWindowPos(WIN)
		-- mémorise position et taille de la présentation affichée (2 fois par seconde, hors appui)
		if S.mode and (gfx.mouse_cap & 1) == 0 and not Theme.resizing() then
			local now = reaper.time_precise()
			if not S.rectT or now - S.rectT > 0.5 then S.rectT = now SaveModeRect(S.mode) end
		end
		if S.quit then Quit() return end
		reaper.defer(Loop)
	end
	reaper.defer(Loop) -- 1er tour après avoir rendu la main à REAPER (voir plus haut)
end

-------------------------------------------------------------------------------------------------------------
------------------------------------------------FICHIERS .chunk (outils communs)--------------------------------
-------------------------------------------------------------------------------------------------------------
ChunkFiles = ChunkFiles or {}
function ChunkFiles.Dir() return StageChunksDir() end

local function CF_ReadFile(path)
	local f = io.open(path, "rb") if not f then return nil end
	local s = f:read("*a") f:close() return s
end

local function CF_WriteFile(path, s)
	local f = io.open(path, "wb") if not f then return false end
	f:write(s) f:close() return true
end

-- date de modification (via js_ReaScriptAPI si présent) : évite de relire les gros fichiers
local function CF_Stamp(path)
	if reaper.JS_File_Stat then
		local ret, size, _, modified = reaper.JS_File_Stat(path)
		if ret == 0 or ret == true then return tostring(size) .. "@" .. tostring(modified) end
	end
	return nil
end

-- liste de tous les .chunk du dossier
-- Stage.ini (Scripts\\Stage\\Stage.ini, 28/11/2026) : LE fichier de réglages de Stage, au format ini
--   [section]
--   clé=valeur          (les lignes « ; … » sont des commentaires)
-- Plus aucun fichier texte de réglages ailleurs.
StageIni = StageIni or {}
function StageIni.Path() return StageDir() .. "Stage.ini" end
local STAGEINI_HEAD = "; Stage.ini : réglages de Stage (géré par les scripts ; une valeur peut être retouchée à la main, REAPER fermé)"
-- { names = { ordre des sections }, [nom] = { comments = {...}, keys = { ordre }, vals = { clé = valeur } } }
function StageIni.Read()
	local ini = { names = {} }
	local cur
	for line in (CF_ReadFile(StageIni.Path()) or ""):gmatch("[^\r\n]+") do
		local name = line:match("^%[(.-)%]%s*$")
		if name then
			cur = ini[name]
			if not cur then cur = { comments = {}, keys = {}, vals = {} } ini[name] = cur ini.names[#ini.names + 1] = name end
		elseif cur and line:sub(1, 1) == ";" then
			cur.comments[#cur.comments + 1] = line
		elseif cur then
			local key, val = line:match("^(.-)=(.*)$")
			if key and key ~= "" then
				if cur.vals[key] == nil then cur.keys[#cur.keys + 1] = key end
				cur.vals[key] = val
			end
		end
	end
	return ini
end
-- liste ordonnée { {clé, valeur}, … } d'une section (vide si absente)
function StageIni.GetSection(name)
	local sec = StageIni.Read()[name]
	local list = {}
	if sec then for _, key in ipairs(sec.keys) do list[#list + 1] = { key, sec.vals[key] } end end
	return list, sec ~= nil
end
-- remplace une section (liste { {clé, valeur}, … }) ; comments : lignes « ; … » écrites en tête de section
function StageIni.SetSection(name, list, comments)
	local ini = StageIni.Read()
	if not ini[name] then ini.names[#ini.names + 1] = name end
	local sec = { comments = comments or (ini[name] and ini[name].comments) or {}, keys = {}, vals = {} }
	for _, kv in ipairs(list) do
		if sec.vals[kv[1]] == nil then sec.keys[#sec.keys + 1] = kv[1] end
		sec.vals[kv[1]] = tostring(kv[2])
	end
	ini[name] = sec
	StageIni.Write(ini)
end
-- écrit tout le fichier (ini tel que rendu par StageIni.Read, éventuellement modifié)
function StageIni.Write(ini)
	local out = { STAGEINI_HEAD, "" }
	for _, n in ipairs(ini.names) do
		local s2 = ini[n]
		if s2 then
			out[#out + 1] = "[" .. n .. "]"
			for _, c in ipairs(s2.comments) do out[#out + 1] = c end
			for _, key in ipairs(s2.keys) do out[#out + 1] = key .. "=" .. s2.vals[key] end
			out[#out + 1] = ""
		end
	end
	CF_WriteFile(StageIni.Path(), table.concat(out, "\r\n"))
end
-- une valeur d'une section (nil si absente) / la change en gardant les autres clés de la section
function StageIni.Get(name, key)
	local sec = StageIni.Read()[name]
	return sec and sec.vals[key] or nil
end
function StageIni.Del(name, key)
	local ini = StageIni.Read()
	local sec = ini[name]
	if not sec or sec.vals[key] == nil then return end
	sec.vals[key] = nil
	for k, x in ipairs(sec.keys) do if x == key then table.remove(sec.keys, k) break end end
	StageIni.Write(ini)
end
function StageIni.Set(name, key, val)
	local ini = StageIni.Read()
	local sec = ini[name]
	if not sec then sec = { comments = {}, keys = {}, vals = {} } ini[name] = sec ini.names[#ini.names + 1] = name end
	if sec.vals[key] == nil then sec.keys[#sec.keys + 1] = key end
	sec.vals[key] = tostring(val)
	StageIni.Write(ini)
end

-- (05/12/2026) réglages de Stage (fenêtre Réglages) : Stage.ini, section [Reglages] (communs aux PC) et
-- [Reglages <NOM DU PC>] (propres à chaque PC : chemins, synchro…). La synchro ne copie pas Stage.ini en bloc :
-- elle transmet seulement [Reglages] (StageCfg.Merge) ; chaque PC garde le reste.
StageCfg = StageCfg or {}
function StageCfg.PC() return (os.getenv("COMPUTERNAME") or "PC"):upper() end
local function cfgSec(perPC) return perPC and ("Reglages " .. StageCfg.PC()) or "Reglages" end
-- (lecture de Stage.ini gardée 1 s : StageCfg.On est appelé à chaque image ; vidée à chaque écriture)
local cfgCache, cfgCacheT = nil, 0
function StageCfg.Get(key, def, perPC)
	local now = reaper.time_precise()
	if not cfgCache or now - cfgCacheT > 1 then cfgCache, cfgCacheT = StageIni.Read(), now end
	local sec = cfgCache[cfgSec(perPC)]
	local v = sec and sec.vals[key] or nil
	if v == nil or v == "" then return def end
	return v
end
function StageCfg.Set(key, val, perPC) StageIni.Set(cfgSec(perPC), key, val == nil and "" or tostring(val)) cfgCache = nil end
function StageCfg.On(key, perPC) return StageCfg.Get(key, "1", perPC) ~= "0" end
-- fusion de deux Stage.ini (textes) : l'arrivée garde tout son contenu (grille, setlists, égalisation, ses
-- réglages propres…), et reçoit seulement les réglages communs [Reglages] de la source (prudent : Stage.ini
-- n'était pas synchronisé jusqu'ici, chaque PC gardait le sien)
function StageCfg.Merge(srcText, dstText, srcPC)
	local function parse(t)
		local ini, cur = { names = {} }, nil
		for line in (t or ""):gmatch("[^\r\n]+") do
			local name = line:match("^%[(.-)%]%s*$")
			if name then
				cur = ini[name]
				if not cur then cur = { lines = {} } ini[name] = cur ini.names[#ini.names + 1] = name end
			elseif cur then cur.lines[#cur.lines + 1] = line end
		end
		return ini
	end
	local src, a = parse(srcText), parse(dstText)
	if src["Reglages"] then
		if not a["Reglages"] then a.names[#a.names + 1] = "Reglages" end
		a["Reglages"] = src["Reglages"]
	end
	local out = { STAGEINI_HEAD, "" }
	for _, n in ipairs(a.names) do
		out[#out + 1] = "[" .. n .. "]"
		for _, l in ipairs(a[n].lines) do out[#out + 1] = l end
		out[#out + 1] = ""
	end
	return table.concat(out, "\r\n")
end

--------------------------------------------------------------------------------------------------------
-- (05/12/2026) Fenêtre « Stage – Réglages » : onglets Synchro, Dossiers, Fonctions.
-- Présentation Material Design 3 : onglets à icône, cartes arrondies, interrupteurs, boutons segmentés.
-- Les réglages vont dans Stage.ini (StageCfg) ; cibles tactiles de 50 px au moins, sans appui long.
--------------------------------------------------------------------------------------------------------
function ShowReglages(tab)
	-- (05/12/2026) deux onglets : Dossiers, Fonctions (la synchro se règle dans sa propre fenêtre)
	local TITLE, WINPOS = "Stage – Réglages", "Reglages"
	local C = Theme.C or {}
	if tab == 3 then tab = 2 elseif tab ~= 2 then tab = 1 end -- (anciens numéros d'onglet)
	local S = { tab = tab, wasDown = false, downOn = nil }
	local PAD, ROWH, CR = 16, 92, 16 -- marge, hauteur de ligne, rayon des cartes
	local function col(c, a) c = c or { 0.8, 0.8, 0.8 } gfx.set(c[1], c[2], c[3], a or 1) end
	local FONT = 1.45 -- (les tailles de gfx.setfont rendent petit : 22 ≈ 15 px de texte)
	local function font(sz) gfx.setfont(1, Theme.font or "Segoe UI", math.floor(sz * FONT + 0.5)) end
	-- rectangle plein à coins arrondis
	local function fillRR(x, y, w, h, r)
		r = math.max(0, math.min(r, math.floor((w - 1) / 2), math.floor((h - 1) / 2)))
		if r > 0 then
			gfx.circle(x + r, y + r, r, 1, 1) gfx.circle(x + w - r - 1, y + r, r, 1, 1)
			gfx.circle(x + r, y + h - r - 1, r, 1, 1) gfx.circle(x + w - r - 1, y + h - r - 1, r, 1, 1)
		end
		gfx.rect(x + r, y, w - 2 * r, h, 1)
		gfx.rect(x, y + r, w, h - 2 * r, 1)
	end
	local function strokeRR(x, y, w, h, r, c, bg)
		col(c) fillRR(x, y, w, h, r)
		col(bg) fillRR(x + 1, y + 1, w - 2, h - 2, math.max(0, r - 1))
	end
	-- icônes vectorielles (cx, cy : centre ; k : échelle) : dessin commun StageIcon
	local MAP = { file = "file-search", metro = "metronome", bar = "toolbar", music = "music" }
	local function icon(name, cx, cy, c, k)
		local s = math.floor(12 * (k or 1))
		name = MAP[name] or name
		if name == "file-search" then name = "file" end
		StageIcon(name, cx, cy, s, c, C.panel2 or C.panel)
	end

	local wx, wy = LoadWindowPos(WINPOS)
	gfx.init(TITLE, 720, 600, 0, wx, wy)
	local hits
	local function hit(x, y, w, h, fn) hits[#hits + 1] = { x = x, y = y, w = w, h = h, fn = fn } end
	local function over(x, y, w, h) return gfx.mouse_x >= x and gfx.mouse_x < x + w and gfx.mouse_y >= y and gfx.mouse_y < y + h end
	local function fit(t, w)
		if gfx.measurestr(t) <= w then return t end
		while #t > 4 and gfx.measurestr("…" .. t) > w do t = t:sub(2) end
		return "…" .. t
	end
	-- éléments Material
	local function card(x, y, w, h, title)
		col(C.panel) fillRR(x, y, w, h, CR)
		if title then font(18) col(C.accent) gfx.x, gfx.y = x + 20, y + 14 gfx.drawstr(title) end
	end
	local CARD_TOP = 56 -- hauteur du titre de carte
	local function divider(x, y, w) col(C.line, 0.9) gfx.line(x + 20, y, x + w - 20, y) end
	local function lead(name, x, y) -- pastille ronde de 56 px avec icône
		col(C.panel2 or C.panel) gfx.circle(x + 28, y + 28, 28, 1, 1)
		icon(name, x + 28, y + 28, C.accent, 1.15)
	end
	local function switch(on, x, y, fn)
		local w, h = 64, 36
		if on then
			col(C.accent) fillRR(x, y, w, h, 18)
			col(C.bg) gfx.circle(x + w - 18, y + 17.5, 12, 1, 1)
		else
			col(C.dim or C.muted) fillRR(x, y, w, h, 18)
			col(C.panel) fillRR(x + 2, y + 2, w - 4, h - 4, 16)
			col(C.dim or C.muted) gfx.circle(x + 18, y + 17.5, 8, 1, 1)
		end
		hit(x - 10, y - 10, w + 20, h + 20, fn) -- (zone de toucher de 56 px)
	end
	local function roundBtn(name, x, y, tip, fn)
		local D = 52
		local hot = over(x, y, D, D)
		StageRoundButton(x, y, D, name, C, hot)
		if hot then Theme.tipCand = { x = x, y = y, w = D, h = D, text = tip } end
		hit(x, y, D, D, fn)
		return D
	end
	-- ligne de carte : pastille, titre, sous-titre, puis à droite ce que right(xr, y) dessine
	local function row(x, y, w, ic, title, sub, right)
		lead(ic, x + 20, y + (ROWH - 56) / 2)
		local xr = x + w - 20
		local used = right and right(xr, y) or 0
		local tx = x + 92
		local maxW = xr - used - tx - 12
		font(22) col(C.text)
		local _, th = gfx.measurestr("A")
		font(17) local _, sh = gfx.measurestr("A")
		local y0 = sub and (y + (ROWH - th - sh - 2) / 2) or (y + (ROWH - th) / 2)
		font(22) col(C.text) gfx.x, gfx.y = tx, y0 gfx.drawstr(fit(title, maxW))
		if sub then font(17) col(C.dim or C.muted) gfx.x, gfx.y = tx, y0 + th + 2 gfx.drawstr(fit(sub, maxW)) end
	end

	local function drawDossiers(x, y, w)
		local pp = reaper.GetExtState("Stage", "PlayerPath")
		card(x, y, w, CARD_TOP + ROWH, "Projet")
		row(x, y + CARD_TOP, w, "file", "Player par défaut", pp ~= "" and pp or "le dernier Player ouvert", function(xr, yy)
			return roundBtn("file-search", xr - 52, yy + (ROWH - 52) / 2, "Choisir un projet Player", function()
				local ok, f = reaper.GetUserFileNameForRead(pp, "Player par défaut", ".rpp")
				if ok and f ~= "" then reaper.SetExtState("Stage", "PlayerPath", f, true) end
			end) + 12
		end)
		y = y + CARD_TOP + ROWH + 14
		card(x, y, w, CARD_TOP + 2 * ROWH, "Emplacements")
		local ry = y + CARD_TOP
		row(x, ry, w, "music", "Dossier des morceaux", ((StagePlayerBaseDir and StagePlayerBaseDir() or ""):gsub("/", "\\")))
		ry = ry + ROWH divider(x, ry, w)
		row(x, ry, w, "folder", "Dossier de Stage", (StageDir():gsub("/", "\\")))
	end
	local function drawFonctions(x, y, w)
		local items = {
			{ "sync", "Synchro", "entre deux PC (réglée dans la fenêtre Synchro)", "synchro_on", true },
			{ "metro", "BeatFollow", "tempo du groupe", "f_beatfollow", false },
			{ "check", "Égalisation des presets", "pastille sur chaque preset", "f_egal", false },
			{ "bar", "Barres d'outils contextuelles", "selon la vue de CC", "f_barres", false },
		}
		card(x, y, w, CARD_TOP + #items * ROWH, "Fonctions de Stage")
		local ry = y + CARD_TOP
		for k, it in ipairs(items) do
			if k > 1 then divider(x, ry, w) end
			local on = StageCfg.On(it[4], it[5])
			row(x, ry, w, it[1], it[2], it[3], function(xr, yy)
				switch(on, xr - 64, yy + (ROWH - 36) / 2, function()
					StageCfg.Set(it[4], on and "0" or "1", it[5])
					if it[4] == "f_barres" and on then StageSetToolbar(0) end
				end)
				return 76
			end)
			ry = ry + ROWH
		end
		font(17) col(C.dim or C.muted) gfx.x, gfx.y = x + 20, ry + 16
		gfx.drawstr("Une fonction désactivée disparaît de CC (relancer CC si besoin).")
	end

	local TABS = { { "folder", "Dossiers" }, { "toggle", "Fonctions" } }
	local TABH = 72
	local function loop()
		local ch = gfx.getchar()
		if ch == -1 or ch == 27 or S.quit then
			SaveWindowPos(WINPOS)
			gfx.quit()
			return
		end
		C = Theme.C or C
		hits = {}
		col(C.bg) gfx.rect(0, 0, gfx.w, gfx.h, 1)
		-- onglets : icône à gauche du nom, trait arrondi sous l'onglet actif
		col(C.bg2 or C.bg) gfx.rect(0, 0, gfx.w, TABH, 1)
		local tw = math.floor((gfx.w - 2 * PAD) / #TABS)
		for k, t in ipairs(TABS) do
			local tx = PAD + (k - 1) * tw
			local sel = S.tab == k
			local c = sel and C.accent or (C.dim or C.muted)
			font(18)
			local lw, lh = gfx.measurestr(t[2])
			local gx = tx + (tw - lw - 34) / 2
			icon(t[1], gx + 12, TABH / 2, c, 1)
			col(c) gfx.x, gfx.y = gx + 34, (TABH - lh) / 2
			gfx.drawstr(t[2])
			if sel then col(C.accent) fillRR(tx + tw / 2 - 40, TABH - 3, 80, 6, 3) end
			hit(tx, 0, tw, TABH, function() S.tab = k end)
		end
		col(C.line) gfx.line(0, TABH, gfx.w, TABH)
		col(C.bg) gfx.rect(0, TABH + 1, gfx.w, 3, 1) -- (bas du trait de l'onglet : seulement 3 px visibles)
		local x, y, w = PAD, TABH + 16, gfx.w - 2 * PAD
		if S.tab == 1 then drawDossiers(x, y, w) else drawFonctions(x, y, w) end
		-- toucher : appui puis relâcher sur la même zone
		local down = (gfx.mouse_cap & 1) == 1
		if down and not S.wasDown then
			S.downOn = nil
			for i = #hits, 1, -1 do local h = hits[i] if over(h.x, h.y, h.w, h.h) then S.downOn = h break end end
		elseif not down and S.wasDown and S.downOn then
			local h = S.downOn
			S.downOn = nil
			if over(h.x, h.y, h.w, h.h) then h.fn() end
		end
		S.wasDown = down
		SaveWindowPos(WINPOS)
		gfx.update()
		reaper.defer(loop)
	end
	loop()
end

-- ordre des presets choisi à la main (glisser-déposer dans CC) : section [Ordre des presets] de Stage.ini,
-- 1=fichier, 2=fichier… Les presets absents viennent après, Default en tête puis ordre alphabétique.
local ORDRE = "Ordre des presets"
local function PresetOrderList()
	local list = {}
	for _, kv in ipairs((StageIni.GetSection(ORDRE))) do list[#list + 1] = kv[2] end
	return list
end
function PresetOrder()
	local t = {}
	for k, f in ipairs(PresetOrderList()) do if not t[f] then t[f] = k end end
	return t
end
function PresetOrderSave(list)
	local kv = {}
	for k, f in ipairs(list) do kv[#kv + 1] = { tostring(k), f } end
	StageIni.SetSection(ORDRE, kv, { "; ordre des boutons de presets (glisser-déposer dans CC)" })
end
-- comparaison pour table.sort (chunks { file, Titre })
function PresetOrderLess(ord)
	return function(a, b)
		local oa, ob = ord[a.file], ord[b.file]
		if oa and ob then return oa < ob end
		if oa or ob then return oa ~= nil end
		if (a.Titre == "Default") ~= (b.Titre == "Default") then return a.Titre == "Default" end
		return a.Titre:lower() < b.Titre:lower()
	end
end
-- un preset renommé garde sa place
function PresetOrderRename(old, new)
	local list, changed = PresetOrderList(), false
	for k, f in ipairs(list) do if f == old then list[k] = new changed = true end end
	if changed then PresetOrderSave(list) end
	StageSets.RenameFile(old, new) -- grille et concerts suivent le nouveau nom
end

-- GRILLE ET CONCERTS DE CC (29/11/2026), dans Stage.ini :
--   [Grille]            1=fichier.chunk, 2=…   presets de la grille de CC, dans l'ordre
--   [Concerts]          1=Nom, 2=…             liste des concerts, dans l'ordre
--   [Concert <Nom>]     1=fichier.chunk, …     presets d'un concert, dans l'ordre mémorisé
StageSets = StageSets or {}
local function SS_kv(list) local kv = {} for k, v in ipairs(list) do kv[#kv + 1] = { tostring(k), v } end return kv end
local function SS_values(sec) local l = {} if sec then for _, key in ipairs(sec.keys) do l[#l + 1] = sec.vals[key] end end return l end
function StageSets.Grid()
	local ini = StageIni.Read()
	return SS_values(ini["Grille"]), ini["Grille"] ~= nil
end
function StageSets.SaveGrid(list)
	StageIni.SetSection("Grille", SS_kv(list), { "; presets de la grille de CC, dans l'ordre (glisser depuis la bibliothèque)" })
end
-- { { name = "…", files = { … } }, … }
-- (rangées sous [Setlists] / [Setlist <nom>] ; l'ancienne forme [Concerts] / [Concert <nom>] est convertie)
function StageSets.Concerts()
	local ini, out = StageIni.Read(), {}
	if ini["Setlists"] then
		for _, n in ipairs(SS_values(ini["Setlists"])) do
			out[#out + 1] = { name = n, files = SS_values(ini["Setlist " .. n]) }
		end
	elseif ini["Concerts"] then
		for _, n in ipairs(SS_values(ini["Concerts"])) do
			out[#out + 1] = { name = n, files = SS_values(ini["Concert " .. n]) }
		end
		StageSets.SaveConcerts(out) -- conversion vers [Setlists] (les anciennes sections disparaissent)
	end
	return out
end
function StageSets.SaveConcerts(list)
	local ini = StageIni.Read()
	local keep = {}
	for _, c in ipairs(list) do keep["Setlist " .. c.name] = true end
	for _, n in ipairs(ini.names) do -- setlists supprimées ou renommées (et ancienne forme « Concert ») : section retirée
		if (n:sub(1, 8) == "Setlist " and not keep[n]) or n:sub(1, 8) == "Concert " or n == "Concerts" then ini[n] = nil end
	end
	local function put(name, vals, comment)
		if not ini[name] then ini.names[#ini.names + 1] = name end
		local sec = { comments = { comment }, keys = {}, vals = {} }
		for k, v in ipairs(vals) do sec.keys[#sec.keys + 1] = tostring(k) sec.vals[tostring(k)] = v end
		ini[name] = sec
	end
	local names = {}
	for _, c in ipairs(list) do names[#names + 1] = c.name end
	put("Setlists", names, "; setlists de CC, dans l'ordre (chacune a sa section [Setlist <nom>])")
	for _, c in ipairs(list) do put("Setlist " .. c.name, c.files, "; presets de la setlist, dans l'ordre mémorisé") end
	StageIni.Write(ini)
end
-- un preset renommé : la grille et les concerts suivent
function StageSets.RenameFile(old, new)
	local g, found = StageSets.Grid()
	local ch = false
	for k, f in ipairs(g) do if f == old then g[k] = new ch = true end end
	if found and ch then StageSets.SaveGrid(g) end
	local cs, ch2 = StageSets.Concerts(), false
	for _, c in ipairs(cs) do for k, f in ipairs(c.files) do if f == old then c.files[k] = new ch2 = true end end end
	if ch2 then StageSets.SaveConcerts(cs) end
end

function ChunkFiles.List()
	local files, i = {}, 0
	while true do
		local f = reaper.EnumerateFiles(ChunkFiles.Dir(), i)
		if not f then break end
		if f:sub(-6):lower() == ".chunk" then files[#files + 1] = f end
		i = i + 1
	end
	table.sort(files)
	return files
end

-------------------------------------------------------------------------------------------------------------
------------------------------------------------EGALISATION DES SETS (rétablie le 28/11/2026)---------------
-------------------------------------------------------------------------------------------------------------
-- Met tous les sets (fichiers .chunk) au même niveau de sortie en réécrivant leur ligne VOLPAN
-- (= fader de la piste instrument). Rien n'est ajouté dans les chunks.
-- Pour chaque set nouveau ou modifié : on le charge sur la piste 0, on insère un JSFX de mesure
-- juste après ReaLimit, on joue une phrase de test (master coupé) de pp à ff, on mesure le volume
-- perçu (LUFS) et le pic. Puis on calcule une cible commune : la plus haute possible telle que le
-- set le plus « piqué » atteigne Egal.PIC_MAX_DB sur ses notes les plus fortes (fader compris).
-- Les mesures sont gardées dans Stage.ini, section [Egalisation] : seuls les sets nouveaux ou modifiés
-- sont rejoués. La colonne « retouche » de ce fichier (en dB) permet une correction à l'oreille.

local Egal_ReadFile, Egal_WriteFile, Egal_Stamp = CF_ReadFile, CF_WriteFile, CF_Stamp -- outils communs des .chunk

Egal = Egal or {}
Egal.PIC_MAX_DB         = 0     -- pic max en sortie de piste (fader compris) sur les notes jouées à 127
Egal.ATTENTE_CHARGEMENT = 3.0   -- secondes laissées aux instruments pour charger leurs échantillons
Egal.QUEUE              = 1.2   -- secondes de mesure après la dernière note (release, réverb)
Egal.GAIN_MIN_DB        = -40
Egal.GAIN_MAX_DB        = 12    -- maxi du fader REAPER
Egal.JSFX_REL           = "Stage/Stage_Mesure.jsfx"
Egal.GMEM               = "StageMesure"
Egal.running            = false
Egal.status             = ""
Egal.cache              = {}
Egal.EXT                = "Stage_Egal" -- ExtState : égalisation en cours, vue par toutes les fenêtres Stage

function Egal.SetRunning(on, status)
	Egal.running = on
	Egal.status = status or ""
	reaper.SetExtState(Egal.EXT, "running", on and "1" or "", false)
	reaper.SetExtState(Egal.EXT, "status", Egal.status, false)
end

function Egal.IsRunning()
	return Egal.running or reaper.GetExtState(Egal.EXT, "running") == "1"
end

    -- [fichier] = {stamp=..., sig=...} pour éviter de recalculer les signatures

-- Phrase de test : accord tenu puis 4 notes, joué 4 fois de plus en plus fort
-- Un set n'a qu'un fader : deux instruments qui réagissent différemment au toucher ne peuvent être
-- au même niveau qu'à UNE vélocité. On mesure donc chaque set à plusieurs vélocités, séparément,
-- et on égalise à la vélocité de référence (celle du jeu habituel), réglable dans Stage.ini (velocite_reference).
-- Le pic se mesure à fond (127), pour qu'aucun set ne dépasse Egal.PIC_MAX_DB.
Egal.VEL_PIC   = {127}
Egal.VEL_MES   = {40, 55, 70, 85, 100}
Egal.VEL_REF   = 55    -- valeur par défaut ; celle de Stage.ini (velocite_reference) l'emporte
Egal.PAUSE     = 1.5   -- silence entre la partie « pic » et les mesures (fin du release)
Egal.FENETRE   = 2.4   -- durée mesurée par vélocité (phrase + début du release)
Egal.ECART     = 3.0   -- d'une vélocité à la suivante (le release précédent est fini)
Egal.VERSION   = "6"   -- mesures faites autrement : les anciennes sont refaites (v4 : + moyenne des crêtes ; v5 : gain dans ReaLimit ; v6 : volume de l'instrument)
-- v5 : chaque set est réglé seul, juste après sa mesure, pour sortir à Egal.CIBLE_LUFS (vélocité de référence).
-- v6 : le gain va d'abord dans le VOLUME DE L'INSTRUMENT actif (Keyscape « Master Gain », HALion « S1 Volume »,
-- Hanon « volume »), comme pour les presets ; ReaLimit ne prend que ce que l'instrument ne peut pas donner
-- (déjà au maxi, ou Keyscape sans Host Automation) et sinon reste neutre : simple limiteur à Egal.CEILING_DB.
-- Le fader de la piste est remis à 0 dB. Un set sans ReaLimit garde l'ancienne méthode (gain sur le fader).
Egal.CIBLE_LUFS = -24
Egal.CEILING_DB = -3
Egal.GAIN_MIN_RL = -15  -- seuil maxi de ReaLimit : +12 dB
Egal.GAIN_MAX_RL = 20
Egal.ACCORD    = {60, 64, 67, 71}   -- do mi sol si (milieu du clavier)
Egal.NOTES     = {72, 76, 79, 74}

function Egal.Dir()
	return StageChunksDir()
end

local function Egal_dB2lin(db) return 10 ^ (db / 20) end
local function Egal_lin2dB(v) if v <= 0 then return -150 end return 20 * math.log(v, 10) end

-- partie <Chunk> du fichier, sans la valeur du fader (qu'on modifie nous-mêmes)
local function Egal_SoundPart(content)
	local chunk = content:match("<Chunk>(.-)</Chunk>") or content
	return (chunk:gsub("\nVOLPAN [^\n]*", "\nVOLPAN", 1))
end

-- signature FNV-1a 32 bits du son du set
local function Egal_Hash(s)
	local h = 2166136261
	local n = #s
	for i = 1, n, 4096 do
		local t = {s:byte(i, math.min(i + 4095, n))}
		for k = 1, #t do
			h = ((h ~ t[k]) * 16777619) & 0xffffffff
		end
	end
	return string.format("%08x", h)
end

do
-- empreinte « son » v2 (05/12/2026) : seulement ce qui fait le son, pris dans le <Chunk> nettoyé.
-- Pour chaque effet de la chaîne : son nom (pas le nom renommé) ; s'il est désactivé ou hors ligne, rien de
-- plus ; sinon son état « son » : VST3 = partie composant seule (sans la partie interface ni le nom de fin,
-- sans l'attribut vers="…" de Keyscape), VST2 = état sans le nom de fin, JSFX = ses curseurs (vumètres et
-- mesureurs ignorés). Plus les liens de paramètres et modulations (PROGRAMENV, PLINK, LFO…), qui font le son.
-- Ignorés : fenêtres (FLOATPOS, WNDRECT, SHOW, JS_DIMS…), identifiants (FXID, TRACKID), PRESETNAME, WAK,
-- MULTIFXLINK, réglette (VOLPAN : traitée à part), hauteur, couleur, sélection de la piste.
local B64 = {}
do
	local a = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	for i = 1, 64 do B64[a:byte(i)] = i - 1 end
end
local function Sig2_B64(s)
	if reaper and reaper.NF_Base64_Decode then
		local ok, d = reaper.NF_Base64_Decode(s)
		if ok then return d end
	end
	local out, n = {}, 0
	local buf, bits, acc = {}, 0, 0
	for i = 1, #s do
		local v = B64[s:byte(i)]
		if v then
			acc = (acc << 6) | v
			bits = bits + 6
			if bits >= 8 then
				bits = bits - 8
				buf[#buf + 1] = (acc >> bits) & 0xFF
				if #buf >= 4096 then n = n + 1 out[n] = string.char(table.unpack(buf)) buf = {} end
			end
		end
	end
	if #buf > 0 then n = n + 1 out[n] = string.char(table.unpack(buf)) end
	return table.concat(out)
end
-- VST3 (état REAPER) : en-tête, entrées/sorties, taille ; données = [taille composant][?] composant + interface
local function Sig2_Vst3Comp(v)
	local ok, comp = pcall(function()
		local j = 9
		local nin = string.unpack("<I4", v, j) j = j + 4 + 8 * nin
		local nout = string.unpack("<I4", v, j) j = j + 4 + 8 * nout
		local size = string.unpack("<I4", v, j) j = j + 12
		local d = v:sub(j, j + size - 1)
		local cs = string.unpack("<I4", d, 1)
		if cs > #d - 8 then error("taille") end
		return d:sub(9, 8 + cs)
	end)
	if ok and comp and #comp > 0 then return comp end
	return nil
end
local SIG2_MOD = { PROGRAMENV = true, PARAMBASE = true, LFO = true, LFOWT = true, LFOSHAPE = true, LFOSYNC = true,
	LFOSPEED = true, AUDIOCTL = true, AUDIOCTLWT = true, PLINK = true, PARMENV = true, PT = true, ACT = true,
	CHAN = true, STEREO = true, RMS = true, DBLO = true, DBHI = true, X2 = true, Y2 = true }
local SIG2_SKIPJS = { "zenomod", "Stage_Mesure", "Stage_Niveau", "Metronome" } -- (vumètres, mesureurs, métronome)
local function Sig2_Compute(content, keepCustom)
	local chunk = content:match("<Chunk>(.-)</Chunk>") or content
	local parts = {}
	local lines = {}
	for l in chunk:gmatch("[^\r\n]+") do lines[#lines + 1] = l:match("^%s*(.-)%s*$") end
	local i, n = 1, #lines
	-- début de la chaîne d'effets
	while i <= n and not lines[i]:match("^<FXCHAIN") do i = i + 1 end
	if i > n then return "nofx" end
	local depth = 1
	i = i + 1
	local bypassed = false
	while i <= n and depth > 0 do
		local l = lines[i]
		local tok = l:match("^<?(%S+)")
		if l == ">" then
			depth = depth - 1
			i = i + 1
		elseif l:match("^BYPASS ") then
			local a, b = l:match("^BYPASS (%d) (%d)")
			bypassed = a == "1" or b == "1"
			i = i + 1
		elseif depth == 1 and (l:match("^<VST ") or l:match("^<JS ") or l:match("^<AU ") or l:match("^<CLAP ") or l:match("^<DX ") or l:match("^<LV2 ")) then
			-- un effet : en-tête, corps jusqu'au « > » de même niveau
			local kind = l:match("^<(%u+)")
			local name = l:match('^<%u+%s+"([^"]+)"') or l:match("^<%u+%s+(%S+)") or l
			local body = {}
			i = i + 1
			while i <= n and lines[i] ~= ">" do body[#body + 1] = lines[i] i = i + 1 end
			i = i + 1 -- (le « > »)
			local skip = false
			if kind == "JS" then for _, s in ipairs(SIG2_SKIPJS) do if name:find(s, 1, true) then skip = true end end end
			if not skip then
				-- (effet désactivé : rien, sauf ses liens de modulation plus bas, qui peuvent le réactiver)
				if not bypassed then
					parts[#parts + 1] = "\n#" .. kind .. ":" .. name
					if kind == "JS" then
						parts[#parts + 1] = table.concat(body, "\n")
					elseif kind == "VST" then
						local raw = {}
						for k = 1, #body do raw[#raw + 1] = Sig2_B64(body[k]) end
						local v = table.concat(raw)
						local comp = name:find("VST3", 1, true) and Sig2_Vst3Comp(v)
						if comp then
							comp = comp:gsub('vers="[^"]*"', "")
							-- (05/12/2026) contrôles personnalisés de Keyscape (Custom_N) : ils changent tout seuls
							if not keepCustom then
								comp = comp:gsub('%sCustom_%d+="[^"]*"', "")
								-- (leur longueur change aussi la taille notée avant le XML : on part du XML)
								local px = comp:find("<SynthMaster", 1, true)
								if px and px <= 64 then comp = comp:sub(px) end
							end
							parts[#parts + 1] = comp
						else
							-- VST2 (ou VST3 illisible) : état sans le nom de fin (dernière ligne)
							raw[#raw] = nil
							parts[#parts + 1] = table.concat(raw)
						end
					else
						parts[#parts + 1] = table.concat(body, "\n")
					end
				end
			end
		elseif l:sub(1, 1) == "<" then
			-- sous-bloc (modulation, enveloppe…) : gardé s'il fait le son
			depth = depth + 1
			if SIG2_MOD[tok] then parts[#parts + 1] = "\n" .. l end
			i = i + 1
		else
			if SIG2_MOD[tok] and depth >= 1 then
				-- (lien de paramètre : le numéro de l'effet source change dès qu'on insère un effet avant lui)
				if tok == "PLINK" then l = l:gsub("^(PLINK %S+ )%d+:", "%1x:") end
				parts[#parts + 1] = "\n" .. l
			end
			i = i + 1
		end
	end
	return table.concat(parts)
end

Egal.Sig2 = Sig2_Compute
end
-- (05/12/2026) signature v2 : empreinte du son seul (Egal.Sig2) ; Egal.SignatureV1 = l'ancienne (tout le
-- <Chunk>), gardée pour reconnaître les mesures faites avant (migration sans tout remettre à égaliser)
function Egal.Signature(name)
	local path = Egal.Dir() .. name
	local stamp = Egal_Stamp(path)
	local c = Egal.cache[name]
	if c and stamp and c.stamp == stamp then return c.sig, stamp end
	local content = Egal_ReadFile(path)
	if not content then return nil end
	local sig = Egal_Hash(Egal.Sig2(content))
	-- réglette du set (01/12/2026) : déplacée à la main (− / + du mode concert) = set à réégaliser ;
	-- seulement pour les sets avec ReaLimit (sans ReaLimit, l'égalisation met elle-même le gain sur la réglette)
	local chunk = content:match("<Chunk>(.-)</Chunk>") or content
	local vp = tonumber(chunk:match("\nVOLPAN ([^%s]+)") or "")
	local fader = (vp and chunk:find("ReaLimit", 1, true)) and Egal_lin2dB(vp) or 0
	Egal.cache[name] = {stamp = stamp, sig = sig, fader = fader}
	return sig, stamp
end
-- signature v2 du 05/12 après-midi (avec les Custom_N de Keyscape) : pour reconnaître ces mesures-là aussi
function Egal.SignatureV2a(name)
	local path = Egal.Dir() .. name
	local stamp = Egal_Stamp(path)
	local c = Egal.cache[name]
	if c and stamp and c.stamp == stamp and c.sig2a then return c.sig2a end
	local content = Egal_ReadFile(path)
	if not content then return nil end
	local s2 = Egal_Hash(Egal.Sig2(content, true))
	if c and c.stamp == stamp then c.sig2a = s2 end
	return s2
end
function Egal.SignatureV1(name)
	local path = Egal.Dir() .. name
	local stamp = Egal_Stamp(path)
	local c = Egal.cache[name]
	if c and stamp and c.stamp == stamp and c.sig1 then return c.sig1 end
	local content = Egal_ReadFile(path)
	if not content then return nil end
	local s1 = Egal_Hash(Egal_SoundPart(content))
	if c and c.stamp == stamp then c.sig1 = s1 end
	return s1
end
-- réglette du set en dB (0 = pas touchée depuis l'égalisation)
function Egal.FaderDb(name)
	Egal.Signature(name)
	local c = Egal.cache[name]
	return c and c.fader or 0
end

------------------------------------------------------------------ index des mesures
-- texte de l'index au format historique (en-tête + lignes « fichier\tsignature\tcourbe\tpic\tretouche »),
-- lu dans la section [Egalisation] de Stage.ini
local function Egal_IndexText()
	local list, found = StageIni.GetSection("Egalisation")
	if found then
		local vals, lines = {}, {}
		for _, kv in ipairs(list) do
			if kv[1] == "version" or kv[1] == "velocite_reference" then vals[kv[1]] = kv[2]
			else lines[#lines + 1] = kv[1] .. "\t" .. kv[2] end
		end
		return "# mesure v" .. (vals.version or "") .. "\n# vélocité de référence : " .. (vals.velocite_reference or Egal.VEL_REF)
			.. "\n" .. table.concat(lines, "\n")
	end
	return nil
end

function Egal.LoadIndex()
	local idx = {}
	local s = Egal_IndexText()
	if s then
		-- mesures d'une ancienne méthode : elles seront refaites, et les retouches à la main
		-- (qui compensaient l'ancienne méthode) sont remises à zéro
		local current = s:match("mesure v(%w+)") == Egal.VERSION
		Egal.VelRef = tonumber(s:match("vélocité de référence%s*:%s*(%d+)")) or Egal.VEL_REF
		for line in s:gmatch("[^\r\n]+") do
			if line:sub(1, 1) ~= "#" then
				local name, sig, lufs, pic, retouche = line:match("^([^\t]+)\t([^\t]*)\t([^\t]*)\t([^\t]*)\t?([^\t]*)")
				if name then
					local e = {sig = sig, retouche = current and tonumber(retouche) or 0}
					if current then
						e.vel = Egal.ParseCourbe(lufs)
						e.lufs = Egal.LufsAt(e.vel)
						e.pic = e.lufs and tonumber(pic) or nil
					end
					idx[name] = e
				end
			end
		end
	end
	return idx
end

-- courbe « 40:-25.10 55:-20.30 … » <-> { {vel=40, lufs=-25.1}, … } (vélocités croissantes)
function Egal.ParseCourbe(str)
	local c = {}
	-- « vél:LUFS » ou « vél:LUFS/crête » (moyenne des crêtes, dBFS)
	for item in (str or ""):gmatch("%S+") do
		local v, l, k = item:match("^(%d+):(%-?[%d%.]+)/?(%-?[%d%.]*)$")
		if v then c[#c + 1] = {vel = tonumber(v), lufs = tonumber(l), crete = tonumber(k)} end
	end
	table.sort(c, function(a, b) return a.vel < b.vel end)
	return #c > 0 and c or nil
end
function Egal.FormatCourbe(c)
	local t = {}
	for _, p in ipairs(c or {}) do
		t[#t + 1] = string.format("%d:%.2f", p.vel, p.lufs) .. (p.crete and p.crete > -150 and string.format("/%.2f", p.crete) or "")
	end
	return table.concat(t, " ")
end
-- volume du set à la vélocité de référence (interpolé entre les vélocités mesurées)
function Egal.LufsAt(c, vref)
	if not c then return nil end
	vref = vref or Egal.VelRef or Egal.VEL_REF
	local pts = {}
	for _, p in ipairs(c) do if p.lufs > -60 then pts[#pts + 1] = p end end
	if #pts == 0 then return nil end
	if vref <= pts[1].vel then return pts[1].lufs end
	if vref >= pts[#pts].vel then return pts[#pts].lufs end
	for i = 1, #pts - 1 do
		local a, b = pts[i], pts[i + 1]
		if vref >= a.vel and vref <= b.vel then
			return a.lufs + (b.lufs - a.lufs) * (vref - a.vel) / (b.vel - a.vel)
		end
	end
end

function Egal.SaveIndex(idx)
	local names, present = {}, {}
	for _, f in ipairs(Egal.ListFiles()) do present[f] = true end
	for name in pairs(idx) do if present[name] then names[#names + 1] = name end end -- sets effacés : oubliés
	table.sort(names)
	-- section [Egalisation] de Stage.ini
	local kv = { { "version", Egal.VERSION }, { "velocite_reference", Egal.VelRef or Egal.VEL_REF } }
	for _, name in ipairs(names) do
		local e = idx[name]
		kv[#kv + 1] = { name, string.format("%s\t%s\t%s\t%g", e.sig or "",
			Egal.FormatCourbe(e.vel), e.pic and string.format("%.2f", e.pic) or "", e.retouche or 0) }
	end
	StageIni.SetSection("Egalisation", kv, {
		"; velocite_reference : les presets sont au même niveau à cette vélocité (modifiable à la main)",
		"; fichier=signature<tab>LUFS par vélocité (vél:LUFS/crêtes)<tab>pic à 127 (dBFS)<tab>retouche (dB, modifiable à la main)" })
end

-- liste de tous les .chunk du dossier
function Egal.ListFiles()
	local files, i = {}, 0
	while true do
		local f = reaper.EnumerateFiles(Egal.Dir(), i)
		if not f then break end
		if f:sub(-6):lower() == ".chunk" then files[#files + 1] = f end
		i = i + 1
	end
	table.sort(files)
	return files
end

-- sets à (re)mesurer : nouveaux ou dont le son a changé
function Egal.Pending()
	local idx = Egal.LoadIndex()
	-- son déjà mesuré (même signature) : un set créé à partir d'un set égalisé est considéré égalisé
	local list, changed = {}, false
	-- (05/12/2026) 1er passage : mesure notée avec une ancienne signature (v1, ou v2 avec les Custom_N de
	-- Keyscape) et fichier inchangé depuis : la signature actuelle est notée à la place, sans rien remesurer
	local files = Egal.ListFiles()
	for _, f in ipairs(files) do
		local sig = Egal.Signature(f)
		local e = idx[f]
		if sig and e and e.lufs and e.sig ~= sig
			and (e.sig == Egal.SignatureV2a(f) or e.sig == Egal.SignatureV1(f)) then
			e.sig = sig
			changed = true
		end
	end
	local bySig = {}
	for _, e in pairs(idx) do if e.sig and e.lufs then bySig[e.sig] = e end end
	for _, f in ipairs(files) do
		local sig = Egal.Signature(f)
		local e = idx[f]
		if sig and math.abs(Egal.FaderDb(f)) >= 0.05 then
			list[#list + 1] = f -- réglette déplacée : la correction sera reprise par l'égalisation
		elseif sig and (not e or e.sig ~= sig or not e.lufs) then
			local same = bySig[sig]
			if same then
				idx[f] = { sig = sig, vel = same.vel, lufs = same.lufs, pic = same.pic, retouche = same.retouche or 0 }
				changed = true
			else
				list[#list + 1] = f
			end
		end
	end
	if changed then Egal.SaveIndex(idx) end
	return list
end

-- nouveau set créé à partir d'un set égalisé : il hérite de ses mesures (pas de nouvelle mesure)
-- (le plugin réécrit son état à chaque sauvegarde : on ne peut pas reconnaître le même son octet par octet)
function Egal.Inherit(newFile, srcFile)
	if not newFile or not srcFile or newFile == srcFile then return end
	local idx = Egal.LoadIndex()
	local src = idx[srcFile]
	if not (src and src.lufs) then return end
	-- (05/12/2026) seulement si le nouveau set a le même son que la source, et que la source est à jour
	local ssig = Egal.Signature(srcFile)
	if not ssig or Egal.Signature(newFile) ~= ssig then return end
	if src.sig ~= ssig and src.sig ~= Egal.SignatureV1(srcFile) then return end
	idx[newFile] = { sig = Egal.Signature(newFile), vel = src.vel, lufs = src.lufs, pic = src.pic, retouche = src.retouche or 0 }
	Egal.SaveIndex(idx)
end

------------------------------------------------------------------ JSFX de mesure (écrit au besoin)
local Egal_JSFX = [[
desc:Stage - mesure LUFS + pic pour l'égalisation des sets (ne modifie pas le son)
// Stage_Mesure v2 - écrit par Stage-subs.lua (v2 : moyenne des crêtes par bloc de 0,4 s)
options:gmem=StageMesure
in_pin:L
in_pin:R
out_pin:L
out_pin:R

@init
// filtres de pondération K (ITU-R BS.1770)
K = tan($pi * 1681.974450955533 / srate);
Vh = 10 ^ (3.999843853973347 / 20);
Vb = Vh ^ 0.4996667741545416;
Q = 0.7071752369554196;
a0 = 1 + K / Q + K * K;
fb0 = (Vh + Vb * K / Q + K * K) / a0;
fb1 = 2 * (K * K - Vh) / a0;
fb2 = (Vh - Vb * K / Q + K * K) / a0;
fa1 = 2 * (K * K - 1) / a0;
fa2 = (1 - K / Q + K * K) / a0;
K = tan($pi * 38.13547087602444 / srate);
Q = 0.5003270373238773;
a0 = 1 + K / Q + K * K;
ha1 = 2 * (K * K - 1) / a0;
ha2 = (1 - K / Q + K * K) / a0;
blen = floor(0.4 * srate);
absthr = 10 ^ ((-70 + 0.691) / 10);
blk = 0; maxblk = 4000;
bpk = 5000; // crête de chaque bloc de 0,4 s
function razmesure() (
  nb = 0; acc = 0; cnt = 0; pk = 0; bp = 0;
  gmem[0] = -150; gmem[1] = -150; gmem[2] = 0; gmem[4] = -150;
);
razmesure();

@block
gmem[3] == 1 ? ( razmesure(); gmem[3] = 0; );

@sample
x0 = spl0; x1 = spl1;
abs(x0) > pk ? pk = abs(x0);
abs(x1) > pk ? pk = abs(x1);
abs(x0) > bp ? bp = abs(x0);
abs(x1) > bp ? bp = abs(x1);
// gauche
y = fb0 * x0 + fb1 * l1 + fb2 * l2 - fa1 * ly1 - fa2 * ly2; l2 = l1; l1 = x0; ly2 = ly1; ly1 = y;
zl = y - 2 * m1 + m2 - ha1 * mz1 - ha2 * mz2; m2 = m1; m1 = y; mz2 = mz1; mz1 = zl;
// droite
y = fb0 * x1 + fb1 * r1 + fb2 * r2 - fa1 * ry1 - fa2 * ry2; r2 = r1; r1 = x1; ry2 = ry1; ry1 = y;
zr = y - 2 * n1 + n2 - ha1 * nz1 - ha2 * nz2; n2 = n1; n1 = y; nz2 = nz1; nz1 = zr;
acc += zl * zl + zr * zr;
cnt += 1;
cnt >= blen ? (
  nb < maxblk ? ( blk[nb] = acc / blen; bpk[nb] = bp; nb += 1; );
  acc = 0; cnt = 0; bp = 0;
  // intégré avec portes absolue (-70) et relative (-10 LU)
  s1 = 0; c1 = 0; i = 0;
  loop(nb, blk[i] > absthr ? ( s1 += blk[i]; c1 += 1; ); i += 1; );
  c1 > 0 ? (
    thr = max(absthr, s1 / c1 * 0.1);
    s2 = 0; c2 = 0; i = 0;
    loop(nb, blk[i] > thr ? ( s2 += blk[i]; c2 += 1; ); i += 1; );
    gmem[0] = -0.691 + 10 * log10(s2 / c2);
    // moyenne des crêtes (en dB) des mêmes blocs que la mesure LUFS
    s3 = 0; c3 = 0; i = 0;
    loop(nb, (blk[i] > thr && bpk[i] > 0) ? ( s3 += 20 * log10(bpk[i]); c3 += 1; ); i += 1; );
    c3 > 0 ? ( gmem[4] = s3 / c3; ) : ( gmem[4] = -150; );
  ) : (
    gmem[0] = -150; gmem[4] = -150;
  );
  pk > 0 ? ( gmem[1] = 20 * log10(pk); ) : ( gmem[1] = -150; );
  gmem[2] = nb;
);
]]

function Egal.EnsureJSFX()
	local dir = reaper.GetResourcePath() .. "/Effects/Stage/"
	local path = dir .. "Stage_Mesure.jsfx"
	local cur = Egal_ReadFile(path)
	if cur ~= Egal_JSFX then
		reaper.RecursiveCreateDirectory(dir, 0)
		if not Egal_WriteFile(path, Egal_JSFX) then return false end
	end
	return true
end

-- le JSFX de mesure ne s'affiche jamais (REAPER peut ouvrir la fenêtre d'un effet ajouté)
local function Egal_HideMeter(track, fx)
	if not track or not fx or fx < 0 then return end
	if reaper.TrackFX_GetFloatingWindow(track, fx) then reaper.TrackFX_Show(track, fx, 2) end
	if reaper.TrackFX_GetChainVisible(track) == fx then reaper.TrackFX_Show(track, fx, 0) end
end

-- insère le JSFX juste après ReaLimit (sinon en fin de chaîne), retourne son index
local function Egal_InsertMeter(track)
	local pos = -1
	for i = 0, reaper.TrackFX_GetCount(track) - 1 do
		local _, name = reaper.TrackFX_GetFXName(track, i)
		if name:find("ReaLimit") then pos = i + 1 end
	end
	local inst = pos >= 0 and (-1000 - pos) or -1
	local fx = reaper.TrackFX_AddByName(track, "JS:" .. Egal.JSFX_REL, false, inst)
	if fx < 0 then fx = reaper.TrackFX_AddByName(track, Egal.JSFX_REL, false, inst) end
	Egal_HideMeter(track, fx)
	return fx
end

------------------------------------------------------------------ niveau de sortie de Player (05/12/2026)
-- REAPER ne met pas à jour les vumètres d'un onglet en arrière-plan (Track_GetPeakInfo bloqué, maintien jamais
-- rempli) : un petit JSFX sur la piste master de Player mesure le crête et le donne à CC par gmem (StageMesure,
-- cases 20 à 22 ; celles de l'égalisation sont 0 à 4). Sur le master : les presets (piste 1) ne le contiennent pas.
local Meter_REL = "Stage/Stage_Niveau.jsfx"
local Meter_JSFX = [[
desc:Stage - niveau de sortie de Player pour CC (ne modifie pas le son)
// Stage_Niveau v1 - écrit par Stage-subs.lua
options:gmem=StageMesure
in_pin:L
in_pin:R
out_pin:L
out_pin:R

@block
gmem[20] = max(gmem[20], pl); gmem[21] = max(gmem[21], pr);
pl = 0; pr = 0;
gmem[22] += 1;

@sample
abs(spl0) > pl ? pl = abs(spl0);
abs(spl1) > pr ? pr = abs(spl1);
]]
function StageMeterEnsure(proj)
	if not proj or not reaper.ValidatePtr(proj, "ReaProject*") then return end
	local dir = reaper.GetResourcePath() .. "/Effects/Stage/"
	local path = dir .. "Stage_Niveau.jsfx"
	if Egal_ReadFile(path) ~= Meter_JSFX then
		reaper.RecursiveCreateDirectory(dir, 0)
		if not Egal_WriteFile(path, Meter_JSFX) then return end
	end
	local master = reaper.GetMasterTrack(proj)
	if not master then return end
	local fx = reaper.TrackFX_AddByName(master, "JS:" .. Meter_REL, false, -1) -- (déjà là : pas de doublon)
	if fx < 0 then fx = reaper.TrackFX_AddByName(master, Meter_REL, false, -1) end
	Egal_HideMeter(master, fx)
end
-- crête (linéaire, 1 = 0 dB) depuis la lecture précédente ; nil si le JSFX ne tourne pas
local meterCnt, meterCntT = nil, 0
local meterAttached = false
function StageMeterRead()
	if not meterAttached then reaper.gmem_attach(Egal.GMEM) meterAttached = true end -- (même espace que l'égalisation)
	local now = reaper.time_precise()
	local c = reaper.gmem_read(22)
	if c ~= meterCnt then meterCnt, meterCntT = c, now end
	if now - meterCntT > 0.5 then return nil end
	local v = math.max(reaper.gmem_read(20), reaper.gmem_read(21))
	reaper.gmem_write(20, 0) reaper.gmem_write(21, 0)
	return v
end

-- ReaLimit de la piste : index, ou -1
local function Egal_FindReaLimit(track)
	for i = reaper.TrackFX_GetCount(track) - 1, 0, -1 do
		local _, name = reaper.TrackFX_GetFXName(track, i)
		if name:find("ReaLimit", 1, true) then return i end
	end
	return -1
end
-- seuil et plafond en dB (seuil : -60..+12 dB, plafond : -24..0 dB, échelles linéaires de ReaLimit)
local function Egal_SetReaLimit(track, fx, seuil, plafond)
	reaper.TrackFX_SetParamNormalized(track, fx, 0, math.max(0, math.min(1, (seuil + 60) / 72)))
	reaper.TrackFX_SetParamNormalized(track, fx, 1, math.max(0, math.min(1, (plafond + 24) / 24)))
end

------------------------------------------------------------------ volume de l'instrument (v6)
-- échelle « keyscape » : valeur 0..1 du Master Gain (0,75 = 0 dB, 1 ≈ +9,5 dB) ;
-- « dB » : l'instrument affiche des dB ; « lineaire » : valeur 0..1 (dB = 20·log10)
local Egal_INSTS = {
	{ fx = "keyscape", param = "master gain", echelle = "keyscape", hostAuto = true },
	{ fx = "halion", param = "s1 volume", echelle = "dB" },
	{ fx = "hanon", param = "volume", echelle = "lineaire" },
}
local function Egal_KeyscapeDb(x)
	if x <= 0 then return -150 end
	if x <= 0.75 then return 40 * math.log(x / 0.75, 10) end
	local pts = { { 0.75, 0 }, { 0.8318, 2.20 }, { 1.0, 9.54 } }
	for i = 1, #pts - 1 do
		local a, b = pts[i], pts[i + 1]
		if x <= b[1] then return a[2] + (b[2] - a[2]) * (x - a[1]) / (b[1] - a[1]) end
	end
	return 9.54
end
local function Egal_ParamDb(track, fx, pg, def, x)
	if def.echelle == "keyscape" then return Egal_KeyscapeDb(x) end
	if def.echelle == "lineaire" then return x > 0 and 20 * math.log(x, 10) or -150 end
	local ok, s = reaper.TrackFX_FormatParamValueNormalized(track, fx, pg, x, "")
	if not ok or not s or s:lower():find("inf", 1, true) then return -150 end
	return tonumber(s:match("[-+]?%d+%.?%d*")) or -150
end
local function Egal_XPour(track, fx, pg, def, db) -- dichotomie, l'échelle monte avec la valeur
	local lo, hi = 0.0, 1.0
	for _ = 1, 40 do
		local m = (lo + hi) / 2
		if Egal_ParamDb(track, fx, pg, def, m) < db then lo = m else hi = m end
	end
	return (lo + hi) / 2
end
-- l'état enregistré de cet effet contient-il l'association Host Automation du Master Gain de Keyscape ?
local function Egal_HasHostAuto(track, fxnum)
	if not reaper.NF_Base64_Decode then return false end
	local _, ch = reaper.GetTrackStateChunk(track, "", false)
	local _, e = ch:find("<FXCHAIN")
	local st
	for _ = 1, fxnum + 1 do
		if not e then return false end
		st, e = ch:find("<%u+%s.->", e)
	end
	if not st then return false end
	local corps = (ch:match("%b<>", st) or ""):match("\n.*\n") or ""
	local morceaux = {}
	for l in corps:gmatch("[^\n]+") do
		local ok, dec = reaper.NF_Base64_Decode(l:match("^%s*(.-)%s*$"))
		if ok then morceaux[#morceaux + 1] = dec end
	end
	return table.concat(morceaux):find(' gainMidiLearnDevice0="16"', 1, true) ~= nil
end
-- instrument actif de la piste et son réglage de volume ; nil + raison si impossible
local function Egal_InstVolume(track)
	local trouve, raison = nil, nil
	for i = 0, reaper.TrackFX_GetCount(track) - 1 do
		if reaper.TrackFX_GetEnabled(track, i) and not reaper.TrackFX_GetOffline(track, i) then
			local _, name = reaper.TrackFX_GetFXName(track, i)
			local ln = name:lower()
			for _, def in ipairs(Egal_INSTS) do
				if ln:find(def.fx, 1, true) then
					if trouve then return nil, "plusieurs instruments actifs" end
					local pg = -1
					for j = 0, reaper.TrackFX_GetNumParams(track, i) - 1 do
						local _, pn = reaper.TrackFX_GetParamName(track, i, j)
						if pn:lower() == def.param then pg = j break end
					end
					if pg < 0 then raison = "volume de l'instrument introuvable"
					elseif def.hostAuto and not Egal_HasHostAuto(track, i) then raison = "Keyscape sans Host Automation"
					else trouve = { fx = i, pg = pg, def = def } end
					break
				end
			end
		end
	end
	if trouve then return trouve end
	return nil, raison or "instrument non reconnu"
end
-- applique le gain : d'abord le volume de l'instrument, le reste dans ReaLimit (ou le fader sans ReaLimit)
local function Egal_Applique(track, rl, gain)
	local reste, ou = gain, {}
	local iv, raison = Egal_InstVolume(track)
	if iv then
		local x = reaper.TrackFX_GetParamNormalized(track, iv.fx, iv.pg)
		local cur = Egal_ParamDb(track, iv.fx, iv.pg, iv.def, x)
		local maxi = Egal_ParamDb(track, iv.fx, iv.pg, iv.def, 1)
		local vise = math.max(-60, math.min(maxi, cur + gain))
		reaper.TrackFX_SetParamNormalized(track, iv.fx, iv.pg, Egal_XPour(track, iv.fx, iv.pg, iv.def, vise))
		reste = gain - (vise - cur)
		ou[#ou + 1] = string.format("instrument %+.1f → %+.1f dB", cur, vise)
	else
		ou[#ou + 1] = raison
	end
	if rl >= 0 then
		reste = math.max(Egal.GAIN_MIN_RL, math.min(Egal.GAIN_MAX_RL, reste))
		Egal_SetReaLimit(track, rl, Egal.CEILING_DB - reste, Egal.CEILING_DB)
		reaper.SetMediaTrackInfo_Value(track, "D_VOL", 1)
		if math.abs(reste) >= 0.05 then ou[#ou + 1] = string.format("ReaLimit %+.1f dB", reste) end
	else
		reste = math.max(Egal.GAIN_MIN_DB, math.min(Egal.GAIN_MAX_DB, reste))
		reaper.SetMediaTrackInfo_Value(track, "D_VOL", Egal_dB2lin(reste))
		if math.abs(reste) >= 0.05 then ou[#ou + 1] = string.format("fader %+.1f dB", reste) end
	end
	return table.concat(ou, ", ")
end

------------------------------------------------------------------ phrase de test
local function Egal_BuildPhrase()
	local ev, t = {}, 0
	local function add(time, st, d1, d2) ev[#ev + 1] = {t = time, st = st, d1 = d1, d2 = d2} end
	add(0, 0xB0, 64, 0)       -- pédale relâchée
	local function segment(vel)
		for _, n in ipairs(Egal.ACCORD) do add(t, 0x90, n, vel) end
		for _, n in ipairs(Egal.ACCORD) do add(t + 1.0, 0x80, n, 0) end
		t = t + 1.1
		for _, n in ipairs(Egal.NOTES) do
			add(t, 0x90, n, vel) add(t + 0.18, 0x80, n, 0)
			t = t + 0.2
		end
		t = t + 0.1
	end
	for _, vel in ipairs(Egal.VEL_PIC) do segment(vel) end
	add(t, 0xB0, 123, 0)
	t = t + Egal.PAUSE
	-- une fenêtre de mesure par vélocité : la mesure repart de zéro au début de chacune
	local fenetres = {}
	for _, vel in ipairs(Egal.VEL_MES) do
		local debut = t
		segment(vel)
		add(t, 0xB0, 123, 0)
		fenetres[#fenetres + 1] = {vel = vel, t0 = debut, t1 = debut + Egal.FENETRE}
		t = debut + Egal.ECART
	end
	table.sort(ev, function(a, b) return a.t < b.t end)
	return ev, t, fenetres
end

-- durée de la mesure d'un set (chargement compris), pour les messages
function Egal.DureeSet()
	local _, d = Egal_BuildPhrase()
	return Egal.ATTENTE_CHARGEMENT + d + Egal.QUEUE
end


------------------------------------------------------------------ boucle de mesure
-- files : liste des fichiers à mesurer ; onDone(message) appelée à la fin
function Egal.Run(files, onDone)
	if Egal.IsRunning() then return end
	-- (05/12/2026) toujours sur Player, même s'il n'est pas l'onglet affiché
	local PL = StagePlayerProj() or 0
	local track = reaper.GetTrack(PL, 0)
	if not track then return end
	if not Egal.EnsureJSFX() then
		reaper.ShowMessageBox("Impossible d'écrire le JSFX de mesure dans Effects/Stage.", "Égalisation", 0)
		return
	end
	if reaper.GetPlayStateEx(PL) ~= 0 then reaper.OnStopButtonEx(PL) end

	Egal.SetRunning(true, "Égalisation…")
	reaper.gmem_attach(Egal.GMEM)

	local master = reaper.GetMasterTrack(PL)
	local masterMute = reaper.GetMediaTrackInfo_Value(master, "B_MUTE")
	local _, origChunk = reaper.GetTrackStateChunk(track, "", false)
	local _, origNote = reaper.GetSetMediaTrackInfo_String(track, "P_EXT:note", "", false)
	local currentPreset = reaper.GetExtState(PresetWindow, "CurrentPreset")

	local idx = Egal.LoadIndex()
	local resultats = {}  -- {file=, gain=, ou=} pour le résumé
	local orig = {}       -- réglages du set (dans son fichier) modifiés le temps de la mesure
	local phrase, duree, fenetres = Egal_BuildPhrase()
	local picMax, w, enCours, courbe = -150, 1, false, {}
	local erreurs = {}
	local k, step, t0, ev = 0, "next", 0, 1
	local meterFx = -1    -- index du JSFX de mesure (masqué)

	local function finish()
		Egal.progress = nil
		reaper.StuffMIDIMessage(0, 0xB0, 123, 0)
		reaper.SetTrackStateChunk(track, origChunk, false)
		reaper.GetSetMediaTrackInfo_String(track, "P_EXT:note", origNote, true)
		reaper.SetMediaTrackInfo_Value(track, "B_SOLO_DEFEAT", 1)
		reaper.SetMediaTrackInfo_Value(master, "B_MUTE", masterMute)
		Egal.SaveIndex(idx)
		-- le set affiché reprend son fichier, avec son nouveau réglage
		for _, r in ipairs(resultats) do
			if r.file:match("^(.-)%.%w+$") == currentPreset then
				local c = Egal_ReadFile(Egal.Dir() .. r.file)
				local ch = c and c:gsub("\r", ""):match("<Chunk>\n?(.-)</Chunk>")
				if ch then reaper.SetTrackStateChunk(track, ch, false) end
			end
		end
		Egal.SetRunning(false)
		local lignes = {string.format("Cible : %d LUFS à la vélocité %d\n", Egal.CIBLE_LUFS, Egal.VelRef or Egal.VEL_REF)}
		for _, r in ipairs(resultats) do
			lignes[#lignes + 1] = string.format("%-28s %+.1f dB (%s)", (r.file:gsub("%.chunk$", "")), r.gain, r.ou)
		end
		for _, e in ipairs(erreurs) do lignes[#lignes + 1] = "PAS DE SON MESURÉ : " .. e end
		if onDone then onDone(table.concat(lignes, "\n")) end
	end

	-- si le script est arrêté en pleine mesure : on remet le son et le set d'origine
	reaper.atexit(function()
		Egal.progress = nil
		if Egal.running then
			reaper.StuffMIDIMessage(0, 0xB0, 123, 0)
			reaper.SetTrackStateChunk(track, origChunk, false)
			reaper.GetSetMediaTrackInfo_String(track, "P_EXT:note", origNote, true)
			reaper.SetMediaTrackInfo_Value(master, "B_MUTE", masterMute)
			Egal.SetRunning(false)
		end
	end)

	local function loop()
		local now = reaper.time_precise()
		if step == "next" then
			k = k + 1
			local f = files[k]
			if not f then finish() return end
			Egal.SetRunning(true, string.format("Égalisation %d/%d", k, #files))
			Egal.progress = { file = f, t0 = now, total = Egal.DureeSet() } -- barre de progression dans CC
			local content = Egal_ReadFile(Egal.Dir() .. f)
			local chunk = content and content:gsub("\r", ""):match("<Chunk>\n?(.-)</Chunk>")
			if not chunk then
				erreurs[#erreurs + 1] = f
			else
				reaper.SetMediaTrackInfo_Value(master, "B_MUTE", 1)
				reaper.SetTrackStateChunk(track, chunk, false)
				orig = {
					recinput = reaper.GetMediaTrackInfo_Value(track, "I_RECINPUT"),
					recarm = reaper.GetMediaTrackInfo_Value(track, "I_RECARM"),
					recmon = reaper.GetMediaTrackInfo_Value(track, "I_RECMON"),
					mute = reaper.GetMediaTrackInfo_Value(track, "B_MUTE"),
				}
				-- réglette du set (correction à l'oreille faite en répète) : reprise dans la retouche
				orig.fader = Egal_lin2dB(reaper.GetMediaTrackInfo_Value(track, "D_VOL"))
				-- ReaLimit au neutre (gain 0, limite à 0 dBFS) : on mesure le son brut de l'instrument
				orig.rl = Egal_FindReaLimit(track)
				if orig.rl >= 0 then Egal_SetReaLimit(track, orig.rl, 0, 0) end
				-- reçoit le clavier virtuel (où arrive la phrase de test), armé et monitoré
				reaper.SetMediaTrackInfo_Value(track, "I_RECINPUT", 4096 | (62 << 5))
				reaper.SetMediaTrackInfo_Value(track, "I_RECARM", 1)
				reaper.SetMediaTrackInfo_Value(track, "I_RECMON", 1)
				reaper.SetMediaTrackInfo_Value(track, "B_MUTE", 0)
				meterFx = Egal_InsertMeter(track)
				if meterFx < 0 then
					erreurs[#erreurs + 1] = f .. " (JSFX introuvable)"
				else
					step, t0 = "wait", now
				end
			end
		elseif step == "wait" then
			Egal_HideMeter(track, meterFx) -- au cas où sa fenêtre s'ouvre un peu plus tard
			if now - t0 >= Egal.ATTENTE_CHARGEMENT then
				reaper.gmem_write(3, 1) -- remise à zéro de la mesure
				step, t0, ev = "play", now + 0.1, 1
				picMax, w, enCours, courbe = -150, 1, false, {}
			end
		elseif step == "play" then
			local t = now - t0
			-- fenêtres de mesure : remise à zéro au début, lecture du volume à la fin
			local fw = fenetres[w]
			if fw then
				if not enCours and t >= fw.t0 then
					picMax = math.max(picMax, reaper.gmem_read(1))
					reaper.gmem_write(3, 1)
					enCours = true
				elseif enCours and t >= fw.t1 then
					courbe[#courbe + 1] = {vel = fw.vel, lufs = reaper.gmem_read(0), crete = reaper.gmem_read(4)}
					picMax = math.max(picMax, reaper.gmem_read(1))
					w, enCours = w + 1, false
				end
			end
			while phrase[ev] and phrase[ev].t <= t do
				local e = phrase[ev]
				reaper.StuffMIDIMessage(0, e.st, e.d1, e.d2)
				ev = ev + 1
			end
			if t >= duree + Egal.QUEUE then
				local f = files[k]
				local e = idx[f] or {retouche = 0}
				local dejaEgal = e.lufs ~= nil -- déjà égalisé : sa réglette est une correction faite à l'oreille
				e.sig = Egal.Signature(f)
				e.vel = #courbe > 0 and courbe or nil
				local lufs = Egal.LufsAt(e.vel)
				if lufs then
					e.lufs, e.pic = lufs, picMax
				else
					e.vel, e.lufs, e.pic = nil, nil, nil
					erreurs[#erreurs + 1] = f
				end
				reaper.StuffMIDIMessage(0, 0xB0, 123, 0)
				-- réglage du set et enregistrement dans son fichier
				local meter = -1
				for i = reaper.TrackFX_GetCount(track) - 1, 0, -1 do
					local _, nm = reaper.TrackFX_GetFXName(track, i)
					if nm:find("Stage_Mesure", 1, true) or nm:find("Stage - mesure", 1, true) then meter = i break end
				end
				if meter >= 0 then reaper.TrackFX_Delete(track, meter) end
				local rl = Egal_FindReaLimit(track)
				if lufs then
					-- la mesure se fait avant la réglette : son réglage s'ajoute à la retouche du set,
					-- puis la réglette revient à 0 dB (le niveau entendu ne change pas)
					-- (jamais égalisé : la réglette peut venir d'une ancienne méthode, elle est simplement remise à 0 dB)
					if dejaEgal and rl >= 0 and orig.fader and math.abs(orig.fader) >= 0.05 and orig.fader > -100 then
						e.retouche = math.floor(((e.retouche or 0) + orig.fader) * 10 + 0.5) / 10
					end
					local gain = Egal.CIBLE_LUFS - lufs + (e.retouche or 0)
					resultats[#resultats + 1] = {file = f, gain = gain, ou = Egal_Applique(track, rl, gain)}
				elseif rl >= 0 then
					Egal_SetReaLimit(track, rl, Egal.CEILING_DB, Egal.CEILING_DB) -- pas de son : réglage neutre
				end
				reaper.SetMediaTrackInfo_Value(track, "I_RECINPUT", orig.recinput)
				reaper.SetMediaTrackInfo_Value(track, "I_RECARM", orig.recarm)
				reaper.SetMediaTrackInfo_Value(track, "I_RECMON", orig.recmon)
				reaper.SetMediaTrackInfo_Value(track, "B_MUTE", orig.mute)
				local ok, newChunk = reaper.GetTrackStateChunk(track, "", false)
				local path = Egal.Dir() .. f
				local content = Egal_ReadFile(path)
				if ok and content and content:find("<Chunk>", 1, true) then
					local crlf = content:find("\r\n", 1, true) ~= nil
					local nc = newChunk:gsub("\r", "")
					if crlf then nc = nc:gsub("\n", "\r\n") end
					local a = content:find("<Chunk>", 1, true)
					local b = content:find("</Chunk>", a, true)
					if b then
						local eol = crlf and "\r\n" or "\n"
						local new = content:sub(1, a - 1) .. "<Chunk>" .. eol .. nc .. content:sub(b)
						if not nc:match("[\r\n]$") then new = content:sub(1, a - 1) .. "<Chunk>" .. eol .. nc .. eol .. content:sub(b) end
						Egal_WriteFile(path, new)
					end
				end
				e.sig = Egal.Signature(f) -- le fichier vient d'être réécrit : sa signature change
				idx[f] = e
				step = "next"
			end
		end
		reaper.defer(loop)
	end
	loop()
end

-------------------------------------------------------------------------------------------------------------
------------------------------------------------LIVE SETS : LIEN CHUNK <-> MORCEAU----------------------------
-------------------------------------------------------------------------------------------------------------
-- Un chunk peut être lié à un ou plusieurs morceaux par une section d'en-tête, entre </Sig> et <Chunk> :
--   <LiveSet>
--   <Morceau>Play that funky music Original</Morceau>
--   </LiveSet>
-- Le nom du morceau est celui de son fichier .rpp sans l'extension (marche pour xchange comme pour une copie).
-- Un chunk sans section <LiveSet> est un « son libre ». LoadTheChunk ignore cette section.

LiveSet = LiveSet or {}
LiveSet.cache = {} -- [fichier] = {stamp=..., songs={...}}

local function LS_Norm(name) return ((name or ""):gsub("%.[Rr][Pp][Pp]$", "")):lower() end

-- morceaux liés à un fichier .chunk (liste de noms)
function LiveSet.Songs(file)
	local path = ChunkFiles.Dir() .. file
	local stamp = CF_Stamp(path)
	local c = LiveSet.cache[file]
	if c and stamp and c.stamp == stamp then return c.songs end
	local content = CF_ReadFile(path) or ""
	local head = content:match("^(.-)<Chunk>") or ""
	local block = head:match("<LiveSet>(.-)</LiveSet>") or ""
	local songs = {}
	for s in block:gmatch("<Morceau>(.-)</Morceau>") do songs[#songs + 1] = s end
	LiveSet.cache[file] = {stamp = stamp, songs = songs}
	return songs
end

-- Type d'un preset (28/11/2026) : ligne <Type>custom</Type> ou <Type>generique</Type> de l'en-tête.
-- custom = preset de scène (grille de CC) ; generique = son de base (tiroir de gauche de CC).
-- Sans la ligne : un preset lié à un morceau est custom, sinon générique.
ChunkTypeCache = {}
function ChunkTypeTag(file) -- valeur écrite dans le fichier, ou nil
	local path = ChunkFiles.Dir() .. file
	local stamp = CF_Stamp(path)
	local c = ChunkTypeCache[file]
	if c and stamp and c.stamp == stamp then return c.t end
	local head = (CF_ReadFile(path) or ""):match("^(.-)<Chunk>") or ""
	local t = head:match("<Type>%s*(.-)%s*</Type>")
	if t ~= "custom" and t ~= "generique" and t ~= "archive" then t = nil end
	ChunkTypeCache[file] = { stamp = stamp, t = t }
	return t
end
-- instrument actif d'un preset (29/11/2026) : l'effet « Inst … » non bypassé de la chaîne, lu dans le fichier
-- (« Keyscape », « Halion », « Hanon »…) ; mémorisé tant que le fichier ne change pas
local ChunkInstCache = {}
function ChunkInstrument(file)
	-- (05/12/2026) date du fichier revérifiée au plus toutes les 2 s (appelé pour chaque preset à chaque image)
	local c = ChunkInstCache[file]
	local now = reaper.time_precise()
	if c and c.t and now - c.t < 2 then return c.inst end
	local path = ChunkFiles.Dir() .. file
	local stamp = CF_Stamp(path)
	if c and (c.stamp == stamp or not stamp) then c.t = now return c.inst end
	local inst, byp
	for line in (CF_ReadFile(path) or ""):gmatch("[^\r\n]+") do
		local b = line:match("^%s*BYPASS (%d)")
		if b then byp = b
		elseif byp == "0" and line:match("^%s*<VST") then
			inst = line:match('"Inst ([^"]+)"') or line:match('^%s*<VST "[^:]*: ([^%(\"]+)')
			if inst then inst = inst:match("^%s*(.-)%s*$") break end
		end
	end
	ChunkInstCache[file] = { stamp = stamp, inst = inst, t = now }
	return inst
end
function PresetType(file)
	return ChunkTypeTag(file) or ((#LiveSet.Songs(file) > 0) and "custom" or "generique")
end
-- réécrit la ligne <Type> (après </Sig>)
function ChunkSetType(file, t)
	local path = ChunkFiles.Dir() .. file
	local content = CF_ReadFile(path)
	if not content then return end
	local pos = content:find("<Chunk>", 1, true)
	if not pos then return end
	local eol = content:find("\r\n", 1, true) and "\r\n" or "\n"
	local head, rest = content:sub(1, pos - 1), content:sub(pos)
	head = head:gsub("<Type>.-</Type>[\r\n]*", "")
	local line = "<Type>" .. t .. "</Type>" .. eol
	local a, b = head:find("</Sig>[\r\n]*")
	if a then head = head:sub(1, b) .. line .. head:sub(b + 1) else head = line .. head end
	if head .. rest ~= content then CF_WriteFile(path, head .. rest) end
	ChunkTypeCache[file] = nil
end
-- copie d'un preset sous un autre nom, avec un type ; sans lien de morceau (le lien reste à l'original)
function ChunkCopyAs(src, dst, t)
	local content = CF_ReadFile(ChunkFiles.Dir() .. src)
	if not content then return false end
	local pos = content:find("<Chunk>", 1, true)
	if pos then
		local head = content:sub(1, pos - 1):gsub("<LiveSet>.-</LiveSet>[\r\n]*", "")
		content = head .. content:sub(pos)
	end
	if not CF_WriteFile(ChunkFiles.Dir() .. dst, content) then return false end
	ChunkTypeCache[dst] = nil
	LiveSet.cache[dst] = nil
	ChunkSetType(dst, t)
	return true
end

-- texte de la section (vide si aucun morceau), avec la fin de ligne voulue
function LiveSet.Block(songs, eol)
	if not songs or #songs == 0 then return "" end
	local t = {"<LiveSet>"}
	for _, s in ipairs(songs) do t[#t + 1] = "<Morceau>" .. s .. "</Morceau>" end
	t[#t + 1] = "</LiveSet>"
	return table.concat(t, eol) .. eol
end

-- réécrit la section <LiveSet> d'un fichier (le reste du fichier est inchangé)
function LiveSet.SetSongs(file, songs)
	local path = ChunkFiles.Dir() .. file
	local content = CF_ReadFile(path)
	if not content then return false end
	local eol = content:find("\r\n", 1, true) and "\r\n" or "\n"
	local chunkPos = content:find("<Chunk>", 1, true)
	if not chunkPos then return false end
	local head, rest = content:sub(1, chunkPos - 1), content:sub(chunkPos)
	head = head:gsub("<LiveSet>.-</LiveSet>[\r\n]*", "")
	local new = head .. LiveSet.Block(songs, eol) .. rest
	if new ~= content then CF_WriteFile(path, new) end
	LiveSet.cache[file] = nil
	return true
end

-- table : nom de morceau (minuscules) -> fichier .chunk (le plus récent si plusieurs)
function LiveSet.Map()
	local map, when = {}, {}
	for _, f in ipairs(ChunkFiles.List()) do
		local stamp = CF_Stamp(ChunkFiles.Dir() .. f) or ""
		for _, s in ipairs(LiveSet.Songs(f)) do
			local k = LS_Norm(s)
			if not map[k] or stamp > (when[k] or "") then map[k], when[k] = f, stamp end
		end
	end
	return map
end

-- lie un morceau à un fichier (nil = retirer le lien) ; un morceau n'a qu'un seul chunk
function LiveSet.Link(song, file)
	local k = LS_Norm(song)
	for _, f in ipairs(ChunkFiles.List()) do
		local songs, keep, changed = LiveSet.Songs(f), {}, false
		for _, s in ipairs(songs) do
			if LS_Norm(s) == k then changed = true else keep[#keep + 1] = s end
		end
		if f == file then keep[#keep + 1] = (song:gsub("%.[Rr][Pp][Pp]$", "")) changed = true end
		if changed then LiveSet.SetSongs(f, keep) end
	end
end

-- Tempo et mesure enregistrés dans un preset (décidé le 28/11/2026)
-- tempo : calcul de Régions arrêté à l'arrondi (noires ÷ durée × 60, arrondi à 5, sans la vitesse)
-- mesure : celle qui couvre le plus de temps dans le morceau (ignore une amorce ou une mesure isolée)
function StageSongSig(p)
	local len = reaper.GetProjectLength(p)
	local bpm
	if len > 0 then
		local qn = reaper.TimeMap2_timeToQN(p, len)
		if qn > 0 then bpm = qn / len * 60 end
	end
	if not bpm then local _, _, b = reaper.TimeMap_GetTimeSigAtTime(p, 0) bpm = b end
	if not bpm or bpm <= 0 then bpm = 120 end
	bpm = math.floor(roundToStep(bpm, 5))
	local pts = {0}
	for i = 0, reaper.CountTempoTimeSigMarkers(p) - 1 do
		local ok, t = reaper.GetTempoTimeSigMarker(p, i)
		if ok and t > 0 and (len <= 0 or t < len) then pts[#pts + 1] = t end
	end
	table.sort(pts)
	local endT = len > 0 and len or (pts[#pts] + 1)
	local dur, bn, bd, bestD = {}, 4, 4, -1
	for i, t in ipairs(pts) do
		local t2 = pts[i + 1] or endT
		local n, d = reaper.TimeMap_GetTimeSigAtTime(p, t)
		if n and d and n > 0 and d > 0 then
			local k = n .. "/" .. d
			dur[k] = (dur[k] or 0) + (t2 - t)
			if dur[k] > bestD then bn, bd, bestD = n, d, dur[k] end
		end
	end
	return bpm, math.floor(bn), math.floor(bd)
end
-- onglet ouvert de l'un des morceaux donnés (noms sans .rpp), ou nil
function StageOpenSong(names)
	local want, any = {}, false
	for _, s in ipairs(names or {}) do want[LS_Norm(s)] = true any = true end
	if not any then return nil end
	local i = 0
	while true do
		local p = reaper.EnumProjects(i)
		if not p then return nil end
		local n = reaper.GetProjectName(p) or ""
		if n ~= "" and want[LS_Norm(n)] then return p end
		i = i + 1
	end
end
-- tempo, numérateur, dénominateur à écrire dans un preset : lié et morceau ouvert → recalcul ;
-- sinon valeurs déjà dans le fichier ; sinon (nouveau preset) 120 en 4/4
function PresetSig(file)
	local p = StageOpenSong(LiveSet.Songs(file))
	if p then return StageSongSig(p) end
	local head = (CF_ReadFile(ChunkFiles.Dir() .. file) or ""):match("^(.-)<Chunk>") or ""
	local t = tonumber(head:match("<Tempo>(.-)</Tempo>") or "")
	local n = tonumber(head:match("<Num>(.-)</Num>") or "")
	local d = tonumber(head:match("<Denom>(.-)</Denom>") or "")
	return t or 120, n or 4, d or 4
end
-- réécrit l'en-tête d'un preset selon PresetSig (lien fait juste après l'enregistrement)
function PresetUpdateSig(file)
	local path = ChunkFiles.Dir() .. file
	local content = CF_ReadFile(path)
	if not content then return end
	local pos = content:find("<Chunk>", 1, true)
	if not pos then return end
	local head, rest = content:sub(1, pos - 1), content:sub(pos)
	local t, n, d = PresetSig(file)
	head = head:gsub("<Tempo>.-</Tempo>", "<Tempo>" .. t .. "</Tempo>", 1)
	head = head:gsub("<Num>.-</Num>", "<Num>" .. n .. "</Num>", 1)
	head = head:gsub("<Denom>.-</Denom>", "<Denom>" .. d .. "</Denom>", 1)
	if head .. rest ~= content then CF_WriteFile(path, head .. rest) end
	LiveSet.cache[file] = nil
end

-- ressemblance de noms (« 2 Play Funky » / « Play that funky music Original ») : nombre de mots communs
local LS_Stop = {stems = true, stem = true, original = true, atelier = true, short = true, the = true, that = true, live = true}
-- un set et un morceau se ressemblent-ils ? (« Brick house » / « Brick House stems ») : tous les mots du set
-- (2 au plus suffisent) se retrouvent dans le nom du morceau ; sans les mots vides ni les nombres
local function LS_Words(name)
	local t, n = {}, 0
	for w in ((name or ""):gsub("%.[Rr][Pp][Pp]$", "")):lower():gmatch("[%w\128-\255]+") do
		if not LS_Stop[w] and not w:match("^%d+$") and #w > 1 and not t[w] then t[w] = true n = n + 1 end
	end
	return t, n
end
function LiveSet.Similar(song, title)
	local sw = LS_Words(song)
	local tw, tn = LS_Words(title)
	if tn == 0 then return false end
	local common = 0
	for w in pairs(tw) do if sw[w] then common = common + 1 end end
	return common >= math.min(2, tn)
end

-- icône clavier (barrée si aucun set) dessinée dans un rectangle, aux couleurs du bouton
function LiveSet.DrawKeys(b, barred)
	-- petit clavier au trait (5 touches blanches, touches noires placées comme sur un vrai clavier)
	local c = BestTextCol(b.BgColor)
	local w, h = math.floor(b.width * 0.58), math.floor(b.height * 0.42)
	local x0, y0 = math.floor(b.x + (b.width - w) / 2), math.floor(b.y + (b.height - h) / 2)
	local kw = w / 5
	gfx.set(c[1], c[2], c[3], 0.95)
	gfx.roundrect(x0, y0, w, h, 3)
	gfx.roundrect(x0 + 1, y0 + 1, w - 2, h - 2, 2)
	local bh = math.floor(h * 0.58)
	for k = 1, 4 do
		local lx = math.floor(x0 + k * kw)
		if k == 3 then gfx.line(lx, y0 + 1, lx, y0 + h - 2) -- mi-fa : pas de touche noire
		else gfx.line(lx, y0 + bh, lx, y0 + h - 2) end
	end
	for _, k in ipairs({ 1, 2, 4 }) do
		local bw = math.floor(kw * 0.62)
		gfx.rect(math.floor(x0 + k * kw - bw / 2), y0 + 1, bw, bh, 1)
	end
	if barred then
		local bx0, by0, bx1, by1 = b.x + b.width * 0.2, b.y + b.height * 0.8, b.x + b.width * 0.8, b.y + b.height * 0.2
		gfx.set(b.BgColor[1], b.BgColor[2], b.BgColor[3], 1)
		for d = -3, 3 do gfx.line(bx0 + d, by0, bx1 + d, by1) end
		gfx.set(0.85, 0.3, 0.3, 1)
		for d = -1, 1 do gfx.line(bx0 + d, by0, bx1 + d, by1) end
	end
end

-- petites icônes vectorielles (suivent les couleurs du thème) : "link" = deux maillons, "back" = retour
function LiveSet.DrawGlyph(b, kind)
	local c = BestTextCol(b.BgColor)
	gfx.set(c[1], c[2], c[3], 1)
	local cx, cy = b.x + b.width / 2, b.y + b.height / 2
	if kind == "link" then
		local w, h = b.width * 0.30, b.height * 0.22
		for d = 0, 1 do
			gfx.roundrect(cx - w * 0.95 + d, cy - h / 2 - b.height * 0.07 + d, w, h, h / 2)
			gfx.roundrect(cx - w * 0.05 + d, cy - h / 2 + b.height * 0.07 + d, w, h, h / 2)
		end
	elseif kind == "back" then
		local r = b.width * 0.22
		gfx.rect(cx - r * 0.4, cy - 1, r * 1.4, 3, 1)
		gfx.triangle(cx - r, cy, cx - r * 0.3, cy - r * 0.55, cx - r * 0.3, cy + r * 0.55)
	end
end

