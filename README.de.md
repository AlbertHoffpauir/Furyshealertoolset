![Fury's Healer Toolset](docs/images/banner.png)

# Fury's Healer Toolset

[English](README.md) | **Deutsch** | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

*Maschinelle Übersetzung des englischen README. Bei Abweichungen gilt das englische Original. Das Addon zeigt seine Texte in der Sprache deines Spielclients.*

**KI-Hinweis:** Der Code dieses Addons wurde mit Hilfe eines KI-Programmierassistenten (Claude von Anthropic) nach meinen Entwürfen und Anweisungen geschrieben. Ich teste jede Version im Spiel in meinen eigenen Gilden, bevor sie erscheint, und ich pflege sie. Bitte melde jedes Problem in den Kommentaren.

**Was dich gerade braucht, was du aufrechterhältst, wer deine Verbesserungen hat und wie deine Kämpfe liefen. An einem Ort.**

> **Alphatest.** Dieses Addon ist noch in Entwicklung. Es braucht echte Rückmeldungen von Heilern, um ausgereift zu werden. Wenn etwas falsch ist, fehlt oder dich stört, schreib es mir bitte in die [Kommentare](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Heilen in ESO heißt, viele Dinge gleichzeitig im Blick zu haben, und die Werkzeuge dafür sind über viele Stellen verteilt. Dieses Addon bringt, worauf ein Heiler achtet, in ein paar kleine Boxen, die du verschieben kannst, behält deine letzten Kämpfe mit einem Todesrückblick und hat einen 10-Minuten-Heilertest mit einer Karte, die du teilen kannst.

Es ist für Heiler gemacht, die gerade anfangen, und hilft weiter, wenn du in Verliese und Prüfungen hineinwächst.

Alles ist am Anfang ausgeschaltet. Nichts erscheint, bis du es einschaltest.

![Der Reiter Übersicht im Healer-Toolset-Fenster](docs/images/overview.png)

## Was du brauchst

Du brauchst diese kostenlosen Bibliotheken. Suche in Minion nach jeder einzelnen und installiere sie.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (Version 43 oder neuer). Sie erstellt die Einstellungsseite.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.21.22 oder neuer). Sie enthält den Look, die Pop-ups und Einstellungsfenster, die alle Fury-Addons teilen.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 oder neuer), von votan, Sharlikran und Dack. LibFury braucht sie.

Das Addon ist für Tastatur und Maus gemacht. Für den Gamepad-Modus ist es weder gebaut noch getestet.

## Deine ersten fünf Minuten

1. Installiere das Addon und die Bibliotheken, dann starte das Spiel.
2. Gib `/fheal` im Chat ein und drücke Enter (oder klicke auf das Healer-Toolset-Symbol im Command Center). Das Healer-Toolset-Fenster öffnet sich. Beim ersten Mal kommt zuerst ein kurzer Hinweis zum Alphatest, dann öffnet sich **Hier starten** über dem Fenster: eine Anleitung in einem eigenen Fenster, ein Teil pro Schritt, mit den echten Schaltern darin.
3. Wähle bei **Wo stehst du als Heiler?** **Einstieg**, **Verliese** oder **Prüfungen**. Nichts wird eingeschaltet. In den folgenden Schritten tragen die Schalter deiner Stufe den Hinweis **(empfohlen)**, und du klickst die an, die du willst.
4. Klicke bei **Platziere deine Boxen** auf **Meine Boxen verschieben** und ziehe jede Box dorthin, wo du sie haben willst. Klicke **Fertig** oder drücke Esc, dann kommt die Anleitung zurück.
5. Heile etwas.

## Die Anleitung „Hier starten“

Hier starten ist eine Anleitung in einem eigenen Fenster, ein Teil pro Schritt. Jeder Schalter darin ist der echte: Was du dort einstellst, ist eingestellt.

