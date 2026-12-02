# Kafka (3 ZooKeeper + 3 brokers + Kafka UI)

```bash
cp .env.example .env     # en infra/; definir KAFKA_UI_PASSWORD
docker compose --env-file .env -f kafka/compose.yml up -d
```

- Kafka UI: `http://localhost:8090` (usuario `admin`, clave `KAFKA_UI_PASSWORD`).
- En EC2 definir `KAFKA_PUBLIC_HOST` con la IP o DNS por el que se conectan los clientes externos a la red Docker (`localhost` si los servicios corren en la misma máquina).
- Tópicos: `create-topics.sh` (3 particiones, 3 réplicas, `min.insync.replicas=2`).
- CLI: `./kafka/admin.sh lag report`, `./kafka/admin.sh describe shipments.events`.

## Demostración de tolerancia a fallos

```bash
docker stop kafka2        # el líder cambia, ISR queda en 2, se sigue publicando
./kafka/admin.sh describe shipments.events
docker start kafka2       # vuelve al ISR
docker stop zookeeper3    # el quórum 2/3 se mantiene
```
