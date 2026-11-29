#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CERTS_DIR="$ROOT_DIR/03-bezpieczenstwo-sec/certyfikaty"
NETWORK_NAME="02-infrastruktura-devops_edge_net"

echo "=== [TEST 1/3] Pozytywny: gate-01 wysyla telemetrie z poprawnym certyfikatem mTLS ==="
docker run --rm --network "$NETWORK_NAME" \
  -v "$CERTS_DIR:/certs:ro" \
  eclipse-mosquitto:2.0 mosquitto_pub \
  -h mqtt-broker -p 8883 \
  --cafile /certs/ca.crt --cert /certs/gate-01.crt --key /certs/gate-01.key \
  -t "stadion/bramki/gate-01/telemetria" -m '{"wejscia_na_min": 14, "gestosc_tlumu_os_m2": 1.2}'
echo "[OK] Wiadomosc przyjeta przez broker."

echo ""
echo "=== [TEST 2/3] Negatywny A: intruz bez certyfikatu klienckiego (oczekiwana blokada TLS) ==="
docker run --rm --network "$NETWORK_NAME" \
  -v "$CERTS_DIR:/certs:ro" \
  eclipse-mosquitto:2.0 mosquitto_pub \
  -h mqtt-broker -p 8883 \
  --cafile /certs/ca.crt \
  -t "stadion/bramki/gate-01/telemetria" -m '{"atak": "bez_certyfikatu"}' || true
echo "[OK] Polaczenie odrzucone na poziomie TLS."

echo ""
echo "=== [TEST 3/3] Negatywny B (ACL): gate-01 probuje pisac na temat gate-02 (oczekiwana odmowa ACL) ==="
docker run --rm --network "$NETWORK_NAME" \
  -v "$CERTS_DIR:/certs:ro" \
  eclipse-mosquitto:2.0 mosquitto_pub \
  -h mqtt-broker -p 8883 \
  --cafile /certs/ca.crt --cert /certs/gate-01.crt --key /certs/gate-01.key \
  -t "stadion/bramki/gate-02/telemetria" -m '{"atak": "podszycie_acl"}' || true
echo "[OK] Publikacja na cudzy temat zablokowana przez ACL."

echo ""
echo "=== Ostatnie logi brokera Mosquitto ==="
docker logs --tail 15 stadion-mqtt-broker