- Sie öffnet sich von selbst, wenn du das Healer-Toolset-Fenster zum ersten Mal öffnest.
- **Zurück**, **Weiter** und **Überspringen** stehen unten.
- Nichts schaltet sich von selbst ein. Manche Schalter tragen den Hinweis **(empfohlen)**, aber jeder bleibt aus, bis du ihn anklickst.
- Willst du sie noch einmal? Klicke oben im Healer-Toolset-Fenster auf **Hier starten**, oder gib `/fheal start` ein.

Die 15 Schritte:

1. **Willkommen**: was das Addon macht.
2. **Wo stehst du als Heiler?**: Wähle Einstieg, Verliese oder Prüfungen. Das entscheidet nur, welche Schalter den Hinweis (empfohlen) tragen.
3. **Alarme**: die Alarm-Box, ein Schalter für jeden Alarm und die Lebensgrenzen.
4. **Schwere Treffer**: Warnungen, wenn ein Gegner einen langen Zauber auf dich oder ein Gruppenmitglied beginnt, auf Wunsch mit Ton.
5. **Was du aufrechterhältst**: die Box und ihre Zeilen.
6. **Überheilung**: die vier Überheilungs-Zähler.
7. **Gruppen-Verbesserungen**: das Raster und seine Spalten.
8. **Beeinträchtigungen auf Gegnern**: der Boss und dein Ziel.
9. **Horn**: dein Kriegshorn und Major Force von jemand anderem.
10. **Set-Timer**: wann die Sets, die du trägst, wieder auslösen können.
11. **Kämpfe**: Kämpfe behalten, nur Bosskämpfe und der Schalter für das Begegnungsprotokoll.
12. **Weitere Fakten (nur zur Information)**: ein Schalter für jede zusätzliche Zeile.
13. **Platziere deine Boxen**: **Meine Boxen verschieben** und **Positionen zurücksetzen**.
14. **Heilertest**: Knöpfe, die den Test und **Meine Karten** öffnen.
15. **Fertig eingerichtet**: welche Teile an sind, und ein Knopf zur Seite dazu, was jeder Teil macht.

![Die Anleitung Hier starten](docs/images/start-here.png)

## Die drei Stufen

- **Einstieg**: Alarme, eine Warnung vor schweren Treffern auf dich, was du aufrechterhältst (zuerst Heilung über Zeit) mit einer Warnung, wenn etwas ausläuft, das Horn und deine Kämpfe mit dem Todesrückblick.
- **Verliese**: all das, plus das Raster der Gruppen-Verbesserungen, die Box Beeinträchtigungen auf Gegnern und dein Wirkrhythmus.
- **Prüfungen**: all das, plus Warnungen vor schweren Treffern auf Gruppenmitglieder, Set-Timer und eine Trank-Erinnerung.

Eine Stufe zu wählen schaltet nichts ein. Sie markiert nur die Schalter dieser Stufe in Hier starten mit **(empfohlen)**. Jeden Schalter klickst du selbst an, und was du schon eingeschaltet hast, bleibt, wie es ist.

## Das Healer-Toolset-Fenster

Gib `/fheal` ein. Das funktioniert sofort, auch wenn nichts eingeschaltet ist. Fünf Reiter. Nichts darin sagt dir, welche Fähigkeit, welches Set oder welchen Championstern du nehmen sollst: Sie zeigen, was dein eigener Aufbau tut, und wie du dorthin kommst, entscheidest du.

