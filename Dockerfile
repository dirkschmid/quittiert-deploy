# quittiert aus dem fertigen Release-Image starten, ohne eigenen Build.
# Für Plattformen, die nur ein Git-Repo mit Dockerfile annehmen und beim Bauen wenig Speicher haben.
# Port 3000, Speicherordner /app/storage und der Start mit Datenbank-Migration kommen aus dem Image.
FROM ghcr.io/dirkschmid/quittiert:latest
