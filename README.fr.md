# Fury's Healer Toolset

[English](README.md) | [Deutsch](README.de.md) | **Français** | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

*Traduction automatique du README anglais. En cas de différence, l'original anglais fait foi. L'addon affiche ses textes dans la langue de votre client de jeu.*

**Mention IA :** le code de cet addon a été écrit avec l'aide d'un assistant de programmation IA (Claude d'Anthropic), d'après mes plans et mes instructions. Je teste chaque version en jeu sur mes propres personnages avant sa sortie, et je la maintiens. Signalez tout problème dans les commentaires.

**Ce qui a besoin de vous, ce que vous maintenez, qui a vos bonus et comment se sont passés vos combats. Au même endroit.**

> **Test alpha.** Cet addon est encore en développement. Il a besoin de vrais retours de soigneurs pour s'affiner. Si quelque chose est faux, manque ou vous gêne, dites-le-moi dans les [commentaires](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Soigner dans ESO, c'est surveiller beaucoup de choses à la fois, et les outils pour cela sont éparpillés. Cet addon place ce qu'un soigneur surveille dans quelques petits cadres que vous pouvez déplacer, vous donne un résumé après chaque combat, et propose un test de soigneur de 10 minutes avec une carte à partager.

Il est fait pour les soigneurs qui débutent, et il continue d'aider quand vous passez aux donjons et aux épreuves.

## Ce qu'il vous faut

Il vous faut ces bibliothèques gratuites. Dans Minion, cherchez chacune et installez-la.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (version 43 ou plus récente). Elle crée la page des réglages.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.21.04 ou plus récente). Elle contient l'apparence, les fenêtres contextuelles et les fenêtres de réglages communes à tous les addons Fury.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 ou plus récente), par votan, Sharlikran et Dack. LibFury en a besoin.

L'addon est fait pour le clavier et la souris. Il n'est ni conçu ni testé pour le mode manette.

## Vos cinq premières minutes

