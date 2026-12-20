---
name: tasks
description: Arbeidsflyt for CLI-verktøyet 'tasks', som holder oppgaver på tvers av prosjekter. Bruk når brukeren nevner en oppgave, et oppgavenummer eller et tasks-prosjekt ("ta task 9 i task_manager", "hva er neste oppgave?", "lag en oppgave for dette"), eller når du skal opprette, plukke, oppdatere eller lukke en oppgave.
---

# tasks

`tasks` holder oppgaver per prosjekt. Hver oppgave er en Markdown-fil med frontmatter (status, prioritet, dato) og en beskrivelse. Kjør `tasks -h`, `tasks <prosjekt> -h` eller `tasks <prosjekt> <kommando> -h` når du er usikker på et flagg.

## Regler

- Bruk alltid `--json` når du leser, så du får `path` og `body` uten å tolke tekst.
- Bruk aldri `edit`. Opprett med `--body`.
- Status: `open`, `in-progress`, `complete`. Prioritet: `low`, `medium`, `high`. I filen og i `--json` står `in-progress` som `in progress`.
- Oppgavefilene ligger under `~/.tasks/`. Endre beskrivelsen direkte i filen på `path`, men ikke rør frontmatter; den endres med `set`.

## Finn prosjektet

- `tasks list --json` gir prosjektene.
- Nevner ikke brukeren et prosjekt, velg det som har samme navn som repoet du står i. Finnes det ikke, spør.

## Flyt for en oppgave

1. **Velg oppgave.** Har brukeren gitt et nummer, bruk det. Ellers finn neste:
   `tasks <p> list --json --status in-progress,open --sort priority`
   Den gir høyest prioritet først, og lavest nummer ved lik prioritet. En oppgave som allerede er `in-progress` går foran. Ellers ta den første. Si hvilken du valgte før du starter.
2. **Les den.** `tasks <p> <n> view --json`. Beskrivelsen er spesifikasjonen; spør hvis den er uklar eller utdatert i forhold til koden.
3. **Start.** `tasks <p> <n> set --status in-progress`
4. **Gjør jobben.** Vanlige regler gjelder: ikke commit uten at brukeren ber om det.
5. **Fyll ut `## Løsning`.** Erstatt `<Erstatt meg>` under `## Løsning` i filen på `path` (ikke en eventuell `<Erstatt meg>` i selve beskrivelsen) med noen få linjer: hva som ble gjort, hvilke filer, og eventuelle avvik fra beskrivelsen eller ting som gjenstår. Finnes ikke seksjonen, legg den til nederst.
6. **Lukk.** `tasks <p> <n> set --status complete` når jobben er ferdig. Gjenstår noe som brukeren må gjøre eller bekrefte, la den stå som `in-progress` og si hvorfor.

## Ny oppgave

```sh
tasks <p> new "Kort tittel" --priority medium --body "Beskrivelse"
# Lengre beskrivelse via stdin:
printf '%s\n' "..." | tasks <p> new "Kort tittel" --body -
```

Skriv beskrivelsen på samme språk og i samme stil som de andre oppgavene i prosjektet. Malen legger til `## Løsning` automatisk, så ikke ta den med i `--body`.
