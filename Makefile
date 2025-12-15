.DEFAULT_GOAL := help
.ONESHELL:

## Scylla + Spark bootstrap and ingestion via spark-scylladb-connector

.PHONY: up down destroy wait schema load deps compose logs status help

SCYLLA_VERSION ?= 2025.3.0
SCYLLA_CLUSTER_NAME ?= scylla-migration
LOCAL_DC ?= DC1
NETWORK ?= scylla-net
COMPOSE_FILE ?= docker-compose.yml

SPARK_IMAGE ?= apache/spark:3.5.7-scala2.12-java11-python3-ubuntu
CONNECTOR_VERSION ?= 4.0.0
CONNECTOR_ARTIFACT := spark-scylladb-connector-assembly_2.12
CONNECTOR_JAR := .cache/$(CONNECTOR_ARTIFACT)-$(CONNECTOR_VERSION).jar
CONNECTOR_URL := https://repo1.maven.org/maven2/com/scylladb/$(CONNECTOR_ARTIFACT)/$(CONNECTOR_VERSION)/$(CONNECTOR_ARTIFACT)-$(CONNECTOR_VERSION).jar

SCHEMA_FILE ?= schema.cql
PARQUET_GLOB ?= *.parquet
PARQUET_DIR ?= $(CURDIR)
KEYSPACE ?= peoplecloud_realtime
TABLE ?= peoplecloud_realtime.profile
TENANTCODE ?= demo_tenant
BUCKET_ID ?= 0
CONTACT_POINT ?= scylla1
CQL_PORT ?= 9042

compose: $(COMPOSE_FILE)

$(COMPOSE_FILE):
	@printf "%s\n" \
"version: '3.9'" \
"services:" \
"  scylla1:" \
"    image: scylladb/scylla:${SCYLLA_VERSION}" \
"    command: >" \
"      --smp 2 --memory 2G --overprovisioned 1" \
"      --cluster-name ${SCYLLA_CLUSTER_NAME}" \
"      --endpoint-snitch GossipingPropertyFileSnitch" \
"      --listen-address scylla1 --broadcast-address scylla1" \
"      --rpc-address 0.0.0.0 --broadcast-rpc-address scylla1" \
"      --seeds scylla1" \
"      --api-address 0.0.0.0" \
"    ports:" \
"      - \"9042:9042\"" \
"      - \"10000:10000\"" \
"    networks: [${NETWORK}]" \
"    volumes:" \
"      - .:/opt/work" \
"      - ./cassandra-rackdc.properties:/etc/scylla/cassandra-rackdc.properties:ro" \
"  scylla2:" \
"    image: scylladb/scylla:${SCYLLA_VERSION}" \
"    command: >" \
"      --smp 2 --memory 2G --overprovisioned 1" \
"      --cluster-name ${SCYLLA_CLUSTER_NAME}" \
"      --endpoint-snitch GossipingPropertyFileSnitch" \
"      --listen-address scylla2 --broadcast-address scylla2" \
"      --rpc-address 0.0.0.0 --broadcast-rpc-address scylla2" \
"      --seeds scylla1" \
"      --api-address 0.0.0.0" \
"    networks: [${NETWORK}]" \
"    volumes:" \
"      - .:/opt/work" \
"      - ./cassandra-rackdc.properties:/etc/scylla/cassandra-rackdc.properties:ro" \
"    depends_on: [scylla1]" \
"  scylla3:" \
"    image: scylladb/scylla:${SCYLLA_VERSION}" \
"    command: >" \
"      --smp 2 --memory 2G --overprovisioned 1" \
"      --cluster-name ${SCYLLA_CLUSTER_NAME}" \
"      --endpoint-snitch GossipingPropertyFileSnitch" \
"      --listen-address scylla3 --broadcast-address scylla3" \
"      --rpc-address 0.0.0.0 --broadcast-rpc-address scylla3" \
"      --seeds scylla1" \
"      --api-address 0.0.0.0" \
"    networks: [${NETWORK}]" \
"    volumes:" \
"      - .:/opt/work" \
"      - ./cassandra-rackdc.properties:/etc/scylla/cassandra-rackdc.properties:ro" \
"    depends_on: [scylla1]" \
"  spark:" \
"    image: ${SPARK_IMAGE}" \
"    user: root" \
"    networks: [${NETWORK}]" \
"    volumes:" \
"      - .:/opt/work" \
"    working_dir: /opt/work" \
"    entrypoint: [\"/bin/bash\", \"-lc\", \"while true; do sleep 3600; done\"]" \
"networks:" \
"  ${NETWORK}:" \
"    name: ${NETWORK}" \
> $@

