# APK français — version d’essai partielle

Le fichier est découpé en trois parties parce que GitHub limite la taille des fichiers Git ordinaires. Téléchargez **les trois parties et le script adapté** depuis ce dossier, puis placez-les ensemble dans un même dossier sur votre appareil.

- Sur Windows : ouvrez `assembler-windows.cmd` (double-clic).
- Sur Android avec Termux, ou sur macOS/Linux : exécutez `sh assembler.sh` dans le dossier des fichiers téléchargés.

Le script produit `tplink-fr-essai.apk` et vérifie son empreinte SHA-256 :
`c36e4d2b5847ce21e4d75152a021663f06f42e36900ec8476917c8557dc1b848`.
Si les fichiers ont été renommés pendant le téléchargement, remettez-leur exactement leurs noms d’origine (`tplink-fr-essai.part00`, `.part01`, `.part02`). Le téléchargement doit se faire avec le bouton **Download raw file** sur chaque fichier GitHub, et non en enregistrant la page HTML.

**Attention :** cette version non officielle est partiellement traduite (496 ressources), signée avec une clé de test différente de celle de TP-Link et n’a pas été testée sur téléphone ou caméra. Elle ne peut pas mettre à jour l’application officielle installée. Désinstaller l’application officielle peut supprimer ses données locales. Le fonctionnement de la connexion, de la caméra et des services TP-Link n’est pas garanti. La clé de test est temporaire ; les futures versions signées avec une autre clé ne pourront pas mettre à jour cette version.
