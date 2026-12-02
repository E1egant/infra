#!/usr/bin/env bash
# Crea los tópicos del caso (ver Cloud-Native-1/contratos/kafka.md). Idempotente.
set -euo pipefail

BOOTSTRAP="${BOOTSTRAP:-kafka1:29092}"
DAY=86400000

create() { # nombre cleanup.policy días
  kafka-topics --bootstrap-server "$BOOTSTRAP" --create --if-not-exists --topic "$1" \
    --partitions 3 --replication-factor 3 \
    --config "cleanup.policy=$2" --config "retention.ms=$(($3 * DAY))" --config min.insync.replicas=2
}

create shipments.events            delete          7
create audit.timeline              compact,delete 30
create shipments.events.report.DLT delete         14
create shipments.events.audit.DLT  delete         14
create audit.timeline.audit.DLT    delete         14

kafka-topics --bootstrap-server "$BOOTSTRAP" --describe
