![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

[English](README.md) | [Deutsch](README.de.md) | **Français** | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Site web :** guides, vidéos et nouveautés. [toolset.furyous.me](https://toolset.furyous.me/addons/healer.html) (en anglais)

*Traduction automatique du README anglais. En cas de différence, l'original anglais fait foi. L'addon affiche ses textes dans la langue de votre client de jeu.*

**Mention IA :** Le code de cet addon a été écrit avec l'aide de l'IA, selon mes plans et mes indications. Je teste chaque version en jeu dans mes propres guildes avant sa sortie, et j'en assure la maintenance.

**Ce qui a besoin de vous, ce que vous maintenez, à qui vos bonus manquent, quelle compétence est à lancer, et comment vos combats se sont passés. Au même endroit.**

> **Test bêta.** Cet addon est encore en développement. Il a besoin de vrais retours de soigneurs pour s'affiner. Si quelque chose est faux, manque ou vous gêne, dites-le-moi dans les [commentaires](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Soigner dans ESO, c'est surveiller beaucoup de choses à la fois, et les outils pour cela sont éparpillés. Cet addon aide un soigneur à trois moments.

- **Avant le combat** : la Vérification du build montre ce que vos barres, vos passifs et votre équipement donnent au groupe, et si vous êtes prêt.
- **Pendant le combat** : quelques petits cadres que vous pouvez déplacer, pour ce qu'un soigneur surveille : ce qui a besoin de vous maintenant, ce que vous maintenez, qui a vos bonus et à qui ils manquent, et une barre de rotation qui montre laquelle de vos propres compétences est à lancer.
- **Après le combat** : vos derniers combats avec une analyse des morts et ce qu'il faut corriger, et un test de soigneur de 10 minutes avec une carte de qualification à partager.

Il est fait pour les soigneurs qui débutent, et il continue d'aider quand vous passez aux donjons et aux épreuves.

Tout est désactivé au départ. Rien ne s'affiche tant que vous ne l'activez pas, et une seule fenêtre, Battle HUD, règle chaque cadre.

**Vidéo tutoriel :** voyez comment tout fonctionne dans ma vidéo. [La regarder sur YouTube](https://youtube.com/live/a_ZwAepCIMI) (en anglais).

![L'onglet Aperçu de la fenêtre du Healer Toolset](docs/images/overview.png)

## Ce qu'il vous faut

Il vous faut ces bibliothèques gratuites. Dans Minion, cherchez chacune d'elles et installez-la.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (version 43 ou plus récente). Elle crée la page des réglages.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.30.10 ou plus récent). Elle contient ce que tous les addons Fury partagent : l'apparence, les fenêtres de réglages, Battle HUD, les cadres, la barre de rotation et le lecteur de combat.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 ou plus récente), par votan, Sharlikran et Dack. LibFury en a besoin.

Facultatif : LibGroupBroadcast, seulement si vous voulez partager vos chiffres de combat avec votre groupe. Dans Minion, cherchez LibGroupBroadcast.

L'addon est fait pour le clavier et la souris. Il n'est ni conçu ni testé pour le mode manette.

## Vos cinq premières minutes

1. Installez l'addon et les bibliothèques, puis lancez le jeu.
2. Tapez `/fheal` dans le chat et appuyez sur Entrée. La fenêtre de Healer Toolset s'ouvre. Vous pouvez aussi cliquer sur l'icône de Healer Toolset dans le Command Center. La première fois, une courte note sur le test bêta vient d'abord, puis le guide **Commencer ici** s'ouvre par-dessus. Suivez-le. Chaque étape contient les vrais interrupteurs.
3. À **Où soignez-vous ?**, choisissez **Débuts**, **Donjons** ou **Épreuves**. Vous voyez la liste des cadres adaptés, et ils s'activent quand vous dites oui.
4. Cliquez sur **Ouvrir Battle HUD**. Faites glisser chaque cadre dans l'image de votre écran là où vous le voulez, puis fermez la fenêtre.
5. À **Barre de rotation**, ouvrez **Mes compétences** et vérifiez à quoi sert chacune de vos compétences. Cliquez sur **Aperçu** pour voir la barre tourner.
6. Allez soigner quelque chose.

## Le guide Commencer ici

Commencer ici est un court guide qui contient les vrais interrupteurs de l'addon. Ce que vous réglez dans le guide est réellement réglé. Il compte 7 étapes et prend quelques minutes.

- Il s'ouvre tout seul la première fois que vous ouvrez la fenêtre du Healer Toolset.
- **Retour**, **Suivant** et **Passer** sont en bas. **Passer** termine le guide pour de bon. Le X ou Échap le ferme pour l'instant, et il reprend à la même étape la prochaine fois. Cliquez sur un point pour aller à n'importe quelle étape.
- Rien ne s'active dans votre dos. Un kit de départ vous montre sa liste et demande d'abord, et il ne désactive jamais rien.
- La première et la dernière étape ont un bouton pour la vidéo d'introduction.
- La dernière étape montre ce qui est activé et ce qui ne l'est pas.
- Vous voulez le revoir ? Cliquez sur **Commencer ici** en haut de la fenêtre, ou tapez `/fheal start`.

Les 7 étapes :

1. **Bienvenue dans Fury's Healer Toolset** : à quoi sert le toolset, et ce qu'est un cadre : un petit panneau sur votre écran qui montre une seule chose.
2. **Où soignez-vous ?** : choisissez **Débuts**, **Donjons** ou **Épreuves**. Ce choix est un kit de départ : il liste les cadres adaptés et les active quand vous dites oui. **Ouvrir Battle HUD** est ici aussi.
3. **Barre de rotation** : ce qu'est la barre de rotation, et le chemin vers **Mes compétences**, où vous la réglez.
4. **Revoir vos combats** : les interrupteurs qui gardent vos combats, pour les rouvrir plus tard.
5. **Partager avec votre groupe** : un interrupteur, **Partager mes chiffres de combat**, avec les raisons de l'utiliser. Il reste désactivé tant que vous ne cliquez pas dessus.
6. **Passez le test de soigneur** : comment le test se déroule et où sont vos cartes.
7. **C'est prêt** : ce que vous avez activé, et les boutons pour la fenêtre, la page qui explique chaque partie, et les réglages.

**Les trois kits de départ.** Chacun contient tout ce qu'il y a dans le kit précédent.

- **Débuts** : les alertes, ce que vous maintenez, ressources et cor, et vos combats gardés, avec l'analyse des morts.
- **Donjons** : plus les bonus de groupe, les debuffs ennemis, votre rythme de lancer et la Battle Box.
- **Épreuves** : plus les minuteurs d'ensembles et vos propres suivis.

Vous pouvez choisir un kit à nouveau plus tard dans Battle HUD, sous **Kit de départ**.

## La fenêtre du Healer Toolset

Tapez `/fheal`. Cela fonctionne tout de suite, sans rien activer. Six onglets. Rien n'y dit quelle compétence, quel ensemble ou quelle étoile de champion utiliser : ils montrent ce que fait votre propre build, et la manière d'y arriver vous appartient.

- **Aperçu** : votre rôle et vos statistiques, ce que donnent vos barres, vos passifs de classe et votre équipement, quelles parties sont activées, votre dernier combat et votre dernière carte de soigneur. **Ouvrir Battle HUD** est ici.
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

Un cadre est un petit panneau sur votre écran qui montre une seule chose. Chaque cadre est désactivé tant que vous ne l'activez pas. Les mêmes 15 cadres sont dans Fury's Tank, Healer et DPS Toolset, et tous fonctionnent dans chaque rôle, même si vous n'avez qu'un seul des trois.

**Battle HUD** est le seul endroit où vous les réglez. Cliquez sur **Ouvrir Battle HUD** dans l'onglet Aperçu, ou tapez `/fheal hud`.

- **À gauche**, les cadres, triés selon ce à quoi ils servent. À côté de chaque cadre se trouve une icône pour chaque rôle dont vous avez le toolset. Une icône allumée veut dire que le cadre est activé dans ce rôle. Cliquez dessus pour l'y activer ou l'y désactiver.
- **Au milieu**, une petite image de votre écran avec les cadres activés. Faites glisser un cadre dans l'image et il bouge sur votre écran.
- **À droite**, la fiche du cadre cliqué : les lignes qu'il peut montrer, chacune avec les mêmes icônes de rôle, sa taille, et **Plus d'options** pour les sons, les couleurs et le moment où il s'affiche.
- **En haut** : **Kit de départ** active les cadres adaptés à l'endroit où vous jouez, après vous avoir montré la liste. **Règles pour toutes les boîtes** fixe une fois, pour tous les cadres, quand ils s'affichent et à quoi ils ressemblent. **Chercher une boîte ou une ligne** prend un mot, comme cor ou provocation.

**Vous dit quoi faire maintenant.** Regardez ceux-ci pendant le combat.

- **Alertes** : de courtes lignes qui apparaissent quand quelque chose a besoin de vous et disparaissent toutes seules : vie basse, un membre du groupe mort, un bonus sur le point de tomber, un effet absent, ultime prête, ressources presque vides, potion prête, coups lourds sur vous ou votre groupe, une cible que personne n'a provoquée, votre provocation qui expire, quelque chose à purifier, qui est hors de portée de vos soins, votre coup de grâce, une fenêtre de burst, et un boss qui a perdu Brèche majeure. Une alerte peut vous parvenir de trois façons, et chaque façon est un cadre à part : la liste **Alertes**, l'**Alerte de combat** et l'**Alerte de cible**.
- **Alerte de combat** : un grand mot au milieu de l'écran : les conseils de combat du jeu (bloquer, esquiver, interrompre, se libérer) ou n'importe laquelle des alertes. Les conseils ont besoin du réglage du jeu : Réglages > Combat > **Aide au combat** sur **Toujours**.
- **Alerte de cible** : une icône près du réticule tant qu'une des alertes choisies est vraie. Pour un tank, c'est un ennemi que personne n'a provoqué. Un ennemi provoqué par un autre tank n'affiche rien.
- **Barre de rotation** : vos propres compétences sur une barre qui glisse avec le temps : ce que vous avez lancé, ce qui est à lancer maintenant avec sa touche, et ce qui vient ensuite. Elle a sa propre section plus bas.
- **Qui n'a pas vos bonus** : une ligne pour chaque bonus que vous donnez au groupe, avec les noms des membres du groupe qui ne l'ont pas en ce moment. Il lit vos compétences, vos ultimes, vos ensembles et vos passifs de classe, il n'y a donc rien à régler. Un bonus venant de quelqu'un d'autre compte aussi : ce joueur l'a. Il ne s'affiche qu'en groupe, pour les joueurs vivants à portée de vos soins. **Seulement les bonus qui manquent à quelqu'un** masque un bonus tant que tout le monde l'a.

**Minuteurs à surveiller.** Ce qui est actif et ce qui a expiré.

- **Ce que vous maintenez** : une ligne pour tout ce qui dure sur vos barres, avec les secondes restantes. Soins sur la durée, bonus de groupe, malus sur le boss, effets d'ensemble, les synergies que vous donnez et celles que vous prenez, et quatre suivis de surplus de soins (Ink-Scribe's Verve, Spell Power Cure, Maligalig's Maelstrom, Enlivening Overflow).
- **Malus sur les ennemis** : le boss et votre cible actuelle, avec les secondes restantes de chaque malus Major et Minor et des vôtres. Un « tombé » rouge est un de vos malus qui n'est pas dessus. Le jeu cache certains effets posés par d'autres joueurs, donc quelques lignes peuvent ne montrer que les vôtres.
- **Bonus de groupe** : une ligne par membre du groupe, une colonne par bonus. Un chiffre vert vient de vous, bleu de quelqu'un d'autre, un x rouge manque, un - gris est hors de portée de vos soins. **Seulement ceux à qui il manque quelque chose** masque tous ceux qui sont couverts.
- **Minuteurs d'ensemble** : une ligne pour chaque ensemble porté dont le bonus a un temps de recharge : prêt, ou les secondes avant qu'il puisse se déclencher à nouveau. Hors du jeu en anglais, le temps de recharge ne peut pas être lu ; la ligne montre alors depuis combien de temps l'ensemble s'est déclenché.
- **Liste des provocations** : une ligne par ennemi avec le temps restant de sa provocation, le compteur de provocations et l'immunité. Elle clignote en rouge quand votre provocation est perdue et en orange quand elle n'a pas pris. Elle peut aussi clignoter en bleu quand un autre tank a pris l'ennemi, montrer les provocations des autres tanks, combien d'ennemis une provocation de zone prendrait maintenant, et jouer un son quand il reste 5 secondes à une provocation.
- **Vos suivis** : les effets choisis dans l'onglet Suivis, avec les secondes restantes.

**Vos chiffres.** Pour un coup d'œil rapide, pendant le combat et après.

- **Battle Box** : vos chiffres pour le combat en cours. Pour un tank : durée du combat, temps de provocation et de blocage, dégâts subis, plus gros coup, soins reçus, boucliers, coups bloqués, blocages manqués, votre moyenne de vie, de vigueur et de magie, **Avec la base seule** (les dégâts avec seulement vos résistances), et Brèche, Vulnérabilité mineure et Déséquilibre sur votre cible. Pour un soigneur : soins par seconde, les mêmes avec le sursoin, la part de sursoin et les morts du groupe. Pour un DPS : DPS, DPS sur boss, la part de vos dégâts allée aux boss, les coups critiques et votre plus gros coup.
- **Compteur** : vos propres chiffres à l'instant. Pour un tank : vos résistances face au plafond, la vie maximale, la résistance critique, l'atténuation et le coût du blocage, la part d'un coup que vous arrêtez et ce que devient un coup de 100 000. Pour un DPS : la pénétration, aussi face à l'armure de votre cible, la chance de critique, les dégâts critiques face au plafond, et les dégâts d'arme ou de sort. Pour un soigneur : soins prodigués, soins critiques et soins reçus. La régénération et les coûts d'une roulade et d'une libération sont là pour tout le monde. Vert : au plafond ; jaune et rouge : points gaspillés.
- **Ressources et cor** : votre vie, votre magie, votre vigueur et votre ultime, le temps qu'il reste avant que votre ultime soit prête, quand vous pouvez boire votre potion, si votre Cor de guerre est prêt, et Force majeure sur vous.
- **Rythme** : compétences par minute, combien avaient une attaque légère avant elles, et la part du temps passée à lancer, chacune avec son objectif. Un coup de bouclier ne compte pas comme une attaque légère ou lourde. Il peut aussi s'afficher dans la Battle Box plutôt que dans un cadre à part.

**Choisissez ce qu'un cadre montre.** Sur la fiche d'un cadre, chaque ligne a une icône pour chaque rôle. Les lignes faites pour votre rôle viennent d'abord, puis celles des autres rôles. Ainsi un soigneur qui fait aussi des dégâts peut mettre le DPS dans la Battle Box, et un DPS qui tient des adds peut avoir la liste des provocations.

**Quand un cadre s'affiche.** **Règles pour toutes les boîtes** propose les mêmes choix pour tous : **Seulement en combat**, **Suivre mon rôle de groupe**, et **Après un combat** : masquer tout de suite, rester 1 à 10 minutes, ou rester jusqu'à ce que vous le fermiez avec le petit X au-dessus (ou `/fheal close`). Un cadre qui doit faire autrement a ses propres interrupteurs sous **Plus d'options**.

**Déplacer et redimensionner.** Faites glisser un cadre dans l'image de Battle HUD. Ou cliquez sur **Déplacer mes cadres** (ou tapez `/fheal move`), faites glisser un cadre sur le vrai écran, et tirez son coin pour changer sa taille. Cliquez sur **Terminé** ou appuyez sur Échap. **Réinit. positions** les remet tous en place.

**Contour à la couleur de votre rôle.** Une lueur douce autour de vos cadres : bleu pour Tank, vert pour Soigneur, rouge pour DPS. Vous pouvez changer chaque couleur. Il est désactivé jusqu'à ce que vous l'activiez.

## La barre de rotation

La barre de rotation est une aide à la rotation. Elle montre vos propres compétences sur une barre qui glisse avec le temps : ce que vous venez de lancer, ce qui est à lancer maintenant avec sa touche, et ce qui vient ensuite. Vous lui dites une fois, dans **Mes compétences**, à quoi sert chaque compétence, et elle déduit l'ordre de vos minuteurs.

Elle ne choisit jamais une compétence ou un ensemble à votre place. Elle travaille avec ce qui est sur vos barres, dans chaque rôle.

**Ce que vous voyez**

- Une ligne représente l'instant présent. À gauche de la ligne, ce que vous avez lancé. Sur la ligne, la compétence à lancer, avec sa touche dessus. À droite de la ligne, ce qui vient ensuite.
- **CHANGER** est une tuile à part : changez de barre, puis appuyez sur la compétence qui suit.
- **Une petite souris** sur le bord avant d'une compétence est la marque de l'attaque légère. Quand elle atteint la ligne : attaque légère, puis la touche de la compétence. Un **X** dans le passé marque une compétence qui n'avait pas d'attaque légère avant elle.
- **ATTAQUE** apparaît quand vous avez trop peu de magie ou de vigueur pour une compétence.
- Un bouclier couvre ce qui vient ensuite tant que l'ennemi ne peut pas être blessé. Vos minuteurs continuent, et aucun temps ne compte comme perdu.
- Vous pouvez ajouter les mots (la touche et le nom de la prochaine compétence), un fin compte à rebours sous la barre, un son avant chaque compétence, la synergie qui vous est proposée, et votre potion quand vous pouvez la boire.

**La régler**

1. Tapez `/fheal hud` pour ouvrir Battle HUD. Cliquez sur **Barre de rotation**, puis sur l'icône de votre rôle. La barre est activée.
2. Cliquez sur **Mes compétences** sur sa fiche, ou tapez `/fheal rotation`. Chaque compétence de vos barres est listée avec un rôle. La première estimation vient du texte même de la compétence, la plupart sont donc déjà justes.
3. Vérifiez les rôles, et changez ceux qui sont faux avec la liste déroulante. Les rôles sont listés plus bas.
4. Cliquez sur **Aperçu**, puis fermez la fenêtre. La barre joue un combat inventé d'une minute avec vos compétences et vos réglages, pour que vous voyiez ce qu'elle demandera avant de l'essayer.
5. Placez la barre avec **Déplacer mes cadres**. Pendant que vous la déplacez, tirez son bord gauche ou droit pour montrer plus ou moins de secondes.
6. Allez à un mannequin d'entraînement et suivez-la : attaque légère quand la souris atteint la ligne, puis la touche sur la compétence.

**Les rôles des compétences**

- **DoT à maintenir** : montré une seconde avant qu'il n'expire.
- **Buff ou debuff** : maintenu comme un DoT, sur vous ou sur l'ennemi.
- **Compétence répétée** : comble les trous. Celle du haut est utilisée.
- **Coup de grâce** : dès que la phase d'exécution commence, seule celle-ci est montrée. Vous fixez la vie à laquelle elle commence, ou vous laissez faire le texte de la compétence.
- **Gain de charges** et **Dépense de charges** : le gain revient jusqu'à ce que vous ayez assez de charges, la dépense quand vous les avez.
- **Ultime** : dès qu'elle est prête, à un nombre de points d'ultime que vous fixez, ou pas montrée.
- **Soin si vie basse** : passe avant tout quand votre vie est sous la part que vous fixez.
- **Regain de ressources** : passe en premier quand votre magie ou votre vigueur est basse. Seul un soin passe avant.
- **À activer** : apparaît tant qu'elle est éteinte.
- **Ne jamais proposer** : pas sur la barre. Sa touche fonctionne toujours.

**Plus dans Mes compétences**

- **Par groupe** montre une case pour chaque rôle. Faites glisser une compétence vers une autre case, ou devant une autre compétence.
- **Mon ouverture** : les premières compétences d'un combat, dans votre ordre, une fois. Ensuite la barre continue avec ce qui est à lancer.
- **Trier par mes dégâts** range les compétences de même rôle selon vos propres dégâts par lancer, d'après les combats que vous avez gardés.
- Une compétence dont le jeu donne un mauvais minuteur peut recevoir vos propres secondes.
- **Garder ma configuration pour** : tous vos personnages, ce personnage, ou les compétences actuellement sur vos barres, si vous utilisez une compétence de deux façons.
- Quand vous changez de compétences, une petite fenêtre nomme les nouvelles et le rôle qu'elles ont reçu pour l'instant.

**Options à connaître** (Battle HUD > Barre de rotation > Plus d'options)

- **Appuyer en avance (ms)** : la barre amène une compétence sur la ligne un peu avant que vous puissiez la lancer. Le jeu retient un appui un peu en avance et lance la compétence dès que c'est possible, de sorte qu'aucun temps n'est perdu entre deux compétences. Une attaque légère pressée plus d'environ 0,1 seconde trop tôt se perd, donc 50 convient quand vous faites une attaque légère avant chaque compétence.
- **Relancer avant de changer** : avant de demander un changement de barre, la barre montre d'abord une compétence à minuteur de votre barre actuelle qui expire bientôt. Vous changez moins souvent.
- **Si plusieurs sont à lancer** : le moins de temps restant, les DoT d'abord, ou les buffs et debuffs d'abord.
- **Montrer les buffs avant le combat** : hors combat, la barre montre les buffs qui ne sont pas actifs.
- **Masquer contre des joueurs** : pas de barre en Cyrodiil, dans la Cité impériale et sur les champs de bataille.
- **Bloquer des touches** : trois interrupteurs, tous désactivés au départ. Ils ignorent un de vos appuis : une touche de compétence tant que votre attaque légère n'est pas partie, une compétence au sol que vous venez de poser, ou une compétence dont ce n'est pas le tour. Deux appuis rapides lancent quand même la compétence, sauf pour la compétence au sol. Ils n'agissent qu'en combat, tant que la barre est visible, et jamais contre des joueurs. Les attaques, le blocage, l'esquive, le changement de barre, les synergies, les potions, votre ultime et votre soin fonctionnent toujours.

**Bien s'en servir**

- Apprenez d'abord la barre et laissez **Bloquer des touches** désactivé. Activez un interrupteur plus tard si vous refaites toujours la même erreur.
- Ne regardez que deux choses : la souris (attaque légère maintenant) et la touche sur la ligne (appuyez dessus ensuite). Le reste de la barre est là pour voir plus loin.
- Ne courez pas après la barre dans un vrai combat. Elle connaît vos minuteurs, pas le boss. Quand vous devez bouger, bloquer ou esquiver, faites-le, et la barre reprend là où vous en êtes.
- Entraînez-vous sur un mannequin jusqu'à ce que vos mains connaissent l'ordre, puis emmenez-la en donjon.
- Un X à gauche de la ligne est une attaque légère perdue. Beaucoup à la suite veulent dire que vous appuyez sur la compétence avant que l'attaque légère soit partie.
- Elle aide le plus pendant que vous apprenez une rotation, et sur un build que vous ne jouez pas tous les jours.

## Combats

Cliquez sur l'onglet **Combats**, ou tapez `/fheal fights`. Activez d'abord **Garder les combats** (réglages de Healer Toolset > Combats, ou l'étape Combats de Commencer ici). Vos 10 derniers combats, et jusqu'à 50 de plus que vous marquez avec **Garder**. Un combat se présente dans le même ordre que dans Tank et DPS Toolset : Quoi corriger, Vos chiffres, Ce que vous avez maintenu, le graphique, Morts, Ressources, Vos compétences, puis les parties propres au soigneur. Les lignes ont des colonnes ; pointez une ligne pour la phrase complète. Pour la durée pendant laquelle quelque chose était actif, vert veut dire 90 % du temps ou plus, jaune à partir de 70 %, rouge en dessous. **Nom** donne un nom à un combat, **Publier** met un court résumé dans votre zone de chat, **Supprimer** l'enlève. Ce qu'un combat montre : lancers par minute, relances trop tôt, soins prodigués et sursoin, soins bruts par seconde (sursoin compris), temps actif, creux sous la moitié de votre moyenne, combien de compétences avaient une attaque légère avant elles, temps sur votre barre secondaire, soins par compétence avec le plus long trou de chacune, ce que vos boucliers ont absorbé et qui chaque bouclier a manqué le plus, vos bonus de groupe sur chaque joueur pendant le boss, ce que vous avez maintenu, les synergies que vous avez données, et vos ressources (minimum, temps à sec, temps pleines). Chaque chiffre dépend du combat : aucun n'est une note de passage.

**Plus de faits (pour information)** : un interrupteur par ligne, pour qui les veut : part des soins instantanés, quand chacun de vos effets est apparu après le pull, Déséquilibre sur l'ennemi, vos enchantements d'arme sur l'ennemi, cumuls de vos malus cumulables, l'armure retirée à l'ennemi par les malus et enchantements du groupe (un ennemi d'instance a 18 200), joueurs atteints par lancement de vos bonus de groupe, votre Magie quand la santé du groupe a chuté vite, ultime gagné et lancé, les effets de soins effectués sur vous lors de vos plus gros soins, et (dans Vérification du build) le chiffre de votre Pierre de Mundus avec vos pièces Divines. Rien de tout cela n'est noté ni compté dans le test de soigneur.

**Journal de rencontre dans les donjons et épreuves** active le journal de rencontre du jeu quand vous entrez dans un donjon de groupe ou une épreuve, et le coupe quand vous partez, pour ceux qui envoient leurs journaux.

La revue des morts montre, pour chaque mort, les 5 dernières secondes de santé de ce joueur et vos soins sur lui, et s'il était à portée de vos soins.

Les soins effectués sont affichés pour comparer vos propres combats. Ils ne sont jamais notés.

**Votre groupe** montre les totaux des joueurs qui partagent leurs chiffres de combat, à côté des vôtres.

**Parties d'un combat** active ou désactive chaque partie, et ajoute les parties des autres rôles quand leur toolset est installé. Autres interrupteurs : **Combats de boss seulement**, le combat le plus court à garder, **Ouvrir le combat quand il se termine**, et **Seulement si mon rôle de groupe est Soigneur**.

Les combats et les cartes retiennent aussi le build chargé dans Fury's Armory Toolset, affiché comme **Build Armory Toolset : <nom>**.

## Le test de soigneur

Un test de 10 minutes sur un mannequin dans votre maison. Target Centurion, Robust Refabricated est celui fait pour ça : un mannequin de donjon vétéran sans bonus. Les niveaux sont comptés comme la carte de qualification du Tank Toolset.

Cliquez sur l'onglet **Test**, ou tapez `/fheal test`. Vous devez être dans une maison, seul (pas de groupe, pas de compagnon sorti), avec le journal de rencontre activé. Cliquez sur **Lancer le test** : le chrono démarre quand votre combat contre le mannequin commence.

- **Basique** : lancements réguliers (40 ou plus par minute, 50 à 60 est l'objectif), jamais complètement à sec, et un soin sur la durée actif 80 % du temps.
- **Avancé** : Basique, et 3 de vos bonus, malus, synergies ou effets d'ensembles actifs 50 % ou plus du temps où ils pouvaient l'être.
- **Expert** : Basique, et 5 d'entre eux à 80 % ou plus.

**Arrêté trop tôt ?** Cliquez sur **Arrêter le test**, ou échouez, et l'onglet Test montre vos résultats jusque-là et le niveau qu'ils donneraient. Un test terminé trop tôt ne donne pas de carte.

Si vous réussissez, vous obtenez une carte de qualification de soigneur : une carte dessinée avec le blason et votre niveau, trois grands chiffres (lancers par minute, votre soin sur la durée, ressource la plus basse), ce que vous avez maintenu avec une barre pour chacun, l'échelle des niveaux et un code de vérification. Elle est faite pour une capture d'écran. Toute personne ayant l'addon peut vérifier le code (`/fheal verify CODE @account`), et il y a un bouton **Copier pour Discord**.

Seuls les bonus qui atteignent le groupe comptent. Un bonus que vous êtes seul à recevoir ne compte pas.

Vos 10 cartes les plus récentes sont gardées sous **Mes cartes**. Le code repère une carte modifiée. La vraie preuve est le journal de rencontre de ce combat.

**Page 2 et Garder.** **Page 2** sur une carte montre chaque ligne avec sa coche, les soins, les relances trop tôt et ce qu'il faut travailler, puis tout ce que le combat du test a enregistré : lancers, morts, ce que vous avez maintenu, chaque compétence, chaque membre du groupe et les ressources. Les cartes obtenues avant 2026.12.21.13 n'ont pas de page 2. **Garder** conserve une carte : jusqu'à 5 cartes gardées restent en plus des 10 plus récentes. Une carte montre aussi le build d'Armory Toolset avec lequel elle a été obtenue.

**Vos cartes dans chaque rôle.** Si une autre toolset de rôle de Fury est installée, l'onglet Test liste la carte la plus récente de chaque rôle avec son niveau, sa date et sa commande de vérification.

## Partager avec votre groupe

**Partager mes chiffres de combat** est un seul interrupteur pour tous vos toolsets de rôle. Quand il est activé, les joueurs de votre groupe qui partagent aussi voient vos totaux d'un combat, et vous voyez les leurs, dans l'onglet Combats sous **Votre groupe**.

- Envoyé toutes les 5 secondes en combat et une fois à la fin : pour un tank, les dégâts subis et la durée des provocations ; pour un soigneur, les soins, les boucliers et le sursoin ; pour un DPS, les dégâts et les dégâts sur les boss.
- Seuls des totaux sont envoyés, et personne n'est classé. Rien n'est envoyé tant qu'il est désactivé. Il est désactivé tant que vous ne l'activez pas.
- Après un wipe, le groupe peut regarder ce qui manquait au lieu de deviner. Chaque joueur qui partage remplit une ligne de plus, pour tout le monde.
- Il faut la bibliothèque gratuite LibGroupBroadcast. Dans Minion, cherchez LibGroupBroadcast.
- Avec LibGroupCombatStats, vous voyez aussi les soins et les dégâts que des joueurs partagent depuis d'autres addons. Dans Minion, cherchez LibGroupCombatStats.

## Pareil dans chaque rôle

Fury's Tank, Healer et DPS Toolset ont la même fenêtre, les mêmes onglets, les mêmes cadres, la même barre de rotation, la même carte de qualification, les mêmes noms et les mêmes cinq touches, pour que vous sachiez où regarder quoi que vous jouiez.

- **Un seul Battle HUD** pour chaque rôle dont vous avez le toolset. Les icônes de rôle à côté de chaque cadre et de chaque ligne l'activent ou le désactivent dans ce rôle, et **Vue** choisit le rôle dont vous voyez l'écran.
- **Une seule règle de couleur** pour la durée pendant laquelle quelque chose était actif, sur chaque page : vert à partir de 90 % du temps, jaune à partir de 70 %, rouge en dessous.
- **Une seule carte** : la carte de qualification dessinée avec votre niveau, trois grands chiffres, l'échelle des niveaux et le code de vérification. **Page 2** contient les détails. Un test qui se termine tôt montre vos résultats jusque-là.
- Un combat se présente dans le même ordre dans chaque onglet Combats : Quoi corriger, Vos chiffres, Ce que vous avez maintenu, le graphique, puis les parties de ce rôle.

Si deux ou trois d'entre eux sont installés :

- Chaque toolset n'affiche ses cadres que lorsque vous jouez son rôle. **Suivre mon rôle de groupe** permet de désactiver cela.
- Une rangée d'onglets de rôle (Tank, Soigneur, DPS) se place au-dessus de la fenêtre et passe de l'un à l'autre.
- `/frole` ouvre le toolset du rôle que vous avez choisi. Les autres mots marchent aussi : `/frole fights`, `/frole setup`, etc.
- **Tous les toolsets de rôle** est la première case de la page des réglages. Elle montre en un seul endroit ce qui est activé dans chacun d'eux.
- **Mêmes positions dans ces rôles** : un cadre a la même place et la même taille dans les rôles cochés. Déplacez-en un et il se déplace aussi dans les autres.
- Chaque onglet **Combats** montre aussi ce que les autres ont enregistré sur le même combat. Avec **Parties d'un combat**, vous pouvez ajouter aux vôtres les parties des autres rôles, comme les feuilles DPS pour un soigneur.
- Les suivis peuvent être copiés depuis un autre rôle. Les cartes obtenues dans plusieurs rôles partagent un même code de vérification.

## Commandes et touches

- `/fheal` ouvre la fenêtre de Healer Toolset.
- `/fheal start` ouvre Commencer ici.
- `/fheal hud` ouvre Battle HUD : chaque cadre, pour chaque rôle.
- `/fheal rotation` ouvre Mes compétences, le réglage de la barre de rotation.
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
- `/fheal settings` ouvre la fenêtre de réglages : une courte ligne par fonction. Les cadres de votre écran se règlent dans Battle HUD. Les réglages ont aussi **Thème** (l'apparence de Fury ou celle du jeu) et **Messages du chat**.

**Personnages.** Les réglages du Healer Toolset ont un cadre **Personnages** : Tous les personnages ou Ce personnage uniquement, plus Copier vers tous les personnages. Les cartes de soigneur restent partagées par tous vos personnages.

## Facultatif : Fury's Command Center

Avec [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) installé, le Healer Toolset y reçoit une icône qui ouvre sa fenêtre, et une tuile **Avant le pull** : nourriture ou boisson, Mundus, et emplacements vides de compétences et de champion, seulement quand vous êtes en file d'attente ou groupé dans un donjon ou une épreuve.

## Données enregistrées

`SavedVariables\FurysHealerToolset_SV.lua`. Rien ne quitte votre PC, sauf si vous activez **Partager mes chiffres de combat** : les totaux de vos combats vont alors aux joueurs de votre groupe.

## Sources

Idées et faits tirés de, de A à Z : Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook et [Healer's Haven](https://discord.com/channels/694302562211463289), une communauté de soigneurs dont les guides donnent la référence pour enseigner le soin. Tout ici est écrit avec nos propres mots et vérifié dans le jeu.

## Langues

L'addon suit votre client de jeu : English, Deutsch, Français, Español, Русский, 日本語 et 简体中文. Ce README dans chaque langue : [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Licence

Voir [LICENSE](FurysHealerToolset/LICENSE).

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
