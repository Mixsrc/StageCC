# StageCC — Stage Control Center

**English** · [Français](#français)

StageCC is a command center for playing live with REAPER: your sounds become presets, arranged in setlists, that you recall with one touch while you play your keyboard.

Runs on **64-bit Windows**, with REAPER. The guidance (installer, welcome, first steps, help messages) follows your Windows language: English, or French on a French Windows. The rest of StageCC is in French for now.

## Installation

### 1. Download the installer

## [⬇ Download Stage_beginner.lua](https://github.com/Mixsrc/StageCC/releases/latest/download/Stage_beginner.lua)

The file lands in your **Downloads** folder.

### 2. Run it in REAPER

Open REAPER, then follow the numbers (the pictures come from a French Windows: « Téléchargements » is your **Downloads** folder):

**Actions menu › Show action list…**

![Actions menu, then Show action list](images/etape1-menu-actions.png)

**At the bottom of the Actions window: New action… › Load ReaScript…**

![New action, then Load ReaScript](images/etape2-load-reascript.png)

**In the window that opens: Downloads, then double-click Stage_beginner.lua**

![Downloads, then double-click Stage_beginner.lua](images/etape3-telechargements.png)

**Click the line "Script: Stage_beginner.lua" to select it, then Run/close**

![Stage_beginner.lua line, then Run/close](images/etape4-run.png)

Careful: REAPER sometimes selects another line right after loading. Make sure "Script: Stage_beginner.lua" is highlighted before clicking.

### 3. Let it work

Stage_beginner does the rest, in a single progress window:

- it installs **ReaPack**, **SWS** and **js_ReaScriptAPI** (REAPER extensions StageCC needs);
- it adds the StageCC repository to ReaPack;
- it **closes and reopens REAPER by itself** (extensions only load at startup): don't touch anything, the window comes back;
- StageCC installs (about a minute) and opens.

On first launch, StageCC offers to **create your Player**: it is your instrument, a "Keyboard" track you play on. It is stored in `Documents\StageCC\Player`.

Then come the **First steps**, in 4 steps: pick your instruments among those installed on the computer, keep a first sound for each, copy one of your recent songs (the original is left untouched) or create a demo song; StageCC then creates your first setlist and takes you to Preparation or Concert. You can stop and resume them later.

### Two REAPER windows you may see

- **REAPER's license window** (evaluation version): it shows when REAPER starts, independently of StageCC. Click in the window, wait for the button's countdown to end, then click **Still Evaluating** (or enter your license).
- **The audio device choice**: if REAPER has no audio device set yet, it asks for one. Choose **ASIO** and your audio interface if you have one, otherwise **DirectSound**. StageCC doesn't touch it; if the sound does not open, StageCC tells you.

## Manual installation with ReaPack

1. Install [ReaPack](https://reapack.com) if you don't have it.
2. **Extensions › ReaPack › Import repositories…** and paste:
   `https://github.com/Mixsrc/StageCC/raw/main/index.xml`
3. **Extensions › ReaPack › Browse packages**: install **StageCC**, **SWS/S&M extension** and **js_ReaScriptAPI**, then **Apply**.
4. Restart REAPER.
5. **Actions › Show action list…**, type **Stage-Live** and click **Run**.

StageCC installs into `Scripts\StageCC` in REAPER's folder. Updates come through ReaPack (**Extensions › ReaPack › Synchronize packages**).

## Tab icons

In the Instruments window, each tab can show a picture instead of its name: **right-click the tab › Choose an icon…**. Your pictures are stored in `Documents\StageCC\Icones`; updates never touch them.

## License

Code under the [MIT](LICENSE) license. Software and brand names shown in the icons belong to their respective owners.

---

<a id="français"></a>
# StageCC — Français

StageCC est un centre de commande pour jouer en live avec REAPER : vos sons deviennent des presets, rangés en setlists, que vous choisissez d'un toucher pendant que vous jouez sur votre clavier.

Fonctionne sous **Windows 64 bits**, avec REAPER.

## Installation

### 1. Téléchargez l'installateur

## [⬇ Télécharger Stage_beginner.lua](https://github.com/Mixsrc/StageCC/releases/latest/download/Stage_beginner.lua)

Le fichier arrive dans votre dossier **Téléchargements**.

### 2. Lancez-le dans REAPER

Ouvrez REAPER, puis suivez les numéros :

**Menu Actions › Show action list…**

![Menu Actions, puis Show action list](images/etape1-menu-actions.png)

**En bas de la fenêtre Actions : New action… › Load ReaScript…**

![New action, puis Load ReaScript](images/etape2-load-reascript.png)

**Dans la fenêtre qui s'ouvre : Téléchargements, puis double-clic sur Stage_beginner.lua**

![Téléchargements, puis double-clic sur Stage_beginner.lua](images/etape3-telechargements.png)

**Cliquez sur la ligne « Script: Stage_beginner.lua » pour la sélectionner, puis sur Run/close**

![Ligne Stage_beginner.lua, puis Run/close](images/etape4-run.png)

Attention : REAPER sélectionne parfois une autre ligne juste après le chargement. Vérifiez que c'est bien « Script: Stage_beginner.lua » qui est en surbrillance avant de cliquer.

### 3. Laissez faire

Stage_beginner fait le reste, dans une seule fenêtre de progression :

- il installe **ReaPack**, **SWS** et **js_ReaScriptAPI** (extensions de REAPER dont StageCC a besoin) ;
- il ajoute le dépôt StageCC à ReaPack ;
- il **ferme puis rouvre REAPER tout seul** (les extensions ne se chargent qu'au démarrage) : ne touchez à rien, la fenêtre revient ;
- StageCC s'installe (environ une minute) et s'ouvre.

Au premier lancement, StageCC vous propose de **créer votre Player** : c'est votre instrument, une piste « Clavier » sur laquelle vous jouez. Il est rangé dans `Documents\StageCC\Player`.

Viennent ensuite les **Premiers pas**, en 4 étapes : choisir vos instruments parmi ceux installés sur l'ordinateur, garder un premier son pour chacun, copier un de vos morceaux récents (l'original n'est pas touché) ou créer un morceau d'exemple, puis StageCC crée votre première setlist et vous emmène en Préparation ou en Concert. Vous pouvez les interrompre et les reprendre plus tard.

### Deux fenêtres de REAPER que vous pourriez voir

- **La fenêtre de licence de REAPER** (version d'évaluation) : elle s'affiche au démarrage de REAPER, indépendamment de StageCC. Cliquez dans la fenêtre, attendez la fin du décompte du bouton, puis cliquez **Still Evaluating** (ou entrez votre licence).
- **Le choix de la carte son** : si REAPER n'a encore aucune carte son réglée, il vous la demande. Choisissez **ASIO** et votre interface audio si vous en avez une, sinon **DirectSound**. StageCC n'y touche pas ; si le son ne s'ouvre pas, StageCC vous le signale.

## Installation à la main avec ReaPack

1. Installez [ReaPack](https://reapack.com) si vous ne l'avez pas.
2. **Extensions › ReaPack › Import repositories…** et collez :
   `https://github.com/Mixsrc/StageCC/raw/main/index.xml`
3. **Extensions › ReaPack › Browse packages** : installez **StageCC**, **SWS/S&M extension** et **js_ReaScriptAPI**, puis **Apply**.
4. Redémarrez REAPER.
5. **Actions › Show action list…**, tapez **Stage-Live** et cliquez **Run**.

StageCC s'installe dans `Scripts\StageCC` du dossier de REAPER. Les mises à jour arrivent par ReaPack (**Extensions › ReaPack › Synchronize packages**).

## Icônes des onglets

Dans la fenêtre Instruments, chaque onglet peut afficher une image à la place de son nom : **clic droit sur l'onglet › Choisir une icône…**. Vos images sont rangées dans `Documents\StageCC\Icones` ; les mises à jour ne les touchent pas.

## Licence

Code sous licence [MIT](LICENSE). Les noms de logiciels et de marques qui apparaissent dans les icônes appartiennent à leurs propriétaires respectifs.
