cd "$(dirname "$0")"
mkdir -p _logs

docker compose \
 -f compose.yaml \
 --env-file ./uav11.env \
 up -d
