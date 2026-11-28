# feature-flow

Claude-Code-Plugin für einen festen Feature-Ablauf mit Freigaben durch den Nutzer: **Spezifikation → Architektur → Plan → Build → unabhängige Prüfung**. Jedes Akzeptanzkriterium hat eine stabile ID, die sich von der Spec über Plan und Test bis in den Prüfbericht verfolgen lässt. Eine eingebaute Overengineering-Bremse hält den Agenten beim vereinbarten Umfang.

feature-flow ist ein schlankes Delta zu [Superpowers](https://github.com/obra/superpowers): Planerstellung, TDD, Sub-Agent-Ausführung, Review und Debugging kommen von dort.

## Voraussetzung

Claude Code mit installiertem Superpowers-Plugin:

```
/plugin install superpowers@claude-plugins-official
```

## Installation

```
/plugin marketplace add benno-mueller/feature-flow
/plugin install feature-flow@feature-flow
```

Updates: `/plugin marketplace update feature-flow`.

## Benutzung

Der Skill startet von selbst, wenn du in einem Projekt ein Feature, eine Änderung oder einen Bugfix anfragst. Ausdrücklich aufrufen kannst du ihn mit `/feature-flow` (bei Namenskonflikten `/feature-flow:feature-flow`):

| Aufruf | Wirkung |
|---|---|
| `/feature-flow setup` | Legt `CLAUDE.md`-Abschnitte und `docs/features/INDEX.md` an und prüft die Leitplanken des Projekts |
| `/feature-flow <Anfrage>` | Ordnet die Anfrage einer Größenklasse zu und startet den Ablauf |
| `/feature-flow status` | Wo stehe ich, was ist der nächste Schritt? |
| `/feature-flow audit` | Listet Lücken im Setup (keine automatischen Korrekturen) |

Alle Dokumente entstehen im Projekt unter `docs/` und gehören dem Projekt; ein Plugin-Update überschreibt nichts davon.

## Die fünf Phasen

In der **Spezifikation** fragt der Agent den Nutzer Frage für Frage, was gebraucht wird, und schreibt prüfbare Akzeptanzkriterien auf; ohne Freigabe geht es nicht weiter. Die **Architektur** ordnet jedem Kriterium eine Komponente zu und listet, was nur der Nutzer selbst erledigen kann. Der **Plan** zerlegt die Arbeit in Aufgaben mit Bezug auf die Kriterien und prüft, dass keines fehlt. Im **Build** entsteht pro Kriterium erst ein fehlschlagender Test, dann der Code, mit festen Haltepunkten und eingefrorener Spec. Die **unabhängige Prüfung** übernimmt ein Sub-Agent ohne Build-Kontext gegen die laufende Anwendung; erst nach Bestätigung des Prüfberichts durch den Nutzer gilt ein Feature als freigegeben. Wie viel Dokumentation entsteht, richtet sich nach der Größenklasse (klein, mittel, groß).

## Anforderungen

Die IDs in [ENTSCHEIDUNGEN.md](ENTSCHEIDUNGEN.md) (`ANF-…`, `NF-…`, `B-…`) verweisen auf die nicht veröffentlichte Anforderungsbeschreibung `ANFORDERUNGEN.md`.

## Lizenz

[MIT](LICENSE)
