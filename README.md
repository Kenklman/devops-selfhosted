# DevOps Project

Self-hosted Docker-omgeving op Ubuntu Server, publiek bereikbaar via HTTPS met Tailscale Funnel, Traefik reverse proxy en TinyAuth SSO.

## Architectuur & Huidige Services
- **Traefik (`v3.6`)**: Reverse proxy op het `proxy`-netwerk (luistert lokaal op `127.0.0.1:8080`).
- **TinyAuth (`v3`)**: Centrale SSO-authenticatie voor beveiligde routes (publiek via poort `8443`).
- **Info-site (`nginx:stable-alpine`)**: Statische documentatiepagina op `/info`.

## Reproduceerbaar opstarten
1. Clone deze repository op de server.
2. Maak een `.env`-bestand aan met `SECRET`, `APP_URL` en `USERS` (zie documentatie op `/info`).
3. Maak een map `secrets/` aan voor database- en applicatiewachtwoorden.
4. Start de stack met `docker compose up -d`.
