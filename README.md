# Self-Hosted DevOps Stack

Volledig geautomatiseerde self-hosted infrastructuur op Ubuntu Server met Docker Compose, Traefik v3.6, TinyAuth SSO, Tailscale Serve/Funnel en GitHub Actions CI/CD.

## Overzicht & Endpoints
- **Documentatie & Architectuur (`/info`):** https://devopselian.tailf0b53b.ts.net/info
- **Monitoring (Uptime Kuma):** https://devopselian.tailf0b53b.ts.net/
- **Container Logs (Dozzle):** https://devopselian.tailf0b53b.ts.net/logs
- **Reverse Proxy Dashboard (Traefik):** https://devopselian.tailf0b53b.ts.net/traefik/
- **RSS Reader (FreshRSS):** https://devopselian.tailf0b53b.ts.net/rss
- **Todo Applicatie:** https://devopselian.tailf0b53b.ts.net/todo

## Architectuur & Beveiliging
- **HTTPS & Toegang:** Tailscale Serve & Funnel (poorten 443 en 8443) met automatische TLS-certificaten.
- **Reverse Proxy & SSO:** Traefik v3.6 met `forwardAuth` gekoppeld aan TinyAuth v3.
- **Netwerkisolatie & Secrets:** Gescheiden `proxy`-netwerk en afgeschermd `backend`-netwerk (`internal: true`) voor MariaDB met Docker secrets.
- **Backups:** Geautomatiseerde cronjob met gecomprimeerde volume- en database-dumps (`chmod 600`).
- **CI/CD:** Self-hosted GitHub Actions runner valideert PR's (`docker compose config -q`) en rolt merges naar `main` automatisch uit.

## Omgevingsvariabelen & Secrets
- **Gewone omgevingsvariabelen:** Zie `.env.example` in de root van het project. Kopieer dit bestand naar `.env` (`cp .env.example .env`) en vul de gewenste waarden in.
- **Docker Secrets (`secrets/`):** Gevoelige gegevens (zoals database-wachtwoorden) worden buiten Git gehouden en ingeladen via Docker Secrets in `secrets/db_password.txt` en `secrets/db_root_password.txt`.
- **Manuele setup-stappen:**
  1. Kopieer `.env.example` naar `.env` en vul de variabelen aan.
  2. Maak de map `secrets/` aan en plaats hierin `db_password.txt` en `db_root_password.txt`.
  3. Start Tailscale Serve/Funnel voor poort `8080` (HTTPS 443) en `3000` (HTTPS 8443).
  4. Start de stack met `docker compose up -d`.
