# Infrastruktura sieciowa i broker MQTT (Runbook uruchomieniowy)

## 1. Architektura sieciowa (izolacja stref)
- `edge_net` (`172.28.10.0/24`) - strefa brzegowa (bramki wejsciowe i czujniki tlumu)
- `dmz_net` (`172.28.20.0/24`) - strefa zdemilitaryzowana (broker MQTT Mosquitto, serwer czasu NTP)
- `cloud_net` (`172.28.30.0/24`, `internal: true`) - izolowana strefa centralna (silnik AI, Wazuh SIEM)

## 2. Uruchomienie srodowiska krok po kroku (od zera)

### Krok 1: Wygenerowanie infrastruktury klucza publicznego (PKI)
Tworzy urzad `Stadium-Root-CA`, certyfikat serwera `mqtt-broker` oraz certyfikaty klienckie dla bramek (`gate-01`..`gate-05`) i silnika AI (`ai-engine`):
```bash
./03-bezpieczenstwo-sec/generuj-certyfikaty.sh
docker compose -f 02-infrastruktura-devops/docker-compose.yml down
docker compose -f 02-infrastruktura-devops/docker-compose.yml up -d
weryfikacja poprawnosci startu brokera 
docker logs --tail 15 stadion-mqtt-broker
Weryfikacja zabezpieczen mTLS oraz ACL 
./06-testy-i-audyt/uruchom-testy-poc.sh
