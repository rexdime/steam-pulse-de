.PHONY: up down psql reset

up:
	docker compose up -d

down:
	docker compose down

psql:
	docker compose exec postgres psql -U de_user -d steam_pulse

reset:
	docker compose down -v
	docker compose up -d
