# Mini-Projekt – Modul 347: Docker Webserver

Eigenes NGINX-Webserver-Image mit einer einfachen Webseite, die über Port **8080** erreichbar ist.

## Projektstruktur

```
mini-projekt/
├── Dockerfile          # NGINX-Image Definition
├── docker-compose.yml  # Container-Konfiguration mit Volumes
├── nginx.conf          # Eigene NGINX-Konfiguration
├── website/            # Webseiten-Dateien (Volume)
│   ├── index.html
│   └── style.css
└── logs/               # NGINX-Logdateien (Volume, wird auto-erstellt)
```

## Voraussetzungen

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

## Schnellstart

```bash
# Repository klonen
git clone <repo-url>
cd mini-projekt

# Container starten
docker compose up -d
```

Webseite aufrufen: **http://localhost:8080**

## Container verwalten

```bash
# Status prüfen
docker compose ps

# Logs anzeigen
docker compose logs -f

# Container stoppen
docker compose down
```

## Volumes

| Lokales Verzeichnis | Container-Pfad         | Inhalt             |
|---------------------|------------------------|--------------------|
| `./website`         | `/usr/share/nginx/html` | HTML, CSS, etc.   |
| `./logs`            | `/var/log/nginx`        | Access- & Error-Log |

## Image manuell bauen

```bash
docker build -t mini-projekt-webserver .
docker run -d -p 8080:80 \
  -v $(pwd)/website:/usr/share/nginx/html \
  -v $(pwd)/logs:/var/log/nginx \
  mini-projekt-webserver
```