deps: $(CONNECTOR_JAR)

$(CONNECTOR_JAR):
	@mkdir -p $(dir $@)
	curl -fL $(CONNECTOR_URL) -o $@

up: compose deps
	docker compose -f $(COMPOSE_FILE) up -d

down:
	docker compose -f $(COMPOSE_FILE) down

destroy:
	docker compose -f $(COMPOSE_FILE) down -v

wait:
	@echo "Waiting for Scylla to be ready on $(CONTACT_POINT)..."
	@until docker compose -f $(COMPOSE_FILE) exec -T scylla1 cqlsh $(CONTACT_POINT) $(CQL_PORT) -e "SELECT now() FROM system.local" >/dev/null 2>&1; do \
		printf "."; sleep 3; \
	done
	@echo " ready."

schema: up wait
	docker compose -f $(COMPOSE_FILE) exec -T scylla1 cqlsh $(CONTACT_POINT) $(CQL_PORT) -f /opt/work/$(SCHEMA_FILE)

load: schema
	docker compose -f $(COMPOSE_FILE) exec -T spark bash -lc '\
	  PARQUET_GLOB="/opt/work/$(PARQUET_GLOB)" \
	  TABLE="$(TABLE)" \
	  KEYSPACE="$(KEYSPACE)" \
	  TENANTCODE="$(TENANTCODE)" \
	  BUCKET_ID="$(BUCKET_ID)" \
	  /opt/spark/bin/spark-submit --master local[*] \
	    --jars /opt/work/$(CONNECTOR_JAR) \
	    --conf spark.cassandra.connection.host=$(CONTACT_POINT) \
	    --conf spark.cassandra.connection.port=$(CQL_PORT) \
	    --conf spark.cassandra.connection.localDC=$(LOCAL_DC) \
	    --conf spark.cassandra.output.consistency.level=LOCAL_QUORUM \
	    --conf spark.cassandra.input.consistency.level=LOCAL_QUORUM \
	    /opt/work/load_parquet.py'

logs:
	docker compose -f $(COMPOSE_FILE) logs -f

status:
	docker compose -f $(COMPOSE_FILE) ps

help:
	@echo "Targets:"; \
	echo "  make up           - launch 3-node Scylla ${SCYLLA_VERSION} + Spark"; \
	echo "  make schema       - apply ${SCHEMA_FILE} (runs up/wait first)"; \
	echo "  make load         - run schema then load parquet via Spark connector"; \
	echo "  make down         - stop containers (keep volumes)"; \
	echo "  make destroy      - stop containers and remove volumes"; \
	echo "  make logs         - follow compose logs"; \
	echo "  make status       - docker compose ps"; \
	echo ""; \
	echo "Key vars (override like VAR=value make load):"; \
	echo "  SCYLLA_VERSION=${SCYLLA_VERSION}  LOCAL_DC=${LOCAL_DC}"; \
	echo "  TABLE=${TABLE}  KEYSPACE=${KEYSPACE}"; \
	echo "  TENANTCODE=${TENANTCODE}  BUCKET_ID=${BUCKET_ID}"; \
	echo "  PARQUET_GLOB=${PARQUET_GLOB}  PARQUET_DIR=${PARQUET_DIR}"; \
	echo "  CONNECTOR_VERSION=${CONNECTOR_VERSION}"
