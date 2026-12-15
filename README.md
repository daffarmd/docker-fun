# docker-fun

A personal knowledge repository dedicated to Docker and containerization. This repository serves as a structured learning journal — a place to document concepts, revisit fundamentals, and preserve practical command references for long-term retention.

## Overview

The primary objectives of this repository are:

- **Knowledge retention** — documenting Docker concepts in written form to reinforce understanding and prevent knowledge decay.
- **Practical reference** — maintaining executable shell scripts that capture frequently used commands, ready to be reused in daily work.
- **Progressive learning** — tracking a personal roadmap from container fundamentals toward production-grade practices.

## Repository Structure

| File | Description |
| --- | --- |
| `DOCKER-BASIC.md` | Core notes on containers, images, and the Docker daemon |
| `docker-basic.sh` | Consolidated script of fundamental Docker commands |
| `docker-install.sh` | Verifying a Docker installation |
| `docker-image.sh` | Image management: pull, list, remove |
| `docker-container-env.sh` | Running containers with environment variables |
| `docker-container-exec.sh` | Executing commands inside a running container |
| `docker-container-logs.sh` | Inspecting container logs |
| `docker-container-port.sh` | Container port forwarding |
| `docker-container-status.sh` | Monitoring container status |
| `docker-mount.sh` | Volumes and bind mounts |
| `docker-resource-limit.sh` | Constraining container CPU and memory resources |
| `docker-network.sh` | Creating and managing Docker networks |
| `docker-volume.sh` | Using volumes with containers |
| `docker-volume-backup.sh` | Backing up volume data to the host |
| `docker-volume-restore.sh` | Restoring backup data into a new volume |
| `docker-inspect.sh` | Inspecting image, container, volume, and network details |
| `docker-prune.sh` | Prune command reference for cleaning unused data (destructive commands commented out) |

## Learning Roadmap

The following topics are planned for future documentation:

- [ ] Docker Compose
- [ ] Dockerfile and custom image builds
- [x] Docker networking
- [ ] Docker Registry and image publishing
- [ ] Production best practices

## Usage

Each script corresponds to a section of the accompanying notes. To review a topic, read the relevant markdown document first, then refer to its script for the exact command syntax:

```bash
cat DOCKER-BASIC.md
./docker-basic.sh
```

> **Note:** The scripts are intended as command references rather than turnkey automation. Review each command before execution, as some will pull images or create containers on your system.

## Maintenance

This repository is updated continuously as new material is studied. Contributions are not expected; it is maintained primarily as a personal reference.
