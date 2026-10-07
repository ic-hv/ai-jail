# Warum?

Erzeugt auf dem Host-Rechner ein Verzeichnis "work", dass innerhalb des Containers gemountet ist. Die AI-Tools innerhalb des Containers können nur innerhalb diese Verzeichnisses auf dem Host-System rumwursteln und dort demnach auch effektiv keinen "Schaden" anrichten. Auf dem Host-System kann man wie gewohnt mit Tools wie PHPstorm, VSCode, etc. auf das "work" Verzeichnis zugreifen und hat damit den Output der AI direkt an der Hand - sollte den von der AI erzeugten Code, aber nicht einfach blind auf dem Host-System ausführen. You don't know Jack :)

# Start

Ins geklonte Verzeichnis wechseln:

	cd ai-jail

Docker hochfahren:

	docker compose up -d

alternativ - falls Anpassungen am Dockerfile gemacht wurden:

	docker compose up -d --build

Die Coding-Shell starten

	docker compose exec shell bash

Opencode ausführen

	opencode

Qwen ausführen

	qwen

Claude ausführen

	claude

### NICE TO KNOW: 

Wenn man innerhalb des Containers (via Shell) Konfigurationsanpassungen durchführt oder Befehle ausführt, dann bleiben diese Änderungen bzw. die Shell-Historie erhalten, wenn man den Container nicht mittels "docker compose down" herunterfährt, sondern stattdessen "docker compose stop" nutzt.
