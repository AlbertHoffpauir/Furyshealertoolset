![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

[English](README.md) | [Deutsch](README.de.md) | **Français** | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

*Traduction automatique du README anglais. En cas de différence, l'original anglais fait foi. L'addon affiche ses textes dans la langue de votre client de jeu.*

**Mention IA :** le code de cet addon a été écrit avec l'aide d'un assistant de programmation IA (Claude d'Anthropic), d'après mes plans et mes instructions. Je teste chaque version en jeu dans mes propres guildes avant sa sortie, et je la maintiens. Signalez tout problème dans les commentaires.

**Ce qui a besoin de vous, ce que vous maintenez, qui a vos bonus et comment se sont passés vos combats. Au même endroit.**

> **Test alpha.** Cet addon est encore en développement. Il a besoin de vrais retours de soigneurs pour s'affiner. Si quelque chose est faux, manque ou vous gêne, dites-le-moi dans les [commentaires](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Soigner dans ESO, c'est surveiller beaucoup de choses à la fois, et les outils pour cela sont éparpillés. Cet addon place ce qu'un soigneur surveille dans quelques petits cadres que vous pouvez déplacer, garde vos derniers combats avec une revue des morts, et propose un test de soigneur de 10 minutes avec une carte à partager.

Il est fait pour les soigneurs qui débutent, et il continue d'aider quand vous passez aux donjons et aux épreuves.

Tout est désactivé au départ. Rien ne s'affiche tant que vous ne l'activez pas.

![L'onglet Aperçu de la fenêtre du Healer Toolset](docs/images/overview.png)

## Ce qu'il vous faut

Il vous faut ces bibliothèques gratuites. Dans Minion, cherchez chacune et installez-la.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (version 43 ou plus récente). Elle crée la page des réglages.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.21.22 ou plus récente). Elle contient l'apparence, les fenêtres contextuelles et les fenêtres de réglages communes à tous les addons Fury.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 ou plus récente), par votan, Sharlikran et Dack. LibFury en a besoin.

L'addon est fait pour le clavier et la souris. Il n'est ni conçu ni testé pour le mode manette.

## Vos cinq premières minutes

1. Installez l'addon et les bibliothèques, puis lancez le jeu.
2. Tapez `/fheal` dans le chat et appuyez sur Entrée (ou cliquez sur l'icône du Healer Toolset dans le Command Center). La fenêtre du Healer Toolset s'ouvre. La première fois, une courte note sur le test alpha s'affiche d'abord, puis **Commencer ici** s'ouvre par-dessus la fenêtre : un guide dans sa propre fenêtre, une partie par étape, avec les vrais interrupteurs dedans.
3. À **Où en êtes-vous comme soigneur ?**, choisissez **Débuts**, **Donjons** ou **Épreuves**. Rien ne s'active. Dans les étapes suivantes, les interrupteurs de votre palier portent la mention **(conseillé)**, et vous cliquez sur ceux que vous voulez.
4. À **Placez vos cadres**, cliquez sur **Déplacer mes cadres** et faites glisser chaque cadre où vous voulez. Cliquez sur **Terminé** ou appuyez sur Échap, et le guide revient.
5. Allez soigner quelque chose.

## Le guide « Commencer ici »

Commencer ici est un guide dans sa propre fenêtre, une partie par étape. Chaque interrupteur qui s'y trouve est le vrai : ce que vous y réglez est réglé.

- Il s'ouvre tout seul la première fois que vous ouvrez la fenêtre du Healer Toolset.
- **Retour**, **Suivant** et **Passer** sont en bas.
- Rien ne s'active tout seul. Certains interrupteurs portent la mention **(conseillé)**, mais chacun reste désactivé tant que vous ne cliquez pas dessus.
- Vous voulez le revoir ? Cliquez sur **Commencer ici** en haut de la fenêtre du Healer Toolset, ou tapez `/fheal start`.

Les 15 étapes :

1. **Bienvenue** : ce que fait l'addon.
2. **Où en êtes-vous comme soigneur ?** : choisissez Débuts, Donjons ou Épreuves. Cela décide seulement quels interrupteurs portent la mention (conseillé).
3. **Alertes** : le cadre des alertes, un interrupteur pour chaque alerte, et les seuils de santé.
4. **Gros coups** : des avertissements quand un ennemi commence une longue incantation sur vous ou sur un membre du groupe, avec un son si vous le voulez.
5. **Ce que vous maintenez** : le cadre et ses lignes.
6. **Surplus de soins** : les quatre suivis de surplus de soins.
7. **Bonus de groupe** : la grille et ses colonnes.
8. **Malus sur les ennemis** : le boss et votre cible.
9. **Cor** : votre Cor de guerre, et la Major Force de quelqu'un d'autre.
10. **Minuteurs d'ensemble** : quand les ensembles que vous portez peuvent se redéclencher.
11. **Combats** : garder vos combats, combats de boss seulement, et l'interrupteur du journal de rencontre.
12. **Plus de faits (pour information)** : un interrupteur pour chaque ligne en plus.
13. **Placez vos cadres** : **Déplacer mes cadres** et **Réinit. positions**.
14. **Test de soigneur** : des boutons qui ouvrent le test et **Mes cartes**.
15. **Vous êtes prêt** : quelles parties sont actives, et un bouton vers la page sur ce que fait chaque partie.

![Le guide Commencer ici](docs/images/start-here.png)

## Les trois paliers

- **Débuts** : alertes, un avertissement des coups lourds sur vous, ce que vous maintenez (soins sur la durée en premier) avec un avertissement quand quelque chose tombe, le cor, et vos combats avec la revue des morts.
- **Donjons** : tout cela, plus la grille des bonus de groupe, le cadre Malus sur les ennemis et votre rythme de lancement.
- **Épreuves** : tout cela, plus les avertissements de coups lourds sur les membres du groupe, les minuteurs d'ensemble et un rappel de potion.

Choisir un palier n'active rien. Cela marque seulement les interrupteurs de ce palier avec **(conseillé)** dans Commencer ici. Chaque interrupteur est votre propre clic, et ce que vous avez déjà activé reste tel quel.

## La fenêtre du Healer Toolset

Tapez `/fheal`. Cela fonctionne tout de suite, sans rien activer. Cinq onglets. Rien n'y dit quelle compétence, quel ensemble ou quelle étoile de champion utiliser : ils montrent ce que fait votre propre build, et le chemin pour y arriver vous appartient.

- **Aperçu** : votre rôle et vos statistiques, ce que donnent vos barres, vos passifs de classe et votre équipement, les parties actives, votre dernier combat et votre dernière carte de soigneur.
- **Vérification du build** : les types de soins sur vos barres (instantané, sur la durée, au sol, bouclier de dégâts, plusieurs joueurs, une seule cible), ce que votre build donne au groupe, les bonus de votre cadre Bonus de groupe que rien chez vous ne donne, vos chiffres, ce que vos étoiles de champion équipées font pour les soins de vos barres (vérifié et affiché, jamais recommandé, comme dans le Tank Toolset), si vous êtes prêt (nourriture, Pierre de Mundus, équipement, charge d'arme, emplacements vides, points non dépensés), et les bonus d'ensemble ou effets qui ne marchent que depuis une barre. **Copier en texte** pour demander conseil.
- **Votre équipement** (dans Vérification du build), en termes généraux seulement : combien de pièces peuvent encore être améliorées en or, sont sous votre niveau, ou n'ont pas d'enchantement ou pas de trait. Aucun ensemble n'est jamais nommé.
- **Combats** : vos combats gardés, un à la fois, avec **Plus ancien** et **Plus récent** en bas.
- **Test** : le test de soigneur : ce qu'il lui faut, les niveaux, votre dernier résultat, **Lancer le test** et **Mes cartes**.
- **Apprendre** : ce sur quoi les guides de soin sont d'accord (les résultats, avec l'endroit où l'addon montre chacun), le parcours de Débuts à Épreuves, et de courtes cartes Pourquoi derrière les chiffres.

**Commencer ici** et l'engrenage des paramètres sont en haut de la fenêtre.

![L'onglet Vérification du build](docs/images/setup-check.png)

![L'onglet Apprendre](docs/images/learn.png)

**Avec plusieurs boîtes à outils de rôle.** Si vous utilisez au moins deux des Tank, Healer et DPS Toolsets de Fury, une rangée d'onglets de rôle (Tank, Soigneur, DPS) se place au-dessus de la fenêtre et passe de l'un à l'autre. À côté, **Suivre mon rôle de groupe** fait suivre à chaque option « seulement quand je suis ... » le rôle choisi pour votre groupe.

**Avec les autres boîtes à outils de rôle.** **Malus sur les ennemis** et **Minuteurs d'ensemble** sont les mêmes cadres dans chaque boîte à outils de rôle de Fury. Si plusieurs sont installées, chaque cadre n'apparaît qu'une fois, d'abord celui de la boîte de votre rôle de groupe. L'avertissement d'un coup lourd sur vous reste silencieux tant que l'avertissement de combat du Tank Toolset est actif. Les cartes obtenues dans plusieurs rôles partagent un seul code, lu par la commande de vérification de n'importe quelle boîte à outils de rôle. **Comparer l'équipement**, dans l'onglet de vérification, enregistre vos chiffres puis montre ce qui a monté ou baissé après un changement d'équipement.

## Les cadres

**Alertes.** Ce qui a besoin de vous maintenant, le plus urgent d'abord : coups lourds à venir, santé basse (vous, le tank, puis les autres), effets négatifs que vous pouvez purger, membres du groupe morts, ressources à sec, un bonus sur le point de tomber, et combien sont hors de portée de vos soins. Les avertissements de coups lourds nomment l'attaque et font un compte à rebours. Ils peuvent jouer un son ; choisissez le son du jeu et cliquez sur Tester pour l'entendre. Ils ne vous disent jamais quoi faire. Bloquer, esquiver ou sortir, c'est votre choix.

**Ce que vous maintenez.** Combien de temps, pendant le combat, chaque chose que vous donnez était active : soins sur la durée, bonus pour le groupe, malus sur le boss, synergies et effets d'ensembles. Ils sont lus depuis vos barres, vos passifs de classe et votre équipement, il n'y a donc rien à configurer. Une synergie compte comme active pendant 20 secondes après chaque lancement, car chaque joueur peut prendre une synergie une fois toutes les 20 secondes. Les soins canalisés ne comptent pas comme soins sur la durée. Lignes au choix : un avertissement rouge quand une chose que vous maintenez est tombée, vos compétences par minute avec combien avaient une attaque légère avant elles, et une ligne dorée quand votre potion en raccourci est prête.

Compteurs de soins en excès, chacun avec son propre interrupteur : Ink-Scribe's Verve (Arcaniste), Spell Power Cure, Maligalig's Maelstrom et Enlivening Overflow.

**Bonus de groupe.** Une ligne par membre du groupe, une colonne par bonus, avec les secondes restantes. Un chiffre vert vient de vous, bleu de quelqu'un d'autre, un x rouge manque, un - gris est hors de portée de vos soins. **Seulement ceux à qui il manque quelque chose** masque tous ceux qui sont couverts. Choisissez les colonnes dans Commencer ici. Cela fonctionne dans toutes les zones.

**Malus sur les ennemis.** Le boss et votre cible actuelle, chacun avec son nom : chaque malus majeur et mineur (Major et Minor) et chacun de vos malus avec les secondes restantes, en doré sous 3 secondes, et un x rouge pour un malus que vos barres donnent mais qui n'est pas dessus. Le jeu cache certains effets posés par d'autres joueurs, donc quelques lignes peuvent ne montrer que les vôtres.

**Cor.** Avec un Cor de guerre sur la barre : s'il est prêt, et quand la Major Force de quelqu'un d'autre est déjà active. Pas de barres de Magie, de Vigueur ni d'Ultime, puisque le jeu les affiche déjà.

**Minuteurs d'ensemble.** Une ligne pour chaque ensemble porté dont le bonus a un temps de recharge : prêt, ou les secondes avant qu'il puisse se déclencher à nouveau. Ce que vous portez décide de ce qui s'affiche. Sur un client de jeu non anglais, le temps de recharge ne peut pas être lu ; la ligne montre alors depuis combien de temps l'ensemble s'est déclenché.

**Quand un cadre s'affiche.** Chaque cadre a les trois mêmes réglages : **Seulement en combat**, **Seulement si mon rôle de groupe est Soins** (pour rester discret quand vous faites des dégâts ou du tank), et **Après un combat** : le cadre disparaît aussitôt, reste affiché de 1 à 10 minutes pour que vous puissiez le lire, ou reste jusqu'à ce que vous le fermiez avec le petit X au-dessus (ou `/fheal close`).

## Combats

Cliquez sur l'onglet **Combats**, ou tapez `/fheal fights`. Activez d'abord **Garder les combats** (paramètres du Healer Toolset > Combats, ou l'étape Combats de Commencer ici). Vos 10 derniers combats : lancements par minute, relances trop tôt, soins effectués et soins en excès, soins bruts par seconde (soins en excès compris), temps actif, creux sous la moitié de votre moyenne, combien de compétences avaient une attaque légère avant elles, temps sur votre barre arrière, soins par compétence avec le plus long écart de chacune, vos bonus de groupe sur chaque joueur pendant le boss, ce que vous avez maintenu, les synergies que vous avez données et vos ressources (minimum, temps à sec, temps au maximum). Chaque chiffre dépend du combat : aucun n'est une note de passage.

**Plus de faits (pour information)** : un interrupteur par ligne, pour qui les veut : part des soins instantanés, quand chacun de vos effets est apparu après le pull, Déséquilibre sur l'ennemi, vos enchantements d'arme sur l'ennemi, cumuls de vos malus cumulables, l'armure retirée à l'ennemi par les malus et enchantements du groupe (un ennemi d'instance a 18 200), joueurs atteints par lancement de vos bonus de groupe, votre Magie quand la santé du groupe a chuté vite, ultime gagné et lancé, les effets de soins effectués sur vous lors de vos plus gros soins, et (dans Vérification du build) le chiffre de votre Pierre de Mundus avec vos pièces Divines. Rien de tout cela n'est noté ni compté dans le test de soigneur.

**Journal de rencontre dans les donjons et épreuves** active le journal de rencontre du jeu quand vous entrez dans un donjon de groupe ou une épreuve, et le coupe quand vous partez, pour ceux qui envoient leurs journaux.

La revue des morts montre, pour chaque mort, les 5 dernières secondes de santé de ce joueur et vos soins sur lui, et s'il était à portée de vos soins.

Les soins effectués sont affichés pour comparer vos propres combats. Ils ne sont jamais notés.

Autres interrupteurs : **Combats de boss seulement**, **Combat gardé le plus court**, **Ouvrir le combat quand il se termine**, et **Seulement si mon rôle de groupe est Soins**.

**Partagé entre les boîtes à outils.** Avec au moins deux boîtes à outils de rôle de Fury, chaque onglet Combats montre aussi ce que les autres ont enregistré sur le même combat, sous **Le même combat : <rôle>**. Les combats et les cartes retiennent aussi le build chargé dans Fury's Armory Toolset, affiché comme **Build Armory Toolset : <nom>**.

## Le test de soigneur

Un test de 10 minutes sur un mannequin dans votre maison. Target Centurion, Robust Refabricated est celui fait pour ça : un mannequin de donjon vétéran sans bonus. Les niveaux sont comptés comme la carte de qualification du Tank Toolset.

Cliquez sur l'onglet **Test**, ou tapez `/fheal test`. Vous devez être dans une maison, seul (pas de groupe, pas de compagnon sorti), avec le journal de rencontre activé. Cliquez sur **Lancer le test** : le chrono démarre quand votre combat contre le mannequin commence.

- **Basique** : lancements réguliers (40 ou plus par minute, 50 à 60 est l'objectif), jamais complètement à sec, et un soin sur la durée actif 80 % du temps.
- **Avancé** : Basique, et 3 de vos bonus, malus, synergies ou effets d'ensembles actifs 50 % ou plus du temps où ils pouvaient l'être.
- **Expert** : Basique, et 5 d'entre eux à 80 % ou plus.

Si vous réussissez, vous obtenez une carte de qualification de soigneur avec un code que toute personne ayant l'addon peut vérifier (`/fheal verify CODE @account`), et un bouton **Copier pour Discord**.

Vos 10 cartes les plus récentes sont gardées sous **Mes cartes**. Le code repère une carte modifiée. La vraie preuve est le journal de rencontre de ce combat.

**Page 2 et Garder.** **Page 2** sur une carte montre tout ce que le combat de test a enregistré : incantations, morts, ce que vous avez maintenu, chaque compétence, chaque membre du groupe et les ressources. Les cartes obtenues avant 2026.12.21.13 n'ont pas de page 2. **Garder** conserve une carte : jusqu'à 5 cartes gardées restent en plus des 10 plus récentes. Une carte montre aussi le build Armory Toolset avec lequel elle a été obtenue.

**Vos cartes dans chaque rôle.** Si une autre boîte à outils de rôle de Fury est installée, l'onglet Test liste la carte la plus récente de chaque rôle avec son niveau, sa date et sa commande de vérification.

## Pareil dans chaque rôle

Fury's Tank, Healer et DPS Toolset ont la même fenêtre, les mêmes onglets, les mêmes noms et les mêmes réglages : vous savez où regarder, quel que soit votre rôle.

- **Battle Box** : vos chiffres pour le combat en cours. Tank : temps de provocation et de blocage, dégâts subis, soins reçus. Soigneur : soins par seconde et excès de soins. DPS : dégâts par seconde et dégâts sur le boss.
- **Vos suivis** : choisissez des effets de votre dernier combat dans l'onglet **Suivis** : sur vous, sur le groupe ou sur l'ennemi. Chacun a sa ligne dans un cadre à part avec les secondes restantes, et son temps d'activité est dans l'onglet **Combats**. Jusqu'à 12 par rôle. Vous pouvez copier la liste d'un autre rôle.

Si deux ou trois d'entre eux sont installés :

- Chaque toolset n'affiche ses cadres que lorsque vous jouez son rôle. **Suivre mon rôle de groupe** permet de désactiver cela.
- `/frole` ouvre le toolset du rôle que vous avez choisi. Les autres mots marchent aussi : `/frole fights`, `/frole setup`, etc.
- **Tous les toolsets de rôle** est la première section des réglages. Chaque cadre et chaque option en commun y a une liste : cochez Tank, Soigneur ou DPS.
- **Mêmes positions dans ces rôles** : les cadres que tous les rôles ont sont au même endroit dans les rôles cochés. Déplacez-en un et il se déplace aussi dans les autres.

## Commandes et touches

- `/fheal` ouvre la fenêtre du Healer Toolset : votre rôle et vos statistiques, ce que donnent vos barres, vos passifs de classe et votre équipement, les parties actives, votre dernier combat et votre dernière carte de soigneur.
- `/fheal start` ouvre Commencer ici.
- `/fheal guide` ouvre une page sur ce que fait chaque partie.
- `/fheal close` range les cadres qui restent affichés après un combat.
- `/fheal fights` ouvre l'onglet Combats. `/fheal test` ouvre l'onglet Test. `/fheal card` montre votre dernière carte.
- `/fheal settings` ouvre les paramètres. `/fheal options` fait la même chose.
- `/fheal move` vous laisse faire glisser les cadres. Tapez-le de nouveau pour les verrouiller.
- `/fheal verify CODE @account` vérifie la carte de quelqu'un.
- `/fheal skills` affiche ce que l'addon a lu de vos barres, de vos passifs de classe et de votre équipement.
- `/fheal ids` vérifie les identifiants d'effets par rapport à leurs noms anglais (sur un client de jeu anglais).
- `/fheal help` les liste toutes.
- `/furyheal` fait la même chose, au cas où un autre addon utilise `/fheal`.

**Touches :** appuyez sur Échap, cliquez sur **Commandes**, puis sur **Fury's Addons**. Sous **Fury's Healer Toolset**, vous pouvez définir des touches pour ouvrir la fenêtre, **Déplacer mes cadres**, et ouvrir le test de soigneur. Elles commencent sans touche.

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
