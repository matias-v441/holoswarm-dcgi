cd "$(dirname "$0")"
docker compose down --remove-orphans
docker network prune -f