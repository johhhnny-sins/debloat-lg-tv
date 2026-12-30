# Debloat LG TV : libérez la mémoire d'une TV webOS lente, réversible

![Une main tient une télécommande à côté du titre Debloat LG TV](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · **Français** · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Debloat LG TV libère de la mémoire sur un téléviseur LG webOS **rooté**, depuis un PC Windows. L'outil ferme les applications restées en arrière-plan, empêche LG d'en lancer que vous n'avez pas ouvertes et peut désinstaller celles dont vous ne vous servez jamais. Les valeurs d'origine de LG sont conservées sur le téléviseur : **Undo.bat** peut donc les rétablir.

**Utilisé sur :** LG 50QNED80 (webOS 25, version 10.3.2), un téléviseur doté de 1,2 Go de mémoire

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Laisser un pourboire" height="46"></a>
</p>

**Pourquoi celui-ci**

- **Fonctionne tout seul** : il ferme jour après jour les applis laissées en arrière-plan
- **Simulation d’abord** : **Simulate.bat** montre ce qui changerait sans rien modifier
- **Rien à installer sous Windows** : il utilise PowerShell et SSH, déjà présents

> [!NOTE]
> **Première version (0.1), testée sur un seul téléviseur.** Lancez d'abord la simulation et vérifiez les listes d'applications.

![Démonstration: Debloat LG TV](images/demo.gif)

## Ce qui a été testé

| Configuration | Résultat |
|---|---|
| LG 50QNED80, webOS 10.3.2, firmware 33.31.75, avec CleanYourTV installé | Simulation, fermeture, `-Keep`, préchargement désactivé, désinstallation d'une application de test, lancement après redémarrage, annulation. Une fois YouTube fermé, la mémoire disponible est passée de 229 à 249 Mo lors de cet unique test. |
| Connexion par mot de passe au lieu d'une clé SSH | Non testée |
| Téléviseur simulé | Tests automatiques : fermeture, exclusions, préchargement et annulation |
| Autres modèles LG et versions de webOS | Non testés. L'outil s'arrête si le téléviseur ne répond pas comme prévu. |
| Téléviseurs LG non rootés | Ne fonctionne pas |

## Ce que fait l'outil

| Étape | Changement |
|---|---|
| Ferme les applications en arrière-plan | Une application laissée en arrière-plan se ferme au bout de 5 à 10 minutes. Celle affichée à l'écran, les applications de LG, Homebrew Channel et CleanYourTV restent ouvertes. Rien ne se ferme quand l'écran de veille est actif. |
| Désactive le préchargement | LG lance certaines applications de lui-même pour qu'elles s'ouvrent plus vite, par exemple Netflix ou Prime Video. Vous choisissez lesquelles arrêter. Leur ouverture peut prendre quelques secondes de plus. |
| Désinstalle des applications | Uniquement celles que vous choisissez, et seulement si le téléviseur autorise leur suppression. |

L'outil ne bloque ni la publicité ni le pistage. Pour cela, utilisez [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) : les deux fonctionnent ensemble.

## Prérequis et dépendances

| Élément | Nécessaire ? | Comment l'obtenir |
|---|---|---|
| Téléviseur LG webOS **rooté** | Oui | Cherchez votre modèle sur [CanI.RootMy.TV](https://cani.rootmy.tv/), puis suivez le [guide webosbrew](https://www.webosbrew.org/rooting/). Le root comporte ses propres risques. |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) | Oui | Généralement installé lors du root. Il lance le script à chaque démarrage du téléviseur. |
| SSH Server activé | Oui | Sur le téléviseur : Homebrew Channel → Settings → **SSH Server**, puis redémarrez le téléviseur |
| Windows 10 ou 11 | Oui | |
| Windows PowerShell 5.1 et OpenSSH Client | Oui | Inclus dans Windows. Si `ssh` est absent : Paramètres → Système → Fonctionnalités facultatives. |
| Téléviseur et PC sur le même réseau | Oui | |
| Connexion internet | Pour le téléchargement seulement | |

Vous n'avez besoin ni de Python, ni de Node.js, ni des outils de développement LG, ni d'une clé USB.

## Démarrage rapide

![Quatre étapes : activer SSH, simuler, démarrer, annuler](images/steps.png)

1. Allumez le téléviseur et repérez son adresse IP dans les réglages réseau.
2. Extrayez tout le ZIP. Ne lancez rien depuis l'archive.
3. Ouvrez **Simulate.bat** et saisissez l'adresse IP. Vous voyez ce qui pourrait changer, sans rien modifier.
4. Ouvrez **Start.bat** et répondez `y` (oui) ou `n` (non).
5. Si vous écoutez de la musique en arrière-plan, saisissez l'ID de cette application quand l'outil demande lesquelles doivent rester ouvertes. Les ID figurent entre parenthèses dans la simulation.

Si SSH demande un mot de passe et que vous ne l'avez jamais changé, c'est `alpine`. Configurez ensuite une [clé SSH](#faq) : avec le mot de passe par défaut, n'importe qui sur votre réseau peut contrôler le téléviseur.

Exemple abrégé de ce qu'affiche `Simulate.bat` :

![Simulate.bat affiche les applications ouvertes, préchargées et désinstallables](images/simulation.png)

## Annuler les changements

Ouvrez **Undo.bat** et saisissez l'adresse IP. Le script est retiré du téléviseur et le préchargement retrouve les valeurs de LG. Cela marche depuis n'importe quel PC, car les valeurs d'origine sont conservées sur le téléviseur.

**Les applications désinstallées ne reviennent pas.** Réinstallez-les depuis LG Content Store et reconnectez-vous à votre compte.

Si vous n'avez pas le PC sous la main, exécutez ceci sur le téléviseur en tant que root :

```sh
sh /var/lib/webosbrew/init.d/60-debloat-lg-tv undo
```

## Ligne de commande

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -CloseBackground -Preload netflix,amazon
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Undo
```

- `-CloseBackground` : ferme les applications laissées en arrière-plan
- `-Keep` : ID des applications à garder ouvertes, séparés par des virgules
- `-Preload` : ID des applications que LG ne doit plus lancer de lui-même
- `-Remove` : ID des applications à désinstaller
- `-Status` : indique si le script tourne et ce qu'il a fermé depuis le démarrage du téléviseur
- `-Key` : chemin de votre clé SSH, si elle n'est pas à l'emplacement par défaut

Avec l'une des quatre premières options, le script ne pose aucune question et ne change que ce que vous indiquez. Un nouveau lancement s'ajoute au précédent.

## Avec Claude Code, Codex ou une autre IA en ligne de commande

[`AGENTS.md`](AGENTS.md) explique à l'agent comment intervenir sur le téléviseur sans risque inutile. Codex le lit automatiquement et Claude Code le charge via `CLAUDE.md`. Avec un autre outil, demandez-lui de lire d'abord `AGENTS.md`.

```
git clone https://github.com/johhhnny-sins/debloat-lg-tv
cd debloat-lg-tv
```

Lancez votre outil dans ce dossier, puis collez :

> Lis AGENTS.md. Mon téléviseur LG rooté est à l'adresse 192.168.1.50. Lance la simulation, explique-moi à quoi sert chaque application et demande-moi avant de changer quoi que ce soit.

## Comparaison avec d’autres outils

| Outil | Taille | Rôle principal |
|---|---|---|
| **Debloat LG TV** | **0,6 MB** | Ferme les applis en arrière-plan pour libérer la mémoire |
| [own-your-glass 0.8.14](https://github.com/JulioFerrero/own-your-glass) | 1,1 MB | Réglages de confidentialité |
| [lg-debloat 0.3](https://github.com/ChrisTitusTech/lg-debloat) | 6,8 MB | Masque publicités et promotions |
| [CleanYourTV 1.6.41](https://github.com/lasharor/cleanyourtv-WebOS) | 7,4 MB | Nouvel écran d’accueil, sans publicité |

Vérifié le 30 décembre 2026. Lors d’un test, la mémoire disponible est passée de 229 à 249 MB. Les autres outils en font plus contre la publicité et pour la confidentialité.

## Alternatives

| Outil | Préférable si vous voulez |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | Un nouvel écran d'accueil, sans publicité ni télémétrie, et de la mémoire compressée. Il peut aussi désactiver le préchargement. |
| [lg-debloat](https://github.com/ChrisTitusTech/lg-debloat) | Masquer les vignettes publicitaires, couper les promotions et la reconnaissance de contenu, ou travailler sous Linux |
| [own-your-glass](https://github.com/JulioFerrero/own-your-glass) | La vie privée avant tout : microphones, pistage et consentements |

Cet outil s'adresse aux téléviseurs qui ont peu de mémoire : il referme au fur et à mesure les applications que vous laissez ouvertes.

## FAQ

**Est-ce possible sans root ?** Non. LG ne permet pas aux applications ordinaires d'en fermer d'autres ni de modifier le préchargement.

**Vais-je perdre ma progression dans Netflix ou YouTube ?** Si vous revenez après la fermeture de l'application, elle redémarre à son premier écran. Votre compte reste connecté.

**L'outil peut-il abîmer le téléviseur ?** Il ne modifie ni le firmware ni les partitions système. Il ajoute un seul script, retiré lors de l'annulation. Si le téléviseur se comporte mal, lancez **Undo.bat** et redémarrez-le.

**Message « Cannot connect » ?** Vérifiez que le téléviseur est allumé, que l'adresse IP est correcte et que SSH Server est activé dans Homebrew Channel. SSH ne démarre qu'après un redémarrage du téléviseur.

**Comment utiliser une clé SSH à la place du mot de passe ?** Lancez `ssh-keygen` dans PowerShell, puis ajoutez le contenu du fichier `.pub` sur une nouvelle ligne de `/home/root/.ssh/authorized_keys` sur le téléviseur. Dès que ce fichier existe, Homebrew Channel désactive le mot de passe par défaut.

**Une application se lance encore toute seule.** LG réinitialise le préchargement au démarrage du téléviseur. Le script le désactive de nouveau en 3 minutes environ, puis vérifie toutes les 5 minutes. Si CleanYourTV gère cette application, modifiez-la là-bas.

**Et après une mise à jour du firmware ?** Une mise à jour peut supprimer le root, et le script avec lui. Homebrew Channel propose une option qui bloque les mises à jour. Sur notre téléviseur de test sous webOS 25, cette option ne couvrait pas `nsu.lge.com` ni `snu-dev.lge.com`, et en décembre 2026 le téléviseur a tout de même proposé webOS 26, sans l'installer. Laissez les mises à jour automatiques désactivées et n'acceptez pas l'offre. Nous avons aussi bloqué ces deux adresses dans `/etc/hosts`. Homebrew Channel recrée ce fichier à chaque démarrage : il faut donc rajouter les lignes à chaque fois. Nous n'avons pas confirmé que cela suffit à empêcher le téléchargement.

## D’autres outils gratuits

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.fr.md): Copie les cartes SD sur deux disques et vérifie chaque fichier
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.fr.md): Exposition et balance des blancs par lot dans Lightroom Classic, apprises de vos propres retouches
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.fr.md): Trouve les photos RAW jamais exportées et les met de côté
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.fr.md): Réduit les photos JPG livrées à environ un tiers, avec annulation
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.fr.md): Copie les photos d’un téléphone Android vers un PC en USB, avec vérification
- [Debloat Android](https://github.com/johhhnny-sins/debloat-android/blob/main/README.fr.md): Désactive les applications inutiles d’Android via ADB, sans root, réversible
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.fr.md): Transforme la radio étrangère en texte sur votre PC, avec un serveur MCP pour Claude
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.fr.md): Garde dans Git l’historique de vos pages et articles WordPress

## Contribuer

Ouvrez une [issue](../../issues) en indiquant le modèle du téléviseur, les versions de webOS et du firmware, ce qui a marché et ce qui n'a pas marché. Le texte affiché par **Simulate.bat** est utile. Retirez les applications que vous préférez garder pour vous et ne publiez ni mot de passe ni clé SSH.

Une question ou une idée ? Écrivez dans [Discussions](../../discussions).

## Licence

[PolyForm Noncommercial 1.0.0](LICENSE). Gratuit pour un usage non commercial. Pour un usage commercial, demandez d'abord dans une [issue](../../issues). Projet indépendant, sans lien avec LG, Netflix, Amazon, Google ou le projet webosbrew. Vous l'utilisez à vos propres risques.

Le fonctionnement du service de préchargement de LG est tiré de la documentation de [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) (MIT). Aucun code n'a été copié.

La bannière utilise deux photos de Pixabay ([photo principale](https://pixabay.com/photos/netflix-peliculas-youtube-digital-3733812/), [pouce levé](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), qui restent soumises à la [licence de contenu Pixabay](https://pixabay.com/service/license-summary/).