- **Übersicht**: deine Rolle und Werte, was deine Leisten, passiven Klassenfähigkeiten und deine Ausrüstung geben, welche Teile an sind, dein letzter Kampf und deine letzte Heilerkarte.
- **Aufbau-Check**: die Arten von Heilung auf deinen Leisten (sofort, über Zeit, am Boden, Schadensschild, mehrere Spieler, ein Ziel), was dein Aufbau der Gruppe gibt, die Verbesserungen in deiner Box Gruppen-Verbesserungen, die nichts von dir gibt, deine Werte, was deine ausgerüsteten Championsterne für die Heilungen auf deinen Leisten tun (geprüft und gezeigt, nie empfohlen, wie im Tank Toolset), ob du bereit bist (Speise, Mundusstein, Ausrüstung, Waffenladung, leere Plätze, nicht verteilte Punkte) und Setboni oder Effekte, die nur von einer Leiste aus wirken. **Als Text kopieren**, um nach Rat zu fragen.
- **Deine Ausrüstung** (im Aufbau-Check), nur allgemein: wie viele Teile noch auf Gold aufgewertet werden können, unter deiner Stufe liegen oder keine Verzauberung oder keine Eigenschaft haben. Ein Set wird nie genannt.
- **Kämpfe**: deine gespeicherten Kämpfe, einer nach dem anderen, mit **Älter** und **Neuer** unten.
- **Test**: der Heilertest: was er braucht, die Stufen, dein letztes Ergebnis, **Test starten** und **Meine Karten**.
- **Lernen**: worin sich Heiler-Anleitungen einig sind (die Ergebnisse, jeweils mit der Stelle, an der das Addon sie zeigt), der Weg von Einstieg bis Prüfungen und kurze Warum-Karten hinter den Zahlen.

**Hier starten** und das Zahnrad für die Einstellungen sind oben im Fenster.

![Der Reiter Aufbau-Check](docs/images/setup-check.png)

![Der Reiter Lernen](docs/images/learn.png)

**Mit mehr als einem Rollen-Toolset.** Nutzt du zwei oder mehr von Furys Tank-, Heiler- und DPS-Toolset, sitzt über dem Fenster eine Reihe Rollen-Reiter (Tank, Heiler, DPS), die zwischen ihnen wechselt. Daneben sorgt **Meiner Gruppenrolle folgen** dafür, dass jeder Schalter "nur wenn ich ... bin" der Rolle folgt, die du für deine Gruppe gewählt hast.

**Zusammen mit den anderen Rollen-Toolsets.** **Beeinträchtigungen auf Gegnern** und **Set-Timer** sind in jedem Rollen-Toolset von Fury dieselben Boxen. Sind mehrere installiert, erscheint jede Box nur einmal, zuerst aus dem Toolset deiner Gruppenrolle. Die Warnung vor einem schweren Treffer auf dich bleibt still, solange die Kampfwarnung des Tank Toolset an ist. Karten aus mehr als einer Rolle teilen sich einen Prüfcode, den der Prüfbefehl jedes Rollen-Toolsets liest. **Ausrüstung vergleichen** im Reiter Setup-Check speichert deine Werte und zeigt nach einem Ausrüstungswechsel, was gestiegen oder gesunken ist.

## Die Boxen

**Alarme.** Was dich gerade braucht, das Dringendste zuerst: kommende schwere Treffer, wenig Leben (du, der Tank, dann die anderen), negative Effekte, die du entfernen kannst, tote Gruppenmitglieder, Ressourcen am Ende, eine Verbesserung, die gleich ausläuft, und wie viele außerhalb deiner Heilreichweite sind. Warnungen vor schweren Treffern nennen den Angriff und zählen herunter. Sie können einen Ton abspielen; wähle den Spielton und klicke Test, um ihn zu hören. Sie sagen dir nie, was du tun sollst. Blocken, ausweichen oder rausgehen ist deine Entscheidung.

**Was du aufrechterhältst.** Wie lange im Kampf alles aktiv war, was du gibst: Heilung über Zeit, Verbesserungen für die Gruppe, Beeinträchtigungen auf dem Boss, Synergien und Set-Effekte. Sie werden aus deinen Leisten, passiven Klassenfähigkeiten und deiner Ausrüstung gelesen, du musst also nichts einrichten. Eine Synergie zählt nach jedem Wirken 20 Sekunden lang als aktiv, weil jeder Spieler eine Synergie nur alle 20 Sekunden nehmen kann. Kanalisierte Heilungen zählen nicht als Heilung über Zeit. Zusätzliche Zeilen nach Wahl: eine rote Warnung, wenn etwas ausgelaufen ist, das du aufrechterhältst, deine Fähigkeiten pro Minute mit der Anzahl, vor der ein leichter Angriff kam, und eine goldene Zeile, wenn dein Trank im Schnellzugriff bereit ist.

