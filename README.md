# Taček - Spletna trgovina za male in velike ljubljenčke

Status projekta: v razvoju

### OPIS

- Spletna trgovina za prodajo izdelkov za male živali (mačke, pse, konje)
- Omogoča iskanje, filtriranje in nakup prehrambenih in opreme
- Nakup je mogoče opraviti brez ali z registracijo


### FUNKCIONALNOSTI

- Uporaba strani v 3 različnih jezikih (nemški/slovenski/angleški)
- Registracija uporabnika (in sprememba prijavnih podatkov)
- Nakup izdelkov
- Iskanje po kategorijah
- Navigacija s tipkovnico po spletni strani
- Temni in svetli način
- Prilagoditev spletne strani za invalidne osebe (barvna slepota, disleksija, slabovidnost)
- Odzivni dizajn (mobilni in web prikaz)


### PODPORA

Za pomoč pri uporabi spletne strani se uporabnik lahko obrne na razvojno ekipo:

- Matej: m12@tacek.si
- Luka: l13o@tacek.si
- Romana: r14@tacek.si


### UPORABLJENE TEHNOLOGIJE

- Backend: Spring Boot (Java: `java@21.0.10+7-tem`; Maven: `maven@3.9.12`)
- Frontend: Angular (Typescript: `nodejs@26.13.1`)
- Database: SQL Server (2025)
- Identity manager: Keycloak (26.7.3)
- Docker


### UPORABA

```bash
# Prenos projekta
git pull https://github.com/matejb1/Vaja_RPO.git
cd Vaja_RPO

# Kopiraj .env.example in ga preimenuj v .env, ter popravi HOST_IP spremenljivko na IP tega računalnika.

# Ko imaš konfiguracijo v .env datoteki urejno, projekt zaženeš in ugasneš, tako:

# zaženi stack
docker compose up -d

# Odpri browser na http://locahost:4200

# ugasni stack
docker compose down  
```

### ZASLONSKI POSNETKI

TODO