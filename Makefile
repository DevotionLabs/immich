COMPOSE_COMMAND = docker compose --env-file .immich.env
BASE_COMPOSE_FILE = docker-compose.immich.yml
TAILSCALE_COMPOSE_FILE = docker-compose.tailscale.yml
LOCALHOST_COMPOSE_FILE = docker-compose.localhost.yml

LOCAL_COMPOSE_COMMAND = $(COMPOSE_COMMAND) -f $(BASE_COMPOSE_FILE) -f $(LOCALHOST_COMPOSE_FILE)
VPN_COMPOSE_COMMAND = $(COMPOSE_COMMAND) -f $(BASE_COMPOSE_FILE) -f $(TAILSCALE_COMPOSE_FILE)

.PHONY: run-local run-vpn stop test-local test-vpn test

run-local:
	@$(LOCAL_COMPOSE_COMMAND) up -d

run-vpn:
	@$(COMPOSE_COMMAND) -f $(BASE_COMPOSE_FILE) -f $(TAILSCALE_COMPOSE_FILE) up -d

stop:
	@$(LOCAL_COMPOSE_COMMAND) down
	@$(VPN_COMPOSE_COMMAND) down

test-local:
	@$(LOCAL_COMPOSE_COMMAND) config
	@$(LOCAL_COMPOSE_COMMAND) build

test-vpn:
	@$(VPN_COMPOSE_COMMAND) config
	@$(VPN_COMPOSE_COMMAND) build

test:
	$(MAKE) test-local
	$(MAKE) test-vpn