Überheilungs-Zähler, jeder mit eigenem Schalter: Ink-Scribe's Verve (Arkanist), Spell Power Cure, Maligalig's Maelstrom und Enlivening Overflow.

**Gruppen-Verbesserungen.** Eine Zeile pro Gruppenmitglied, eine Spalte pro Verbesserung, mit den verbleibenden Sekunden. Eine grüne Zahl kommt von dir, blau von jemand anderem, ein rotes x fehlt, ein graues - ist außerhalb deiner Heilreichweite. **Nur wem etwas fehlt** blendet alle aus, die versorgt sind. Wähle die Spalten in Hier starten. Es funktioniert in jedem Gebiet.

**Beeinträchtigungen auf Gegnern.** Der Boss und dein aktuelles Ziel, jeweils mit Namen: jede größere und kleinere Beeinträchtigung (Major und Minor) und jede Beeinträchtigung von dir mit den verbleibenden Sekunden, golden unter 3 Sekunden, und ein rotes x für eine Beeinträchtigung, die deine Leisten geben, die aber nicht darauf liegt. Das Spiel verbirgt einige Effekte anderer Spieler, daher zeigen ein paar Zeilen vielleicht nur deine eigenen.

**Horn.** Mit einem Kriegshorn auf der Leiste: ob es bereit ist und wann die Major Force von jemand anderem schon aktiv ist. Keine Leisten für Magicka, Ausdauer oder ultimative Fähigkeit, weil das Spiel sie schon zeigt.

**Set-Timer.** Eine Zeile für jedes Set, das du trägst und dessen Bonus eine Abklingzeit hat: bereit, oder die Sekunden, bis es wieder auslösen kann. Was du trägst, entscheidet, was erscheint. In einem nicht englischen Spielclient lässt sich die Abklingzeit nicht lesen; dann zeigt die Zeile, wie lange das letzte Auslösen her ist.

**Wann eine Box erscheint.** Jede Box hat dieselben drei Einstellungen: **Nur im Kampf**, **Nur wenn meine Gruppenrolle Heilung ist** (damit sie still bleibt, wenn du Schaden machst oder tankst) und **Nach einem Kampf**: Die Box verschwindet sofort, bleibt 1 bis 10 Minuten offen, damit du sie lesen kannst, oder bleibt, bis du sie mit dem kleinen X darüber (oder `/fheal close`) schließt.

## Kämpfe

Klicke auf den Reiter **Kämpfe**, oder gib `/fheal fights` ein. Schalte zuerst **Kämpfe behalten** ein (Healer-Toolset-Einstellungen > Kämpfe, oder der Schritt Kämpfe in Hier starten). Deine letzten 10 Kämpfe: Zauber pro Minute, zu frühe Neuwirkungen, gewirkte Heilung und Überheilung, rohe Heilung pro Sekunde (mit Überheilung), aktive Zeit, Einbrüche unter die Hälfte deines Durchschnitts, vor wie vielen Fähigkeiten ein leichter Angriff kam, Zeit auf deiner zweiten Leiste, Heilung nach Fähigkeit mit der längsten Lücke jeder Fähigkeit, deine Gruppen-Verbesserungen auf jedem Spieler während des Bosses, was du aufrechterhalten hast, die Synergien, die du gegeben hast, und deine Ressourcen (niedrigster Stand, Zeit leer, Zeit voll). Jede Zahl hängt vom Kampf ab: keine davon ist eine Bestehensgrenze.

