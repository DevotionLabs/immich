run:
	@docker compose -f docker-compose.immich.yml up -d

run-with-vpn:
	@docker compose -f docker-compose.immich.yml -f docker-compose.tailscale.yml up -d

stop:
	@docker compose -f docker-compose.immich.yml -f docker-compose.tailscale.yml down