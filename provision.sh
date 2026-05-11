#!/bin/bash

echo "Creating topics..."

docker exec kafka kafka-topics \
--create \
--topic audit.tenant-acme.events \
--bootstrap-server localhost:9092

docker exec kafka kafka-topics \
--create \
--topic audit.tenant-globex.events \
--bootstrap-server localhost:9092

docker exec kafka kafka-topics \
--create \
--topic audit.tenant-initech.events \
--bootstrap-server localhost:9092

docker exec kafka kafka-topics \
--create \
--topic audit.violations \
--bootstrap-server localhost:9092

echo "Creating users..."

docker exec kafka kafka-configs \
--bootstrap-server localhost:9092 \
--alter \
--add-config 'SCRAM-SHA-256=[password=password123]' \
--entity-type users \
--entity-name tenant-acme

docker exec kafka kafka-configs \
--bootstrap-server localhost:9092 \
--alter \
--add-config 'SCRAM-SHA-256=[password=password123]' \
--entity-type users \
--entity-name tenant-globex

docker exec kafka kafka-configs \
--bootstrap-server localhost:9092 \
--alter \
--add-config 'SCRAM-SHA-256=[password=password123]' \
--entity-type users \
--entity-name tenant-initech

echo "Creating ACLs..."

docker exec kafka kafka-acls \
--bootstrap-server localhost:9092 \
--add \
--allow-principal User:tenant-acme \
--operation ALL \
--topic audit.tenant-acme.events

docker exec kafka kafka-acls \
--bootstrap-server localhost:9092 \
--add \
--allow-principal User:tenant-globex \
--operation ALL \
--topic audit.tenant-globex.events

docker exec kafka kafka-acls \
--bootstrap-server localhost:9092 \
--add \
--allow-principal User:tenant-initech \
--operation ALL \
--topic audit.tenant-initech.events

echo "Setting quotas..."

docker exec kafka kafka-configs \
--bootstrap-server localhost:9092 \
--alter \
--add-config 'producer_byte_rate=1048576,consumer_byte_rate=1048576' \
--entity-type users \
--entity-name tenant-acme

docker exec kafka kafka-configs \
--bootstrap-server localhost:9092 \
--alter \
--add-config 'producer_byte_rate=1048576,consumer_byte_rate=1048576' \
--entity-type users \
--entity-name tenant-globex

docker exec kafka kafka-configs \
--bootstrap-server localhost:9092 \
--alter \
--add-config 'producer_byte_rate=1048576,consumer_byte_rate=1048576' \
--entity-type users \
--entity-name tenant-initech

echo "Provisioning completed."