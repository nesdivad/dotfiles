---
name: testbegrunnelse
description: Begrunner og rangerer tester etter viktighet før testkoden skrives, og holder tester for edge cases ingen har bedt om utenfor til brukeren sier ja. Bruk alltid når du skal skrive, legge til eller foreslå tester, også når du genererer ny kode som skal ha tester, og når brukeren kaller /testbegrunnelse for å vurdere tester som allerede finnes.
argument-hint: "[testfil eller testsuite]"
---

# Testbegrunnelse

Hver test skal ha en grunn til å finnes, og brukeren skal se hvor viktig den er før den blir skrevet. Tester for edge cases som ingen har bedt om, er det brukeren oftest sletter. De skal foreslås, ikke skrives uoppfordret.

Argument: $ARGUMENTS

## Regel nummer én

Ikke skriv testkode før den rangerte listen under er vist til brukeren. Dette gjelder også når testene er en liten del av en større kodeendring: skriv gjerne produksjonskoden først, men listen kommer før den første testen.

## 1. Finn kravene

List kravene testene skal dekke, med en kort ID (K1, K2 ...). Hent dem fra:

- det brukeren ba om i samtalen,
- koden som endres eller legges til, og hva den lover kallerne sine,
- kjente feil, issues eller oppgaver som endringen fikser.

Ikke finn opp krav. Er kravene uklare, spør før du går videre.

## 2. Foreslå tester og knytt dem til krav

Hver test knyttes til ett krav. En test uten krav er en edge case ingen har bedt om, og havner i Valgfri.

Ikke foreslå tester som:

- bare øker dekningsgraden,
- tester rammeverket, språket eller standardbiblioteket,
- sjekker det samme som en annen test med andre verdier, med mindre verdiene treffer ulike grener.

## 3. Ranger

- **Kritisk:** dekker kjernen i det brukeren ba om, eller en kjent feil. Brekker dette, er endringen feil.
- **Viktig:** en realistisk feil som brukere eller kallere faktisk kan treffe, som tom input fra et skjema eller en tjeneste som svarer med feil.
- **Valgfri:** teoretiske edge cases, defensive sjekker og alt uten krav.

Er du i tvil mellom to nivåer, velg det laveste.

## 4. Vis listen

Én liste, sortert fra Kritisk til Valgfri. For hver test:

```
[Kritisk] returns_total_including_vat (K1)
Fanger feil momsberegning, som er hele poenget med endringen.
```

Begrunnelsen er én setning: hvilken feil testen fanger, og hvorfor den feilen er sannsynlig. Skriv begrunnelsene på brukerens språk og testnavnene i kodens stil.

## 5. Skriv testene

- Skriv Kritisk og Viktig.
- Skriv Valgfri bare de brukeren sier ja til. Avslutt med en kort linje om at disse ikke er skrevet, og spør hvilke brukeren vil ha.
- Endrer brukeren rangeringen eller fjerner tester fra listen, følg det.
- Ikke kjør testene. Skriv kommandoen brukeren kan kjøre.

## Vurdere tester som allerede finnes

Når brukeren kaller /testbegrunnelse med en fil eller suite, eller ber deg vurdere eksisterende tester: gjør steg 1 til 4 for testene som finnes, uten å skrive noe. Merk tester som ikke kan knyttes til et krav. Foreslå hvilke som kan slettes, men ikke slett noe selv.
