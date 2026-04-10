# Abitur 2026 – Niedersachsen – Tägliche Übungsblätter

Dieses Repository enthält für jeden Lerntag vom **11. April bis 17. Mai 2026** ein
eigenständiges HTML-Übungsblatt, das auf die schriftlichen Abiturprüfungen in
Niedersachsen vorbereitet.

## Prüfungstermine

| Datum      | Fach      |
|------------|-----------|
| 17.04.2026 | Erdkunde  |
| 28.04.2026 | Deutsch   |
| 30.04.2026 | Englisch  |
| 18.05.2026 | Biologie  |

## So benutzt du die Blätter

1. Öffne `index.html` im Browser (Doppelklick oder Rechtsklick → Öffnen mit …).
2. Klicke auf das Blatt für den heutigen Tag.
3. Bearbeite die Aufgaben – am Bildschirm oder ausgedruckt.

## Drucken

- **Strg + P** (Windows) oder **Cmd + P** (Mac) im Browser.
- Empfohlen: **DIN A4**, Ränder „Standard" oder „Schmal".
- Die Navigationsleiste wird beim Drucken automatisch ausgeblendet.
- Lösungshinweise liegen in separaten Dateien unter `solutions/` – so druckst du
  nie versehentlich die Lösung mit aus.

## Ordnerstruktur

```
worksheets/    Tägliche Übungsblätter (HTML)
solutions/     Lösungshinweise (HTML)
assets/css/    Gemeinsames Stylesheet
schedule/      Kalenderübersicht
```

## Deployment (Docker / Podman / Arcane)

Ein fertiges **OCI-Image** wird per [GitHub Actions](.github/workflows/docker-publish.yml) nach **GitHub Container Registry (GHCR)** gepusht: **automatisch bei jedem Push auf `main`** (neue Version pro Lauf) sowie bei Git-Tags `v*` (z. B. `v1.0.0`).

- **Tags pro Build von `main`:** `latest`, `1.0.<GitHub-Run-Nummer>` (steigt mit jedem Workflow-Lauf) und `sha-<Kurzcommit>` — so kannst du ein bestimmtes Deployment nachvollziehen.
- **Image-Referenz:** `ghcr.io/<GitHub-Benutzer-oder-Org>/<Repo-Name>:latest` (GHCR nutzt Kleinbuchstaben im Namen).
- **Lokal bauen:** `docker build -t abitur:local .` (oder gleichwertig mit Podman).
- **Arcane:** Lege ein Projekt an, das die [`compose.yaml`](compose.yaml) verwendet (oder Git-Sync mit `dockerComposePath: compose.yaml`). Setze `ABITUR_IMAGE` auf dein GHCR-Image (siehe [`.env.example`](.env.example)) und optional `ABITUR_PORT`. Bei **privatem** Package auf dem Host `podman login ghcr.io` bzw. Docker-Login ausführen.
- **Nur Podman:** `podman pull ghcr.io/OWNER/REPO:latest` und `podman run -d -p 8080:80 ghcr.io/OWNER/REPO:latest`, oder `podman compose --env-file .env up -d` im Repository-Root.

## Quellen und Hinweise

- [Bildungsportal Niedersachsen – Zentralabitur 2026](https://bildungsportal-niedersachsen.de/allgemeinbildung/zentrale-arbeiten/zentralabitur/zentralabitur/2026)
- Kerncurricula und Operatoren der jeweiligen Fächer
- Eigene Aufgabenstellungen im Stil der Abituroperatoren (keine kopierten Originalaufgaben)
