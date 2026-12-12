# quittiert aus dem fertigen Release-Image starten, ohne eigenen Build.
# Für Plattformen, die nur ein Git-Repo mit Dockerfile annehmen und beim Bauen wenig Speicher haben.
# Port, Speicherordner und Start mit Datenbank-Migration kommen aus dem Image; EXPOSE und VOLUME stehen hier
# zusätzlich, weil manche Plattformen (etwa blitz.cloud) sie aus dem Dockerfile lesen.
FROM ghcr.io/dirkschmid/quittiert:latest
EXPOSE 3000
VOLUME ["/app/storage"]
