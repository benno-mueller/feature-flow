# Entscheidungen

## Grundanforderungen (vom Auftraggeber ergänzt)

| ID | Entscheidung |
|---|---|
| G-01 | Keine persönlichen Informationen über den Auftraggeber oder seine Infrastruktur im Plugin. Skill-Texte sprechen vom „Nutzer“; Aufgaben für Menschen heißen `[Nutzer]`. |
| G-02 | Allgemein nutzbar für jeden: Projektabläufe (PR, Check, Tag, Deploy) nur als Platzhalter bzw. Beispiel. |

## Offene Entscheidungen

| ID | Entscheidung | Herkunft |
|---|---|---|
| D1 | Basis: Superpowers | Empfehlung übernommen |
| D2 | Nur Claude Code in Version 1 | Empfehlung übernommen |
| D3 | Architektur-Freigabe nur bei Größenklasse „groß“ | Empfehlung übernommen |
| D4 | GitHub (öffentlich) als Quelle, zusätzlicher Spiegel | vom Auftraggeber entschieden |
| D5 | Aufgabe = ein PR, 1–3 AKs, wenige Dateien | Empfehlung übernommen |
| D6 | Plugin- und Skill-Name `feature-flow` | vom Auftraggeber entschieden |

## Auslegungen

| ID | Auslegung |
|---|---|
| ANF-02.2 / ANF-09.1 | Bei „mittel“ steht die Architektur als eigener Abschnitt am Ende der Spec-Datei; nur dort ist Technik erlaubt. |
| NF-03 / G-01, G-02 | Das Beispielprofil beschreibt einen allgemeinen Stack ohne Bezug zur Umgebung des Auftraggebers. |
| ANF-01.3 | Der Status steht nur im Index, nicht in der Spec (Spec-Verbot aus ANF-02.2). |

## Nachverfolgung ID → Datei/Abschnitt

| ID | Datei/Abschnitt |
|---|---|
| B-01, B-02 | `skills/feature-flow/SKILL.md` Einleitung; `references/spezifikation.md` §2 |
| B-03 | gesamte Struktur; diese Tabelle |
| ANF-01.1 | `templates/claude-md-abschnitt.md`; `SKILL.md` Projektgedächtnis |
| ANF-01.2 | `templates/index.md`; `SKILL.md` Projektgedächtnis |
| ANF-01.3 | `SKILL.md` Grundregeln, Status; `templates/index.md` |
| ANF-01.4 | `SKILL.md` Grundregeln; Kommentare in `templates/index.md`, `templates/claude-md-abschnitt.md` |
| ANF-02.1 | `references/spezifikation.md` §1; `SKILL.md` Phase 1 |
| ANF-02.2 | `templates/spec.md`; `references/spezifikation.md` §3 |
| ANF-02.3 | `templates/spec.md`; `references/spezifikation.md` §3; `SKILL.md` Grundregeln |
| ANF-02.4 | `references/spezifikation.md` §2; `SKILL.md` Grundregeln |
| ANF-02.5 | `references/spezifikation.md` §4; `SKILL.md` Phase 1 |
| ANF-08.3 | `SKILL.md` Grundregeln |
| NF-01 | `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` |
| NF-02 | `SKILL.md` mit Verweisen auf `references/`, `templates/` |
| NF-04 | alle Dateien deutsch; `SKILL.md` Grundregeln |
| G-01, G-02 | alle Dateien |
