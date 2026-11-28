<!-- Vorlage für die Projekt-CLAUDE.md. Vorhandene CLAUDE.md ergänzen, nicht ersetzen.
     Nur Belegbares eintragen, Rest beim Nutzer erfragen. Zustand beschreiben, keine Historie. -->

## Produkt

<!-- Was ist das Projekt, für wen? 2–3 Sätze. -->

## Stack

<!-- Sprache/Framework, Laufzeitversion und wo sie festgelegt ist. -->

- Start: `<Befehl>`
- Test: `<Befehl>`
- Build: `<Befehl>`
- Pflicht-Check vor Merge: `<Befehl oder CI-Job>`

## Ablauf pro Feature

Dieses Projekt arbeitet mit dem Plugin feature-flow (Skill `feature-flow`, setzt Superpowers voraus):
Spezifikation → Architektur → Plan → Build → unabhängige Prüfung.

- Übersicht: `docs/features/INDEX.md`, Ist-Zustand: `docs/architektur.md`
- Freigaben (Spec, Abschluss) gibt nur der Nutzer.
- Sicherer Haltepunkt: <z. B. ein PR pro Aufgabe, Merge nur mit grünem Pflicht-Check>
- Dev-Instanz für die Prüfung: <Adresse oder Startbefehl>
- Freigabe für Live-Deploy: <z. B. Tag, nur durch den Nutzer>

## Dokumentrechte

| Dokument | Agent darf |
|---|---|
| Spec `F<nn>-<name>.md` | entwerfen; nach Freigabe nur mit Zustimmung des Nutzers ändern |
| `INDEX.md` | Status pflegen; Freigabe-Status nur nach Zustimmung |
| `architektur.md` | nach Freigabe eines Features aktualisieren |
| Plan `F<nn>-plan.md` | anlegen, Fortschritt pflegen; `[Nutzer]`-Aufgaben nicht abhaken |
| Prüfbericht | nur der Prüfer-Sub-Agent |

## Konventionen

<!-- Projektspezifisch: Branch-Namen, Commit-Stil, Code-Stil, Sprache der Oberfläche. -->
