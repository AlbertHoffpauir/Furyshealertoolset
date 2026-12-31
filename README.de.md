![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

[English](README.md) | **Deutsch** | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Website:** Anleitungen, Videos und Neuigkeiten. [toolset.furyous.me](https://toolset.furyous.me/addons/healer.html) (Englisch)

*Maschinelle Übersetzung des englischen README. Bei Abweichungen gilt das englische Original. Das Addon zeigt seine Texte in der Sprache deines Spielclients.*

**KI-Hinweis:** Der Code dieses Addons wurde mit Hilfe von KI nach meinen Entwürfen und Vorgaben geschrieben. Ich teste jede Version im Spiel in meinen eigenen Gilden, bevor sie erscheint, und ich pflege sie.

**Was dich gerade braucht, was du aufrechterhältst, wer deine Verbesserungen hat und wie deine Kämpfe liefen. An einem Ort.**

> **Betatest.** Dieses Addon ist noch in Entwicklung. Es braucht echte Rückmeldungen von Heilern, um ausgereift zu werden. Wenn etwas falsch ist, fehlt oder dich stört, schreib es mir bitte in die [Kommentare](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Heilen in ESO heißt, viele Dinge gleichzeitig im Blick zu haben, und die Werkzeuge dafür sind über viele Stellen verteilt. Dieses Addon bringt, worauf ein Heiler achtet, in ein paar kleine Boxen, die du verschieben kannst, behält deine letzten Kämpfe mit einem Todesrückblick und hat einen 10-Minuten-Heilertest mit einer Karte, die du teilen kannst.

Es ist für Heiler gemacht, die gerade anfangen, und hilft weiter, wenn du in Verliese und Prüfungen hineinwächst.

Alles ist am Anfang ausgeschaltet. Nichts erscheint, bis du es einschaltest.

**Video-Anleitung:** Sieh in meinem Video, wie alles funktioniert. [Auf YouTube ansehen](https://youtube.com/live/a_ZwAepCIMI) (Englisch).

![Der Reiter Übersicht im Healer-Toolset-Fenster](docs/images/overview.png)

## Was du brauchst

Du brauchst diese kostenlosen Bibliotheken. Suche in Minion nach jeder einzelnen und installiere sie.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (Version 43 oder neuer). Sie erstellt die Einstellungsseite.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.24.13 oder neuer). Sie enthält den Look, die Pop-ups und die Einstellungsfenster, die alle Fury-Addons teilen.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 oder neuer), von votan, Sharlikran und Dack. LibFury braucht sie.

Das Addon ist für Tastatur und Maus gemacht. Für den Gamepad-Modus ist es weder gebaut noch getestet.

## Deine ersten fünf Minuten

1. Installiere das Addon und die Bibliotheken, dann starte das Spiel.
2. Gib `/fheal` im Chat ein und drücke Enter (oder klicke auf das Healer-Toolset-Symbol im Command Center). Das Healer-Toolset-Fenster öffnet sich. Beim ersten Mal kommt zuerst ein kurzer Hinweis zum Betatest, dann öffnet sich **Hier starten** über dem Fenster: eine Anleitung in einem eigenen Fenster, ein Teil pro Schritt, mit den echten Schaltern darin.
3. Wähle bei **Wo heilst du?** **Einstieg**, **Verliese** oder **Prüfungen**. Nichts wird eingeschaltet. In den folgenden Schritten tragen die Schalter deiner Stufe den Hinweis **(empfohlen)**, und du klickst die an, die du willst.
4. Klicke bei **Halte deine Gruppe am Laufen** auf **Ansehen und platzieren** und ziehe jede Box dorthin, wo du sie haben willst. Klicke **Fertig** oder drücke Esc, dann kommt die Anleitung zurück.
5. Heile etwas.

## Die Anleitung „Hier starten“

Hier starten ist eine kurze Anleitung mit den echten Schaltern des Addons. Was du in der Anleitung einstellst, ist wirklich eingestellt. Sie hat 7 Schritte und dauert etwa 2 Minuten.

- Sie öffnet sich von selbst, wenn du das Healer-Toolset-Fenster zum ersten Mal öffnest.
- **Zurück**, **Weiter** und **Überspringen** sind unten. **Überspringen** schließt die Anleitung für immer, das X nur für jetzt. Klicke einen Punkt an, um zu einem Schritt zu springen.
- Nichts schaltet sich von selbst ein. Manche Schalter tragen den Hinweis **(empfohlen)**, aber jeder bleibt aus, bis du ihn anklickst.
- Der letzte Schritt zeigt, was an und was aus ist.
- Der erste und der letzte Schritt haben einen Knopf für das Einführungsvideo.
- Willst du sie noch einmal? Klicke oben im Healer-Toolset-Fenster auf **Hier starten**, oder gib `/fheal start` ein.

Die 7 Schritte:

1. **Willkommen beim Fury's Healer Toolset**: Heilen heißt: Du hältst deine Freunde am Leben und machst sie stärker. Dieses Toolset zeigt dir, wie gut das läuft.
2. **Wo heilst du?**: Wähle, was zu dir passt. Die besten Boxen für dich bekommen dann den Zusatz (empfohlen).
3. **Halte deine Gruppe am Laufen**: Diese Boxen sagen dir, wann du handeln musst. Schau im Kampf auf sie.
4. **Kenne deine Zahlen**: Diese Boxen sind für einen schnellen Blick. Sie zeigen, was läuft und was ausgelaufen ist.
5. **Auf deine Kämpfe zurückblicken**: Das Toolset kann jeden Kampf speichern. Später siehst du, was gut lief und was nicht.
6. **Mach den Heilertest**: Willst du einer Gruppe zeigen, dass du heilen kannst? Mach den Test und verdiene dir eine Karte.
7. **Alles bereit**: Gut gemacht. Das hast du eingeschaltet.

![Die Anleitung Hier starten](docs/images/start-3.jpg)

## Die drei Stufen

- **Einstieg**: Alarme, was du aufrechterhältst, Ressourcen und Horn, und deine Kämpfe mit dem Todesrückblick.
- **Verliese**: all das, dazu Gruppen-Verbesserungen, Beeinträchtigungen auf Gegnern, dein Wirkrhythmus und die Battle Box.
- **Prüfungen**: all das, dazu Set-Timer und deine eigenen Tracker.

Eine Stufe zu wählen schaltet nichts ein. Sie markiert nur die Schalter dieser Stufe in Hier starten mit **(empfohlen)**. Jeden Schalter klickst du selbst an, und was du schon eingeschaltet hast, bleibt, wie es ist.

## Das Healer-Toolset-Fenster

Gib `/fheal` ein. Das funktioniert sofort, auch wenn nichts eingeschaltet ist. Sechs Reiter. Nichts darin sagt dir, welche Fertigkeit, welches Set oder welchen Championstern du nehmen sollst: Sie zeigen, was dein eigener Aufbau tut, und wie du dorthin kommst, entscheidest du.

- **Übersicht**: deine Rolle und Werte, was deine Leisten, passiven Klassenfähigkeiten und deine Ausrüstung geben, welche Teile an sind, dein letzter Kampf und deine letzte Heilerkarte.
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

Jede Box ist aus, bis du sie einschaltest. Dieselben 13 Boxen sind in Furys Tank, Healer und DPS Toolset, und alle funktionieren in jeder Rolle, auch wenn du nur eines der drei hast.

- **Battle Box**: deine Zahlen für den laufenden Kampf. Für einen Tank: Kampfzeit, Spott- und Block-Uptime, erlittener Schaden, größter Treffer, erhaltene Heilung, Schilde, geblockte Treffer, verpasste Blocks, dein durchschnittliches Leben, deine Ausdauer und Magicka, **Nur Resistenzen** (der Schaden nur mit deinen Resistenzen) sowie Breach, Minor Vulnerability und Off Balance auf deinem Ziel. Für einen Heiler: Heilung pro Sekunde, dasselbe mit Überheilung, und der Anteil der Überheilung. Für einen Schadensausteiler: DPS und Boss-DPS.
- **Alarme**: kurze Zeilen, die erscheinen, wenn dich etwas braucht, und von selbst verschwinden: wenig Leben, ein totes Gruppenmitglied, eine Verbesserung, die gleich ausläuft, ein Effekt, der fehlt, ultimative Fähigkeit bereit, Ressourcen fast leer, Trank bereit, schwere Treffer auf dich oder deine Gruppe, ein Ziel, das niemand verspottet hat, dein Spott, der ausläuft, etwas zum Reinigen, wer außerhalb deiner Heilreichweite ist, und dein Finisher.
- **Zielwarnung**: ein Symbol am Fadenkreuz, solange einer der von dir gewählten Alarme zutrifft. Für einen Tank ist das ein Gegner, den niemand verspottet hat. Ein Gegner, den ein anderer Tank verspottet hat, zeigt nichts.
- **Kampfwarnung**: ein großes Wort in der Bildschirmmitte: die eigenen Kampftipps des Spiels (Blocken, Ausweichen, Unterbrechen, Befreien) oder einer der Alarme. Die Tipps brauchen die Einstellung des Spiels: Einstellungen > Kampf > **Aktive Kampftipps** auf **Immer**.
- **Was du aufrechterhältst**: eine Zeile für alles auf deinen Leisten, das anhält, mit den verbleibenden Sekunden. Heilung über Zeit, Gruppen-Verbesserungen, Beeinträchtigungen auf dem Boss, Set-Effekte, die Synergien, die du gibst und nimmst, und vier Überheilungs-Tracker (Ink-Scribe's Verve, Spell Power Cure, Maligalig's Maelstrom, Enlivening Overflow).
- **Beeinträchtigungen auf Gegnern**: der Boss und dein aktuelles Ziel, mit den verbleibenden Sekunden jeder Major- und Minor-Beeinträchtigung und deiner eigenen. Ein rotes „aus“ ist eine Beeinträchtigung von dir, die nicht darauf liegt. Das Spiel verbirgt einige Effekte anderer Spieler, daher zeigen ein paar Zeilen vielleicht nur deine eigenen.
- **Set-Timer**: eine Zeile für jedes Set, das du trägst und dessen Bonus eine Abklingzeit hat: bereit, oder die Sekunden, bis es wieder auslösen kann. Außerhalb des englischen Spiels lässt sich die Abklingzeit nicht lesen, daher zeigt die Zeile, wie lange das letzte Auslösen her ist.
- **Gruppen-Verbesserungen**: eine Zeile pro Gruppenmitglied, eine Spalte pro Verbesserung. Eine grüne Zahl kommt von dir, blau von jemand anderem, ein rotes x fehlt, ein graues - ist außerhalb deiner Heilreichweite. **Nur wem etwas fehlt** blendet alle aus, die versorgt sind.
- **Meter**: deine Resistenzen im Vergleich zum Cap, maximales Leben, kritische Resistenz, Block-Minderung und Blockkosten, wie viel eines Treffers du abfängst, was aus einem 100.000er-Treffer wird, und deine Regeneration. Grün ist am Cap, Gelb und Rot sind verschwendete Punkte.
- **Ressourcen und Horn**: Magicka, Ausdauer, ultimative Fähigkeit, ob dein Kriegshorn bereit ist, und Major Force auf dir.
- **Rhythmus**: Fertigkeiten pro Minute, vor wie vielen ein leichter Angriff kam, und der Anteil der Zeit, in der du gewirkt hast, jeweils mit dem Ziel.
- **Spottliste**: eine Zeile pro Gegner mit der Restzeit seines Spotts, dem Spottzähler und der Immunität. Sie blinkt rot, wenn dein Spott verloren ist, und orange, wenn dein Spott nicht gewirkt hat. Sie kann auch blau blinken, wenn ein anderer Tank den Gegner übernommen hat, die Spotts anderer Tanks zeigen, wie viele Gegner ein Flächenspott jetzt nehmen würde, und einen Ton abspielen, wenn ein Spott noch 5 Sekunden hat.
- **Deine Tracker**: die Effekte, die du im Reiter Tracker gewählt hast, mit den verbleibenden Sekunden.

**Wähle, was eine Box zeigt.** In den Einstellungen einer Box ist **Zeilen für Heiler** eine Liste zum Anhaken. Zuerst kommen die Zeilen für deine Rolle, dann die der anderen Rollen. So kann ein Heiler, der auch Schaden macht, DPS in die Battle Box legen, und ein Schadensausteiler, der Adds hält, kann die Spottliste haben.

**Wann eine Box erscheint.** Jede Box hat dieselben Möglichkeiten: **Nur im Kampf**, nur wenn deine Gruppenrolle Heiler ist, und **Nach einem Kampf**: sofort ausblenden, 1 bis 10 Minuten offen bleiben oder bleiben, bis du sie mit dem kleinen X darüber (oder `/fheal close`) schließt.

**Verschieben und Größe.** Klicke auf **Meine Boxen verschieben** (oder gib `/fheal move` ein), ziehe eine Box, um sie zu verschieben, und ziehe an ihrer Ecke, um die Größe zu ändern. Klicke auf **Fertig** oder drücke Esc. **Positionen zurücksetzen** stellt alle zurück.

**Umriss in der Farbe deiner Rolle.** Ein sanftes Leuchten um deine Boxen: Blau für Tank, Grün für Heiler, Rot für DPS. Du kannst jede Farbe ändern. Es ist aus, bis du es einschaltest.

## Kämpfe

Klicke auf den Reiter **Kämpfe**, oder gib `/fheal fights` ein. Schalte zuerst **Kämpfe behalten** ein (Healer-Toolset-Einstellungen > Kämpfe, oder der Schritt Kämpfe in Hier starten). Deine letzten 10 Kämpfe und bis zu 50 weitere, die du mit **Behalten** markierst. **Name** gibt einem Kampf einen Namen, **Posten** setzt eine kurze Zusammenfassung in dein Chatfeld, **Löschen** entfernt ihn. Was ein Kampf zeigt: Zauber pro Minute, zu frühe Neuwirkungen, gewirkte Heilung und Überheilung, rohe Heilung pro Sekunde (mit Überheilung), aktive Zeit, Einbrüche unter die Hälfte deines Durchschnitts, vor wie vielen Fertigkeiten ein leichter Angriff kam, Zeit auf deiner hinteren Leiste, Heilung nach Fertigkeit mit der längsten Lücke jeder Fertigkeit, was deine Schilde absorbiert haben und wen jeder Schild am häufigsten verfehlt hat, deine Gruppen-Verbesserungen auf jedem Spieler während des Bosses, was du aufrechterhalten hast, die Synergien, die du gegeben hast, und deine Ressourcen (Tiefstwert, Zeit leer, Zeit voll). Jede Zahl hängt vom Kampf ab: Keine davon ist eine Bestehensgrenze.

**Weitere Fakten (nur zur Information)**: ein Schalter pro Zeile, für Spieler, die sie wollen: Anteil der Sofortheilungen, wann jeder deiner Effekte nach dem Pull zuerst aktiv war, Aus dem Gleichgewicht auf dem Gegner, deine Waffenverzauberungen auf dem Gegner, Stapel deiner stapelnden Beeinträchtigungen, die Rüstung, die die Beeinträchtigungen und Verzauberungen der Gruppe dem Gegner nehmen (ein instanzierter Gegner hat 18.200), erreichte Spieler pro Wirken deiner Gruppen-Verbesserungen, deine Magicka, wenn das Gruppenleben schnell fiel, gewonnene und gewirkte ultimative Fähigkeit, die Effekte für verursachte Heilung auf dir bei deinen größten Heilungen und (im Aufbau-Check) die Zahl deines Mundussteins mit deinen Divines-Teilen. Nichts davon wird bewertet oder im Heilertest gezählt.

**Begegnungsprotokoll in Verliesen und Prüfungen** schaltet das Begegnungsprotokoll des Spiels ein, wenn du ein Gruppenverlies oder eine Prüfung betrittst, und wieder aus, wenn du gehst, für Spieler, die ihre Protokolle hochladen.

Der Todesrückblick zeigt für jeden Tod die letzten 5 Sekunden Leben dieses Spielers und deine Heilungen auf ihn, und ob er in deiner Heilreichweite war.

Die gewirkte Heilung wird gezeigt, damit du deine eigenen Kämpfe vergleichen kannst. Sie wird nie bewertet.

**Teile eines Kampfes** schaltet jeden Teil ein oder aus und fügt die Teile der anderen Rollen hinzu, wenn deren Toolset installiert ist. Weitere Schalter: **Nur Bosskämpfe**, der kürzeste Kampf, der behalten wird, **Den Kampf öffnen, wenn er endet** und **Nur wenn meine Gruppenrolle Heiler ist**.

Kämpfe und Karten merken sich auch den Build, den du in Fury's Armory Toolset geladen hattest, angezeigt als **Armory-Toolset-Build: <Name>**.

## Der Heilertest

Ein 10-Minuten-Test an einer Übungspuppe in deinem Haus. Target Centurion, Robust Refabricated ist die dafür gemachte: eine Veteranen-Verlies-Puppe ohne Verbesserungen. Die Stufen werden wie bei der Qualifikationskarte des Tank Toolset gezählt.

Klicke auf den Reiter **Test**, oder gib `/fheal test` ein. Du musst in einem Haus sein, allein (keine Gruppe, kein Gefährte draußen), mit eingeschaltetem Begegnungsprotokoll. Klicke auf **Test starten**: Die Uhr läuft, sobald dein Kampf mit der Puppe beginnt.

- **Basic**: gleichmäßiges Wirken (40 oder mehr Zauber pro Minute, 50 bis 60 ist das Ziel), nie ganz leer, und eine Heilung über Zeit 80 % der Zeit aktiv.
- **Advanced**: Basic, und 3 deiner Verbesserungen, Beeinträchtigungen, Synergien oder Set-Effekte 50 % oder mehr der Zeit aktiv, in der sie aktiv sein konnten.
- **Expert**: Basic, und 5 davon 80 % oder mehr.

**Vorzeitig beendet?** Klicke auf **Test stoppen** oder scheitere, und der Tab Test zeigt deine Ergebnisse bis dahin und die Stufe, die sie ergeben würden. Ein vorzeitig beendeter Test gibt keine Karte.

Bestehst du, bekommst du eine Heiler-Qualifikationskarte mit einem Code, den jeder mit dem Addon prüfen kann (`/fheal verify CODE @account`), und einem Knopf **Für Discord kopieren**.

Deine 10 neuesten Karten bleiben unter **Meine Karten** erhalten. Der Code erkennt eine bearbeitete Karte. Der echte Beweis ist das Begegnungsprotokoll dieses Kampfes.

**Seite 2 und Behalten.** **Seite 2** auf einer Karte zeigt alles, was der Testkampf aufgezeichnet hat: Wirken, Tode, was du aufrechterhalten hast, jede Fähigkeit, jedes Gruppenmitglied und Ressourcen. Karten von vor 2026.12.21.13 haben keine Seite 2. **Behalten** hebt eine Karte auf: Bis zu 5 behaltene Karten bleiben zusätzlich zu den 10 neuesten. Eine Karte zeigt auch den Armory-Toolset-Build, mit dem sie verdient wurde.

**Deine Karten in jeder Rolle.** Ist ein weiteres Rollen-Toolset von Fury installiert, listet der Reiter Test die neueste Karte jeder Rolle mit Stufe, Datum und Prüfbefehl.

## In jeder Rolle gleich

Furys Tank, Healer und DPS Toolset haben dasselbe Fenster, dieselben Reiter, dieselben Boxen, dieselben Namen, dieselben Einstellungen und dieselben fünf Tasten. So weißt du immer, wo du hinschauen musst, egal was du spielst.

Wenn zwei oder mehr der drei installiert sind:

- Jedes Toolset zeigt seine Boxen nur, solange du seine Rolle spielst. **Meiner Gruppenrolle folgen** schaltet das ab.
- Eine Reihe von Rollen-Reitern (Tank, Heiler, DPS) sitzt über dem Fenster und wechselt zwischen ihnen.
- `/frole` öffnet das Toolset der Rolle, die du gewählt hast. Die anderen Wörter gehen auch: `/frole fights`, `/frole setup` und so weiter.
- In den Einstellungen einer Box wählt **Anzeigen bei** die Rollen, in denen sie an ist, und für jede Rolle gibt es eine Liste **Zeilen für**.
- **Alle Rollen-Toolsets** ist die erste Box auf der Einstellungsseite. Sie enthält alle gemeinsamen Boxen und Schalter an einem Ort.
- **Gleiche Positionen in diesen Rollen**: Eine Box hat in den angehakten Rollen denselben Platz und dieselbe Größe. Verschiebst du eine, verschiebt sie sich auch in den anderen.
- Jeder Reiter **Kämpfe** zeigt auch, was die anderen zum selben Kampf gespeichert haben. Mit **Teile eines Kampfes** kannst du die Teile der anderen Rollen zu deinen hinzufügen, zum Beispiel die DPS-Blätter bei einem Heiler.
- Tracker lassen sich von einer anderen Rolle kopieren. Karten, die in mehr als einer Rolle verdient wurden, teilen sich einen Prüfcode.

## Befehle und Tasten

- `/fheal` öffnet das Healer-Toolset-Fenster: deine Rolle und Werte, was deine Leisten, passiven Klassenfähigkeiten und Ausrüstung geben, welche Teile an sind, dein letzter Kampf und deine letzte Heilerkarte.
- `/fheal start` öffnet Hier starten.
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
- Die Einstellungsseite hat auch **Design** (Fury-Design oder das Aussehen des Spiels) und **Chatnachrichten**.

**Charaktere.** Die Einstellungen des Healer Toolset haben eine Box **Charaktere**: Alle Charaktere oder Nur dieser Charakter, dazu Auf alle Charaktere kopieren. Heiler-Karten bleiben für alle deine Charaktere geteilt.

## Optional: Fury's Command Center

Wenn [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) installiert ist, bekommt das Healer Toolset dort ein Symbol, das sein Fenster öffnet, und eine Kachel **Vor dem Pull**: Essen oder Getränk, Mundus sowie leere Fähigkeiten- und Championplätze, nur während du in der Warteschlange bist oder in einem Verlies oder einer Prüfung in einer Gruppe bist.

## Gespeicherte Daten

`SavedVariables\FurysHealerToolset_SV.lua`. Nichts verlässt deinen PC.

## Quellen

Ideen und Fakten aus, von A bis Z: Buff The Group (bitrock, garlicmoon), Combat Metrics (Solinur), DebuffTracker (SkullElf), ESO-Skillbook und [Healer's Haven](https://discord.com/channels/694302562211463289), eine Heiler-Gemeinschaft, deren Anleitungen den Maßstab dafür setzen, wie Heilen gelehrt wird. Alles hier ist in unseren eigenen Worten geschrieben und am Spiel geprüft.

## Sprachen

Das Addon folgt deinem Spielclient: English, Deutsch, Français, Español, Русский, 日本語 und 简体中文. Dieses README in jeder Sprache: [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Lizenz

Siehe [LICENSE](FurysHealerToolset/LICENSE).

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