**Weitere Fakten (nur zur Information)**: ein Schalter pro Zeile, für Spieler, die sie wollen: Anteil der Sofortheilungen, wann jeder deiner Effekte nach dem Pull zuerst aktiv war, Aus dem Gleichgewicht auf dem Gegner, deine Waffenverzauberungen auf dem Gegner, Stapel deiner stapelnden Beeinträchtigungen, die Rüstung, die die Beeinträchtigungen und Verzauberungen der Gruppe dem Gegner nehmen (ein instanzierter Gegner hat 18.200), erreichte Spieler pro Wirken deiner Gruppen-Verbesserungen, deine Magicka, wenn das Gruppenleben schnell fiel, gewonnene und gewirkte ultimative Fähigkeit, die Effekte für verursachte Heilung auf dir bei deinen größten Heilungen und (im Aufbau-Check) die Zahl deines Mundussteins mit deinen Divines-Teilen. Nichts davon wird bewertet oder im Heilertest gezählt.

**Begegnungsprotokoll in Verliesen und Prüfungen** schaltet das Begegnungsprotokoll des Spiels ein, wenn du ein Gruppenverlies oder eine Prüfung betrittst, und wieder aus, wenn du gehst, für Spieler, die ihre Protokolle hochladen.

Der Todesrückblick zeigt für jeden Tod die letzten 5 Sekunden Leben dieses Spielers und deine Heilungen auf ihn, und ob er in deiner Heilreichweite war.

Die gewirkte Heilung wird gezeigt, damit du deine eigenen Kämpfe vergleichen kannst. Sie wird nie bewertet.

Weitere Schalter: **Nur Bosskämpfe**, **Kürzester behaltener Kampf**, **Den Kampf öffnen, wenn er endet** und **Nur wenn meine Gruppenrolle Heilung ist**.

**Zwischen den Toolsets geteilt.** Mit zwei oder mehr Rollen-Toolsets von Fury zeigt jeder Reiter Kämpfe auch, was die anderen zum selben Kampf gespeichert haben, unter **Derselbe Kampf: <Rolle>**. Kämpfe und Karten merken sich außerdem den Build, den du in Furys Armory Toolset geladen hattest, angezeigt als **Armory-Toolset-Build: <Name>**.

## Der Heilertest

Ein 10-Minuten-Test an einer Übungspuppe in deinem Haus. Target Centurion, Robust Refabricated ist die dafür gemachte: eine Veteranen-Verlies-Puppe ohne Verbesserungen. Die Stufen werden wie bei der Qualifikationskarte des Tank Toolset gezählt.

Klicke auf den Reiter **Test**, oder gib `/fheal test` ein. Du musst in einem Haus sein, allein (keine Gruppe, kein Gefährte draußen), mit eingeschaltetem Begegnungsprotokoll. Klicke auf **Test starten**: Die Uhr läuft, sobald dein Kampf mit der Puppe beginnt.

- **Basic**: gleichmäßiges Wirken (40 oder mehr Zauber pro Minute, 50 bis 60 ist das Ziel), nie ganz leer, und eine Heilung über Zeit 80 % der Zeit aktiv.
- **Advanced**: Basic, und 3 deiner Verbesserungen, Beeinträchtigungen, Synergien oder Set-Effekte 50 % oder mehr der Zeit aktiv, in der sie aktiv sein konnten.
- **Expert**: Basic, und 5 davon 80 % oder mehr.

Bestehst du, bekommst du eine Heiler-Qualifikationskarte mit einem Code, den jeder mit dem Addon prüfen kann (`/fheal verify CODE @account`), und einem Knopf **Für Discord kopieren**.

Deine 10 neuesten Karten bleiben unter **Meine Karten** erhalten. Der Code erkennt eine bearbeitete Karte. Der echte Beweis ist das Begegnungsprotokoll dieses Kampfes.

**Seite 2 und Behalten.** **Seite 2** auf einer Karte zeigt alles, was der Testkampf aufgezeichnet hat: Wirken, Tode, was du aufrechterhalten hast, jede Fähigkeit, jedes Gruppenmitglied und Ressourcen. Karten von vor 2026.12.21.13 haben keine Seite 2. **Behalten** hebt eine Karte auf: Bis zu 5 behaltene Karten bleiben zusätzlich zu den 10 neuesten. Eine Karte zeigt auch den Armory-Toolset-Build, mit dem sie verdient wurde.

