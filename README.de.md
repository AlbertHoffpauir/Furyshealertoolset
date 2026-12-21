# Fury's Healer Toolset

[English](README.md) | **Deutsch** | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

*Maschinelle Übersetzung des englischen README. Bei Abweichungen gilt das englische Original. Das Addon zeigt seine Texte in der Sprache deines Spielclients.*

**KI-Hinweis:** Der Code dieses Addons wurde mit Hilfe eines KI-Programmierassistenten (Claude von Anthropic) nach meinen Entwürfen und Anweisungen geschrieben. Ich teste jede Version im Spiel mit meinen eigenen Charakteren, bevor sie erscheint, und ich pflege sie. Bitte melde jedes Problem in den Kommentaren.

**Was dich gerade braucht, was du aufrechterhältst, wer deine Verbesserungen hat und wie deine Kämpfe liefen. An einem Ort.**

> **Alphatest.** Dieses Addon ist noch in Entwicklung. Es braucht echte Rückmeldungen von Heilern, um ausgereift zu werden. Wenn etwas falsch ist, fehlt oder dich stört, schreib es mir bitte in die [Kommentare](https://www.esoui.com/downloads/info5265-FurysHealerToolset.html#comments).

Heilen in ESO heißt, viele Dinge gleichzeitig im Blick zu haben, und die Werkzeuge dafür sind über viele Stellen verteilt. Dieses Addon bringt, worauf ein Heiler achtet, in ein paar kleine Boxen, die du verschieben kannst, gibt dir nach jedem Kampf eine Übersicht und hat einen 10-Minuten-Heilertest mit einer Karte, die du teilen kannst.

Es ist für Heiler gemacht, die gerade anfangen, und hilft weiter, wenn du in Verliese und Prüfungen hineinwächst.

## Was du brauchst

Du brauchst diese kostenlosen Bibliotheken. Suche in Minion nach jeder einzelnen und installiere sie.

- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (Version 43 oder neuer). Sie erstellt die Einstellungsseite.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.21.01 oder neuer). Sie enthält den Look, die Pop-ups und Einstellungsfenster, die alle Fury-Addons teilen.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 oder neuer), von votan, Sharlikran und Dack. LibFury braucht sie.

Das Addon ist für Tastatur und Maus gemacht. Für den Gamepad-Modus ist es weder gebaut noch getestet.

## Deine ersten fünf Minuten

1. Installiere das Addon und die Bibliotheken, dann starte das Spiel.
2. Gib `/fheal` im Chat ein und drücke Enter (oder klicke auf das Healer-Toolset-Symbol im Command Center). Das Healer-Toolset-Fenster öffnet sich, und beim ersten Mal öffnet sich **Hier starten** darüber: eine Anleitung in einem eigenen Fenster, ein Teil pro Schritt, mit den echten Schaltern darin.
3. Wähle bei **Wo stehst du als Heiler?** **Einstieg**, **Verliese** oder **Prüfungen**, oder schalte jeden Teil in den folgenden Schritten selbst ein.
4. Klicke bei **Platziere deine Boxen** auf **Meine Boxen verschieben** und ziehe jede Box dorthin, wo du sie haben willst. Klicke **Fertig** oder drücke Esc, dann kommt die Anleitung zurück.
5. Heile etwas.

## Die drei Stufen

- **Einstieg**: Alarme, eine Warnung vor schweren Treffern auf dich, was du aufrechterhältst (zuerst Heilung über Zeit), das Horn und die Kampfübersicht mit ihrem Todesrückblick.
- **Verliese**: all das, plus das Raster der Gruppen-Verbesserungen.
- **Prüfungen**: all das, plus Warnungen vor schweren Treffern auf Gruppenmitglieder, damit du vor dem Treffer heilen kannst.

Eine Stufe schaltet nur ein. Du kannst jede Box weiterhin von Hand ein- oder ausschalten.

## Die Boxen

**Alarme.** Was dich gerade braucht, das Dringendste zuerst: kommende schwere Treffer, wenig Leben (du, der Tank, dann die anderen), negative Effekte, die du entfernen kannst, tote Gruppenmitglieder, Ressourcen am Ende, eine Verbesserung, die gleich ausläuft, und wie viele außerhalb deiner Heilreichweite sind. Warnungen vor schweren Treffern nennen den Angriff und zählen herunter. Sie können einen Ton abspielen; wähle den Spielton und klicke Test, um ihn zu hören. Sie sagen dir nie, was du tun sollst. Blocken, ausweichen oder rausgehen ist deine Entscheidung.

