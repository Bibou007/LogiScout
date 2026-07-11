# Research Sources — 58 plateformes testées

## ✅ Sources intégrées (1)

| Source | API | Endpoint | Status |
|--------|-----|----------|--------|
| **CROUS** | JSON publique | `POST https://trouverunlogement.lescrous.fr/api/fr/search/47` | ✅ Intégré |

## ❌ Sources testées et écartées (57)

### Bloquées par anti-bot (403 Datadome/Cloudflare)
- PAP (`pap.fr`)
- Leboncoin immobilier (`leboncoin.fr/immobilier/`)
- SeLoger (`seloger.com`)
- Logic-Immo (`logic-immo.com`)
- Studélites (`studelites.com`) — 403 CloudFront
- Nexity Studéa (`nexity-studea.com`) — 403
- Stéphane Plaza Immobilier (`stephaneplazaimmobilier.com`) — 403
- Foncia (`foncia.com`) — 403
- Figaro Immobilier (`immobilier.lefigaro.fr`) — 403
- Acheter-Louer (`acheter-louer.fr`) — 403 sur search

### Derrière authentification (SSO/OAuth)
- Studapart (`studapart.com`) — SSO école requis
- La Carte des Colocs (`lacartedescolocs.fr`) — OAuth Apple/Google/Entra
- Appartager / colocation.fr (`appartager.com`) — login requis
- HousingAnywhere (`housinganywhere.com`) — backend API 404 sans auth

### Domaines défunts (DNS ne résout plus)
- Les Estudines (`lesetudines.com`) — DNS fail
- FacHab (`fachab.com`) — DNS fail
- Vinci Résidences (`residences-vinci.com`) — DNS fail
- Bed and Crous (`bedandcrous.fr`) — connection timeout
- Roomies (`roomies.fr`) — parked domain
- Hestia Student (`hestia.com`) — redirects to google
- Leggett Immobilier (`leggett-immobilier.com`) — DNS fail
- IGS France (`igs-immobilier.fr`) — DNS fail
- Avendrealouer (`avendrealouer.com`) — DNS fail
- OuestFrance Immobilier (`immobilier.ouestfrance.fr`) — DNS fail
- Maisons France (`maisons-france.com`) — DNS fail
- Unkle (`unkle.fr`) — DNS fail
- Studely (`studely.fr`) — DNS fail

### HTML only (pas d'API JSON, parsing fragile)
- Lokaviz / CROUS particuliers (`lokaviz.fr`) — XHR returns HTML fragments
- Nomad Campus / Cardinal Campus (`nomadcampus.com`) — HTML only
- Orpi (`orpi.com`) — Vue site, no API
- Century 21 (`century21.fr`) — search returns 410 Gone
- Laforêt (`laforet.com`) — `/api/` returns 404
- Guy Hoquet (`guyhoquet.com`) — no API
- Citya Immobilier (`citya.com`) — JSON-LD only
- Maxwell Immobilier (`maxwell.fr`) — no API
- ParuVendu (`paruvendu.fr`) — no API
- Green-Acres (`green-acres.fr`) — Vue + jQuery
- ImmobilierNotaires (`immobilier.notaires.fr`) — all `/api/*` return 404
- EtreProprio (`etreproprio.com`) — no API
- LocService (`locservice.fr`) — JSON-LD only
- ImmoStreet (`immostreet.com`) — JS-rendered
- Nestpick (`nestpick.com`) — no API

### Pas de listings (services auxiliaires)
- Kley (`kley.fr`) — API leads seulement (pas de search)
- Visale (`visale.fr`) — guarantor service, no listings
- Garantme (`garantme.fr`) — guarantor service
- Smartloc (`smartloc.fr`) — no listings
- Batigère (`batigere.fr`) — bailleur social (pas marché étudiant)
- Groupe 3F (`groupe3f.fr`) — bailleur social
- Vilogia (`vilogia.fr`) — bailleur social

### Promoteurs (vente, pas location)
- Cogedim (`cogedim.com`) — property developer
- Icade (`icade.fr`) — real-estate investment

### SSR partiel (données limitées)
- Kamernet (`kamernet.nl`) — SSR retourne default listings, pas filtré par ville
- Uniplaces (`uniplaces.com`) — homepage only, city pages return 202 Cloudflare

## 🔬 Méthodologie

Chaque plateforme a été testée avec :
1. `curl` homepage (HTTP status)
2. Recherche d'endpoints `/api/`, `/wp-json/`, `/graphql`, `.json` dans le HTML
3. Test de l'endpoint si trouvé
4. Vérification auth/anti-bot

## 📅 Dernier test

Juillet 2026. Les APIs peuvent changer — re-tester si une source échoue.

## 🆕 Pour ajouter une source

1. Ouvrir le site cible dans le navigateur
2. DevTools → Network → faire une recherche
3. Copy as cURL de la requête qui retourne du JSON
4. Créer un Code node `Fetch <source>` similaire à `Fetch CROUS`
5. Le connecter à `Format for upsert` → `Upsert listing`
