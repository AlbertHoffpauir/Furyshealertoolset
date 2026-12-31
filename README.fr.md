![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

[English](README.md) | [Deutsch](README.de.md) | **Français** | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Site web :** guides, vidéos et nouveautés. [toolset.furyous.me](https://toolset.furyous.me/addons/healer.html) (en anglais)

*Traduction automatique du README anglais. En cas de différence, l'original anglais fait foi. L'addon affiche ses textes dans la langue de votre client de jeu.*

**Mention IA :** Le code de cet addon a été écrit avec l'aide de l'IA, selon mes conceptions et mes directives. Je teste chaque version en jeu dans mes propres guildes avant sa sortie, et j'en assure la maintenance.

**Ce qui a besoin de vous, ce que vous maintenez, qui a vos bonus et comment se sont passés vos combats. Au même endroit.**

> **Test bêta.** Cet addon est encore en développement. Il a besoin de vrais retours de soigneurs pour s'affiner. Si quelque chose est faux, manque ou vous gêne, dites-le-moi dans les [commentaires](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Soigner dans ESO, c'est surveiller beaucoup de choses à la fois, et les outils pour cela sont éparpillés. Cet addon place ce qu'un soigneur surveille dans quelques petits cadres que vous pouvez déplacer, garde vos derniers combats avec une revue des morts, et propose un test de soigneur de 10 minutes avec une carte à partager.

Il est fait pour les soigneurs qui débutent, et il continue d'aider quand vous passez aux donjons et aux épreuves.

Tout est désactivé au départ. Rien ne s'affiche tant que vous ne l'activez pas.

**Vidéo tutoriel :** voyez comment tout fonctionne dans ma vidéo. [La regarder sur YouTube](https://youtube.com/live/a_ZwAepCIMI) (en anglais).

![L'onglet Aperçu de la fenêtre du Healer Toolset](docs/images/overview.png)

## Ce qu'il vous faut

Il vous faut ces bibliothèques gratuites. Dans Minion, cherchez chacune et installez-la.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (version 43 ou plus récente). Elle crée la page des réglages.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.24.13 ou plus récent). Elle contient l'apparence, les pop-ups et les fenêtres de réglages que partagent tous les addons Fury.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 ou plus récente), par votan, Sharlikran et Dack. LibFury en a besoin.

L'addon est fait pour le clavier et la souris. Il n'est ni conçu ni testé pour le mode manette.

## Vos cinq premières minutes

1. Installez l'addon et les bibliothèques, puis lancez le jeu.
2. Tapez `/fheal` dans le chat et appuyez sur Entrée (ou cliquez sur l'icône du Healer Toolset dans le Command Center). La fenêtre du Healer Toolset s'ouvre. La première fois, une courte note sur le test bêta s'affiche d'abord, puis **Commencer ici** s'ouvre par-dessus la fenêtre : un guide dans sa propre fenêtre, une partie par étape, avec les vrais interrupteurs dedans.
3. À **Où soignez-vous ?**, choisissez **Débuts**, **Donjons** ou **Épreuves**. Rien ne s'active. Dans les étapes suivantes, les interrupteurs de votre palier portent la mention **(conseillé)**, et vous cliquez sur ceux que vous voulez.
4. À **Gardez votre groupe en forme**, cliquez sur **Les voir et les placer** et faites glisser chaque cadre où vous voulez. Cliquez sur **Terminé** ou appuyez sur Échap, et le guide revient.
5. Allez soigner quelque chose.

## Le guide « Commencer ici »

Commencer ici est un petit guide avec les vrais interrupteurs de l'addon. Ce que vous réglez dans le guide est vraiment réglé. Il a 7 étapes et prend environ 2 minutes.

- Il s'ouvre tout seul la première fois que vous ouvrez la fenêtre du Healer Toolset.
- **Retour**, **Suivant** et **Passer** sont en bas. **Passer** ferme le guide pour de bon, le X seulement pour l'instant. Cliquez sur un point pour aller à une étape.
- Rien ne s'active tout seul. Certains interrupteurs portent la mention **(conseillé)**, mais chacun reste désactivé tant que vous ne cliquez pas dessus.
- La dernière étape montre ce qui est activé et ce qui ne l'est pas.
- La première et la dernière étape ont un bouton pour la vidéo d'introduction.
- Vous voulez le revoir ? Cliquez sur **Commencer ici** en haut de la fenêtre du Healer Toolset, ou tapez `/fheal start`.

Les 7 étapes :

1. **Bienvenue dans Fury's Healer Toolset** : Soigner, c'est garder vos amis en vie et les rendre plus forts. Ce toolset vous montre si ça marche bien.
2. **Où soignez-vous ?** : Choisissez ce qui vous va. Les meilleurs cadres pour vous sont alors marqués (conseillé).
3. **Gardez votre groupe en forme** : Ces cadres vous disent quand agir. Regardez-les pendant le combat.
4. **Connaître vos chiffres** : Ces cadres servent à un coup d'œil rapide. Ils montrent ce qui est actif et ce qui est tombé.
5. **Revoir vos combats** : Le toolset peut garder chaque combat. Plus tard, vous voyez ce qui a bien marché ou non.
6. **Passez le test de soigneur** : Vous voulez montrer à un groupe que vous savez soigner ? Passez le test et gagnez une carte.
7. **C'est prêt** : Bravo. Voici ce que vous avez activé.

![Le guide Commencer ici](docs/images/start-3.jpg)

## Les trois paliers

- **Débuts** : alertes, ce que vous maintenez, ressources et cor, et vos combats avec la revue des morts.
- **Donjons** : tout cela, plus les bonus de groupe, les malus sur les ennemis, votre rythme de lancement et la Battle Box.
- **Épreuves** : tout cela, plus les minuteurs d'ensemble et vos propres suivis.

Choisir un palier n'active rien. Cela marque seulement les interrupteurs de ce palier avec **(conseillé)** dans Commencer ici. Chaque interrupteur est votre propre clic, et ce que vous avez déjà activé reste tel quel.

## La fenêtre du Healer Toolset

Tapez `/fheal`. Cela fonctionne tout de suite, sans rien activer. Six onglets. Rien n'y dit quelle compétence, quel ensemble ou quelle étoile de champion utiliser : ils montrent ce que fait votre propre build, et la manière d'y arriver vous appartient.

- **Aperçu** : votre rôle et vos statistiques, ce que donnent vos barres, vos passifs de classe et votre équipement, les parties actives, votre dernier combat et votre dernière carte de soigneur.
- **Vérification du build** : les types de soins sur vos barres (instantané, sur la durée, au sol, bouclier de dégâts, plusieurs joueurs, une seule cible), ce que votre build donne au groupe, les bonus de votre cadre Bonus de groupe que rien chez vous ne donne, vos chiffres, ce que vos étoiles de champion équipées font pour les soins de vos barres (vérifié et affiché, jamais recommandé, comme dans le Tank Toolset), si vous êtes prêt (nourriture, Mundus, équipement, charge de l'arme, emplacements vides, points non dépensés), et les bonus d'ensemble ou effets qui ne marchent que depuis une barre. **Rechercher** (jeu en anglais) : cliquez sur une compétence équipée ou un ensemble porté pour ouvrir sa page sur ESO-Skillbook ou ESO-Sets, après confirmation du jeu. **Copier en texte** pour demander conseil.
- **Votre équipement** (dans Vérification du build), en termes généraux seulement : combien de pièces peuvent encore être améliorées en or, sont sous votre niveau, ou n'ont pas d'enchantement ou pas de trait. Aucun ensemble n'est jamais nommé.
- **Combats** : vos combats gardés, choisis dans une liste. En haut, un **graphique des soins** : une barre par 5 secondes de soins bruts, les creux sous la moitié de votre moyenne en doré, les morts en lignes rouges. Pointez une barre pour voir son moment et la compétence qui a le plus soigné.
- **Test** : le test de soigneur : ce qu'il lui faut, les niveaux, votre dernier résultat, **Lancer le test** et **Mes cartes**.
- **Suivis** : vos propres suivis, choisis parmi les effets que le jeu a montrés dans votre dernier combat : sur vous, sur le groupe ou sur l'ennemi. Aucun identifiant à taper. Cochez un effet pour le suivre (jusqu'à 12) ; chaque suivi peut ne s'afficher que lorsqu'il manque, ne compter que les vôtres, jouer un son quand l'effet tombe, ou ne s'afficher qu'en combat. Chaque suivi peut aussi avoir un **déclencheur**, une compétence de vos barres ou un de vos effets du dernier combat (pour les passifs), avec ses propres secondes restantes. Ils s'affichent dans le cadre **Vos suivis** (secondes restantes, en doré sous 3 secondes, un x rouge quand l'effet manque, combien de membres du groupe ont un effet de groupe), et l'onglet Combats donne la durée active de chacun.
- **Apprendre** : ce sur quoi les guides de soin sont d'accord (les résultats, avec l'endroit où l'addon montre chacun), le parcours de Débuts à Épreuves, et de courtes cartes Pourquoi derrière les chiffres.

**Commencer ici** et l'engrenage des paramètres sont en haut de la fenêtre.

![L'onglet Vérification du build](docs/images/setup-check.png)

![L'onglet Apprendre](docs/images/learn.png)

**Comparer l'équipement**, dans l'onglet Vérification du build, enregistre vos chiffres, puis montre ce qui a monté ou baissé après un changement d'équipement.

## Les cadres

Chaque cadre est désactivé jusqu'à ce que vous l'activiez. Les mêmes 13 cadres sont dans les Tank, Healer et DPS Toolset de Fury, et tous fonctionnent dans chaque rôle, même si vous n'avez qu'un seul des trois.

- **Battle Box** : vos chiffres pour le combat en cours. Pour un tank : durée du combat, durée active de la provocation et du blocage, dégâts subis, plus gros coup, soins reçus, boucliers, coups bloqués, blocages manqués, vos moyennes de santé, vigueur et magie, **Avec la base seule** (les dégâts avec vos seules résistances), et Breach, Minor Vulnerability et Off Balance sur votre cible. Pour un soigneur : soins par seconde, les mêmes avec le surplus, et la part du surplus. Pour un DPS : DPS et DPS sur boss.
- **Alertes** : de courtes lignes qui apparaissent quand quelque chose a besoin de vous et disparaissent toutes seules : santé basse, un membre du groupe mort, un bonus sur le point de tomber, un effet absent, ultime prêt, ressources presque à sec, potion prête, coups lourds sur vous ou votre groupe, une cible que personne n'a provoquée, votre provocation qui se termine, quelque chose à purger, qui est hors de portée de vos soins, et votre finisher.
- **Alerte de cible** : une icône près du réticule tant qu'une des alertes choisies est vraie. Pour un tank, c'est un ennemi que personne n'a provoqué. Un ennemi provoqué par un autre tank n'affiche rien.
- **Alerte de combat** : un grand mot au milieu de l'écran : les conseils de combat du jeu (bloquer, esquiver, interrompre, se libérer) ou n'importe laquelle des alertes. Les conseils ont besoin du réglage du jeu : Réglages > Combat > **Aide au combat** sur **Toujours**.
- **Ce que vous maintenez** : une ligne pour tout ce qui dure sur vos barres, avec les secondes restantes. Soins sur la durée, bonus de groupe, malus sur le boss, effets d'ensemble, les synergies que vous donnez et celles que vous prenez, et quatre suivis de surplus de soins (Ink-Scribe's Verve, Spell Power Cure, Maligalig's Maelstrom, Enlivening Overflow).
- **Malus sur les ennemis** : le boss et votre cible actuelle, avec les secondes restantes de chaque malus Major et Minor et des vôtres. Un « tombé » rouge est un de vos malus qui n'est pas dessus. Le jeu cache certains effets posés par d'autres joueurs, donc quelques lignes peuvent ne montrer que les vôtres.
- **Minuteurs d'ensemble** : une ligne pour chaque ensemble porté dont le bonus a un temps de recharge : prêt, ou les secondes avant qu'il puisse se déclencher à nouveau. Hors du jeu en anglais, le temps de recharge ne peut pas être lu ; la ligne montre alors depuis combien de temps l'ensemble s'est déclenché.
- **Bonus de groupe** : une ligne par membre du groupe, une colonne par bonus. Un chiffre vert vient de vous, bleu de quelqu'un d'autre, un x rouge manque, un - gris est hors de portée de vos soins. **Seulement ceux à qui il manque quelque chose** masque tous ceux qui sont couverts.
- **Compteur** : vos résistances par rapport au plafond, santé maximale, résistance critique, atténuation et coût du blocage, quelle part d'un coup vous arrêtez, ce que devient un coup de 100 000, et votre régénération. Vert : au plafond ; jaune et rouge : des points gaspillés.
- **Ressources et cor** : magie, vigueur, ultime, si votre Cor de guerre est prêt, et Major Force sur vous.
- **Rythme** : compétences par minute, combien avaient une attaque légère avant elles, et la part du temps passée à lancer, chacun avec son objectif.
- **Liste des provocations** : une ligne par ennemi avec le temps restant de sa provocation, le compteur de provocations et l'immunité. Elle clignote en rouge quand votre provocation est perdue et en orange quand elle n'a pas pris. Elle peut aussi clignoter en bleu quand un autre tank a pris l'ennemi, montrer les provocations des autres tanks, combien d'ennemis une provocation de zone prendrait maintenant, et jouer un son quand il reste 5 secondes à une provocation.
- **Vos suivis** : les effets choisis dans l'onglet Suivis, avec les secondes restantes.

**Choisissez ce qu'un cadre affiche.** Dans les réglages d'un cadre, **Lignes pour Soigneur** est une liste à cocher. Les lignes faites pour votre rôle viennent d'abord, puis celles des autres rôles. Un soigneur qui fait aussi des dégâts peut donc mettre le DPS dans la Battle Box, et un DPS qui tient des adds peut avoir la liste des provocations.

**Quand un cadre s'affiche.** Chaque cadre a les mêmes choix : **Seulement en combat**, seulement si votre rôle de groupe est Soigneur, et **Après un combat** : disparaître aussitôt, rester de 1 à 10 minutes, ou rester jusqu'à ce que vous le fermiez avec le petit X au-dessus (ou `/fheal close`).

**Déplacer et redimensionner.** Cliquez sur **Déplacer mes cadres** (ou tapez `/fheal move`), faites glisser un cadre pour le déplacer, et tirez son coin pour changer sa taille. Cliquez sur **Terminé** ou appuyez sur Échap. **Réinit. positions** les remet tous à leur place.

**Contour à la couleur de votre rôle.** Une lueur douce autour de vos cadres : bleu pour Tank, vert pour Soigneur, rouge pour DPS. Vous pouvez changer chaque couleur. Il est désactivé jusqu'à ce que vous l'activiez.

## Combats

Cliquez sur l'onglet **Combats**, ou tapez `/fheal fights`. Activez d'abord **Garder les combats** (paramètres du Healer Toolset > Combats, ou l'étape Combats de Commencer ici). Vos 10 derniers combats, et jusqu'à 50 de plus que vous marquez avec **Garder**. **Nom** donne un nom à un combat, **Publier** met un court résumé dans votre zone de chat, **Supprimer** le retire. Ce que montre un combat : lancements par minute, relances trop tôt, soins effectués et surplus, soins bruts par seconde (surplus compris), temps actif, creux sous la moitié de votre moyenne, combien de compétences avaient une attaque légère avant elles, temps sur votre barre secondaire, soins par compétence avec le plus long intervalle de chacune, ce que vos boucliers ont absorbé et qui chaque bouclier a le plus souvent manqué, vos bonus de groupe sur chaque joueur pendant le boss, ce que vous avez maintenu, les synergies données, et vos ressources (minimum, temps à sec, temps au maximum). Chaque chiffre dépend du combat : aucun n'est une note de passage.

**Plus de faits (pour information)** : un interrupteur par ligne, pour qui les veut : part des soins instantanés, quand chacun de vos effets est apparu après le pull, Déséquilibre sur l'ennemi, vos enchantements d'arme sur l'ennemi, cumuls de vos malus cumulables, l'armure retirée à l'ennemi par les malus et enchantements du groupe (un ennemi d'instance a 18 200), joueurs atteints par lancement de vos bonus de groupe, votre Magie quand la santé du groupe a chuté vite, ultime gagné et lancé, les effets de soins effectués sur vous lors de vos plus gros soins, et (dans Vérification du build) le chiffre de votre Pierre de Mundus avec vos pièces Divines. Rien de tout cela n'est noté ni compté dans le test de soigneur.

**Journal de rencontre dans les donjons et épreuves** active le journal de rencontre du jeu quand vous entrez dans un donjon de groupe ou une épreuve, et le coupe quand vous partez, pour ceux qui envoient leurs journaux.

La revue des morts montre, pour chaque mort, les 5 dernières secondes de santé de ce joueur et vos soins sur lui, et s'il était à portée de vos soins.

Les soins effectués sont affichés pour comparer vos propres combats. Ils ne sont jamais notés.

**Parties d'un combat** active ou désactive chaque partie, et ajoute les parties des autres rôles quand leur toolset est installé. Autres interrupteurs : **Combats de boss seulement**, le combat le plus court à garder, **Ouvrir le combat quand il se termine**, et **Seulement si mon rôle de groupe est Soigneur**.

Les combats et les cartes retiennent aussi le build chargé dans Fury's Armory Toolset, affiché comme **Build Armory Toolset : <nom>**.

## Le test de soigneur

Un test de 10 minutes sur un mannequin dans votre maison. Target Centurion, Robust Refabricated est celui fait pour ça : un mannequin de donjon vétéran sans bonus. Les niveaux sont comptés comme la carte de qualification du Tank Toolset.

Cliquez sur l'onglet **Test**, ou tapez `/fheal test`. Vous devez être dans une maison, seul (pas de groupe, pas de compagnon sorti), avec le journal de rencontre activé. Cliquez sur **Lancer le test** : le chrono démarre quand votre combat contre le mannequin commence.

- **Basique** : lancements réguliers (40 ou plus par minute, 50 à 60 est l'objectif), jamais complètement à sec, et un soin sur la durée actif 80 % du temps.
- **Avancé** : Basique, et 3 de vos bonus, malus, synergies ou effets d'ensembles actifs 50 % ou plus du temps où ils pouvaient l'être.
- **Expert** : Basique, et 5 d'entre eux à 80 % ou plus.

**Arrêté trop tôt ?** Cliquez sur **Arrêter le test**, ou échouez, et l'onglet Test montre vos résultats jusque-là et le niveau qu'ils donneraient. Un test terminé trop tôt ne donne pas de carte.

Si vous réussissez, vous obtenez une carte de qualification de soigneur avec un code que toute personne ayant l'addon peut vérifier (`/fheal verify CODE @account`), et un bouton **Copier pour Discord**.

Vos 10 cartes les plus récentes sont gardées sous **Mes cartes**. Le code repère une carte modifiée. La vraie preuve est le journal de rencontre de ce combat.

**Page 2 et Garder.** **Page 2** sur une carte montre tout ce que le combat de test a enregistré : incantations, morts, ce que vous avez maintenu, chaque compétence, chaque membre du groupe et les ressources. Les cartes obtenues avant 2026.12.21.13 n'ont pas de page 2. **Garder** conserve une carte : jusqu'à 5 cartes gardées restent en plus des 10 plus récentes. Une carte montre aussi le build Armory Toolset avec lequel elle a été obtenue.

**Vos cartes dans chaque rôle.** Si une autre toolset de rôle de Fury est installée, l'onglet Test liste la carte la plus récente de chaque rôle avec son niveau, sa date et sa commande de vérification.

## Pareil dans chaque rôle

Les Tank, Healer et DPS Toolset de Fury ont la même fenêtre, les mêmes onglets, les mêmes cadres, les mêmes noms, les mêmes réglages et les mêmes cinq touches : vous savez où regarder, quoi que vous jouiez.

Si deux ou trois d'entre eux sont installés :

- Chaque toolset n'affiche ses cadres que lorsque vous jouez son rôle. **Suivre mon rôle de groupe** permet de désactiver cela.
- Une rangée d'onglets de rôle (Tank, Soigneur, DPS) se place au-dessus de la fenêtre et passe de l'un à l'autre.
- `/frole` ouvre le toolset du rôle que vous avez choisi. Les autres mots marchent aussi : `/frole fights`, `/frole setup`, etc.
- Dans les réglages d'un cadre, **Afficher pour** choisit les rôles où il est actif, et il y a une liste **Lignes pour** pour chaque rôle.
- **Tous les toolsets de rôle** est la première section de la page des réglages. Elle réunit tous les cadres et interrupteurs communs.
- **Mêmes positions dans ces rôles** : un cadre a la même place et la même taille dans les rôles cochés. Déplacez-en un et il se déplace aussi dans les autres.
- Chaque onglet **Combats** montre aussi ce que les autres ont enregistré sur le même combat. Avec **Parties d'un combat**, vous pouvez ajouter aux vôtres les parties des autres rôles, comme les feuilles DPS pour un soigneur.
- Les suivis peuvent être copiés depuis un autre rôle. Les cartes obtenues dans plusieurs rôles partagent un même code de vérification.

## Commandes et touches

- `/fheal` ouvre la fenêtre du Healer Toolset : votre rôle et vos statistiques, ce que donnent vos barres, vos passifs de classe et votre équipement, les parties actives, votre dernier combat et votre dernière carte de soigneur.
- `/fheal start` ouvre Commencer ici.
- `/fheal guide` ouvre une page sur ce que fait chaque partie.
- `/fheal close` range les cadres qui restent affichés après un combat.
- `/fheal fights` ouvre l'onglet Combats. `/fheal test` ouvre l'onglet Test. `/fheal card` montre votre dernière carte, `/fheal cards` liste vos cartes.
- `/fheal overview`, `/fheal setup`, `/fheal trackers` et `/fheal learn` ouvrent les autres onglets.
- `/frole` ouvre le toolset du rôle que vous avez choisi (si le Tank ou le DPS Toolset est aussi installé).
- `/fheal settings` ouvre les paramètres. `/fheal options` fait la même chose.
- `/fheal move` vous laisse faire glisser les cadres. Tapez-le de nouveau pour les verrouiller.
- `/fheal verify CODE @account` vérifie la carte de quelqu'un.
- `/fheal skills` affiche ce que l'addon a lu de vos barres, de vos passifs de classe et de votre équipement.
- `/fheal ids` vérifie les identifiants d'effets par rapport à leurs noms anglais (sur un client de jeu anglais).
- `/fheal help` les liste toutes.
- `/furyheal` fait la même chose, au cas où un autre addon utilise `/fheal`.

**Touches :** appuyez sur Échap, cliquez sur **Commandes**, puis sur **Fury's Addons**. Sous **Fury's Healer Toolset**, vous pouvez définir des touches pour la fenêtre, la page qui explique à quoi sert chaque partie, **Déplacer mes cadres**, le test, et le rangement des cadres après un combat. Elles commencent sans touche.

## Bon à savoir

- Le jeu ne dit pas aux addons qui a pris vos synergies, donc le résumé compte les synergies que vous avez données, pas qui les a prises.
- Les compétences, bonus et ensembles sont lus dans la langue de votre client de jeu. Hors anglais, c'est nouveau : s'il manque une de vos compétences dans Ce que vous maintenez, dites-le dans les commentaires.
- Si vous avez un addon qui fait le même travail qu'un de ces cadres, désactivez l'un des deux pour qu'ils n'entrent pas en conflit.
- La page des paramètres a aussi **Thème** (le thème Fury ou l'apparence du jeu) et **Messages du chat**.

**Personnages.** Les réglages du Healer Toolset ont un cadre **Personnages** : Tous les personnages ou Ce personnage uniquement, plus Copier vers tous les personnages. Les cartes de soigneur restent partagées par tous vos personnages.

## Facultatif : Fury's Command Center

Avec [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) installé, le Healer Toolset y reçoit une icône qui ouvre sa fenêtre, et une tuile **Avant le pull** : nourriture ou boisson, Mundus, et emplacements vides de compétences et de champion, seulement quand vous êtes en file d'attente ou groupé dans un donjon ou une épreuve.

## Données enregistrées

`SavedVariables\FurysHealerToolset_SV.lua`. Rien ne quitte votre PC.

## Sources

Idées et faits tirés de, de A à Z : Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook et [Healer's Haven](https://discord.com/channels/694302562211463289), une communauté de soigneurs dont les guides donnent la référence pour enseigner le soin. Tout ici est écrit avec nos propres mots et vérifié dans le jeu.

## Langues

L'addon suit votre client de jeu : English, Deutsch, Français, Español, Русский, 日本語 et 简体中文. Ce README dans chaque langue : [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Licence

Voir [LICENSE](FurysHealerToolset/LICENSE).

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
