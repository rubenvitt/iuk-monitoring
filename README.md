# iuk-monitoring

Server-Monitoring für eine kleine Ehrenamts-Infrastruktur: ein [Beszel](https://beszel.dev)-Dashboard für einen Server im Fahrzeug und einen Cloud-Server, Telegram-Alarme und `fuekw-watch`, ein Wächter im Fahrzeug für das Telekom-Datenvolumen und die Erreichbarkeit des Hubs.

- `fuekw/`: Wächter (Python, nur Standardbibliothek), systemd-Units, Beszel-Agent
- `fuekw/checkmk/`: schickt alle 5 Minuten die Checkmk-Agent-Ausgabe an iuk-server (Port 6555 im Tailnet), von dort liest sie Checkmk auf r-server als Host `fuekw-server`. Nur ausgehend, etwa 5 KB pro Lauf (rund 45 MB im Monat). Einrichten als root: `fuekw/install-checkmk.sh`. Der Dienst „FüKw Datenvolumen“ zeigt den letzten Stand von `fuekw-watch` (`/var/lib/fuekw-watch/volume.json`): WARN unter 20 %, CRIT wenn aufgebraucht, WARN wenn die Messung älter als 3 Stunden ist.
- `iuk-services/`: Beszel-Hub und Agent als Compose-Projekt

Alle umgebungsspezifischen Werte (Adressen, Tokens) kommen aus `.env`-Dateien, Vorlagen liegen als `.env.example` daneben. Geheimnisse gehören nie ins Repo.

## Tests

```sh
python3 -m unittest discover -s fuekw -v
```
