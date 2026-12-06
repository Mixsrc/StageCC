-- Stage_beginner.lua (06/12/2026)
-- Installation de StageCC pour un nouvel utilisateur de REAPER, depuis REAPER lui-même.
-- Script indépendant de StageCC : il n'en fait pas partie et StageCC ne le connaît pas.
--
-- 1er lancement (Actions > Show action list > New action > Load ReaScript…, puis Run) :
--   ReaPack, SWS et js_ReaScriptAPI sont téléchargés (curl de Windows, en tâche de fond) et posés dans UserPlugins ;
--   le dépôt StageCC est ajouté à ReaPack (installation automatique de ses paquets) ;
--   REAPER redémarre tout seul (les extensions ne se chargent qu'au démarrage).
-- 2e lancement (automatique au redémarrage, une seule fois) : le guide vérifie que tout est en place et ouvre CC.

local INDEX_URL = "https://github.com/Mixsrc/StageCC/raw/main/index.xml" -- dépôt public StageCC
local REPO_NAME = "StageCC"

local RP = reaper.GetResourcePath()
local UP = RP .. "\\UserPlugins"
local SELF = debug.getinfo(1, "S").source:match("^@?(.+)$")
local TMP = (os.getenv("TEMP") or RP) .. "\\Stage_beginner"
-- (06/12/2026) langue : anglais par défaut, français si Windows est en français (même règle et même mémoire que CC)
local LANG = reaper.GetExtState("Stage", "Lang")
if LANG ~= "fr" and LANG ~= "en" then
	LANG = "en"
	local out = reaper.ExecProcess('reg query "HKCU\\Control Panel\\International" /v LocaleName', 3000) or ""
	if out:match("LocaleName%s+REG_SZ%s+fr") then LANG = "fr" end
	reaper.SetExtState("Stage", "Lang", LANG, true)
end
local function TR(fr, en) return LANG == "fr" and fr or en end
local TITLE = "StageCC - installation"

-- extensions à poser (Windows 64 bits) ; « have » : déjà chargée dans ce REAPER
-- (06/12/2026) « urls » : adresses de secours essayées dans l'ordre (Codeberg est souvent injoignable ;
-- l'ancienne adresse GitHub de ReaPack sert la même DLL v1.2.6)
local EXT = {
	{ id = "reapack", label = "ReaPack", file = "reaper_reapack-x64.dll", size = 2719232,
	  url = "https://codeberg.org/cfillion/reapack/releases/download/v1.2.6/reaper_reapack-x64.dll",
	  urls = { "https://github.com/cfillion/reapack/releases/download/v1.2.6/reaper_reapack-x64.dll" },
	  have = function() return reaper.ReaPack_BrowsePackages ~= nil end },
	{ id = "sws", label = "SWS", file = "reaper_sws-x64.dll", size = 4000000,
	  url = "https://github.com/reaper-oss/sws/releases/download/v2.14.0.7/reaper_sws-x64.dll",
	  have = function() return reaper.CF_GetSWSVersion ~= nil end },
	{ id = "js", label = "js_ReaScriptAPI", file = "reaper_js_ReaScriptAPI64.dll", size = 1000000,
	  url = "https://github.com/juliansader/ReaExtensions/raw/master/js_ReaScriptAPI/v1.310/reaper_js_ReaScriptAPI64.dll",
	  have = function() return reaper.JS_Window_Find ~= nil end },
}
-- dépôts par défaut de ReaPack (gardés si on doit créer reapack.ini avant le premier démarrage de ReaPack)
local DEFAULT_REMOTES = {
	"ReaPack|https://reapack.com/index.xml|1|2",
	"ReaTeam Scripts|https://github.com/ReaTeam/ReaScripts/raw/master/index.xml|1|2",
	"ReaTeam JSFX|https://github.com/ReaTeam/JSFX/raw/master/index.xml|1|2",
	"ReaTeam Themes|https://github.com/ReaTeam/Themes/raw/master/index.xml|1|2",
	"ReaTeam LangPacks|https://github.com/ReaTeam/LangPacks/raw/master/index.xml|1|2",
	"ReaTeam Extensions|https://github.com/ReaTeam/Extensions/raw/master/index.xml|1|2",
	"MPL Scripts|https://github.com/MichaelPilyavskiy/ReaScripts/raw/master/index.xml|1|2",
	"X-Raym Scripts|https://github.com/X-Raym/REAPER-ReaScripts/raw/master/index.xml|1|2",
}

---------------------------------------------------------------------------------------------------
-- Fichiers
---------------------------------------------------------------------------------------------------
local function exists(p) local f = io.open(p, "rb") if f then f:close() return true end return false end
local function fsize(p)
	local f = io.open(p, "rb") if not f then return 0 end
	local n = f:seek("end") f:close() return n or 0
end
local function readAll(p) local f = io.open(p, "rb") if not f then return nil end local s = f:read("*a") f:close() return s end
local function writeAll(p, s) local f = io.open(p, "wb") if not f then return false end f:write(s) f:close() return true end

-- lance un .bat sans fenêtre (petit .vbs)
local function runHidden(bat)
	local vbs = bat .. ".vbs"
	writeAll(vbs, 'CreateObject("WScript.Shell").Run """' .. bat .. '""", 0, False\r\n')
	reaper.ExecProcess('wscript.exe //nologo "' .. vbs .. '"', -2)
end

-- téléchargement en tâche de fond : renvoie une table que poll() fait avancer
local function startDownload(e, url)
	reaper.RecursiveCreateDirectory(TMP, 0)
	local tmp, done, err = TMP .. "\\" .. e.file .. ".part", TMP .. "\\" .. e.id .. ".done", TMP .. "\\" .. e.id .. ".err"
	os.remove(tmp) os.remove(done) os.remove(err)
	local bat = TMP .. "\\" .. e.id .. ".bat"
	writeAll(bat, "@echo off\r\nchcp 65001 >nul\r\n"
		.. '"%SystemRoot%\\System32\\curl.exe" -L -f -s -S --retry 2 -o "' .. tmp .. '" "' .. (url or e.url) .. '" 2> "' .. err .. '"\r\n'
		.. 'if errorlevel 1 (echo ko> "' .. done .. '") else (echo ok> "' .. done .. '")\r\n')
	runHidden(bat)
	return { e = e, tmp = tmp, done = done, err = err, t0 = reaper.time_precise() }
end
-- nil = en cours ; true = fini ; false, message = échec
local function pollDownload(d)
	local s = readAll(d.done)
	if not s then
		if reaper.time_precise() - d.t0 > 180 then return false, TR("Délai dépassé (3 min) : vérifiez la connexion à Internet.", "Timed out (3 min): check the Internet connection.") end
		return nil
	end
	if not s:find("ok") then
		local msg = (readAll(d.err) or ""):gsub("%s+$", "")
		return false, TR("Téléchargement impossible", "Download failed") .. (msg ~= "" and (" : " .. msg) or ".")
	end
	if fsize(d.tmp) < 100000 then return false, TR("Fichier reçu incomplet.", "Incomplete file received.") end
	local dest = UP .. "\\" .. d.e.file
	os.remove(dest) -- (extension pas encore chargée : le fichier n'est pas verrouillé)
	local ok = os.rename(d.tmp, dest)
	if not ok then return false, TR("Impossible d'écrire dans ", "Cannot write to ") .. UP end
	return true
end

-- dépôt StageCC : par ReaPack s'il tourne déjà, sinon dans reapack.ini (lu par ReaPack à son premier démarrage)
local function addRepository()
	if reaper.ReaPack_AddSetRepository then
		local ok, err = reaper.ReaPack_AddSetRepository(REPO_NAME, INDEX_URL, true, 0)
		if not ok then return false, err end
		if reaper.ReaPack_ProcessQueue then reaper.ReaPack_ProcessQueue(true) end
		return true
	end
	local ini = RP .. "\\reapack.ini"
	local line = REPO_NAME .. "|" .. INDEX_URL .. "|1|0" -- installation automatique : lancée par le guide (sinon le rapport de ReaPack passe avant le guide)
	local txt = readAll(ini)
	if not txt then
		local t = { "[general]", "version=4", "[remotes]" }
		for i, r in ipairs(DEFAULT_REMOTES) do t[#t + 1] = "remote" .. (i - 1) .. "=" .. r end
		t[#t + 1] = "remote" .. #DEFAULT_REMOTES .. "=" .. line
		t[#t + 1] = "size=" .. (#DEFAULT_REMOTES + 1)
		local ok = writeAll(ini, table.concat(t, "\r\n") .. "\r\n")
		return ok, (not ok) and TR("écriture de reapack.ini impossible", "cannot write reapack.ini") or nil
	end
	-- reapack.ini existe : dépôt remplacé s'il y est déjà, sinon ajouté en fin de [remotes]
	local out, inRem, size, found = {}, false, 0, false
	for l in (txt .. "\n"):gmatch("([^\r\n]*)\r?\n") do
		local sec = l:match("^%[(.-)%]")
		if sec then
			if inRem and not found then out[#out + 1] = "remote" .. size .. "=" .. line size = size + 1 found = true end
			inRem = (sec == "remotes")
			out[#out + 1] = l
		elseif inRem and l:match("^size=") then
			-- recalculée plus bas
		elseif inRem then
			local k, v = l:match("^remote(%d+)=(.*)$")
			if k then
				if v:match("^([^|]*)") == REPO_NAME then v = line found = true end
				out[#out + 1] = "remote" .. k .. "=" .. v
				size = math.max(size, tonumber(k) + 1)
			elseif l ~= "" then out[#out + 1] = l end
		else
			out[#out + 1] = l
		end
	end
	while out[#out] == "" do table.remove(out) end
	if not found then
		if not inRem then out[#out + 1] = "[remotes]" end
		out[#out + 1] = "remote" .. size .. "=" .. line size = size + 1
	end
	-- « size= » remis dans la section [remotes]
	local res, inR = {}, false
	for _, l in ipairs(out) do
		local sec = l:match("^%[(.-)%]")
		if sec and inR then res[#res + 1] = "size=" .. size inR = false end
		res[#res + 1] = l
		if sec == "remotes" then inR = true end
	end
	if inR then res[#res + 1] = "size=" .. size end
	local ok = writeAll(ini, table.concat(res, "\r\n") .. "\r\n")
	return ok, (not ok) and TR("écriture de reapack.ini impossible", "cannot write reapack.ini") or nil
end

-- le guide se relance tout seul au prochain démarrage (une fois) : Scripts\__startup.lua créé seulement s'il n'existe pas
local function armStartup()
	local p = RP .. "\\Scripts\\__startup.lua"
	if exists(p) then return false end
	return writeAll(p, "-- créé par Stage_beginner : relance le guide une seule fois, puis s'efface\r\n"
		.. "os.remove(debug.getinfo(1, 'S').source:match('^@?(.+)$'))\r\n"
		.. "if reaper.file_exists([[" .. SELF .. "]]) then dofile([[" .. SELF .. "]]) end\r\n")
end

-- redémarrage : un PowerShell caché attend la fin de CE reaper.exe puis le relance ; REAPER quitte (il peut demander d'enregistrer)
local function restartReaper()
	local exe = reaper.GetExePath() .. "\\reaper.exe"
	local ini = RP .. "\\reaper.ini"
	local ps = "$p='" .. exe:gsub("'", "''") .. "';$t=Get-Date;"
		.. "while((Get-Process reaper -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $p }) -and ((Get-Date)-$t).TotalMinutes -lt 10){Start-Sleep -Milliseconds 500};"
		-- (06/12/2026) REAPER fermé : sa fenêtre principale s'ouvrira agrandie (wnd_state=1 dans [REAPER])
		.. "$i='" .. ini:gsub("'", "''") .. "';if(Test-Path -LiteralPath $i){$x=[IO.File]::ReadAllText($i);"
		.. "if($x -match '(?m)^wnd_state=.*$'){$x=$x -replace '(?m)^wnd_state=.*$','wnd_state=1'}else{$x=$x -replace '(?m)^\\[REAPER\\]\\r?$',\"[REAPER]`r`nwnd_state=1\"};"
		.. "[IO.File]::WriteAllText($i,$x)};"
		.. "if(-not (Get-Process reaper -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $p })){Start-Process -FilePath $p}"
	reaper.RecursiveCreateDirectory(TMP, 0)
	writeAll(TMP .. "\\restart.ps1", ps)
	writeAll(TMP .. "\\restart.bat", '@echo off\r\npowershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "' .. TMP .. '\\restart.ps1"\r\n')
	runHidden(TMP .. "\\restart.bat")
	reaper.Main_OnCommand(40004, 0) -- Fichier : Quitter REAPER
end

-- (06/12/2026) installation de StageCC sans fenêtres de ReaPack (choix B) : un PowerShell caché masque la fenêtre
-- « ReaPack: Operation in progress » et valide le rapport « Transaction report » quand il annonce un succès
-- (le rapport est modal : le script est suspendu tant qu'il est ouvert, d'où ce gardien hors de REAPER).
-- Un rapport d'erreur n'est jamais caché : il est remis au premier plan. Résultat dans QUIET : « ok » ou « err:<texte> ».
local QUIET = TMP .. "\\reapack-quiet.txt"
local QUIET_READY = TMP .. "\\reapack-quiet.ready"
local function quietReaPack()
	local exe = reaper.GetExePath() .. "\\reaper.exe"
	reaper.RecursiveCreateDirectory(TMP, 0)
	os.remove(QUIET) os.remove(QUIET_READY)
	local ps = [[
$exe = ']] .. exe:gsub("'", "''") .. [['
$out = ']] .. QUIET:gsub("'", "''") .. [['
$ready = ']] .. QUIET_READY:gsub("'", "''") .. [['
Add-Type @"
using System; using System.Text; using System.Runtime.InteropServices;
public class SbW {
  public delegate bool EnumProc(IntPtr h, IntPtr p);
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc f, IntPtr p);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
  [DllImport("user32.dll")] public static extern IntPtr GetDlgItem(IntPtr h, int id);
  [DllImport("user32.dll")] public static extern bool PostMessage(IntPtr h, uint m, IntPtr w, IntPtr l);
  [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
  public static string Text(IntPtr h) { var s = new StringBuilder(512); GetWindowText(h, s, 512); return s.ToString(); }
}
"@
Set-Content -LiteralPath $ready -Value 'ready' -Encoding UTF8
$t0 = Get-Date
while (((Get-Date) - $t0).TotalSeconds -lt 180) {
  $ids = @(Get-Process reaper -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe } | ForEach-Object { [uint32]$_.Id })
  if ($ids.Count -eq 0) { break }
  $script:rep = [IntPtr]::Zero
  $cb = [SbW+EnumProc]{ param($h, $p)
    $wp = [uint32]0; [void][SbW]::GetWindowThreadProcessId($h, [ref]$wp)
    if ($ids -contains $wp) {
      $txt = [SbW]::Text($h)
      if ($txt -like 'ReaPack: Operation in progress*' -and [SbW]::IsWindowVisible($h)) { [void][SbW]::ShowWindow($h, 0) }
      elseif ($txt -eq 'Transaction report') { $script:rep = $h }
    }
    return $true }
  [void][SbW]::EnumWindows($cb, [IntPtr]::Zero)
  if ($script:rep -ne [IntPtr]::Zero) {
    $lab = [SbW]::Text([SbW]::GetDlgItem($script:rep, 200))
    if ($lab -like 'All done!*' -or $lab -like 'Operation completed successfully*') {
      [void][SbW]::PostMessage($script:rep, 0x0111, [IntPtr]1, [IntPtr]::Zero)
      Set-Content -LiteralPath $out -Value 'ok' -Encoding UTF8
    } else {
      [void][SbW]::ShowWindow($script:rep, 5); [void][SbW]::SetForegroundWindow($script:rep)
      Set-Content -LiteralPath $out -Value ('err:' + $lab) -Encoding UTF8
    }
    break
  }
  Start-Sleep -Milliseconds 100
}
]]
	writeAll(TMP .. "\\reapack-quiet.ps1", ps)
	writeAll(TMP .. "\\reapack-quiet.bat", '@echo off\r\npowershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "' .. TMP .. '\\reapack-quiet.ps1"\r\n')
	runHidden(TMP .. "\\reapack-quiet.bat")
end

---------------------------------------------------------------------------------------------------
-- Fenêtre (Material Design, bleu, sans barre du haut ni du bas)
---------------------------------------------------------------------------------------------------
local W, H = 560, 600
local C = { bg = { 1, 1, 1 }, text = { .12, .12, .12 }, sub = { .42, .42, .42 }, muted = { .66, .66, .66 },
	blue = { 0x18 / 255, 0x5F / 255, 0xA5 / 255 }, track = { .92, .93, .95 }, info = { .90, .94, .98 },
	box = { .97, .97, .97 }, line = { .88, .88, .88 }, red = { .70, .18, .18 }, redbg = { .99, .92, .92 } }
local function col(c, a) gfx.set(c[1], c[2], c[3], a or 1) end
local function font(sz, bold) gfx.setfont(1, "Segoe UI", sz, bold and string.byte("b") or 0) end
local function rrect(x, y, w, h, r, fill)
	if gfx.roundrect and not fill then gfx.roundrect(x, y, w, h, r, 1) return end
	gfx.rect(x + r, y, w - 2 * r, h, 1) gfx.rect(x, y + r, w, h - 2 * r, 1)
	for _, c in ipairs({ { x + r, y + r }, { x + w - r - 1, y + r }, { x + r, y + h - r - 1 }, { x + w - r - 1, y + h - r - 1 } }) do
		gfx.circle(c[1], c[2], r, 1, 1)
	end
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
local function icon(kind, cx, cy, t)
	if kind == "done" then
		col(C.blue) gfx.circle(cx, cy, 9, 1, 1) col(C.bg)
		gfx.line(cx - 4, cy, cx - 1, cy + 3) gfx.line(cx - 1, cy + 3, cx + 4, cy - 3)
		gfx.line(cx - 4, cy + 1, cx - 1, cy + 4) gfx.line(cx - 1, cy + 4, cx + 4, cy - 2)
	elseif kind == "run" then
		col(C.track) gfx.circle(cx, cy, 9, 0, 1) gfx.circle(cx, cy, 8, 0, 1)
		col(C.blue) local a = t * 6
		gfx.arc(cx, cy, 9, a, a + 1.8, 1) gfx.arc(cx, cy, 8, a, a + 1.8, 1)
	elseif kind == "err" then
		col(C.red) gfx.circle(cx, cy, 9, 1, 1) col(C.bg) gfx.line(cx - 3, cy - 3, cx + 3, cy + 3) gfx.line(cx + 3, cy - 3, cx - 3, cy + 3)
	else
		col(C.muted) gfx.circle(cx, cy, 9, 0, 1)
	end
end
local mouseWas = 0
local function button(label, x, y, w, h, primary)
	local hot = gfx.mouse_x >= x and gfx.mouse_x < x + w and gfx.mouse_y >= y and gfx.mouse_y < y + h
	if primary then col(C.blue, hot and .85 or 1) rrect(x, y, w, h, 6, true) col(C.bg)
	else col(C.line) gfx.rect(x, y, w, h, 0) col(C.blue) end
	font(15, true) local sw, sh = gfx.measurestr(label)
	gfx.x, gfx.y = x + (w - sw) / 2, y + (h - sh) / 2 gfx.drawstr(label)
	return hot and (gfx.mouse_cap & 1) == 0 and (mouseWas & 1) == 1
end

---------------------------------------------------------------------------------------------------
-- Étapes
---------------------------------------------------------------------------------------------------
local S = { steps = {}, cur = 1, err = nil, dl = nil, extIdx = 1, frac = 0, mode = nil, finished = false, closeNow = false }
local function step(title, doneText, tip) S.steps[#S.steps + 1] = { title = title, done = doneText, tip = tip } end

local function allLoaded() for _, e in ipairs(EXT) do if not e.have() then return false end end return true end

-- (06/12/2026) une seule progression, du début à la fin : les 6 étapes sont les mêmes avant et après le redémarrage
local function allSteps()
	step(TR("Vérifier REAPER", "Check REAPER"), "REAPER " .. reaper.GetAppVersion() .. TR(", dossier trouvé.", ", folder found."),
		TR("Stage_beginner installe tout dans le dossier de ce REAPER, sans rien changer ailleurs sur l'ordinateur.",
		   "Stage_beginner installs everything into this REAPER's folder, without changing anything else on the computer."))
	step(TR("Installer ReaPack, SWS et js_ReaScriptAPI", "Install ReaPack, SWS and js_ReaScriptAPI"), TR("Extensions posées dans UserPlugins.", "Extensions placed in UserPlugins."),
		TR("ReaPack est le gestionnaire d'extensions de REAPER : il installera StageCC puis le tiendra à jour. SWS et js_ReaScriptAPI sont deux extensions dont StageCC a besoin.",
		   "ReaPack is REAPER's extension manager: it will install StageCC and keep it up to date. SWS and js_ReaScriptAPI are two extensions StageCC needs."))
	step(TR("Ajouter le dépôt StageCC", "Add the StageCC repository"), TR("Ajouté aux dépôts de ReaPack.", "Added to ReaPack's repositories."),
		TR("Le dépôt StageCC est ajouté à ReaPack, sans toucher à vos autres dépôts.", "The StageCC repository is added to ReaPack, without touching your other repositories."))
	step(TR("Redémarrer REAPER", "Restart REAPER"), TR("REAPER a redémarré.", "REAPER has restarted."),
		TR("REAPER ne charge ses extensions qu'au démarrage : il va se fermer puis se rouvrir tout seul, et cette fenêtre reviendra. Ne touchez à rien.",
		   "REAPER only loads extensions at startup: it will close and reopen by itself, and this window will come back. Don't touch anything."))
	step(TR("Installer StageCC", "Install StageCC"), TR("StageCC est installé (Scripts\\StageCC).", "StageCC is installed (Scripts\\StageCC)."),
		reaper.JS_Window_Find and TR("StageCC est téléchargé depuis GitHub et installé par ReaPack, le gestionnaire d'extensions de REAPER. Cela prend environ une minute : ne touchez à rien.",
			"StageCC is downloaded from GitHub and installed by ReaPack, REAPER's extension manager. It takes about a minute: don't touch anything.")
			or TR("ReaPack installe StageCC. Quand sa fenêtre en anglais « All done! » s'affiche, cliquez OK.", "ReaPack installs StageCC. When its \"All done!\" window appears, click OK."))
	step(TR("Ouvrir StageCC", "Open StageCC"), TR("Tout est prêt : StageCC s'ouvre dans un instant.", "All set: StageCC opens in a moment."),
		TR("StageCC est installé : son centre de commande s'ouvre. Plus tard, vous le retrouverez dans Actions > Show action list, « Stage-Live ».",
		   "StageCC is installed: its command center opens. Later on, find it in Actions > Show action list, \"Stage-Live\"."))
end
local function setupInstall() S.mode = "install" allSteps() S.cur = 1 end
local function setupGuide() S.mode = "guide" allSteps() S.cur = 5 end

local function ownedByReaPack(file)
	if not reaper.ReaPack_GetOwner then return false end
	local e = reaper.ReaPack_GetOwner(UP .. "\\" .. file, "")
	if e then if reaper.ReaPack_FreeEntry then reaper.ReaPack_FreeEntry(e) end return true end
	return false
end
local function extTracked() return ownedByReaPack("reaper_sws-x64.dll") and ownedByReaPack("reaper_js_ReaScriptAPI64.dll") end
local function stageInstalled() return exists(RP .. "\\Scripts\\StageCC\\Stage-Live.lua") end


local syncAsked, t0 = false, reaper.time_precise()
local quietAsked = nil
local MIN_STEP = 3 -- s : une étape reste affichée au moins ce temps, pour qu'on puisse la lire
local RESTART_DELAY = 8 -- s : compte à rebours avant le redémarrage (étape 4)
local DONE_SHOW = 5 -- s : la fin (étape 6 cochée, « Terminé ») reste affichée avant l'ouverture de CC
local shownCur, shownAt = 0, 0
local function tick()
	if S.err or S.finished then return end
	if S.cur ~= shownCur then shownCur, shownAt = S.cur, reaper.time_precise() end
	if S.cur ~= 4 and reaper.time_precise() - shownAt < MIN_STEP then return end -- (étape 4 : son propre compte à rebours)
	local st = S.steps[S.cur]
	if S.mode == "install" then
		if S.cur == 1 then
			if not reaper.GetOS():match("Win") or not reaper.GetOS():match("64") then
				S.err = TR("Stage_beginner ne fonctionne pour l'instant que sous Windows 64 bits.", "Stage_beginner currently only works on 64-bit Windows.") return
			end
			reaper.RecursiveCreateDirectory(UP, 0)
			S.cur = 2
		elseif S.cur == 2 then
			local e = EXT[S.extIdx]
			if not e then S.cur = 3 return end
			if e.have() or exists(UP .. "\\" .. e.file) then S.extIdx = S.extIdx + 1 return end
			-- (06/12/2026) toutes les adresses, deux fois, avant d'abandonner ; puis message clair et bouton Réessayer
			local list = { e.url }
			for _, u in ipairs(e.urls or {}) do list[#list + 1] = u end
			S.try = S.try or 1
			if not S.dl then
				S.dl = startDownload(e, list[(S.try - 1) % #list + 1])
				S.label = TR("Téléchargement de ", "Downloading ") .. e.label .. (S.try > 1 and TR(" (nouvel essai)…", " (retrying)…") or "…")
			end
			S.frac = math.min(.95, fsize(S.dl.tmp) / e.size)
			local r, msg = pollDownload(S.dl)
			if r == nil then return end
			S.dl = nil
			if not r then
				if S.try < 2 * #list then S.try = S.try + 1 return end
				S.try = nil
				S.err = TR("Le site de " .. e.label .. " ne répond pas. Vérifiez votre connexion Internet, puis cliquez Réessayer. Si ça persiste, réessayez plus tard.",
					"The " .. e.label .. " website does not respond. Check your Internet connection, then click Retry. If it persists, try again later.")
				S.errDetail = msg
				S.retry = function() S.err, S.errDetail, S.retry = nil, nil, nil end
				return
			end
			S.try = nil
			S.extIdx = S.extIdx + 1
		elseif S.cur == 3 then
			local ok, msg = addRepository()
			if not ok then S.err = TR("Dépôt StageCC : ", "StageCC repository: ") .. tostring(msg) return end
			S.cur = 4 S.wait = reaper.time_precise()
		elseif S.cur == 4 then
			-- (06/12/2026) 8 s : le temps de lire que REAPER va se fermer et se rouvrir tout seul
			S.label = TR("REAPER se ferme et se rouvre tout seul dans ", "REAPER closes and reopens by itself in ") .. math.max(1, math.ceil(RESTART_DELAY - (reaper.time_precise() - S.wait))) .. " s…"
			if reaper.time_precise() - S.wait > RESTART_DELAY then
				S.armed = armStartup()
				S.finished = true
				os.remove(TMP .. "\\restart.ps1")
				restartReaper()
			end
		end
	else
		if not allLoaded() then S.err = TR("Une extension n'est pas chargée. Relancez Stage_beginner.", "An extension is not loaded. Run Stage_beginner again.") return end
		if S.cur == 5 then
			if stageInstalled() then S.cur = 6 S.wait = reaper.time_precise() return end
			-- (06/12/2026) le gardien caché démarre d'abord ; la synchronisation attend qu'il soit prêt (10 s au plus),
			-- sinon la fenêtre de ReaPack resterait visible le temps que PowerShell se lance
			if not quietAsked and reaper.JS_Window_Find then quietReaPack() quietAsked = reaper.time_precise() end
			local quietOk = not reaper.JS_Window_Find or exists(QUIET_READY) or (quietAsked and reaper.time_precise() - quietAsked > 10)
			if not syncAsked and quietOk and reaper.time_precise() - t0 > 1.5 then -- le guide est affiché : on lance l'installation
				if reaper.ReaPack_AddSetRepository then
					reaper.ReaPack_AddSetRepository(REPO_NAME, INDEX_URL, true, 1)
					if reaper.ReaPack_ProcessQueue then reaper.ReaPack_ProcessQueue(false) end
				end
				local id = reaper.NamedCommandLookup("_REAPACK_SYNC")
				if id and id > 0 then reaper.Main_OnCommand(id, 0) end
				syncAsked = true
			end
			-- (06/12/2026) avancement lu dans le titre de la fenêtre masquée de ReaPack (« … (42%) »)
			if reaper.JS_Window_Find then
				local h = reaper.JS_Window_Find("ReaPack: Operation in progress", false)
				local pc = h and tonumber((reaper.JS_Window_GetTitle(h) or ""):match("%((%d+)%%%)"))
				if pc then S.frac = pc / 100 S.label = TR("Téléchargement de StageCC… ", "Downloading StageCC… ") .. pc .. " %" end
			end
			local q = readAll(QUIET)
			if q and q:find("err:") then
				S.err = TR("ReaPack signale un problème : « ", "ReaPack reports a problem: \"") .. (q:match("err:(.-)%s*$") or "") .. TR(" ». Lisez sa fenêtre en anglais « Transaction report », cliquez OK, puis relancez Stage_beginner.", "\". Read its \"Transaction report\" window, click OK, then run Stage_beginner again.") return
			end
			if reaper.time_precise() - t0 > 120 then
				S.err = TR("StageCC n'a pas été installé. Ouvrez Extensions > ReaPack > Browse packages et installez « StageCC ».", "StageCC was not installed. Open Extensions > ReaPack > Browse packages and install \"StageCC\".") return
			end
		elseif S.cur == 6 then
			-- CC ne s'ouvre qu'une fois les fenêtres de ReaPack fermées (liste fermée par le guide ; rapport et avis : OK)
			if reaperDialogsOpen() then S.wait = reaper.time_precise() return end
			-- (06/12/2026) tout coché et « Terminé » pendant DONE_SHOW s, puis CC s'ouvre et cette fenêtre se ferme
			if reaper.time_precise() - S.wait > 1 then S.finished = true S.doneAt = reaper.time_precise() end
		end
	end
end

-- fenêtres de ReaPack encore ouvertes ? la liste « Browse packages » est fermée d'office, les autres attendent un OK
function reaperDialogsOpen()
	if not reaper.JS_Window_Find then return false end
	local b = reaper.JS_Window_Find("Browse packages", true)
	if b then reaper.JS_WindowMessage_Post(b, "WM_CLOSE", 0, 0, 0, 0) return true end
	for _, t in ipairs({ "ReaPack Notice", "ReaPack Report", "Transaction report", "ReaPack" }) do
		local h = reaper.JS_Window_Find(t, true)
		if h and (not reaper.JS_Window_IsVisible or reaper.JS_Window_IsVisible(h)) then return true end
	end
	return false
end
local function openCC()
	local path = RP .. "\\Scripts\\StageCC\\Stage-Live.lua"
	local id = reaper.AddRemoveReaScript(true, 0, path, true)
	if id and id > 0 then reaper.Main_OnCommand(id, 0) end
end

---------------------------------------------------------------------------------------------------
-- Dessin
---------------------------------------------------------------------------------------------------
local function draw()
	local t = reaper.time_precise()
	col(C.bg) gfx.rect(0, 0, gfx.w, gfx.h, 1)
	local x, y, w = 20, 18, gfx.w - 40
	-- dossier de REAPER
	col(C.box) rrect(x, y, w, 52, 8, true) col(C.line) gfx.roundrect(x, y, w, 52, 8, 1)
	font(13) col(C.sub) gfx.x, gfx.y = x + 14, y + 8 gfx.drawstr(TR("Installation de StageCC  ·  étape ", "Installing StageCC  ·  step ") .. math.min(S.cur, #S.steps) .. TR(" sur ", " of ") .. #S.steps)
	font(15) col(C.text) gfx.x, gfx.y = x + 14, y + 27
	local rp = RP if gfx.measurestr(rp) > w - 28 then rp = "…" .. rp:sub(-60) end
	gfx.drawstr(rp)
	y = y + 70
	-- étapes
	for i, s in ipairs(S.steps) do
		local kind = (S.err and i == S.cur) and "err" or ((i < S.cur or (S.finished and i == S.cur)) and "done" or (i == S.cur and "run" or "todo"))
		icon(kind, x + 10, y + 10, t)
		font(16, kind == "run") col(i > S.cur and C.muted or C.text)
		gfx.x, gfx.y = x + 32, y gfx.drawstr(s.title)
		if kind ~= "todo" then
			font(13) col(C.sub) gfx.x, gfx.y = x + 32, y + 20
			gfx.drawstr(kind == "run" and (S.label and ((S.mode == "install" and (S.cur == 2 or S.cur == 4)) or (S.mode == "guide" and S.cur == 5)) and S.label or TR("En cours…", "In progress…")) or (kind == "err" and TR("Échec", "Failed") or s.done))
		end
		y = y + 44
	end
	-- progression
	local n = #S.steps
	local p = ((S.cur - 1) + ((S.mode == "install" and S.cur == 2) and ((S.extIdx - 1 + S.frac) / #EXT)
		or ((S.mode == "guide" and S.cur == 5) and S.frac or 0))) / n
	if S.finished then p = 1 end
	y = y + 6
	font(13) col(C.sub) gfx.x, gfx.y = x, y gfx.drawstr(S.err and TR("Interrompu", "Stopped") or (S.finished and TR("Terminé", "Done") or S.steps[S.cur].title .. "…"))
	local pct = math.floor(p * 100 + .5) .. " %"
	gfx.x, gfx.y = x + w - gfx.measurestr(pct), y gfx.drawstr(pct)
	y = y + 22
	col(C.track) rrect(x, y, w, 8, 4, true)
	if p > 0 then col(S.err and C.red or C.blue) rrect(x, y, math.max(8, w * p), 8, 4, true) end
	y = y + 22
	-- encadré d'explication (ou d'erreur)
	local msg = S.err or S.steps[math.min(S.cur, n)].tip
	font(14)
	local bh = 16 + 20 * math.max(2, math.ceil(gfx.measurestr(msg) / (w - 50)))
	col(S.err and C.redbg or C.info) rrect(x, y, w, bh, 8, true)
	col(S.err and C.red or C.blue) gfx.circle(x + 18, y + 18, 7, 0, 1) gfx.x, gfx.y = x + 16, y + 11 font(12, true) gfx.drawstr(S.err and "!" or "i")
	font(14) wrap(msg, x + 36, y + 9, w - 50, 20)
	y = y + bh + 14
	if S.err and S.errDetail then -- détail technique (curl…), en petit
		font(11) col(C.sub) y = wrap(S.errDetail, x + 4, y - 6, w - 8, 15) + 8
	end
	-- bouton : seulement en cas d'erreur ou à la fin du guide (pas de fermeture pendant l'installation)
	if S.err then
		if button(TR("Fermer", "Close"), x + w - 120, y, 120, 34, false) then S.closeNow = true end
		if S.retry and button(TR("Réessayer", "Retry"), x + w - 260, y, 130, 34, true) then S.retry() end
	end
	if S.doneAt and reaper.time_precise() - S.doneAt > DONE_SHOW then S.doneAt = nil S.openNow = true end
	if S.openNow then S.openNow = false openCC() S.closeNow = true end
	mouseWas = gfx.mouse_cap
end

---------------------------------------------------------------------------------------------------
if reaper.GetToggleCommandState(40605) == 1 then reaper.Main_OnCommand(40605, 0) end -- Actions : liste des actions (fermée)
if allLoaded() then setupGuide() else setupInstall() end
-- (06/12/2026) REAPER agrandi (le réglage écrit au redémarrage le fait aussi ; ici, dès que js est là)
if reaper.JS_Window_Show then reaper.JS_Window_Show(reaper.GetMainHwnd(), "SHOWMAXIMIZED") end
local _, _, sw, sh = reaper.my_getViewport(0, 0, 0, 0, 0, 0, 0, 0, true)
gfx.init(TITLE, W, H, 0, math.floor((sw - W) / 2), math.floor((sh - H) / 3))
local hwnd, lastFront = nil, 0
local function keepInFront()
	if not reaper.JS_Window_Find then return end
	local now = reaper.time_precise()
	if now - lastFront < 1 then return end
	lastFront = now
	local a = reaper.JS_Window_Find("Actions", true) -- liste des actions (REAPER la rouvre au démarrage)
	if a then reaper.JS_WindowMessage_Post(a, "WM_CLOSE", 0, 0, 0, 0) end
	hwnd = hwnd or reaper.JS_Window_Find(TITLE, true)
	-- ramenée devant, sauf pendant une fenêtre de ReaPack (le rapport « All done! » doit rester cliquable)
	if hwnd and not reaperDialogsOpen() then reaper.JS_Window_SetZOrder(hwnd, "TOP") end
end
local function loop()
	keepInFront()
	tick()
	draw()
	gfx.update()
	local c = gfx.getchar()
	if S.closeNow or c < 0 then gfx.quit() return end
	reaper.defer(loop)
end
loop()
