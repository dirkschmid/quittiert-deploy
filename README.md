# quittiert-deploy

[![Deploy on blitz.cloud](https://blitz.cloud/badge/deploy.svg)](https://dashboard.blitz.cloud/new?repo=https://github.com/dirkschmid/quittiert-deploy&src=readme)

Startet [quittiert](https://github.com/dirkschmid/quittiert) aus dem fertigen Release-Image `ghcr.io/dirkschmid/quittiert:latest`, ohne den Quellcode selbst zu bauen.

Gedacht für Plattformen, die nur ein Git-Repo mit `Dockerfile` annehmen. Der Build von quittiert aus dem Quellcode braucht deutlich mehr als 1 GB Arbeitsspeicher; dieses Dockerfile holt nur das fertige Image und läuft auch in kleinen Paketen mit 512 MB.

## Mit einem Klick bei blitz.cloud

Der Knopf oben öffnet [blitz.cloud](https://blitz.cloud/de/) mit diesem Repo. blitz.cloud erkennt Port und Speicherordner aus dem Dockerfile. Danach unter **Umgebung** `SETUP_CODE` setzen (oder den Code aus den Logs nehmen) und unter **Einstellungen › Erweitert › Größe** mindestens **Mittel** wählen. Die ganze Anleitung: [Einrichten ohne Technik](https://github.com/dirkschmid/quittiert/blob/main/docs/einrichten-ohne-technik.md).

## Einstellungen beim Anbieter

| Einstellung | Wert |
|---|---|
| Repo | `dirkschmid/quittiert-deploy` |
| Bauart | Dockerfile |
| Container-Port | `3000` |
| Health Check | `/manifest.webmanifest`, beim ersten Start etwa 60 Sekunden Wartezeit |
| Dauerhafter Speicher | auf `/app/storage` (Datenbank, Belege, Sicherungen) |

Umgebungsvariablen:

- Für eine Demo mit Beispieldaten: `DEMO=1`. Nie mit echten Daten verwenden, siehe [Demo](https://github.com/dirkschmid/quittiert/blob/main/docs/demo.md).
- Für den echten Betrieb: keine. Beim ersten Start steht im Log ein Einrichtungs-Code, siehe [Selbst hosten](https://github.com/dirkschmid/quittiert/blob/main/docs/selbst-hosten.md).

Port, Speicherordner und Datenbank sind im Image eingestellt und werden nicht gesetzt.

## Updates

Nach einem neuen Release von quittiert beim Anbieter neu ausrollen („Redeploy“). Das Dockerfile zieht dabei das aktuelle `:latest`. Die Datenbank wird beim Start automatisch auf den neuen Stand gebracht und vorher gesichert.
