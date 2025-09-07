# Immich Docker Compose Setup

This repository provides a Docker Compose-based setup for running [Immich](https://github.com/immich-app/immich), a self-hosted photo and video backup solution.  
It includes configurations for running Immich locally or with Tailscale VPN support.

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/) and [Docker Compose](https://docs.docker.com/compose/install/) installed
- Clone this repository
- Configure the `.immich.env` file with your environment variables
- Configure the `.tailscale.env` file for VPN support

## Environment Setup

- **`.immich.env`**:  
  You must define the following variables:

  - `DB_USERNAME`: Database username for Immich
  - `DB_PASSWORD`: Database password for Immich

- **`.tailscale.env`**:  
  You must define the following variable:

  - `TS_AUTHKEY`: Tailscale authentication key  
    Obtain this from your Tailscale account under **Settings > Keys > Auth Keys**.

  Other variables may be required depending on your setup (see example in `.tailscale.env`).

## Usage

All commands below should be run from the root of the repository.

### Run Immich Locally

Start Immich using the local configuration:

```bash
make run-local
```

You will be able to access the Immich server via [http://localhost:2283](http://localhost:2283).

### Run Immich with Tailscale VPN

Start Immich using the Tailscale VPN configuration:

```bash
make run-vpn
```

### Stop All Immich Containers

Stop both local and VPN Immich containers:

```bash
make stop
```

## Compose Files

- `docker-compose.immich.yml`: Base Immich configuration
- `docker-compose.localhost.yml`: Localhost-specific overrides
- `docker-compose.tailscale.yml`: Tailscale VPN-specific overrides

---

For more information about Immich, visit the [official documentation](https://github.com/immich-app/immich).
