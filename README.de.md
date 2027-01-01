![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

[English](README.md) | **Deutsch** | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Website:** Anleitungen, Videos und Neuigkeiten. [toolset.furyous.me](https://toolset.furyous.me/addons/healer.html) (Englisch)

*Maschinelle Übersetzung des englischen README. Bei Abweichungen gilt das englische Original. Das Addon zeigt seine Texte in der Sprache deines Spielclients.*

**KI-Hinweis:** Der Code dieses Addons wurde mit Hilfe von KI geschrieben, nach meinen Entwürfen und Vorgaben. Ich teste jede Version im Spiel in meinen eigenen Gilden, bevor sie erscheint, und ich pflege das Addon.

**Was dich braucht, was du aktiv hältst, wem deine Buffs fehlen, welche Fähigkeit dran ist und wie deine Kämpfe liefen. An einem Ort.**

> **Betatest.** Dieses Addon ist noch in Entwicklung. Es braucht echte Rückmeldungen von Heilern, um ausgereift zu werden. Wenn etwas falsch ist, fehlt oder dich stört, schreib es mir bitte in die [Kommentare](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Heilen in ESO heißt, vieles gleichzeitig im Blick zu haben, und die Werkzeuge dafür sind über viele Orte verstreut. Dieses Addon hilft einem Heiler in drei Momenten.

- **Vor dem Kampf**: Der Aufbau-Check zeigt, was deine Leisten, Passiven und Ausrüstung der Gruppe geben, und ob du bereit bist.
- **Im Kampf**: ein paar kleine Boxen, die du verschieben kannst, für das, worauf ein Heiler achtet: was dich jetzt braucht, was du aktiv hältst, wer deine Buffs hat und wem sie fehlen, und eine Rotationsleiste, die zeigt, welche deiner eigenen Fähigkeiten dran ist.
- **Nach dem Kampf**: deine letzten Kämpfe mit einer Todesanalyse und dem, was zu verbessern ist, und ein 10-Minuten-Heilertest mit einer Qualifikationskarte, die du teilen kannst.

Es ist für Heiler gemacht, die gerade anfangen, und hilft weiter, wenn du in Verliese und Prüfungen hineinwächst.

Alles ist am Anfang ausgeschaltet. Nichts erscheint, bis du es einschaltest, und ein einziges Fenster, Battle HUD, richtet jede Box ein.

**Video-Anleitung:** Sieh in meinem Video, wie alles funktioniert. [Auf YouTube ansehen](https://youtube.com/live/a_ZwAepCIMI) (Englisch).

![Der Reiter Übersicht im Healer-Toolset-Fenster](docs/images/overview.png)

## Was du brauchst

Du brauchst diese kostenlosen Bibliotheken. Suche in Minion nach jeder einzelnen und installiere sie.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (Version 43 oder neuer). Sie erstellt die Einstellungsseite.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.30.10 oder neuer). Sie enthält, was alle Fury-Addons teilen: das Aussehen, die Einstellungsfenster, Battle HUD, die Boxen, die Rotationsleiste und den Kampfleser.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 oder neuer), von votan, Sharlikran und Dack. LibFury braucht sie.

Optional: LibGroupBroadcast, nur wenn du deine Kampfzahlen mit deiner Gruppe teilen willst. Suche in Minion nach LibGroupBroadcast.

Das Addon ist für Tastatur und Maus gemacht. Für den Gamepad-Modus ist es weder gebaut noch getestet.

## Deine ersten fünf Minuten

1. Installiere das Addon und die Bibliotheken, dann starte das Spiel.
2. Tippe `/fheal` in den Chat und drücke Enter. Das Healer Toolset-Fenster öffnet sich. Du kannst auch auf das Healer Toolset-Symbol im Command Center klicken. Beim ersten Mal kommt zuerst ein kurzer Hinweis zum Beta-Test, dann öffnet sich darüber die Anleitung **Hier starten**. Folge ihr. Jeder Schritt enthält die echten Schalter.
3. Wähle bei **Wo heilst du?** **Einstieg**, **Verliese** oder **Prüfungen**. Du siehst die Liste der passenden Boxen, und sie gehen an, wenn du Ja sagst.
4. Klicke auf **Battle HUD öffnen**. Ziehe jede Box im Bild deines Bildschirms dorthin, wo du sie haben willst, und schließe das Fenster.
5. Öffne bei **Rotationsleiste** **Meine Fähigkeiten** und prüfe, wofür jede deiner Fähigkeiten da ist. Klicke auf **Vorschau**, um die Leiste laufen zu sehen.
6. Geh etwas heilen.

## Die Anleitung Hier starten

Hier starten ist eine kurze Anleitung mit den echten Schaltern des Addons. Was du in der Anleitung einstellst, ist wirklich eingestellt. Sie hat 7 Schritte und dauert ein paar Minuten.

- Sie öffnet sich von selbst, wenn du das Healer-Toolset-Fenster zum ersten Mal öffnest.
- **Zurück**, **Weiter** und **Überspringen** stehen unten. **Überspringen** beendet die Anleitung endgültig. Das X oder Esc schließt sie für jetzt, und beim nächsten Mal geht sie beim selben Schritt weiter. Klicke auf einen Punkt, um zu einem beliebigen Schritt zu springen.
- Nichts geht hinter deinem Rücken an. Ein Startpaket zeigt dir seine Liste und fragt zuerst, und es schaltet nie etwas aus.
- Der erste und der letzte Schritt haben einen Knopf für das Einführungsvideo.
- Der letzte Schritt zeigt, was an und was aus ist.
- Noch einmal? Klicke oben im Fenster auf **Hier starten** oder tippe `/fheal start`.

Die 7 Schritte:

1. **Willkommen beim Fury's Healer Toolset**: wofür das Toolset da ist, und was eine Box ist: ein kleines Feld auf deinem Bildschirm, das eine Sache zeigt.
2. **Wo heilst du?**: Wähle **Einstieg**, **Verliese** oder **Prüfungen**. Die Wahl ist ein Startpaket: Es listet die passenden Boxen auf und schaltet sie ein, wenn du Ja sagst. **Battle HUD öffnen** ist auch hier.
3. **Rotationsleiste**: was die Rotationsleiste ist, und der Weg zu **Meine Fähigkeiten**, wo du sie einrichtest.
4. **Auf deine Kämpfe zurückblicken**: die Schalter, die deine Kämpfe behalten, damit du sie später öffnen kannst.
5. **Mit deiner Gruppe teilen**: ein Schalter, **Meine Kampfzahlen teilen**, mit den Gründen dafür. Er bleibt aus, bis du ihn anklickst.
6. **Mach den Heilertest**: wie der Test abläuft und wo deine Karten sind.
7. **Alles bereit**: was du eingeschaltet hast, und die Knöpfe für das Fenster, die Seite dazu, was jeder Teil macht, und die Einstellungen.

**Die drei Startpakete.** Jedes enthält alles aus dem Paket davor.

- **Einstieg**: Alarme, was du aktiv hältst, Ressourcen und Horn, und deine Kämpfe werden behalten, mit der Todesanalyse.
- **Verliese**: dazu Gruppenbuffs, Gegner-Debuffs, dein Wirk-Rhythmus und die Battle Box.
- **Prüfungen**: dazu Set-Timer und deine eigenen Tracker.

Du kannst später in Battle HUD unter **Startpaket** wieder ein Paket wählen.

## Das Healer-Toolset-Fenster

Gib `/fheal` ein. Das funktioniert sofort, auch wenn nichts eingeschaltet ist. Sechs Reiter. Nichts darin sagt dir, welche Fertigkeit, welches Set oder welchen Championstern du nehmen sollst: Sie zeigen, was dein eigener Aufbau tut, und wie du dorthin kommst, entscheidest du.

- **Übersicht**: deine Rolle und Werte, was deine Leisten, Klassenpassiven und Ausrüstung geben, welche Teile an sind, dein letzter Kampf und deine letzte Heilerkarte. **Battle HUD öffnen** ist hier.
- **Aufbau-Check**: die Arten von Heilung auf deinen Leisten (sofort, über Zeit, am Boden, Schadensschild, mehrere Spieler, ein Ziel), was dein Aufbau der Gruppe gibt, die Verbesserungen in deiner Box Gruppen-Verbesserungen, die nichts von dir gibt, deine Werte, was deine ausgerüsteten Championsterne für die Heilungen auf deinen Leisten tun (geprüft und gezeigt, nie empfohlen, wie im Tank Toolset), ob du bereit bist (Essen, Mundus, Ausrüstung, Waffenladung, leere Plätze, nicht ausgegebene Punkte), und Setboni oder Effekte, die nur von einer Leiste aus wirken. **Nachschlagen** (englisches Spiel): Klicke auf eine ausgerüstete Fertigkeit oder ein getragenes Set, um die Seite dazu auf ESO-Skillbook oder ESO-Sets zu öffnen, nachdem das Spiel gefragt hat. **Als Text kopieren**, um andere um Rat zu fragen.
- **Deine Ausrüstung** (im Aufbau-Check), nur allgemein: wie viele Teile noch auf Gold aufgewertet werden können, unter deiner Stufe liegen oder keine Verzauberung oder keine Eigenschaft haben. Ein Set wird nie genannt.
- **Kämpfe**: deine behaltenen Kämpfe, aus einer Liste gewählt. Oben ein **Heilungsdiagramm**: ein Balken pro 5 Sekunden roher Heilung, Einbrüche unter die Hälfte deines Durchschnitts in Gold, Tode als rote Linien. Zeige auf einen Balken, um seine Zeit und die Fertigkeit mit der meisten Heilung zu sehen.
- **Test**: der Heilertest: was er braucht, die Stufen, dein letztes Ergebnis, **Test starten** und **Meine Karten**.
- **Tracker**: deine eigenen Tracker, gewählt aus den Effekten, die das Spiel in deinem letzten Kampf gezeigt hat: auf dir, auf der Gruppe oder auf dem Gegner. Keine IDs zum Eintippen. Hake einen Effekt an, um ihn zu verfolgen (bis zu 12); jeder Tracker kann nur erscheinen, wenn der Effekt fehlt, nur deine eigenen zählen, einen Ton abspielen, wenn der Effekt ausläuft, oder nur im Kampf erscheinen. Jeder Tracker kann auch einen **Auslöser** haben, eine Fertigkeit auf deinen Leisten oder einen Effekt von dir aus deinem letzten Kampf (für passive Fähigkeiten), mit eigenen Restsekunden. Sie erscheinen in der Box **Deine Tracker** (Restsekunden, golden unter 3 Sekunden, ein rotes x, wenn der Effekt fehlt, und wie viele Gruppenmitglieder einen Gruppeneffekt haben), und der Reiter Kämpfe listet auf, wie lange jeder aktiv war.
- **Lernen**: worin sich Heiler-Anleitungen einig sind (die Ergebnisse, jeweils mit der Stelle, an der das Addon sie zeigt), der Weg von Einstieg bis Prüfungen und kurze Warum-Karten hinter den Zahlen.

**Hier starten** und das Zahnrad für die Einstellungen sind oben im Fenster.

![Der Reiter Aufbau-Check](docs/images/setup-check.png)

![Der Reiter Lernen](docs/images/learn.png)

**Ausrüstung vergleichen** im Reiter Aufbau-Check speichert deine Werte und zeigt dann, was nach einem Ausrüstungswechsel gestiegen oder gesunken ist.

## Die Boxen

Eine Box ist ein kleines Feld auf deinem Bildschirm, das eine Sache zeigt. Jede Box ist aus, bis du sie einschaltest. Dieselben 15 Boxen gibt es in Fury's Tank, Healer und DPS Toolset, und alle funktionieren in jeder Rolle, auch wenn du nur eines der drei hast.

**Battle HUD** ist der eine Ort, an dem du sie einrichtest. Klicke im Reiter Übersicht auf **Battle HUD öffnen** oder tippe `/fheal hud`.

- **Links** die Boxen, sortiert nach dem, wofür sie da sind. Neben jeder Box steht ein Symbol für jede Rolle, für die du ein Toolset hast. Ein leuchtendes Symbol heißt, die Box ist in dieser Rolle an. Klicke darauf, um die Box dort ein- oder auszuschalten.
- **In der Mitte** ein kleines Bild deines Bildschirms mit den Boxen, die an sind. Ziehe eine Box im Bild, und sie bewegt sich auf deinem Bildschirm.
- **Rechts** die Karte der angeklickten Box: die Zeilen, die sie zeigen kann, jede mit denselben Rollensymbolen, ihre Größe, und **Weitere Optionen** für Töne, Farben und wann sie erscheint.
- **Oben**: **Startpaket** schaltet die Boxen ein, die dazu passen, wo du spielst, nachdem es dir die Liste gezeigt hat. **Regeln für alle Boxen** legt einmal für alle Boxen fest, wann sie erscheinen und wie sie aussehen. **Box oder Zeile suchen** nimmt ein Wort, etwa Horn oder Spott.

**Sagt dir, was jetzt zu tun ist.** Auf diese schaust du im Kampf.

- **Alarme**: kurze Zeilen, die erscheinen, wenn etwas dich braucht, und von selbst wieder verschwinden: wenig Leben, ein totes Gruppenmitglied, ein Buff, der gleich ausläuft, ein Effekt, der fehlt, Ultimative bereit, Ressourcen fast leer, Trank bereit, schwere Treffer auf dich oder deine Gruppe, ein Ziel, das niemand verspottet hat, dein Spott läuft aus, etwas zum Reinigen, wer außerhalb deiner Heilreichweite ist, dein Finisher, ein Burst-Fenster und ein Boss, der Größeren Bruch verloren hat. Ein Alarm kann dich auf drei Wegen erreichen, und jeder Weg ist eine eigene Box: die Liste **Alarme**, die **Kampfwarnung** und die **Zielwarnung**.
- **Kampfwarnung**: ein großes Wort in der Bildschirmmitte: die eigenen Kampftipps des Spiels (Blocken, Ausweichen, Unterbrechen, Befreien) oder einer der Alarme. Die Tipps brauchen die Einstellung des Spiels: Einstellungen > Kampf > **Aktive Kampftipps** auf **Immer**.
- **Zielwarnung**: ein Symbol am Fadenkreuz, solange einer der von dir gewählten Alarme zutrifft. Für einen Tank ist das ein Gegner, den niemand verspottet hat. Ein Gegner, den ein anderer Tank verspottet hat, zeigt nichts.
- **Rotationsleiste**: deine eigenen Fähigkeiten auf einer Leiste, die mit der Zeit gleitet: was du gewirkt hast, was jetzt dran ist, mit seiner Taste, und was als Nächstes kommt. Sie hat unten einen eigenen Abschnitt.
- **Wem deine Buffs fehlen**: eine Zeile für jeden Buff, den du der Gruppe gibst, mit den Namen der Gruppenmitglieder, die ihn gerade nicht haben. Sie liest deine Fähigkeiten, Ultimativen, Sets und Klassenpassiven, es gibt also nichts einzurichten. Ein Buff von jemand anderem zählt auch: Der Spieler hat ihn. Sie erscheint nur in einer Gruppe, für lebende Spieler in deiner Heilreichweite. **Nur Verbesserungen, die jemandem fehlen** blendet einen Buff aus, solange ihn alle haben.

**Timer im Blick.** Was aktiv ist und was ausgelaufen ist.

- **Was du aufrechterhältst**: eine Zeile für alles auf deinen Leisten, das anhält, mit den verbleibenden Sekunden. Heilung über Zeit, Gruppen-Verbesserungen, Beeinträchtigungen auf dem Boss, Set-Effekte, die Synergien, die du gibst und nimmst, und vier Überheilungs-Tracker (Ink-Scribe's Verve, Spell Power Cure, Maligalig's Maelstrom, Enlivening Overflow).
- **Beeinträchtigungen auf Gegnern**: der Boss und dein aktuelles Ziel, mit den verbleibenden Sekunden jeder Major- und Minor-Beeinträchtigung und deiner eigenen. Ein rotes „aus“ ist eine Beeinträchtigung von dir, die nicht darauf liegt. Das Spiel verbirgt einige Effekte anderer Spieler, daher zeigen ein paar Zeilen vielleicht nur deine eigenen.
- **Gruppen-Verbesserungen**: eine Zeile pro Gruppenmitglied, eine Spalte pro Verbesserung. Eine grüne Zahl kommt von dir, blau von jemand anderem, ein rotes x fehlt, ein graues - ist außerhalb deiner Heilreichweite. **Nur wem etwas fehlt** blendet alle aus, die versorgt sind.
- **Set-Timer**: eine Zeile für jedes Set, das du trägst und dessen Bonus eine Abklingzeit hat: bereit, oder die Sekunden, bis es wieder auslösen kann. Außerhalb des englischen Spiels lässt sich die Abklingzeit nicht lesen, daher zeigt die Zeile, wie lange das letzte Auslösen her ist.
- **Spottliste**: eine Zeile pro Gegner mit der Restzeit seines Spotts, dem Spottzähler und der Immunität. Sie blinkt rot, wenn dein Spott verloren ist, und orange, wenn dein Spott nicht gewirkt hat. Sie kann auch blau blinken, wenn ein anderer Tank den Gegner übernommen hat, die Spotts anderer Tanks zeigen, wie viele Gegner ein Flächenspott jetzt nehmen würde, und einen Ton abspielen, wenn ein Spott noch 5 Sekunden hat.
- **Deine Tracker**: die Effekte, die du im Reiter Tracker gewählt hast, mit den verbleibenden Sekunden.

**Deine Werte.** Für einen schnellen Blick, im Kampf und danach.

- **Battle Box**: deine Zahlen für den Kampf, in dem du bist. Für einen Tank: Kampfdauer, Spott- und Blockzeit, erlittener Schaden, größter Treffer, erhaltene Heilung, Schilde, geblockte Treffer, verpasste Blocks, dein Durchschnitt an Leben, Ausdauer und Magicka, **Nur Resistenzen** (der Schaden nur mit deinen Resistenzen) und Bruch, Kleinere Verwundbarkeit und Aus dem Gleichgewicht auf deinem Ziel. Für einen Heiler: Heilung pro Sekunde, dieselbe mit Überheilung, der Anteil der Überheilung und Tode in der Gruppe. Für einen Schadensausteiler: DPS, Boss-DPS, der Anteil deines Schadens, der auf Bosse ging, kritische Treffer und dein größter Treffer.
- **Meter**: deine eigenen Werte in diesem Moment. Für einen Tank: deine Resistenzen im Vergleich zur Obergrenze, maximales Leben, kritische Resistenz, Blockminderung und Blockkosten, wie viel von einem Treffer du aufhältst und was aus einem Treffer von 100.000 wird. Für einen Schadensausteiler: Durchdringung, auch gegen die Rüstung deines Ziels, kritische Trefferchance, kritischer Schaden im Vergleich zur Obergrenze und Waffen- oder Magiekraft. Für einen Heiler: bewirkte Heilung, kritische Heilung und erhaltene Heilung. Regeneration und die Kosten einer Ausweichrolle und eines Befreiens stehen für alle da. Grün ist an der Obergrenze, Gelb und Rot sind verschenkte Punkte.
- **Ressourcen und Horn**: dein Leben, Magicka, deine Ausdauer und Ultimative, wie lange es dauert, bis deine Ultimative bereit ist, wann du deinen Trank trinken kannst, ob dein Kriegshorn bereit ist, und Größere Kraft auf dir.
- **Rhythmus**: Fähigkeiten pro Minute, wie viele davon einen leichten Angriff vor sich hatten, und der Anteil der Zeit, in der du gewirkt hast, jeweils mit dem Zielwert. Ein Schildstoß zählt nicht als leichter oder schwerer Angriff. Er kann auch in der Battle Box stehen statt in einer eigenen Box.

**Wähle, was eine Box zeigt.** Auf der Karte einer Box hat jede Zeile ein Symbol für jede Rolle. Die Zeilen für deine Rolle kommen zuerst, dann die der anderen Rollen. So kann ein Heiler, der auch Schaden macht, DPS in die Battle Box legen, und ein Schadensausteiler, der Adds hält, kann die Spottliste haben.

**Wann eine Box erscheint.** **Regeln für alle Boxen** hat dieselben Möglichkeiten für alle: **Nur im Kampf**, **Meiner Gruppenrolle folgen** und **Nach einem Kampf**: sofort ausblenden, 1 bis 10 Minuten stehen bleiben oder stehen bleiben, bis du sie mit dem kleinen X darüber schließt (oder `/fheal close`). Eine Box, die abweichen soll, hat eigene Schalter unter **Weitere Optionen**.

**Verschieben und Größe.** Ziehe eine Box im Bild von Battle HUD. Oder klicke auf **Meine Boxen verschieben** (oder tippe `/fheal move`), ziehe eine Box auf dem echten Bildschirm und ziehe an ihrer Ecke, um die Größe zu ändern. Klicke auf **Fertig** oder drücke Esc. **Positionen zurücksetzen** setzt alle zurück.

**Umriss in der Farbe deiner Rolle.** Ein sanftes Leuchten um deine Boxen: Blau für Tank, Grün für Heiler, Rot für DPS. Du kannst jede Farbe ändern. Es ist aus, bis du es einschaltest.

## Die Rotationsleiste

Die Rotationsleiste ist eine Rotationshilfe. Sie zeigt deine eigenen Fähigkeiten auf einer Leiste, die mit der Zeit gleitet: was du gerade gewirkt hast, was jetzt dran ist, mit seiner Taste, und was als Nächstes kommt. Du sagst ihr einmal in **Meine Fähigkeiten**, wofür jede Fähigkeit da ist, und sie ermittelt die Reihenfolge aus deinen Timern.

Sie wählt nie eine Fähigkeit oder ein Set für dich aus. Sie arbeitet mit dem, was auf deinen Leisten liegt, in jeder Rolle.

**Was du siehst**

- Eine Linie steht für jetzt. Links der Linie ist, was du gewirkt hast. An der Linie ist die Fähigkeit, die dran ist, mit ihrer Taste darauf. Rechts der Linie ist, was als Nächstes kommt.
- **WECHSEL** ist eine eigene Kachel: Wechsle die Leiste, dann drücke die Fähigkeit dahinter.
- **Eine kleine Maus** an der vorderen Kante einer Fähigkeit ist die Marke für den leichten Angriff. Wenn sie die Linie erreicht: leichter Angriff, dann die Taste der Fähigkeit. Ein **X** in der Vergangenheit markiert eine Fähigkeit, die keinen leichten Angriff vor sich hatte.
- **SCHWER** erscheint, wenn du zu wenig Magicka oder Ausdauer für eine Fähigkeit hast.
- Ein Schild deckt ab, was als Nächstes kommt, solange der Gegner nicht verletzt werden kann. Deine Timer laufen weiter, und keine Zeit zählt als verloren.
- Du kannst die Worte dazunehmen (die Taste und den Namen der nächsten Fähigkeit), einen dünnen Countdown unter der Leiste, einen Ton vor jeder Fähigkeit, die Synergie, die dir angeboten wird, und deinen Trank, wenn du ihn trinken kannst.

**Einrichten**

1. Tippe `/fheal hud`, um Battle HUD zu öffnen. Klicke auf **Rotationsleiste**, dann auf das Symbol deiner Rolle. Die Leiste ist an.
2. Klicke auf ihrer Karte auf **Meine Fähigkeiten** oder tippe `/fheal rotation`. Jede Fähigkeit auf deinen Leisten ist mit einer Aufgabe aufgelistet. Die erste Einschätzung kommt aus dem Text der Fähigkeit, die meisten stimmen also schon.
3. Prüfe die Aufgaben und ändere die falschen über die Auswahlliste. Die Aufgaben sind unten aufgelistet.
4. Klicke auf **Vorschau** und schließe dann das Fenster. Die Leiste spielt einen erfundenen Kampf von einer Minute mit deinen Fähigkeiten und deiner Einstellung ab, damit du siehst, was sie verlangen wird, bevor du es ausprobierst.
5. Platziere die Leiste mit **Meine Boxen verschieben**. Während du sie verschiebst, ziehe an ihrer linken oder rechten Kante, um mehr oder weniger Sekunden zu zeigen.
6. Geh zu einer Zielpuppe und folge ihr: leichter Angriff, wenn die Maus die Linie erreicht, dann die Taste auf der Fähigkeit.

**Die Aufgaben**

- **DoT aktiv halten**: wird eine Sekunde vor dem Auslaufen gezeigt.
- **Buff oder Debuff**: wird wie ein DoT aktiv gehalten, auf dir oder auf dem Gegner.
- **Füllfertigkeit**: füllt die Lücken. Die oberste wird benutzt.
- **Finisher**: Sobald die Finisher-Phase beginnt, wird nur noch dieser gezeigt. Du legst fest, bei welchem Leben sie beginnt, oder überlässt es dem Text der Fähigkeit.
- **Aufladungen aufbauen** und **Aufladungen nutzen**: Der Aufbauer kommt, bis du genug Aufladungen hast, der Nutzer, wenn du sie hast.
- **Ultimative Fähigkeit**: sobald sie bereit ist, ab einer Zahl an Ultimativpunkten, die du festlegst, oder gar nicht gezeigt.
- **Heilung bei wenig Leben**: geht vor allem anderen, wenn dein Leben unter dem Anteil liegt, den du festlegst.
- **Ressourcen auffüllen**: geht vor, wenn dein Magicka oder deine Ausdauer niedrig ist. Nur eine Heilung geht davor.
- **An- und ausschalten**: erscheint, solange sie ausgeschaltet ist.
- **Nie vorschlagen**: nicht auf der Leiste. Ihre Taste funktioniert immer.

**Mehr in Meine Fähigkeiten**

- **Nach Gruppe** zeigt ein Feld für jede Aufgabe. Ziehe eine Fähigkeit in ein anderes Feld oder vor eine andere Fähigkeit.
- **Mein Auftakt**: die ersten Fähigkeiten eines Kampfes, in deiner Reihenfolge, einmal. Danach macht die Leiste mit dem weiter, was dran ist.
- **Nach meinem Schaden** sortiert Fähigkeiten mit derselben Aufgabe nach deinem eigenen Schaden pro Wirken, aus den Kämpfen, die du behalten hast.
- Eine Fähigkeit, deren Timer das Spiel falsch angibt, kann deine eigenen Sekunden bekommen.
- **Einstellung behalten für**: alle deine Charaktere, diesen Charakter oder die Fähigkeiten, die jetzt auf deinen Leisten liegen, falls du eine Fähigkeit auf zwei Arten nutzt.
- Wenn du Fähigkeiten wechselst, nennt ein kleines Fenster die neuen und die Aufgabe, die sie vorerst bekommen haben.

**Optionen, die man kennen sollte** (Battle HUD > Rotationsleiste > Weitere Optionen)

- **Früher drücken (ms)**: Die Leiste bringt eine Fähigkeit etwas früher an die Linie, als du sie wirken kannst. Das Spiel merkt sich einen Tastendruck, der etwas zu früh kommt, und wirkt die Fähigkeit in dem Moment, in dem es geht, sodass zwischen zwei Fähigkeiten keine Zeit verloren geht. Ein leichter Angriff, der mehr als etwa 0,1 Sekunden zu früh gedrückt wird, geht verloren, also passt 50, wenn du vor jeder Fähigkeit leicht angreifst.
- **Vor dem Wechsel erneuern**: Bevor sie einen Leistenwechsel verlangt, zeigt die Leiste erst eine Fähigkeit mit Timer auf deiner jetzigen Leiste, die bald ausläuft. Du wechselst seltener.
- **Wenn mehrere dran sind**: am wenigsten Zeit übrig, DoTs zuerst oder Buffs und Debuffs zuerst.
- **Buffs vor dem Kampf zeigen**: Außerhalb eines Kampfes zeigt die Leiste die Buffs, die nicht laufen.
- **Gegen Spieler ausblenden**: keine Leiste in Cyrodiil, der Kaiserstadt und auf Schlachtfeldern.
- **Tasten zurückhalten**: drei Schalter, alle am Anfang aus. Sie verwerfen einen Tastendruck von dir: eine Fähigkeitstaste, bis dein leichter Angriff draußen ist, eine Bodenfähigkeit, die du gerade platziert hast, oder eine Fähigkeit, die nicht dran ist. Zweimal schnell drücken wirkt die Fähigkeit trotzdem, außer bei der Bodenfähigkeit. Sie arbeiten nur im Kampf, solange die Leiste zu sehen ist, und nie gegen Spieler. Angriffe, Blocken, Ausweichen, Leistenwechsel, Synergien, Tränke, deine Ultimative und deine Heilung funktionieren immer.

**Gut damit werden**

- Lerne zuerst die Leiste und lass **Tasten zurückhalten** aus. Schalte später einen Schalter ein, wenn dir immer wieder derselbe Fehler passiert.
- Achte nur auf zwei Dinge: die Maus (jetzt leichter Angriff) und die Taste an der Linie (die drückst du als Nächstes). Der Rest der Leiste ist da, damit du vorausschauen kannst.
- Jage der Leiste in einem echten Kampf nicht hinterher. Sie kennt deine Timer, nicht den Boss. Wenn du laufen, blocken oder ausweichen musst, tu das, und die Leiste macht dort weiter, wo du bist.
- Übe an einer Puppe, bis deine Hände die Reihenfolge kennen, dann nimm sie mit in ein Verlies.
- Ein X links der Linie ist ein leichter Angriff, den du verloren hast. Viele hintereinander bedeuten, dass du die Fähigkeit drückst, bevor der leichte Angriff draußen ist.
- Sie hilft am meisten, während du eine Rotation lernst, und bei einem Build, den du nicht jeden Tag spielst.

## Kämpfe

Klicke auf den Reiter **Kämpfe** oder tippe `/fheal fights`. Schalte zuerst **Kämpfe behalten** ein (Healer Toolset-Einstellungen > Kämpfe, oder der Schritt Kämpfe von Hier starten). Deine letzten 10 Kämpfe und bis zu 50 weitere, die du mit **Behalten** markierst. Ein Kampf kommt in derselben Reihenfolge wie im Tank und DPS Toolset: Was zu verbessern ist, Deine Werte, Was du aktiv gehalten hast, das Diagramm, Tode, Ressourcen, Deine Fähigkeiten, dann die eigenen Teile des Heilers. Zeilen haben Spalten; zeige auf eine Zeile für den ganzen Satz. Dafür, wie lange etwas aktiv war, gilt: Grün ist 90 % der Zeit oder mehr, Gelb ab 70 %, Rot darunter. **Name** gibt einem Kampf einen Namen, **Posten** legt eine kurze Zusammenfassung in dein Chatfeld, **Löschen** entfernt ihn. Was ein Kampf zeigt: Wirkungen pro Minute, zu frühes Erneuern, bewirkte Heilung und Überheilung, rohe Heilung pro Sekunde (mit Überheilung), aktive Zeit, Einbrüche unter die Hälfte deines Durchschnitts, wie viele Fähigkeiten einen leichten Angriff vor sich hatten, Zeit auf deiner hinteren Leiste, Heilung nach Fähigkeit mit der längsten Lücke jeder Fähigkeit, was deine Schilde absorbiert haben und wen jeder Schild am häufigsten verfehlt hat, deine Gruppenbuffs auf jedem Spieler während des Bosses, was du aktiv gehalten hast, die Synergien, die du gegeben hast, und deine Ressourcen (Tiefstwert, Zeit leer, Zeit voll). Jede Zahl hängt vom Kampf ab: Keine davon ist eine Bestehensgrenze.

**Weitere Fakten (nur zur Information)**: ein Schalter pro Zeile, für Spieler, die sie wollen: Anteil der Sofortheilungen, wann jeder deiner Effekte nach dem Pull zuerst aktiv war, Aus dem Gleichgewicht auf dem Gegner, deine Waffenverzauberungen auf dem Gegner, Stapel deiner stapelnden Beeinträchtigungen, die Rüstung, die die Beeinträchtigungen und Verzauberungen der Gruppe dem Gegner nehmen (ein instanzierter Gegner hat 18.200), erreichte Spieler pro Wirken deiner Gruppen-Verbesserungen, deine Magicka, wenn das Gruppenleben schnell fiel, gewonnene und gewirkte ultimative Fähigkeit, die Effekte für verursachte Heilung auf dir bei deinen größten Heilungen und (im Aufbau-Check) die Zahl deines Mundussteins mit deinen Divines-Teilen. Nichts davon wird bewertet oder im Heilertest gezählt.

**Begegnungsprotokoll in Verliesen und Prüfungen** schaltet das Begegnungsprotokoll des Spiels ein, wenn du ein Gruppenverlies oder eine Prüfung betrittst, und wieder aus, wenn du gehst, für Spieler, die ihre Protokolle hochladen.

Der Todesrückblick zeigt für jeden Tod die letzten 5 Sekunden Leben dieses Spielers und deine Heilungen auf ihn, und ob er in deiner Heilreichweite war.

Die gewirkte Heilung wird gezeigt, damit du deine eigenen Kämpfe vergleichen kannst. Sie wird nie bewertet.

**Deine Gruppe** zeigt die Summen der Spieler, die ihre Kampfzahlen teilen, neben deinen.

**Teile eines Kampfes** schaltet jeden Teil ein oder aus und fügt die Teile der anderen Rollen hinzu, wenn deren Toolset installiert ist. Weitere Schalter: **Nur Bosskämpfe**, der kürzeste Kampf, der behalten wird, **Den Kampf öffnen, wenn er endet** und **Nur wenn meine Gruppenrolle Heiler ist**.

Kämpfe und Karten merken sich auch den Build, den du in Fury's Armory Toolset geladen hattest, angezeigt als **Armory-Toolset-Build: <Name>**.

## Der Heilertest

Ein 10-Minuten-Test an einer Übungspuppe in deinem Haus. Target Centurion, Robust Refabricated ist die dafür gemachte: eine Veteranen-Verlies-Puppe ohne Verbesserungen. Die Stufen werden wie bei der Qualifikationskarte des Tank Toolset gezählt.

Klicke auf den Reiter **Test**, oder gib `/fheal test` ein. Du musst in einem Haus sein, allein (keine Gruppe, kein Gefährte draußen), mit eingeschaltetem Begegnungsprotokoll. Klicke auf **Test starten**: Die Uhr läuft, sobald dein Kampf mit der Puppe beginnt.

- **Basic**: gleichmäßiges Wirken (40 oder mehr Zauber pro Minute, 50 bis 60 ist das Ziel), nie ganz leer, und eine Heilung über Zeit 80 % der Zeit aktiv.
- **Advanced**: Basic, und 3 deiner Verbesserungen, Beeinträchtigungen, Synergien oder Set-Effekte 50 % oder mehr der Zeit aktiv, in der sie aktiv sein konnten.
- **Expert**: Basic, und 5 davon 80 % oder mehr.

**Vorzeitig beendet?** Klicke auf **Test stoppen** oder scheitere, und der Tab Test zeigt deine Ergebnisse bis dahin und die Stufe, die sie ergeben würden. Ein vorzeitig beendeter Test gibt keine Karte.

Bestehst du, bekommst du eine Heiler-Qualifikationskarte: eine gezeichnete Karte mit dem Wappen und deiner Stufe, drei großen Zahlen (Wirkungen pro Minute, deine Heilung über Zeit, niedrigste Ressource), dem, was du aktiv gehalten hast, mit einem Balken für jedes, der Stufenleiter und einem Prüfcode. Sie ist für einen Screenshot gemacht. Jeder mit dem Addon kann den Code prüfen (`/fheal verify CODE @account`), und es gibt einen Knopf **Für Discord kopieren**.

Nur Buffs, die die Gruppe erreichen, zählen. Ein Buff, den nur du bekommst, zählt nicht.

Deine 10 neuesten Karten bleiben unter **Meine Karten** erhalten. Der Code erkennt eine bearbeitete Karte. Der echte Beweis ist das Begegnungsprotokoll dieses Kampfes.

**Seite 2 und Behalten.** **Seite 2** auf einer Karte zeigt jede Zeile mit ihrem Haken, Heilung, zu frühes Erneuern und woran zu arbeiten ist, und dann alles, was der Testkampf aufgezeichnet hat: Wirken, Tode, was du aktiv gehalten hast, jede Fähigkeit, jedes Gruppenmitglied und Ressourcen. Karten, die vor 2026.12.21.13 verdient wurden, haben keine Seite 2. **Behalten** hält eine Karte fest: Bis zu 5 behaltene Karten bleiben zusätzlich zu den 10 neuesten. Eine Karte zeigt auch den Build des Armory Toolset, mit dem sie verdient wurde.

**Deine Karten in jeder Rolle.** Ist ein weiteres Rollen-Toolset von Fury installiert, listet der Reiter Test die neueste Karte jeder Rolle mit Stufe, Datum und Prüfbefehl.

## Mit deiner Gruppe teilen

**Meine Kampfzahlen teilen** ist ein Schalter für alle deine Rollen-Toolsets. Ist er an, sehen die Spieler deiner Gruppe, die auch teilen, deine Summen eines Kampfes, und du siehst ihre, im Reiter Kämpfe unter **Deine Gruppe**.

- Gesendet wird alle 5 Sekunden im Kampf und einmal an seinem Ende: bei einem Tank der erlittene Schaden und wie lange die Spotts hielten, bei einem Heiler Heilung, Schilde und Überheilung, bei einem Schadensausteiler Schaden und Schaden an Bossen.
- Es werden nur Summen gesendet, und niemand wird eingestuft. Nichts wird gesendet, solange er aus ist. Er ist aus, bis du ihn einschaltest.
- Nach einem Wipe kann die Gruppe nachsehen, was gefehlt hat, statt zu raten. Jeder Spieler, der teilt, füllt eine weitere Zeile aus, für alle.
- Er braucht die kostenlose Bibliothek LibGroupBroadcast. Suche in Minion nach LibGroupBroadcast.
- Mit LibGroupCombatStats siehst du auch die Heilung und den Schaden, die Spieler aus anderen Addons teilen. Suche in Minion nach LibGroupCombatStats.

## In jeder Rolle gleich

Fury's Tank, Healer und DPS Toolset haben dasselbe Fenster, dieselben Reiter, dieselben Boxen, dieselbe Rotationsleiste, dieselbe Qualifikationskarte, dieselben Namen und dieselben fünf Tasten, damit du weißt, wo du hinschauen musst, egal was du spielst.

- **Ein Battle HUD** für jede Rolle, für die du ein Toolset hast. Die Rollensymbole neben jeder Box und jeder Zeile schalten sie in dieser Rolle ein oder aus, und **Ansicht** wählt die Rolle, deren Bildschirm du siehst.
- **Eine Farbregel** dafür, wie lange etwas aktiv war, auf jeder Seite: Grün ab 90 % der Zeit, Gelb ab 70 %, Rot darunter.
- **Eine Karte**: die gezeichnete Qualifikationskarte mit deiner Stufe, drei großen Zahlen, der Stufenleiter und dem Prüfcode. **Seite 2** hat die Einzelheiten. Ein Test, der früh endet, zeigt deine Ergebnisse bis dahin.
- Ein Kampf kommt in jedem Reiter Kämpfe in derselben Reihenfolge: Was zu verbessern ist, Deine Werte, Was du aktiv gehalten hast, das Diagramm, dann die Teile dieser Rolle.

Wenn zwei oder mehr der drei installiert sind:

- Jedes Toolset zeigt seine Boxen nur, solange du seine Rolle spielst. **Meiner Gruppenrolle folgen** schaltet das ab.
- Eine Reihe von Rollen-Reitern (Tank, Heiler, DPS) sitzt über dem Fenster und wechselt zwischen ihnen.
- `/frole` öffnet das Toolset der Rolle, die du gewählt hast. Die anderen Wörter gehen auch: `/frole fights`, `/frole setup` und so weiter.
- **Alle Rollen-Toolsets** ist das erste Feld auf der Einstellungsseite. Es zeigt an einem Ort, was in jedem von ihnen an ist.
- **Gleiche Positionen in diesen Rollen**: Eine Box hat in den angehakten Rollen denselben Platz und dieselbe Größe. Verschiebst du eine, verschiebt sie sich auch in den anderen.
- Jeder Reiter **Kämpfe** zeigt auch, was die anderen zum selben Kampf gespeichert haben. Mit **Teile eines Kampfes** kannst du die Teile der anderen Rollen zu deinen hinzufügen, zum Beispiel die DPS-Blätter bei einem Heiler.
- Tracker lassen sich von einer anderen Rolle kopieren. Karten, die in mehr als einer Rolle verdient wurden, teilen sich einen Prüfcode.

## Befehle und Tasten

- `/fheal` öffnet das Healer Toolset-Fenster.
- `/fheal start` öffnet Hier starten.
- `/fheal hud` öffnet Battle HUD: jede Box, für jede Rolle.
- `/fheal rotation` öffnet Meine Fähigkeiten, die Einrichtung der Rotationsleiste.
- `/fheal guide` öffnet eine Seite dazu, was jeder Teil macht.
- `/fheal close` räumt die Boxen weg, die nach einem Kampf offen bleiben.
- `/fheal fights` öffnet den Reiter Kämpfe. `/fheal test` öffnet den Reiter Test. `/fheal card` zeigt deine letzte Karte, `/fheal cards` listet deine Karten auf.
- `/fheal overview`, `/fheal setup`, `/fheal trackers` und `/fheal learn` öffnen die anderen Reiter.
- `/frole` öffnet das Toolset der Rolle, die du gewählt hast (wenn auch das Tank oder DPS Toolset installiert ist).
- `/fheal settings` öffnet die Einstellungen. `/fheal options` macht dasselbe.
- `/fheal move` lässt dich die Boxen ziehen. Gib es noch einmal ein, um sie zu sperren.
- `/fheal verify CODE @account` prüft die Karte von jemandem.
- `/fheal skills` gibt aus, was das Addon aus deinen Leisten, passiven Klassenfähigkeiten und deiner Ausrüstung gelesen hat.
- `/fheal ids` prüft die Effekt-IDs gegen ihre englischen Namen (mit englischem Spielclient).
- `/fheal help` listet alle auf.
- `/furyheal` macht dasselbe, falls ein anderes Addon `/fheal` benutzt.

**Tasten:** Drücke Esc, klicke auf **Steuerung**, dann auf **Fury's Addons**. Unter **Fury's Healer Toolset** kannst du Tasten für das Fenster, die Seite dazu, was jeder Teil macht, **Meine Boxen verschieben**, den Test und das Wegräumen der Boxen nach einem Kampf festlegen. Anfangs ist keine Taste belegt.

## Gut zu wissen

- Das Spiel sagt Addons nicht, wer deine Synergien genommen hat, deshalb zählt die Übersicht die Synergien, die du gegeben hast, nicht wer sie genommen hat.
- Fähigkeiten, Verbesserungen und Sets werden in der Sprache deines Spielclients gelesen. Außerhalb von Englisch ist das neu: Fehlt eine deiner Fähigkeiten bei Was du aufrechterhältst, sag es bitte in den Kommentaren.
- Wenn du ein Addon hast, das dieselbe Aufgabe wie eine dieser Boxen erfüllt, schalte eines davon aus, damit sie sich nicht in die Quere kommen.
- `/fheal settings` öffnet das Einstellungsfenster: eine kurze Zeile für jede Funktion. Die Boxen auf deinem Bildschirm werden in Battle HUD eingerichtet. Die Einstellungen haben auch **Design** (Furys Aussehen oder das Aussehen des Spiels) und **Chatnachrichten**.

**Charaktere.** Die Einstellungen des Healer Toolset haben eine Box **Charaktere**: Alle Charaktere oder Nur dieser Charakter, dazu Auf alle Charaktere kopieren. Heiler-Karten bleiben für alle deine Charaktere geteilt.

## Optional: Fury's Command Center

Wenn [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) installiert ist, bekommt das Healer Toolset dort ein Symbol, das sein Fenster öffnet, und eine Kachel **Vor dem Pull**: Essen oder Getränk, Mundus sowie leere Fähigkeiten- und Championplätze, nur während du in der Warteschlange bist oder in einem Verlies oder einer Prüfung in einer Gruppe bist.

## Gespeicherte Daten

`SavedVariables\FurysHealerToolset_SV.lua`. Nichts verlässt deinen PC, es sei denn, du schaltest **Meine Kampfzahlen teilen** ein: Dann gehen die Summen deiner Kämpfe an die Spieler in deiner Gruppe.

## Quellen

Ideen und Fakten aus, von A bis Z: Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook und [Healer's Haven](https://discord.com/channels/694302562211463289), eine Heiler-Gemeinschaft, deren Anleitungen den Maßstab dafür setzen, wie Heilen gelehrt wird. Alles hier ist in unseren eigenen Worten geschrieben und am Spiel geprüft.

## Sprachen

Das Addon folgt deinem Spielclient: English, Deutsch, Français, Español, Русский, 日本語 und 简体中文. Dieses README in jeder Sprache: [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Lizenz

Siehe [LICENSE](FurysHealerToolset/LICENSE).

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