**Deine Karten in jeder Rolle.** Ist ein weiteres Rollen-Toolset von Fury installiert, listet der Reiter Test die neueste Karte jeder Rolle mit Stufe, Datum und Prüfbefehl.

## In jeder Rolle gleich

Fury's Tank, Healer und DPS Toolset haben dasselbe Fenster, dieselben Reiter, dieselben Namen und dieselben Einstellungen. So weißt du immer, wo du nachsehen musst, egal was du spielst.

- **Battle Box**: deine Zahlen für den laufenden Kampf. Tank: Spott- und Block-Zeit, erlittener Schaden, erhaltene Heilung. Heiler: Heilung pro Sekunde und Überheilung. DPS: Schaden pro Sekunde und Boss-Schaden.
- **Deine Tracker**: Wähle im Reiter **Tracker** Effekte aus deinem letzten Kampf: auf dir, auf der Gruppe oder auf dem Gegner. Jeder bekommt eine Zeile in einer eigenen Box mit den Restsekunden, und wie lange er aktiv war, steht im Reiter **Kämpfe**. Bis zu 12 pro Rolle. Du kannst die Liste einer anderen Rolle kopieren.

Wenn zwei oder mehr der drei installiert sind:

- Jedes Toolset zeigt seine Boxen nur, solange du seine Rolle spielst. **Meiner Gruppenrolle folgen** schaltet das ab.
- `/frole` öffnet das Toolset der Rolle, die du gewählt hast. Die anderen Wörter gehen auch: `/frole fights`, `/frole setup` und so weiter.
- **Alle Rollen-Toolsets** ist die erste Box auf der Einstellungsseite. Jede gemeinsame Box und jeder gemeinsame Schalter hat dort eine Liste: Hake Tank, Heiler oder DPS an.
- **Gleiche Positionen in diesen Rollen**: Die Boxen, die jede Rolle hat, stehen in den angehakten Rollen am selben Platz. Verschiebst du eine, verschiebt sie sich auch in den anderen.

## Befehle und Tasten

- `/fheal` öffnet das Healer-Toolset-Fenster: deine Rolle und Werte, was deine Leisten, passiven Klassenfähigkeiten und Ausrüstung geben, welche Teile an sind, dein letzter Kampf und deine letzte Heilerkarte.
- `/fheal start` öffnet Hier starten.
- `/fheal guide` öffnet eine Seite dazu, was jeder Teil macht.
- `/fheal close` räumt die Boxen weg, die nach einem Kampf offen bleiben.
- `/fheal fights` öffnet den Reiter Kämpfe. `/fheal test` öffnet den Reiter Test. `/fheal card` zeigt deine letzte Karte.
- `/fheal settings` öffnet die Einstellungen. `/fheal options` macht dasselbe.
- `/fheal move` lässt dich die Boxen ziehen. Gib es noch einmal ein, um sie zu sperren.
- `/fheal verify CODE @account` prüft die Karte von jemandem.
- `/fheal skills` gibt aus, was das Addon aus deinen Leisten, passiven Klassenfähigkeiten und deiner Ausrüstung gelesen hat.
- `/fheal ids` prüft die Effekt-IDs gegen ihre englischen Namen (mit englischem Spielclient).
- `/fheal help` listet alle auf.
- `/furyheal` macht dasselbe, falls ein anderes Addon `/fheal` benutzt.

**Tasten:** Drücke Esc, klicke auf **Steuerung**, dann auf **Fury's Addons**. Unter **Fury's Healer Toolset** kannst du Tasten für das Öffnen des Fensters, **Meine Boxen verschieben** und das Öffnen des Heilertests festlegen. Anfangs ist keine Taste belegt.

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