1. Installez l'addon et les bibliothèques, puis lancez le jeu.
2. Tapez `/fheal` dans le chat et appuyez sur Entrée (ou cliquez sur l'icône du Healer Toolset dans le Command Center). La fenêtre du Healer Toolset s'ouvre, et la première fois **Commencer ici** s'ouvre par-dessus : un guide dans sa propre fenêtre, une partie par étape, avec les vrais interrupteurs dedans.
3. À **Où en êtes-vous comme soigneur ?**, choisissez **Débuts**, **Donjons** ou **Épreuves**, ou activez vous-même chaque partie dans les étapes suivantes.
4. À **Placez vos cadres**, cliquez sur **Déplacer mes cadres** et faites glisser chaque cadre où vous voulez. Cliquez sur **Terminé** ou appuyez sur Échap, et le guide revient.
5. Allez soigner quelque chose.

## Les trois paliers

- **Débuts** : alertes, un avertissement des coups lourds sur vous, ce que vous maintenez (soins sur la durée en premier) avec un avertissement quand quelque chose tombe, le cor et le résumé de combat avec sa revue des morts.
- **Donjons** : tout cela, plus la grille des bonus de groupe, le cadre Malus sur les ennemis et votre rythme de lancement.
- **Épreuves** : tout cela, plus les avertissements de coups lourds sur les membres du groupe, les minuteurs d'ensemble et un rappel de potion.

Un palier ne fait qu'activer. Vous pouvez toujours activer ou désactiver chaque cadre à la main.

## La fenêtre du Healer Toolset

Trois onglets. Rien n'y dit quelle compétence, quel ensemble ou quelle étoile de champion utiliser : ils montrent ce que fait votre propre build, et le chemin pour y arriver vous appartient.

- **Aperçu** : votre rôle et vos statistiques, ce que donnent vos barres, vos passifs de classe et votre équipement, les parties actives, votre dernier combat et votre dernière carte de soigneur.
- **Vérification du build** : les types de soins sur vos barres (instantané, sur la durée, au sol, bouclier de dégâts, plusieurs joueurs, une seule cible), ce que votre build donne au groupe, les bonus de votre cadre Bonus de groupe que rien chez vous ne donne, vos chiffres, ce que vos étoiles de champion équipées font pour les soins de vos barres (vérifié et affiché, jamais recommandé, comme dans le Tank Toolset), si vous êtes prêt (nourriture, Pierre de Mundus, équipement, charge d'arme, emplacements vides, points non dépensés), et les bonus d'ensemble ou effets qui ne marchent que depuis une barre. **Copier en texte** pour demander conseil.
- **Apprendre** : ce sur quoi les guides de soin sont d'accord (les résultats, avec l'endroit où l'addon montre chacun), le parcours de Débuts à Épreuves, et de courtes cartes Pourquoi derrière les chiffres.

## Les cadres

**Alertes.** Ce qui a besoin de vous maintenant, le plus urgent d'abord : coups lourds à venir, santé basse (vous, le tank, puis les autres), effets négatifs que vous pouvez purger, membres du groupe morts, ressources à sec, un bonus sur le point de tomber, et combien sont hors de portée de vos soins. Les avertissements de coups lourds nomment l'attaque et font un compte à rebours. Ils peuvent jouer un son ; choisissez le son du jeu et cliquez sur Tester pour l'entendre. Ils ne vous disent jamais quoi faire. Bloquer, esquiver ou sortir, c'est votre choix.

**Ce que vous maintenez.** Combien de temps, pendant le combat, chaque chose que vous donnez était active : soins sur la durée, bonus pour le groupe, malus sur le boss, synergies et effets d'ensembles. Ils sont lus depuis vos barres, vos passifs de classe et votre équipement, il n'y a donc rien à configurer. Une synergie compte comme active pendant 20 secondes après chaque lancement, car chaque joueur peut prendre une synergie une fois toutes les 20 secondes. Les soins canalisés ne comptent pas comme soins sur la durée. Lignes au choix : un avertissement rouge quand une chose que vous maintenez est tombée, vos compétences par minute avec combien avaient une attaque légère avant elles, et une ligne dorée quand votre potion en raccourci est prête.

Compteurs de soins en excès, chacun avec son propre interrupteur : Ink-Scribe's Verve (Arcaniste), Spell Power Cure, Maligalig's Maelstrom et Enlivening Overflow.

**Bonus de groupe.** Une ligne par membre du groupe, une colonne par bonus, avec les secondes restantes. Un chiffre vert vient de vous, bleu de quelqu'un d'autre, un x rouge manque, un - gris est hors de portée de vos soins. **Seulement ceux à qui il manque quelque chose** masque tous ceux qui sont couverts. Choisissez les colonnes dans Commencer ici. Cela fonctionne dans toutes les zones.

**Malus sur les ennemis.** Le boss et votre cible actuelle, chacun avec son nom : chaque malus majeur et mineur (Major et Minor) et chacun de vos malus avec les secondes restantes, en doré sous 3 secondes, et un x rouge pour un malus que vos barres donnent mais qui n'est pas dessus. Le jeu cache certains effets posés par d'autres joueurs, donc quelques lignes peuvent ne montrer que les vôtres.

**Cor.** Avec un Cor de guerre sur la barre : s'il est prêt, et quand la Major Force de quelqu'un d'autre est déjà active. Pas de barres de Magie, de Vigueur ni d'Ultime, puisque le jeu les affiche déjà.

**Minuteurs d'ensemble.** Une ligne pour chaque ensemble porté dont le bonus a un temps de recharge : prêt, ou les secondes avant qu'il puisse se déclencher à nouveau. Ce que vous portez décide de ce qui s'affiche. Sur un client de jeu non anglais, le temps de recharge ne peut pas être lu ; la ligne montre alors depuis combien de temps l'ensemble s'est déclenché.

## Résumé de combat

Tapez `/fheal fight`. Vos 10 derniers combats : lancements par minute, relances trop tôt, soins effectués et soins en excès, soins bruts par seconde (soins en excès compris), temps actif, creux sous la moitié de votre moyenne, combien de compétences avaient une attaque légère avant elles, temps sur votre barre arrière, soins par compétence avec le plus long écart de chacune, vos bonus de groupe sur chaque joueur pendant le boss, ce que vous avez maintenu, les synergies que vous avez données et vos ressources (minimum, temps à sec, temps au maximum). Chaque chiffre dépend du combat : aucun n'est une note de passage.

**Plus de faits (pour information)** : un interrupteur par ligne, pour qui les veut : part des soins instantanés, quand chacun de vos effets est apparu après le pull, Déséquilibre sur l'ennemi, vos enchantements d'arme sur l'ennemi, cumuls de vos malus cumulables, l'armure retirée à l'ennemi par les malus et enchantements du groupe (un ennemi d'instance a 18 200), joueurs atteints par lancement de vos bonus de groupe, votre Magie quand la santé du groupe a chuté vite, ultime gagné et lancé, les effets de soins effectués sur vous lors de vos plus gros soins, et (dans Vérification du build) le chiffre de votre Pierre de Mundus avec vos pièces Divines. Rien de tout cela n'est noté ni compté dans le test de soigneur.

**Journal de rencontre dans les donjons et épreuves** active le journal de rencontre du jeu quand vous entrez dans un donjon de groupe ou une épreuve, et le coupe quand vous partez, pour ceux qui envoient leurs journaux.

La revue des morts montre, pour chaque mort, les 5 dernières secondes de santé de ce joueur et vos soins sur lui, et s'il était à portée de vos soins.

Les soins effectués sont affichés pour comparer vos propres combats. Ils ne sont jamais notés.

## Le test de soigneur

Un test de 10 minutes sur un mannequin dans votre maison. Target Centurion, Robust Refabricated est celui fait pour ça : un mannequin de donjon vétéran sans bonus. Les niveaux sont comptés comme la carte de qualification du Tank Toolset.

- **Basique** : lancements réguliers (40 ou plus par minute, 50 à 60 est l'objectif), jamais complètement à sec, et un soin sur la durée actif 80 % du temps.
- **Avancé** : Basique, et 3 de vos bonus, malus, synergies ou effets d'ensembles actifs 50 % ou plus du temps où ils pouvaient l'être.
- **Expert** : Basique, et 5 d'entre eux à 80 % ou plus.

Si vous réussissez, vous obtenez une carte de qualification de soigneur avec un code que toute personne ayant l'addon peut vérifier (`/fheal verify CODE @account`), et un bouton **Copier pour Discord**.

Chaque cadre, et le résumé de combat, a **Seulement si mon rôle de groupe est Soins**, pour rester discret quand vous faites des dégâts ou du tank.

## Commandes

- `/fheal` ouvre la fenêtre du Healer Toolset : votre rôle et vos statistiques, ce que donnent vos barres, vos passifs de classe et votre équipement, les parties actives, votre dernier combat et votre dernière carte de soigneur.
- `/fheal start` ouvre Commencer ici.
- `/fheal guide` ouvre une page sur ce que fait chaque partie.
- `/fheal settings`, `/fheal fight`, `/fheal test`, `/fheal card`, `/fheal move`.
- `/fheal skills` affiche ce que l'addon a lu de vos barres, de vos passifs de classe et de votre équipement.
- `/fheal ids` vérifie les identifiants d'effets par rapport à leurs noms anglais (sur un client de jeu anglais).
- `/fheal help` les liste toutes.

## Bon à savoir

- Le jeu ne dit pas aux addons qui a pris vos synergies, donc le résumé compte les synergies que vous avez données, pas qui les a prises.
- Les compétences, bonus et ensembles sont lus dans la langue de votre client de jeu. Hors anglais, c'est nouveau : s'il manque une de vos compétences dans Ce que vous maintenez, dites-le dans les commentaires.
- Si vous avez un addon qui fait le même travail qu'un de ces cadres, désactivez l'un des deux pour qu'ils n'entrent pas en conflit.

## Sources

Idées et faits tirés de, de A à Z : Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook et [Healer's Haven](https://discord.com/channels/694302562211463289), une communauté de soigneurs dont les guides donnent la référence pour enseigner le soin. Tout ici est écrit avec nos propres mots et vérifié dans le jeu.

## Langues

L'addon suit votre client de jeu : English, Deutsch, Français, Español, Русский, 日本語 et 简体中文. Ce README dans chaque langue : [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Licence

Voir [LICENSE](FurysHealerToolset/LICENSE).
