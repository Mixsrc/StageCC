-- Stage-Reglages.lua (05/12/2026) : fenêtre « Stage – Réglages » (Synchro, Dossiers, Fonctions)
package.path = (debug.getinfo(1, "S").source:match("^@?(.*[/\\])") or "") .. "?.lua;" .. package.path
require('Stage-subs')
ShowReglages()
