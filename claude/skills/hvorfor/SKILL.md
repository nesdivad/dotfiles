---
name: hvorfor
description: Finner ut hvorfor en kodelinje, blokk eller konfigurasjon ser ut som den gjør, ved å grave i git-historikk og PR-er, og vurderer om grunnen fortsatt gjelder. Bruk når brukeren kaller /hvorfor eller spør hvorfor noe i koden er slik, hvor det kommer fra, eller om det trygt kan fjernes.
argument-hint: "<fil[:linje[-linje]]> | <tekst eller symbol>"
---

# Hvorfor

Finn ut hvorfor koden ser ut som den gjør, og om grunnen fortsatt gjelder. Du skal forklare, ikke endre noe.

Argument: $ARGUMENTS

## 1. Finn målet

- `fil:linje` eller `fil:start-slutt`: bruk det direkte.
- En hel fil: ikke gå gjennom alt. Velg ut delene som er bevisste valg og ikke standardoppsett, som flagg som er slått av, workarounds, uvanlige verdier og egne funksjoner. Forklar hver av dem kort, gjerne i en tabell.
- Tekst eller et symbol: finn det med `rg`. Gir det flere treff, spør hvilket brukeren mener.
- Uten argument: bruk det brukeren pekte på i samtalen. Er det uklart, spør.

Les koden rundt, så du vet hva blokken gjør før du leser historikken.

## 2. Finn commiten som innførte det

- Start med `git log -L <start>,<slutt>:<fil> --format='%h %ad %an %s' --date=short` for linjens historikk. Bruk `git blame -w -C -C -M` for å hoppe over endringer som bare flytter eller formaterer.
- Er den nyeste commiten bare formatering, flytting, omdøping eller en stor refaktorering, gå videre bakover med `git blame <commit>^ -- <fil>` til du finner commiten der innholdet faktisk ble bestemt.
- Er filen flyttet, bruk `git log --follow`.
- Er commiten en squash eller sammenslåing av mange endringer, ligger den egentlige historikken ofte på en annen gren. Let med `git log --all -S'<unik tekst>' -- <fil>`, og si hvilken gren svaret kom fra.
- Er repoet en grunn klone (`git rev-parse --is-shallow-repository` gir `true`), si det og foreslå `git fetch --unshallow`.

## 3. Samle konteksten

- Les hele commiten med `git show <sha>`, ikke bare linjen. Andre filer som ble endret i samme commit, forklarer ofte hvorfor: en Dockerfile-endring sammen med en CI-fiks, eller en pinnet versjon sammen med en workaround.
- Finn PR-en på GitHub med `gh pr list --state merged --search <sha>`, og les beskrivelsen og review-kommentarene med `gh pr view <nr> --comments`. Les også issues og saker som commit-meldingen eller PR-en viser til.
- Er det ingen GitHub-remote, eller `gh` ikke virker, hopp over PR-steget og si det.
- Kommentarer i koden, README, ADR-er eller endringslogger i repoet kan også forklare valget.

## 4. Vurder om grunnen fortsatt gjelder

Sjekk det som lar seg sjekke i repoet:

- Workaround for en feil i en avhengighet eller et verktøy: hvilken versjon brukes nå? Er feilen fikset i den versjonen?
- Pinnet versjon: står grunnen til pinningen fortsatt, eller kan den oppgraderes?
- Henviser koden til en fil, ressurs, miljøvariabel, tjeneste eller et team som ikke lenger finnes?
- Er det koden skulle beskytte mot, håndtert et annet sted nå?

## Resultat

Svar på norsk, kort, i denne rekkefølgen:

1. **Svaret** i én til tre setninger: hvorfor koden er slik.
2. **Kilder**: commit (kort sha, dato og melding), PR-nummer og eventuell sak. Gjengi sitater fra PR-en eller commit-meldingen ordrett når de forklarer valget.
3. **Gjelder det fortsatt?** Ja, nei eller usikkert, med det du sjekket. Ved «usikkert», si hva brukeren må sjekke for å avgjøre det.

Hold det dokumenterte adskilt fra det du slutter deg til. Står det ingen grunn noe sted, si det rett ut og merk tolkningen din som en antakelse. Ikke dikt opp en begrunnelse.

Ikke endre koden. Mener du at noe kan fjernes eller forenkles, nevn det på slutten og la brukeren bestemme.
