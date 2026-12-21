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
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.21.01 ou plus récente). Elle contient l'apparence, les fenêtres contextuelles et les fenêtres de réglages communes à tous les addons Fury.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 ou plus récente), par votan, Sharlikran et Dack. LibFury en a besoin.

L'addon est fait pour le clavier et la souris. Il n'est ni conçu ni testé pour le mode manette.

## Vos cinq premières minutes

1. Installez l'addon et les bibliothèques, puis lancez le jeu.
2. Tapez `/fheal` dans le chat et appuyez sur Entrée (ou cliquez sur l'icône du Healer Toolset dans le Command Center). La fenêtre du Healer Toolset s'ouvre, et la première fois **Commencer ici** s'ouvre par-dessus : un guide dans sa propre fenêtre, une partie par étape, avec les vrais interrupteurs dedans.
3. À **Où en êtes-vous comme soigneur ?**, choisissez **Débuts**, **Donjons** ou **Épreuves**, ou activez vous-même chaque partie dans les étapes suivantes.
4. À **Placez vos cadres**, cliquez sur **Déplacer mes cadres** et faites glisser chaque cadre où vous voulez. Cliquez sur **Terminé** ou appuyez sur Échap, et le guide revient.
5. Allez soigner quelque chose.

## Les trois paliers

- **Débuts** : alertes, un avertissement des coups lourds sur vous, ce que vous maintenez (soins sur la durée en premier), le cor et le résumé de combat avec sa revue des morts.
- **Donjons** : tout cela, plus la grille des bonus de groupe.
- **Épreuves** : tout cela, plus les avertissements de coups lourds sur les membres du groupe, pour soigner avant le coup.

Un palier ne fait qu'activer. Vous pouvez toujours activer ou désactiver chaque cadre à la main.

## Les cadres

**Alertes.** Ce qui a besoin de vous maintenant, le plus urgent d'abord : coups lourds à venir, santé basse (vous, le tank, puis les autres), effets négatifs que vous pouvez purger, membres du groupe morts, ressources à sec, un bonus sur le point de tomber, et combien sont hors de portée de vos soins. Les avertissements de coups lourds nomment l'attaque et font un compte à rebours. Ils peuvent jouer un son ; choisissez le son du jeu et cliquez sur Tester pour l'entendre. Ils ne vous disent jamais quoi faire. Bloquer, esquiver ou sortir, c'est votre choix.

**Ce que vous maintenez.** Combien de temps, pendant le combat, chaque chose que vous donnez était active : soins sur la durée, bonus pour le groupe, malus sur le boss, synergies et effets d'ensembles. Ils sont lus depuis vos barres, vos passifs de classe et votre équipement, il n'y a donc rien à configurer. Une synergie compte comme active pendant 20 secondes après chaque lancement, car chaque joueur peut prendre une synergie une fois toutes les 20 secondes.

Compteurs de soins en excès, chacun avec son propre interrupteur : Ink-Scribe's Verve (Arcaniste), Spell Power Cure, Maligalig's Maelstrom et Enlivening Overflow.

**Bonus de groupe.** Une ligne par membre du groupe, une colonne par bonus. Vert vient de vous, bleu est couvert par quelqu'un d'autre, rouge manque. Choisissez les colonnes dans Commencer ici. Cela fonctionne dans toutes les zones.

**Cor.** Avec un Cor de guerre sur la barre : s'il est prêt, et quand la Major Force de quelqu'un d'autre est déjà active. Pas de barres de Magie, de Vigueur ni d'Ultime, puisque le jeu les affiche déjà.

## Résumé de combat

Tapez `/fheal fight`. Vos 10 derniers combats : lancements par minute, relances trop tôt, soins effectués et soins en excès, ce que vous avez maintenu, les synergies que vous avez données et vos ressources.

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

- `/fheal` ouvre la fenêtre du Healer Toolset : votre rôle et vos statistiques, ce que vos barres, vos passifs de classe et votre équipement donnent, quelles parties sont actives, votre dernier combat et votre dernière carte de soigneur.
- `/fheal start` ouvre Commencer ici.
- `/fheal guide` ouvre une page sur ce que fait chaque partie.
- `/fheal settings`, `/fheal fight`, `/fheal test`, `/fheal card`, `/fheal move`.
- `/fheal skills` affiche ce que l'addon a lu de vos barres, de vos passifs de classe et de votre équipement.
- `/fheal ids` vérifie les identifiants d'effets par rapport à leurs noms anglais (avec un client de jeu en anglais).
- `/fheal help` les liste toutes.

## Bon à savoir

- Le jeu ne dit pas aux addons qui a pris vos synergies, donc le résumé compte les synergies que vous avez données, pas qui les a prises.
- Les compétences, bonus et ensembles sont lus dans la langue de votre client de jeu. Hors anglais c'est nouveau : si l'une de vos compétences manque dans Ce que vous maintenez, dites-le dans les commentaires.
- Si vous avez un addon qui fait le même travail qu'un de ces cadres, désactivez l'un des deux pour éviter les conflits.

## Langues

L'addon suit votre client de jeu : English, Deutsch, Français, Español, Русский, 日本語 et 简体中文. Ce README dans chaque langue : [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Licence

Voir [LICENSE](FurysHealerToolset/LICENSE).
