#!/bin/bash
set -e

# Build and run the services in detached mode
docker-compose up --build -d

# You can optionally uncomment the following line to view the logs
# docker-compose logs -f
