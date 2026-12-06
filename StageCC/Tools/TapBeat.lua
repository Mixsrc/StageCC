--[[
  TapBeat_Mesure.lua — carte de tempo REAPER par tapotement

  On écoute un morceau et on tape une touche (clavier ou MIDI) à chaque
  début de MESURE ("Mesure") et/ou à chaque TEMPS ("Beat"). Les deux
  déclencheurs sont actifs ensemble pendant tout le run, quel que soit
  celui qui l'a démarré.

  Règles d'un run
   - 1er appui : mémorise la position et lance la lecture. Les suivants
     corrigent RÉTROACTIVEMENT le bpm du segment précédent, puis ouvrent
     un nouveau segment provisoire.
   - "Mesure" : marque un début de mesure ; le nombre de temps comptés
     depuis le dernier début de mesure corrige le numérateur (ts_num) de
     ce dernier.
   - "Beat" : marque un temps. Tant qu'aucun appui "Mesure" n'a eu lieu, un
     début de mesure AUTOMATIQUE est créé tous les N temps (N = numérateur
     en vigueur au démarrage). Dès le premier appui "Mesure", cet
     automatisme est coupé pour le reste du run.
   - La frappe fait foi : un temps reste un temps, une mesure reste une
     mesure ; seul le numérateur du repère précédent est retraité.
   - bpm recalculé hors [MIN_BPM, MAX_BPM] : l'appui est REJETÉ en bloc
     (rien n'est modifié) plutôt que « clampé ».

  Contraintes pour éviter les hoquets audio
   - Rien n'est écrit dans le projet pendant la lecture : les appuis
     s'accumulent dans "taps" ; flush_taps() écrit les marqueurs
     (SetTempoTimeSigMarker) et UpdateTimeline() redessine, une seule
     fois, à l'arrêt (ESPACE) ou à la sortie (ÉCHAP / fermeture).
   - Le métronome est coupé au démarrage et restauré à l'arrêt.
   - Anti-rebond : vrai couple Note On/Off (ou seuil/retombée d'un CC) en
     MIDI ; simple délai minimal pour le clavier (l'API gfx ne fournit pas
     d'événement de relâchement).

  Démarrage : la position doit être un début de mesure (sinon recalage vers
  la mesure PRÉCÉDENTE, avec confirmation), puis les marqueurs de tempo
  situés après sont à effacer (Annuler = rien n'est effacé, démarrage
  abandonné). Juste après l'apprentissage d'une touche, son anti-rebond est
  « armé » : il faut un geste vraiment nouveau pour démarrer.

  API native REAPER uniquement (ni SWS ni js_ReaScriptAPI), tout dans ce
  script via reaper.defer(). Aucun journal de débogage.
--]]

----------------------------------------------------------------------
-- Réglages
----------------------------------------------------------------------

local MIN_BPM, MAX_BPM = 20, 300
local MIN_INTERVAL = 0.05        -- s : intervalle entre deux appuis jugé inexploitable
local RELEASE_TIMEOUT_SEC = 3.0  -- MIDI : débloque si un Note Off / une retombée CC est perdu(e)
local KEY_DEBOUNCE_SEC = 0.15    -- clavier : ignore la répétition de la même touche
local CONFIRM_GUARD_SEC = 0.6    -- ENTREE / touche Mesure ignorées juste après l'affichage d'une confirmation
local ALIGN_EPS_BEATS = 1e-4     -- tolérance « pile sur un début de mesure »
local DISPLAY_INTERVAL = 0.03    -- l'écran est examiné au plus toutes les 30 ms ; le sondage MIDI/clavier, lui, n'est jamais limité
local FORCE_REDRAW_SEC = 0.5     -- redessin de sécurité même si rien n'a changé (fenêtre recouverte puis révélée, etc.)
local WIN_W, WIN_H = 300, 300
local METRONOME_CMD = 40364      -- "Toggle metronome" (section Main)

----------------------------------------------------------------------
-- Déclencheurs Mesure / Beat : touche apprise + état anti-rebond
----------------------------------------------------------------------

-- type : "note" | "cc" | "key" ; num : n° de note, de CC ou code clavier
local function new_trigger()
  return { type = nil, num = nil, waiting = false, since = 0, last_key = 0 }
end
local trig = { measure = new_trigger(), beat = new_trigger() }
local TRIG_ORDER = { "measure", "beat" }

local _, script_path = reaper.get_action_context()
local ini_path = script_path:match("^(.*)%.lua$") .. ".ini"

local function load_config()
  local f = io.open(ini_path, "r")
  if not f then return end
  for line in f:lines() do
    local k, v = line:match("^%s*([%w_]+)%s*=%s*(.-)%s*$")
    if k then
      k = k:gsub("^mesure", "measure")  -- ancien .ini (une seule touche "Mesure")
      local name, field = k:match("^(%a+)_(%a+)$")
      local t = trig[name]
      if t and field == "num" then
        t.num = tonumber(v)
      elseif t and field == "type" and v ~= "" then
        t.type = v
      end
    end
  end
  f:close()
end

local function save_config()
  local f = io.open(ini_path, "w")
  if not f then return end
  f:write("; Configuration MIDI/clavier de TapBeat_Mesure (generee automatiquement)\n")
  for _, name in ipairs(TRIG_ORDER) do
    local t = trig[name]
    if t.type and t.num then
      f:write(string.format("%s_type=%s\n%s_num=%d\n", name, t.type, name, t.num))
    end
  end
  f:close()
end

load_config()

-- Force l'anti-rebond comme si un appui venait d'avoir lieu : après un
-- apprentissage, une touche encore enfoncée ne doit pas démarrer une analyse.
local function arm(t)
  local now = reaper.time_precise()
  t.waiting, t.since, t.last_key = true, now, now
end

-- true si l'événement (kind, a, b) est un NOUVEL appui sur le déclencheur t.
local function matches(t, kind, a, b)
  if not t.type then return false end
  local now = reaper.time_precise()
  if t.waiting and now - t.since > RELEASE_TIMEOUT_SEC then t.waiting = false end
  if a ~= t.num then return false end

  if t.type == "key" then
    if kind ~= "key" or now - t.last_key < KEY_DEBOUNCE_SEC then return false end
    t.last_key = now
    return true
  end

  local pressed, released
  if t.type == "note" then
    pressed, released = kind == "note_on", kind == "note_off"
  elseif t.type == "cc" and kind == "cc" then
    pressed, released = b > 10, b <= 10
  end
  if released then
    t.waiting = false
  elseif pressed and not t.waiting then
    t.waiting, t.since = true, now
    return true
  end
  return false
end

-- "measure", "beat" ou nil : quel déclencheur vient d'être actionné.
local function pressed_trigger(kind, a, b)
  if not kind then return nil end
  for _, name in ipairs(TRIG_ORDER) do
    if matches(trig[name], kind, a, b) then return name end
  end
end

-- Un événement peut servir à APPRENDRE : Note On, CC franchement positif ou touche clavier.
local function learnable(kind, a, b)
  if kind == "note_on" then return "note", a end
  if kind == "cc" and b > 10 then return "cc", a end
  if kind == "key" then return "key", a end
end

----------------------------------------------------------------------
-- Entrées : MIDI et clavier
----------------------------------------------------------------------

local last_ts = nil  -- horodatage du dernier événement MIDI lu (dédoublonnage)

local function read_midi_event()
  local ok, buf, ts = reaper.MIDI_GetRecentInputEvent(0)
  if ok == 0 or not buf or #buf < 3 or ts == last_ts then return nil end
  last_ts = ts
  local status, a, b = buf:byte(1, 3)
  local hi = status & 0xF0
  if hi == 0x90 then
    return b > 0 and "note_on" or "note_off", a, b  -- Note On vélocité 0 = relâchement
  elseif hi == 0x80 then
    return "note_off", a, b
  elseif hi == 0xB0 then
    return "cc", a, b
  end
end

-- Point d'entrée unique clavier/MIDI. "char" vient de l'unique gfx.getchar()
-- du tour de boucle ; ESPACE (32) et ÉCHAP (27) restent réservés à Stop/Quitter.
local function read_input_event(char)
  if char > 0 and char ~= 32 and char ~= 27 then return "key", char, 0 end
  return read_midi_event()
end

----------------------------------------------------------------------
-- Métronome (coupé pendant l'analyse, restauré ensuite)
----------------------------------------------------------------------

local metronome_was_on = false

local function metronome_on()
  return reaper.GetToggleCommandStateEx(0, METRONOME_CMD) == 1
end

local function disable_metronome()
  metronome_was_on = metronome_on()
  if metronome_was_on then reaper.Main_OnCommand(METRONOME_CMD, 0) end
end

local function restore_metronome()
  if metronome_was_on and not metronome_on() then reaper.Main_OnCommand(METRONOME_CMD, 0) end
  metronome_was_on = false
end

----------------------------------------------------------------------
-- État du run
----------------------------------------------------------------------

local state = "idle"  -- "idle" | "learning" | "confirm" | "running"
local learning = nil  -- "measure" | "beat" pendant l'apprentissage
local confirm = nil   -- dialogue en cours (voir ask_confirmation)

-- Historique des appuis : {pos, bpm, is_measure_start, ts_num}. Le bpm d'une
-- entrée est provisoire jusqu'à l'appui suivant, qui le corrige.
local taps = {}

-- Figés au démarrage du run : jamais réécrits ensuite (chaque mesure
-- irrégulière corrige SON PROPRE ts_num, sans contaminer les suivantes).
local ts_den, current_ts_num = 4, 4

local current_bpm = 120
local current_mode = nil       -- bouton de démarrage (affichage seulement)
local cur_measure = 1          -- n° de mesure affiché
local beats_elapsed = 0        -- temps tapés depuis le dernier début de mesure
local mesure_used = false      -- vrai dès le 1er appui "Mesure" : plus de début de mesure automatique
local last_measure_entry = nil -- entrée `taps` du dernier début de mesure (son ts_num se corrige a posteriori)

-- N° de mesure et de temps (1-based) selon la carte tempo RÉELLE de REAPER.
local function measure_beat_at(pos)
  local beat_in_measure, measures = reaper.TimeMap2_timeToBeats(0, pos)
  return math.floor(measures) + 1, math.floor(beat_in_measure) + 1
end

-- Idem, calculé localement pendant la lecture (la carte tempo n'est écrite qu'à l'arrêt).
local function local_measure_beat(pos)
  local beat_duration = 240 / (current_bpm * ts_den)
  local elapsed = (pos - taps[#taps].pos) / beat_duration
  return cur_measure, math.max(1, math.floor(beats_elapsed + 1 + elapsed))
end

-- Indices des marqueurs de tempo situés strictement après pos.
local function markers_after(pos)
  local list = {}
  for i = 0, reaper.CountTempoTimeSigMarkers(0) - 1 do
    local ok, timepos = reaper.GetTempoTimeSigMarker(0, i)
    if ok and timepos > pos + 1e-9 then list[#list + 1] = i end
  end
  return list
end

-- Écrit d'un bloc les marqueurs accumulés, puis vide "taps". Un début de
-- mesure n'écrit une signature explicite que si son ts_num change par
-- rapport au précédent (ou, pour le premier, à celle en vigueur au démarrage).
local function flush_taps()
  local ref = current_ts_num
  for _, t in ipairs(taps) do
    local num, den = 0, 0  -- 0/0 : marqueur de tempo seul
    if t.is_measure_start then
      if t.ts_num ~= ref then num, den = t.ts_num, ts_den end
      ref = t.ts_num
    end
    reaper.SetTempoTimeSigMarker(0, -1, t.pos, -1, -1, t.bpm, num, den, false)
  end
  taps = {}
end

-- Fin de run : marqueurs + métronome + redessin, jamais pendant la lecture.
local function finish_run()
  flush_taps()
  restore_metronome()
  reaper.UpdateTimeline()
end

local function stop_run()
  local last = taps[#taps]  -- lu AVANT que flush_taps ne vide la table
  reaper.OnStopButton()
  state = "idle"
  finish_run()
  -- Curseur placé APRÈS l'écriture des marqueurs (qui le décale d'environ
  -- 0,05 s sinon), sur le dernier appui.
  if last then reaper.SetEditCurPos(last.pos, true, false) end
end

local function begin_run(mode, pos)
  current_mode = mode
  local n, d = reaper.TimeMap_GetTimeSigAtTime(0, pos)
  if not n or n <= 0 then n, d = 4, 4 end
  current_ts_num, ts_den = n, d

  cur_measure = measure_beat_at(pos)
  current_bpm = reaper.Master_GetTempo()
  beats_elapsed, mesure_used = 0, false
  last_measure_entry = { pos = pos, bpm = current_bpm, is_measure_start = true, ts_num = n }
  taps = { last_measure_entry }

  disable_metronome()
  reaper.SetEditCurPos(pos, false, false)
  reaper.OnPlayButton()
  state = "running"
end

-- Appui valide pendant le run ("measure" ou "beat").
local function on_tap_event(kind)
  local prev = taps[#taps]
  local pos = reaper.GetPlayPosition()
  local interval = pos - prev.pos
  if interval <= MIN_INTERVAL then return end

  -- n_beats : temps écoulés depuis le début de la mesure en cours, ce tap compris.
  -- since_prev : temps entre ce tap et le précédent (sert au bpm) ; closing :
  -- nombre TOTAL de temps de la mesure qui se ferme (sert à corriger son ts_num).
  local n_beats = beats_elapsed + 1
  local is_boundary = kind == "measure" or (not mesure_used and n_beats >= current_ts_num)
  local since_prev, closing = 1, n_beats
  if kind == "measure" and beats_elapsed == 0 then
    -- aucun beat tapé depuis le dernier début de mesure : rien à déduire par
    -- comptage, on suppose une mesure de current_ts_num temps
    since_prev, closing = current_ts_num, current_ts_num
  end

  local bpm = (60 * since_prev / interval) * (4 / ts_den)
  if bpm < MIN_BPM or bpm > MAX_BPM then return end
  prev.bpm, current_bpm = bpm, bpm

  local entry = { pos = pos, bpm = bpm }
  if is_boundary then
    last_measure_entry.ts_num = closing
    if kind == "measure" then mesure_used = true end
    beats_elapsed = 0
    cur_measure = cur_measure + 1
    entry.is_measure_start, entry.ts_num = true, current_ts_num
    last_measure_entry = entry
  else
    beats_elapsed = beats_elapsed + 1
  end
  taps[#taps + 1] = entry
end

----------------------------------------------------------------------
-- Démarrage : alignement sur une mesure, puis effacement des marqueurs
----------------------------------------------------------------------

-- Confirmation affichée DANS la fenêtre (pas de MessageBox : elle rend le
-- focus à REAPER et gfx ne reçoit plus ESPACE/ÉCHAP). opts : title (texte ou
-- lignes), title_size, lines, yes (libellé), footer, accept_measure (la
-- touche Mesure valide aussi), on_yes. Annuler = abandon du démarrage.
local function ask_confirmation(opts)
  opts.t0 = reaper.time_precise()
  confirm, state = opts, "confirm"
end

-- Étape 2 : proposer d'effacer les marqueurs situés après le départ, puis
-- démarrer. Refuser abandonne (jamais d'anciens marqueurs mêlés à l'analyse).
local function proceed_after_alignment(mode, start_pos)
  if #markers_after(start_pos) == 0 then
    begin_run(mode, start_pos)
    return
  end
  ask_confirmation({
    title = { "marqueur(s)", "preexistants" },
    title_size = 33,
    yes = "Supprimer",
    footer = { "ENTREE ou touche Mesure = Supprimer", "ECHAP = Annuler" },
    accept_measure = true,
    on_yes = function()
      local idxs = markers_after(start_pos)
      for i = #idxs, 1, -1 do reaper.DeleteTempoTimeSigMarker(0, idxs[i]) end
      begin_run(mode, start_pos)
    end,
  })
end

-- Étape 1 : démarrer sur un début de mesure (le temps 1 du comptage), sinon
-- proposer de reculer au début de la mesure PRÉCÉDENTE (jamais en avant).
local function try_start(mode)
  local pos0 = reaper.GetCursorPositionEx(0)
  local beat_in_measure, measures = reaper.TimeMap2_timeToBeats(0, pos0)
  if beat_in_measure < ALIGN_EPS_BEATS then
    proceed_after_alignment(mode, pos0)
    return
  end
  local target_pos = reaper.TimeMap2_beatsToTime(0, 0, math.floor(measures))
  ask_confirmation({
    lines = {
      "La position actuelle n'est pas",
      "un debut de mesure.",
      "Deplacer le curseur au debut de",
      "la mesure precedente et demarrer ?",
    },
    yes = "Oui",
    on_yes = function()
      reaper.SetEditCurPos(target_pos, false, false)
      proceed_after_alignment(mode, target_pos)
    end,
  })
end

----------------------------------------------------------------------
-- Interface graphique
----------------------------------------------------------------------

-- Palette claire à fond uni : lavande pâle, Mesure bleu, Beat jaune, texte indigo foncé.
local COL_BG          = {0.95, 0.94, 0.97}
local COL_TEXT        = {0.18, 0.19, 0.38}
local COL_MUTED       = {0.45, 0.46, 0.62}
local COL_ACCENT      = {0.40, 0.36, 0.72}
local COL_BTN_MEASURE = {0.45, 0.65, 0.90}
local COL_BTN_BEAT    = {0.98, 0.84, 0.40}
local COL_BTN_NEUTRAL = {0.84, 0.84, 0.93}
local COL_BTN_TEXT    = {0.14, 0.15, 0.32}
local COL_BTN_SUB     = {0.20, 0.21, 0.38}
local COL_SHADOW      = {0.30, 0.30, 0.50}

local BTN_W, BTN_H = 260, 90
local BTN_DEPTH = 2       -- fine tranche visible à gauche et en bas
local SHADOW_SIZE = 8     -- étendue de l'ombre portée dégradée
local SHADOW_ALPHA = 0.04 -- opacité de chaque couche d'ombre (elles s'additionnent)
local FOOTER_Y = 274

local function setc(c, alpha) gfx.set(c[1], c[2], c[3], alpha or 1) end

-- Éclaircit (d > 0) ou assombrit (d < 0) une couleur.
local function shade(col, d)
  local function c(v) return math.max(0, math.min(1, v + d)) end
  return { c(col[1]), c(col[2]), c(col[3]) }
end

-- Texte centré dans wrap_w ; police réduite automatiquement s'il est trop large.
local function text(x, y, s, size, col, wrap_w, bold)
  local flags = bold and 98 or 0  -- 98 = 'b'
  gfx.setfont(1, "Arial", size, flags)
  local sw = gfx.measurestr(s)
  local maxw = wrap_w - 12
  if sw > maxw and sw > 0 then
    size = math.max(8, math.floor(size * maxw / sw))
    gfx.setfont(1, "Arial", size, flags)
    sw = gfx.measurestr(s)
  end
  setc(col)
  gfx.x, gfx.y = x + (wrap_w - sw) / 2, y
  gfx.drawstr(s)
end

local function ctext(y, s, size, col) text(0, y, s, size, col, gfx.w) end

local function point_in_rect(px, py, r)
  return px >= r.x and px <= r.x + r.w and py >= r.y and py <= r.y + r.h
end

-- Boutons de l'accueil (recalculés selon gfx.w : affichage et clic restent cohérents).
local function get_button_rects()
  local x = math.floor((gfx.w - BTN_W) / 2)
  local y1 = 66
  return {
    measure = { x = x, y = y1, w = BTN_W, h = BTN_H },
    beat    = { x = x, y = y1 + BTN_H + 16, w = BTN_W, h = BTN_H },
  }
end

-- Boutons de confirmation : "yes" à gauche, "no" (Annuler) à droite.
local function get_confirm_rects()
  local bw, bh, gap = 122, 56, 16
  local x0 = math.floor((gfx.w - (2 * bw + gap)) / 2)
  return {
    yes = { x = x0, y = 176, w = bw, h = bh },
    no  = { x = x0 + bw + gap, y = 176, w = bw, h = bh },
  }
end

-- Rectangle arrondi rempli, dégradé vertical top -> bot, dessiné ligne par
-- ligne (l'arrondi vient du rétrécissement des lignes des coins).
local function fill_round_rect(x, y, w, h, r, top, bot, alpha)
  h = math.floor(h)
  r = math.max(0, math.min(r, math.floor(h / 2), math.floor(w / 2)))
  for i = 0, h - 1 do
    local d
    if i < r then d = r - i - 0.5
    elseif i >= h - r then d = i - (h - r) + 0.5 end
    local inset = 0
    if d then inset = math.floor(r - math.sqrt(math.max(0, r * r - d * d)) + 0.5) end
    local t = (h > 1) and (i / (h - 1)) or 0
    gfx.set(top[1] + (bot[1] - top[1]) * t,
            top[2] + (bot[2] - top[2]) * t,
            top[3] + (bot[3] - top[3]) * t, alpha or 1)
    gfx.rect(x + inset, y + i, w - 2 * inset, 1, 1)
  end
end

-- Bouton arrondi éclairé depuis le haut-droite : tranche et ombre dégradée à
-- gauche et en bas (SHADOW_SIZE couches translucides décalées vers le
-- bas-gauche). Le rectangle r englobe la face et la tranche, pas l'ombre.
local function draw_round_button(r, base)
  local x, y, w, h = r.x, r.y, r.w, r.h
  local d, rad = BTN_DEPTH, 18
  local fw, fh = w - d, h - d
  local edge = shade(base, -0.18)

  for i = SHADOW_SIZE, 1, -1 do
    fill_round_rect(x - i, y + d + i, fw, fh, rad, COL_SHADOW, COL_SHADOW, SHADOW_ALPHA)
  end
  fill_round_rect(x, y + d, fw, fh, rad, edge, edge, 1)                  -- tranche
  fill_round_rect(x + d, y, fw, fh, rad, base, shade(base, -0.08), 1)    -- face (sans reflet)
  setc(shade(base, -0.22), 0.7)
  gfx.roundrect(x + d, y, fw - 1, fh - 1, rad, 1)
end

-- Bouton avec libellé (+ sous-titre facultatif) ; plus clair au survol.
local function draw_btn(r, base, label, size, sub)
  local hover = point_in_rect(gfx.mouse_x, gfx.mouse_y, r)
  draw_round_button(r, hover and shade(base, 0.06) or base)
  text(r.x + BTN_DEPTH, r.y + 14, label, size, COL_BTN_TEXT, r.w - BTN_DEPTH, true)
  if sub then text(r.x + BTN_DEPTH, r.y + 54, sub, 18, COL_BTN_SUB, r.w - BTN_DEPTH) end
end

-- Noms lisibles des déclencheurs ---------------------------------------

local NOTE_NAMES = { "Do", "Do#", "Re", "Re#", "Mi", "Fa", "Fa#", "Sol", "Sol#", "La", "La#", "Si" }

-- Convention : note MIDI 60 = Do4, donc 72 = Do5.
local function midi_note_name(n)
  n = math.floor(n)
  return NOTE_NAMES[n % 12 + 1] .. (n // 12 - 1)
end

-- Code "multi-caractères" renvoyé par gfx.getchar() pour les touches spéciales.
local function mc(s)
  local v = 0
  for i = 1, #s do v = v * 256 + s:byte(i) end
  return v
end

local SPECIAL_KEYS = {
  [8] = "Retour arriere", [9] = "Tab", [13] = "Entree",
  [mc("up")] = "Fleche haut", [mc("down")] = "Fleche bas",
  [mc("left")] = "Fleche gauche", [mc("rght")] = "Fleche droite",
  [mc("home")] = "Debut", [mc("end")] = "Fin",
  [mc("ins")] = "Inser", [mc("del")] = "Suppr",
  [mc("pgup")] = "Page precedente", [mc("pgdn")] = "Page suivante",
}
for i = 1, 12 do SPECIAL_KEYS[mc("f" .. i)] = "F" .. i end

-- Nom d'une touche clavier, ou nil (le code brut est alors affiché).
local function key_name(code)
  code = math.floor(code)
  if SPECIAL_KEYS[code] then return SPECIAL_KEYS[code] end
  if code >= 1 and code <= 26 then return "Ctrl+" .. string.char(64 + code) end
  if code >= 97 and code <= 122 then return string.upper(string.char(code)) end
  if code >= 65 and code <= 90 then return "Maj+" .. string.char(code) end
  if code >= 33 and code <= 126 then return string.char(code) end
end

local function binding_label(t)
  if t.type == "note" and t.num then return "Note " .. midi_note_name(t.num) end
  if t.type == "cc" and t.num then return string.format("CC %d", t.num) end
  if t.type == "key" and t.num then
    local name = key_name(t.num)
    return name and ("Touche " .. name) or string.format("Touche (code %d)", t.num)
  end
  return "Touche non configuree"
end

-- Écrans ----------------------------------------------------------------

local LEARN_TEXT = {
  measure = { "Configuration de la mesure", "pour le declencheur mesure" },
  beat    = { "Configuration du beat",      "pour le declencheur beat" },
}

local function draw()
  setc(COL_BG)
  gfx.rect(0, 0, gfx.w, gfx.h, 1)

  if state == "learning" then
    local lt = LEARN_TEXT[learning]
    ctext(40, lt[1], 22, COL_ACCENT)
    ctext(108, "Appuie sur une touche", 18, COL_TEXT)
    ctext(134, "MIDI ou clavier", 18, COL_TEXT)
    ctext(160, lt[2], 18, COL_TEXT)
    ctext(FOOTER_Y, "ECHAP = Retour", 15, COL_MUTED)

  elseif state == "confirm" then
    local titles = type(confirm.title) == "table" and confirm.title or { confirm.title or "Confirmation" }
    local lines = confirm.lines or {}
    local footer = confirm.footer or { "ENTREE = valider     ECHAP = annuler" }
    local tsize = confirm.title_size or 22
    local lh = math.floor(tsize * 1.15)
    -- titre en haut s'il y a du texte dessous, sinon centré au-dessus des boutons
    local ty = (#lines == 0) and math.floor(88 - #titles * lh / 2) or 20
    for i, line in ipairs(titles) do ctext(ty + (i - 1) * lh, line, tsize, COL_ACCENT) end
    local y0 = 113 - #lines * 11
    for i, line in ipairs(lines) do ctext(y0 + (i - 1) * 22, line, 16, COL_TEXT) end
    local cr = get_confirm_rects()
    draw_btn(cr.yes, COL_BTN_MEASURE, confirm.yes, 20)
    draw_btn(cr.no, COL_BTN_NEUTRAL, "Annuler", 20)
    for i, line in ipairs(footer) do
      ctext(FOOTER_Y - 16 * (#footer - 1) + 19 * (i - 1), line, 15, COL_MUTED)
    end

  elseif state == "idle" then
    local mnum, bnum = measure_beat_at(reaper.GetCursorPositionEx(0))
    ctext(12, string.format("Mesure %d.%d", mnum, bnum), 40, COL_ACCENT)
    local rects = get_button_rects()
    draw_btn(rects.measure, COL_BTN_MEASURE, "Start Measure", 30, binding_label(trig.measure))
    draw_btn(rects.beat, COL_BTN_BEAT, "Start Beat", 30, binding_label(trig.beat))
    ctext(FOOTER_Y, "ESPACE = Stop     ECHAP = Quitter", 15, COL_MUTED)

  else -- "running"
    local mnum, bnum = local_measure_beat(reaper.GetPlayPosition())
    ctext(12, string.format("Mesure %d.%d", mnum, bnum), 40, COL_ACCENT)
    ctext(110, string.format("Lecture en cours (%s)", current_mode == "measure" and "Mesure" or "Beat"), 20, COL_TEXT)
    ctext(140, string.format("%.1f bpm", current_bpm), 34, COL_ACCENT)
    ctext(FOOTER_Y, "ESPACE = Stop     ECHAP = Quitter", 15, COL_MUTED)
  end
end

----------------------------------------------------------------------
-- Boucle principale
----------------------------------------------------------------------

-- Clé de ce que l'écran affiche : les boutons coûtent ~1 700 gfx.rect, on ne
-- redessine donc que si elle change (état, position du curseur, survol,
-- taille de fenêtre). Pendant le run l'écran n'a que du texte, peu coûteux,
-- et change à chaque tour : pas de clé (nil), on redessine toujours.
local function display_key()
  if state == "running" then return nil end
  local rects = (state == "idle" and get_button_rects()) or (state == "confirm" and get_confirm_rects())
  local hover = ""
  if rects then
    for name, r in pairs(rects) do
      if point_in_rect(gfx.mouse_x, gfx.mouse_y, r) then hover = name end
    end
  end
  local cursor = ""
  if state == "idle" then cursor = table.concat({ measure_beat_at(reaper.GetCursorPositionEx(0)) }, ".") end
  return table.concat({ state, tostring(learning), tostring(confirm), hover, cursor, gfx.w, gfx.h }, "|")
end

local last_draw_t, last_key, last_full_t = 0, nil, 0
local mouse_was_down = false
-- Après un ÉCHAP qui ferme un dialogue, on ignore brièvement les ÉCHAP
-- suivants (répétition clavier) pour ne pas quitter le script par erreur.
local esc_block_until = 0

local function loop()
  local now_t = reaper.time_precise()
  if now_t - last_draw_t >= DISPLAY_INTERVAL then  -- throttle du DESSIN uniquement
    last_draw_t = now_t
    local key = display_key()
    if key == nil or key ~= last_key or now_t - last_full_t >= FORCE_REDRAW_SEC then
      last_key, last_full_t = key, now_t
      draw()
      gfx.update()
    end
  end

  local char = gfx.getchar()  -- un seul appel par tour de boucle

  -- ÉCHAP dans un dialogue : retour à l'accueil sans quitter ni modifier la touche configurée.
  if char == 27 then
    if state == "learning" or state == "confirm" then
      state, confirm, esc_block_until, char = "idle", nil, now_t + 0.4, 0
    elseif now_t < esc_block_until then
      char = 0
    end
  end

  -- ENTRÉE valide la confirmation (ignorée pendant CONFIRM_GUARD_SEC après son affichage).
  local confirm_yes = false
  if state == "confirm" and char == 13 then
    confirm_yes = (now_t - confirm.t0) > CONFIRM_GUARD_SEC
    char = 0
  end

  local kind, a, b = read_input_event(char)
  local mouse_down = (gfx.mouse_cap & 1) == 1
  local clicked = mouse_down and not mouse_was_down
  mouse_was_down = mouse_down

  if state == "learning" then
    local btype, bnum = learnable(kind, a, b)
    if btype then
      local t = trig[learning]
      t.type, t.num = btype, bnum
      arm(t)
      save_config()
      state = "idle"
    end

  elseif state == "idle" then
    local which = pressed_trigger(kind, a, b)
    if which then try_start(which) end
    if state == "idle" and clicked then  -- un clic lance l'apprentissage, jamais le démarrage
      local rects = get_button_rects()
      if point_in_rect(gfx.mouse_x, gfx.mouse_y, rects.measure) then
        state, learning = "learning", "measure"
      elseif point_in_rect(gfx.mouse_x, gfx.mouse_y, rects.beat) then
        state, learning = "learning", "beat"
      end
    end

  elseif state == "confirm" then
    -- matches est appelé même pendant le délai de garde pour garder l'anti-rebond à jour.
    if kind and confirm.accept_measure and matches(trig.measure, kind, a, b)
       and (now_t - confirm.t0) > CONFIRM_GUARD_SEC then
      confirm_yes = true
    end
    if clicked then
      local cr = get_confirm_rects()
      if point_in_rect(gfx.mouse_x, gfx.mouse_y, cr.yes) then
        confirm_yes = true
      elseif point_in_rect(gfx.mouse_x, gfx.mouse_y, cr.no) then
        state, confirm = "idle", nil
      end
    end
    if confirm_yes and confirm then
      local on_yes = confirm.on_yes
      state, confirm = "idle", nil
      on_yes()  -- peut relancer une confirmation ou démarrer le run
    end

  elseif state == "running" then
    local which = pressed_trigger(kind, a, b)
    if which then on_tap_event(which) end
  end

  if char == 32 and state == "running" then stop_run() end  -- ESPACE : arrêt + écriture

  if char >= 0 and char ~= 27 then
    reaper.defer(loop)
  else  -- ÉCHAP ou fermeture de la fenêtre : on écrit ce qui reste et on quitte
    if state == "running" then reaper.OnStopButton() end
    finish_run()
  end
end

-- Fenêtre centrée sur l'écran (API native : my_getViewport renvoie le rectangle écran).
local vx1, vy1, vx2, vy2 = reaper.my_getViewport(0, 0, 0, 0, 0, 0, 0, 0, true)
gfx.init("TapBeat - Mesure / Beat", WIN_W, WIN_H, 0,
         vx1 + math.floor((vx2 - vx1 - WIN_W) / 2),
         vy1 + math.floor((vy2 - vy1 - WIN_H) / 2))

reaper.defer(loop)
