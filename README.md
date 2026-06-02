# Jenkins image suite

A customized Jenkins LTS image (for testing purpose) with the Docker CLI pre-installed and a curated set of plugins, packaged with Docker Compose for one-command startup.

English | [繁體中文](./README-zh_tw.md)

## Features

- Based on `jenkins/jenkins:2.555.2-lts-jdk21`
- Docker CLI, Buildx and Compose plugins installed inside the container, with the host Docker socket mounted so jobs can build/run containers
- Setup wizard disabled (`-Djenkins.install.runSetupWizard=false`) for unattended provisioning
- Persistent `jenkins_home` volume so jobs, credentials and plugin state survive container rebuilds
- Log rotation configured (2 files × 2 MB) to keep disk usage bounded

## Pre-installed plugins

| Plugin | Purpose |
| --- | --- |
| `workflow-aggregator` | Pipeline (Jenkinsfile) support |
| `git`, `git-client` | Git SCM integration |
| `docker-workflow` | `docker` DSL inside pipelines |
| `credentials-binding`, `plain-credentials`, `ssh-credentials` | Credential management |
| `schedule-build` | Schedule a build for later |
| `ldap`, `active-directory` | Enterprise authentication |
| `mailer`, `email-ext` | Email notifications |
| `http_request` | HTTP calls from pipelines |
| `ws-cleanup` | Workspace cleanup |
| `hashicorp-vault-plugin` | HashiCorp Vault secrets |

## Requirements

- Docker Engine 20.10+
- Docker Compose v2
- Ports `8080` (web UI) and `50000` (inbound agents) available on the host

## Quick start

```bash
# Build the image and start Jenkins in the background
docker compose up -d --build

# Tail the logs
docker compose logs -f
```

Open <http://localhost:8080> in your browser. Because the setup wizard is disabled, Jenkins boots straight into the dashboard — you should configure an admin user and security realm before exposing the instance.

## Common operations

```bash
# Stop the container
docker compose down

# Rebuild after editing the Dockerfile
docker compose up -d --build

# Open a shell inside the running container
docker compose exec jenkins bash

# Verify the Docker CLI is wired up to the host daemon
docker compose exec jenkins docker version
```

## Security notes

- The container runs as `root` so it can access `/var/run/docker.sock`. Mounting the host Docker socket effectively grants root on the host — only use this image on trusted machines.
- The Jenkins setup wizard is disabled. Configure authentication and authorization before exposing the instance beyond localhost.

## File layout

```
.
├── Dockerfile           # Jenkins LTS + Docker CLI + plugin install
├── docker-compose.yml   # Service, volume and port definitions
├── README.md            # This file
└── README-zh_tw.md      # Traditional Chinese version
```

## Disclaimer

This image suite is provided **for testing and evaluation purposes only**. It is shipped *as-is*, with no warranty of any kind. The author makes no guarantees regarding security, stability, fitness for production use, or compliance with any law, regulation, standard or third-party licence.

You are solely responsible for:

- Reviewing the Dockerfile, plugins and dependencies before use
- Hardening, patching and operating the resulting Jenkins instance
- Meeting any security, privacy, licensing or regulatory obligations that apply to your environment (e.g. data protection laws, internal compliance policies, open-source licence terms of bundled plugins)
- Any damage, data loss or liability arising from the use of this image

By using this repository you agree that the author is not liable for any consequences of its use.

---

License: MIT