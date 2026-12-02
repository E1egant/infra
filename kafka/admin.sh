#!/usr/bin/env bash
# Operaciones de administración por CLI (desde infra/): ./kafka/admin.sh <comando>
set -euo pipefail

run() { docker exec kafka1 "$@" --bootstrap-server kafka1:29092; }

case "${1:-}" in
  topics)    run kafka-topics --list ;;
  describe)  run kafka-topics --describe --topic "${2:?tópico}" ; run kafka-configs --describe --entity-type topics --entity-name "$2" ;;
  retention) run kafka-configs --alter --entity-type topics --entity-name "${2:?tópico}" --add-config "retention.ms=${3:?ms}" ;;
  groups)    run kafka-consumer-groups --list ;;
  lag)       run kafka-consumer-groups --describe --group "${2:?grupo}" ;;
  reset)     run kafka-consumer-groups --group "${2:?grupo}" --topic "${3:?tópico}" --reset-offsets --to-earliest --execute ;;
  read)      run kafka-console-consumer --topic "${2:?tópico}" --from-beginning --timeout-ms 8000 --property print.key=true --property print.partition=true ;;
  *) echo "uso: $0 topics | describe <t> | retention <t> <ms> | groups | lag <g> | reset <g> <t> | read <t>"; exit 1 ;;
esac
