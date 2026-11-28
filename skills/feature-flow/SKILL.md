---
name: feature-flow
description: Fester Feature-Ablauf Spezifikation → Architektur → Plan → Build → unabhängige Prüfung, mit Freigaben durch den Nutzer, stabilen Akzeptanzkriterien-IDs und Overengineering-Bremse. Ergänzt Superpowers. Verwende diesen Skill immer, wenn in einem Projekt mit docs/features/ ein neues Feature, eine Änderung, ein Bugfix oder eine Prüfung ansteht, wenn der Nutzer fragt „wo stehe ich?“ oder ein Projekt für diesen Ablauf eingerichtet oder geprüft werden soll – auch wenn er den Skill nicht ausdrücklich nennt.
argument-hint: "[Anfrage | status | audit | setup]"
---

# feature-flow

Jedes Feature durchläuft **Spezifikation → Architektur → Plan → Build → unabhängige Prüfung**. Jede Akzeptanzkriterium-ID (AK-ID) zieht sich als roter Faden durch alle Dokumente bis in den Prüfbericht. So lässt sich am Ende für jedes Kriterium belegen, dass es gebaut und geprüft wurde, und für jede Codezeile, wozu sie da ist.

Dieser Skill ist ein **Delta zu Superpowers**. Brainstorming, Planerstellung, TDD, Sub-Agent-Ausführung, Review und Debugging kommen von dort; hier steht nur, was zusätzlich gilt. Fehlt Superpowers, sage das dem Nutzer und verweise auf die README dieses Plugins.

## Grundregeln

- **Freigaben gibt nur der Nutzer.** Die Status `spec-freigegeben` und `freigegeben` setzt du erst nach seiner ausdrücklichen Zustimmung. Schweigen, „passt schon“ zu einer anderen Frage oder ein grüner Check sind keine Freigabe.
- **Zustand statt Geschichte.** `CLAUDE.md`, `INDEX.md` und alle Dokumente beschreiben, wie es *ist*. Keine Sitzungsprotokolle, keine Bugfix-Notizen, keine „heute gemacht“-Einträge; dafür gibt es Git.
- **IDs sind stabil.** Feature-IDs `F<nn>` und AK-IDs `F<nn>-AK<nn>` werden nie neu vergeben oder umnummeriert. Entfällt etwas, markiere es als `entfallen`.
- **Fragen einzeln**, jeweils mit deiner Empfehlung, über das Frage-Werkzeug (AskUserQuestion).
- **Sprache:** Deutsch in allen erzeugten Dokumenten.
- **Projekteigenes bleibt im Projekt.** Anpassungen gehören in die `CLAUDE.md` oder nach `docs/` des Projekts, nie in diesen Skill.

## Einstieg

Ordne die Anfrage zuerst zu:

| Anfrage | Vorgehen |
|---|---|
| `setup` oder Projekt ohne `docs/features/INDEX.md` | Projektgedächtnis anlegen (unten) |
| neues Feature, Änderung, Bugfix | Größenklasse bestimmen, dann Phasen |

## Projektgedächtnis

Das Gedächtnis besteht aus genau drei Dingen. Mehr braucht ein frischer Chat nicht, um weiterzumachen.

1. **`CLAUDE.md`** im Projekt nach [templates/claude-md-abschnitt.md](templates/claude-md-abschnitt.md). Gibt es schon eine `CLAUDE.md`, ergänze die fehlenden Abschnitte und ersetze nichts. Fülle nur aus, was du im Projekt belegen kannst (z. B. Befehle aus `package.json`); den Rest fragst du nach.
2. **`docs/features/INDEX.md`** nach [templates/index.md](templates/index.md): die einzige Feature-Übersicht.
3. **`docs/architektur.md`**: Ist-Zustand des Systems (Baustein Architektur).

Ablage im Projekt:

```
docs/architektur.md               Ist-Zustand, projektweit
docs/features/INDEX.md            Übersicht: ID, Name, Status, Link
docs/features/F<nn>-<name>.md     Spezifikation (ein Feature, eine Datei)
docs/features/F<nn>-architektur.md   Feature-Architektur (nur Klasse „groß“)
docs/features/F<nn>-plan.md       Plan mit Fortschritt
docs/features/F<nn>-pruefbericht.md  Prüfbericht
```

Weise Superpowers diese Pfade zu, statt der Standardpfade unter `docs/superpowers/`.

### Status

`idee → spec-freigegeben → architektur-freigegeben → geplant → in-build → in-pruefung → freigegeben`

Pflege den Status nur im Index, nicht in der Spec. Setze ihn beim Übergang in die nächste Phase.

## Phase 1: Spezifikation

Lies [references/spezifikation.md](references/spezifikation.md), bevor du eine Spec anlegst oder erweiterst. Kurzfassung:

- Prüfe zuerst, ob die Anfrage zu einem bestehenden Feature gehört. Dann erweitere dessen Spec. Im Zweifel fragst du.
- Interview mit einer Frage pro Runde; erfinde keine Anforderungen, Unklares kommt in „Offene Fragen“.
- Spec nach [templates/spec.md](templates/spec.md), Index-Eintrag mit Status `idee`.
- Ende mit der Freigabefrage. Ohne Freigabe geht es nicht weiter.
