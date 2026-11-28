# Spezifikation

Die Spec beschreibt, **was** ein Feature für wen leisten soll, nicht wie es gebaut wird. Sie ist der Maßstab für Plan, Tests und Prüfung, deshalb muss jedes Kriterium ohne Interpretation mit Ja oder Nein beantwortbar sein.

## 1 Feature zuordnen

1. Lies `docs/features/INDEX.md` und die Specs der Features, die thematisch passen könnten.
2. Gehört die Anfrage zu einem bestehenden Feature, erweitere dessen Spec. Neue AKs bekommen die nächste freie Nummer, bestehende AKs behalten ihre ID.
3. Ist die Zuordnung unklar, frag den Nutzer mit deiner Empfehlung („gehört zu F03, weil …“).
4. Nur ein wirklich neues Feature bekommt die nächste freie Nummer `F<nn>` und die Datei `docs/features/F<nn>-<name>.md` (`<name>` kurz, Kleinbuchstaben, Bindestriche).

Eine Spec pro Feature hält die Kette Anforderung → Test → Bericht an einer Stelle zusammen. Verteilte Specs erzeugen Widersprüche.

## 2 Interview

Nutze die Gesprächsführung aus `superpowers:brainstorming` mit diesen Abweichungen:

- **Eine Frage pro Runde** über AskUserQuestion, jeweils mit einer als „(Empfehlung)“ markierten Option. Mehrere Fragen gleichzeitig führen zu flüchtigen Antworten.
- **Keine Technikfragen.** Lösungsansätze gehören in die Architektur, nicht in die Spec.
- **Nichts erfinden.** Was der Nutzer nicht gesagt hat und du nicht aus dem Projekt belegen kannst, kommt unter „Offene Fragen“, nicht als Kriterium.
- Frag nur, bis die Pflichtabschnitte tragen. Lieber eine offene Frage stehen lassen als zehn Runden drehen.
- **Ablage und Übergabe:** Schreibe die Spec nach `docs/features/` gemäß Vorlage, nicht als Design-Dokument unter `docs/superpowers/specs/`. Am Ende steht die Freigabefrage, keine direkte Übergabe an `superpowers:writing-plans`.

## 3 Inhalt

Pflichtabschnitte stehen in [../templates/spec.md](../templates/spec.md). Nicht in die Spec gehören: Technik, Code, Dateinamen, Status, Datum. Status steht im Index, Datum in Git.

Akzeptanzkriterien:

- ID `F<nn>-AK<nn>`, stabil, nie umnummeriert; entfallene AKs bleiben mit Vermerk `entfallen` stehen.
- Muster: **Ausgangslage → Handlung → erwartetes Ergebnis**.
- Einzeln prüfbar: ein Ergebnis pro AK. Enthält ein Kriterium „und“ zwischen zwei Ergebnissen, teile es.
- Beobachtbar formuliert: Was sieht oder erhält der Nutzer? Begriffe wie „schnell“, „intuitiv“ oder „korrekt“ ersetzt du durch prüfbare Aussagen oder machst eine offene Frage daraus.

## 4 Freigabe

1. Lege bzw. aktualisiere den Index-Eintrag mit Status `idee`.
2. Fasse die AKs und die offenen Fragen in wenigen Zeilen zusammen und frag: „Gibst du die Spec F<nn> frei?“
3. Erst nach ausdrücklichem Ja setzt du `spec-freigegeben`. Bei Änderungswünschen überarbeitest du und fragst erneut.

Offene Fragen dürfen bei der Freigabe stehen bleiben, wenn der Nutzer das so entscheidet. Sie werden dann nicht stillschweigend beantwortet, sondern bleiben offen, bis er sie klärt.
