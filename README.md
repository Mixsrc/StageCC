# StageCC — Stage Control Center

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
- StageCC s'installe (environ une minute) et CC s'ouvre.

Au premier lancement, CC vous propose de **créer votre Player** : c'est votre instrument, une piste « Clavier » sur laquelle vous jouez. Il est rangé dans `Documents\StageCC\Player`.

### Deux fenêtres de REAPER que vous pourriez voir

- **La fenêtre de licence de REAPER** (version d'évaluation) : elle s'affiche au démarrage de REAPER, indépendamment de StageCC. Cliquez dans la fenêtre, attendez la fin du décompte du bouton, puis cliquez **Still Evaluating** (ou entrez votre licence).
- **Le choix de la carte son** : si REAPER n'a encore aucune carte son réglée, il vous la demande. Choisissez **ASIO** et votre interface audio si vous en avez une, sinon **DirectSound**. StageCC n'y touche pas ; si le son ne s'ouvre pas, CC vous le signale.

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
