---
name: forenkling
description: Forenklingsgjennomgang av endret kode, med mål om mindre kode totalt uten å endre oppførsel. Tar valgfritt en git-ref, et range eller en sti som argument.
argument-hint: "[ref | range | sti]"
disable-model-invocation: true
---

# Forenkling

Gå gjennom endringene og finn forenklinger som gir mindre kode totalt, uten å endre oppførsel.

**Du trenger ikke å endre noe.** Mye kode er allerede så enkel som den bør være, og da er «ingen endringer» et godt og riktig svar. Ikke let etter noe å endre for å ha gjort noe. En liten eller tvilsom endring er verre enn ingen endring.

## Hvilke endringer

Argument: $ARGUMENTS

1. Er argumentet en ref eller et range (`main`, `HEAD~3`, `main..HEAD`), bruk `git diff <argument>`. Er det en sti, bruk `git diff HEAD -- <sti>`.
2. Uten argument, og arbeidstreet har endringer: bruk `git diff HEAD` (staged og unstaged samlet). Ta også med nye filer fra `git status --porcelain`, for untracked filer vises ikke i `git diff`.
3. Uten argument, og arbeidstreet er rent: er du på en annen gren enn hovedgrenen, bruk `git diff $(git merge-base HEAD <hovedgren>)`, altså alt grenen har lagt til.
4. Gir ingenting av dette en diff, si det og stopp.

Si i én linje hvilken diff du gikk gjennom.

## Avgrensning

Forenkle bare kode som er lagt til eller endret i diffen. Les gjerne koden rundt for å forstå konteksten og for å finne noe eksisterende som kan gjenbrukes, men ikke rydd i kode diffen ikke rører.

## Hva du ser etter

- Kode som gjør det samme som noe som allerede finnes i kodebasen. Bruk det som finnes.
- Overdrevent defensive valideringer som allerede er sjekket tidligere, eller som gir akseptable feil lenger nede i koden.
- For generelle funksjoner eller abstraksjoner som bare har ett bruksområde: interface med én implementasjon, parametre og opsjoner som alltid får samme verdi, konfigurasjon for noe som aldri varierer.
- Små hjelpefunksjoner som bare brukes ett sted.
- Innpakninger som bare sender videre, og try/catch som bare kaster feilen videre.
- Død kode: ubrukte parametre, variabler og imports, og utkommentert kode.
- Kommentarer som bare gjentar hva koden gjør.
- Tester som er overflødige eller ikke gir nok verdi: de dekker samme oppførsel som en annen test, tester språket eller rammeverket, eller låser implementasjonsdetaljer. Behold minst én test for hver oppførsel.

## Hva du ikke skal endre

- Validering der data kommer utenfra: input fra brukere, API-kall, filer, deserialisering og eksterne tjenester.
- Oppførsel, offentlig API og feilmeldinger som andre kan være avhengige av.
- Ikke gjør koden kortere på bekostning av lesbarhet.
- Ikke gjør endringer som ikke gir netto mindre kode. Flytting og omdøping teller ikke som forenkling.

## Resultat

- Gjør endringene i arbeidstreet, men ikke stage eller commit. Da kan brukeren se forenklingene for seg selv med `git diff`.
- Kjør testene, og typesjekk eller lint hvis prosjektet har det. Dette er et bevisst unntak fra den generelle regelen om å ikke kjøre test- og byggkommandoer selv. Feiler noe på grunn av en forenkling, rull tilbake den endringen. Finner du ingen måte å kjøre testene på, si det.
- Oppsummer kort hver endring og hvorfor den gjør koden enklere, og omtrent hvor mange linjer som forsvant totalt.
- Nevn i én linje hver forenkling du lot være fordi den krever en avgjørelse fra brukeren, for eksempel fordi den endrer offentlig API.
- Finner du ingenting som tydelig er verdt å forenkle, si det i én setning og ikke endre noe.