**Was du aufrechterhältst.** Wie lange im Kampf alles aktiv war, was du gibst: Heilung über Zeit, Verbesserungen für die Gruppe, Beeinträchtigungen auf dem Boss, Synergien und Set-Effekte. Sie werden aus deinen Leisten, passiven Klassenfähigkeiten und deiner Ausrüstung gelesen, du musst also nichts einrichten. Eine Synergie zählt nach jedem Wirken 20 Sekunden lang als aktiv, weil jeder Spieler eine Synergie nur alle 20 Sekunden nehmen kann.

Überheilungs-Zähler, jeder mit eigenem Schalter: Ink-Scribe's Verve (Arkanist), Spell Power Cure, Maligalig's Maelstrom und Enlivening Overflow.

**Gruppen-Verbesserungen.** Eine Zeile pro Gruppenmitglied, eine Spalte pro Verbesserung. Grün kommt von dir, blau deckt jemand anderes ab, rot fehlt. Wähle die Spalten in Hier starten. Es funktioniert in jedem Gebiet.

**Horn.** Mit einem Kriegshorn auf der Leiste: ob es bereit ist und wann die Major Force von jemand anderem schon aktiv ist. Keine Leisten für Magicka, Ausdauer oder ultimative Fähigkeit, weil das Spiel sie schon zeigt.

## Kampfübersicht

Gib `/fheal fight` ein. Deine letzten 10 Kämpfe: Zauber pro Minute, zu frühe Neuwirkungen, gewirkte Heilung und Überheilung, was du aufrechterhalten hast, die Synergien, die du gegeben hast, und deine Ressourcen.

Der Todesrückblick zeigt für jeden Tod die letzten 5 Sekunden Leben dieses Spielers und deine Heilungen auf ihn, und ob er in deiner Heilreichweite war.

Die gewirkte Heilung wird gezeigt, damit du deine eigenen Kämpfe vergleichen kannst. Sie wird nie bewertet.

## Der Heilertest

Ein 10-Minuten-Test an einer Übungspuppe in deinem Haus. Target Centurion, Robust Refabricated ist die dafür gemachte: eine Veteranen-Verlies-Puppe ohne Verbesserungen. Die Stufen werden wie bei der Qualifikationskarte des Tank Toolset gezählt.

- **Basic**: gleichmäßiges Wirken (40 oder mehr Zauber pro Minute, 50 bis 60 ist das Ziel), nie ganz leer, und eine Heilung über Zeit 80 % der Zeit aktiv.
- **Advanced**: Basic, und 3 deiner Verbesserungen, Beeinträchtigungen, Synergien oder Set-Effekte 50 % oder mehr der Zeit aktiv, in der sie aktiv sein konnten.
- **Expert**: Basic, und 5 davon 80 % oder mehr.

Bestehst du, bekommst du eine Heiler-Qualifikationskarte mit einem Code, den jeder mit dem Addon prüfen kann (`/fheal verify CODE @account`), und einem Knopf **Für Discord kopieren**.

Jede Box und die Kampfübersicht haben **Nur wenn meine Gruppenrolle Heilung ist**, damit sie still bleiben, wenn du Schaden machst oder tankst.

## Befehle

- `/fheal` öffnet das Healer-Toolset-Fenster: deine Rolle und Werte, was deine Leisten, passiven Klassenfähigkeiten und Ausrüstung geben, welche Teile an sind, dein letzter Kampf und deine letzte Heilerkarte.
- `/fheal start` öffnet Hier starten.
- `/fheal guide` öffnet eine Seite dazu, was jeder Teil macht.
- `/fheal settings`, `/fheal fight`, `/fheal test`, `/fheal card`, `/fheal move`.
- `/fheal skills` gibt aus, was das Addon aus deinen Leisten, passiven Klassenfähigkeiten und deiner Ausrüstung gelesen hat.
- `/fheal ids` prüft die Effekt-IDs gegen ihre englischen Namen (mit englischem Spielclient).
- `/fheal help` listet alle auf.

## Gut zu wissen

- Das Spiel sagt Addons nicht, wer deine Synergien genommen hat, deshalb zählt die Übersicht die Synergien, die du gegeben hast, nicht wer sie genommen hat.
- Fähigkeiten, Verbesserungen und Sets werden in der Sprache deines Spielclients gelesen. Außerhalb von Englisch ist das neu: Fehlt eine deiner Fähigkeiten bei Was du aufrechterhältst, sag es bitte in den Kommentaren.
- Wenn du ein Addon hast, das dieselbe Aufgabe wie eine dieser Boxen erfüllt, schalte eines davon aus, damit sie sich nicht in die Quere kommen.

## Sprachen

Das Addon folgt deinem Spielclient: English, Deutsch, Français, Español, Русский, 日本語 und 简体中文. Dieses README in jeder Sprache: [English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

## Lizenz

Siehe [LICENSE](FurysHealerToolset/LICENSE).
