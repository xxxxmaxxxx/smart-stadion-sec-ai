# Dowod wykonalnosci (PoC): Bezpieczna komunikacja mTLS + ACL na styku Edge-DMZ

## Cel testu
Weryfikacja newralgicznego elementu architektury: wymuszenia TLS 1.3 z uwierzytelnianiem klienckim X.509 oraz izolacji tematow MQTT (ACL) dla bramek wejsciowych.

## Przebieg i wyniki (logi brokera Mosquitto)
```text
1795959798: Warning: File /mosquitto/config/acl.conf has world readable permissions. Future versions will refuse to load this file.
To fix this, use `chmod 0700 /mosquitto/config/acl.conf`.
1795959798: Warning: File /mosquitto/config/acl.conf owner is not mosquitto. Future versions will refuse to load this file.To fix this, use `chown mosquitto /mosquitto/config/acl.conf`.
1795959798: Warning: File /mosquitto/config/acl.conf group is not mosquitto. Future versions will refuse to load this file.
1795959798: Opening ipv4 listen socket on port 8883.
1795959798: Opening ipv6 listen socket on port 8883.
1795959798: mosquitto version 2.0.23 running
1795959991: New connection from 172.28.10.3:46904 on port 8883.
1795959991: New client connected from 172.28.10.3:46904 as auto-29177897-765C-2BAA-4759-67C05214D3BA (p2, c1, k60, u'gate-01').
1795959991: Client auto-29177897-765C-2BAA-4759-67C05214D3BA disconnected.
1795959991: New connection from 172.28.10.3:43530 on port 8883.
1795959991: OpenSSL Error[0]: error:0A0000C7:SSL routines::peer did not return a certificate
1795959991: Client <unknown> disconnected: Protocol error.
1795959992: New connection from 172.28.10.3:43544 on port 8883.
1795959992: New client connected from 172.28.10.3:43544 as auto-499A714A-06ED-FE46-21F7-E96DB483F1C2 (p2, c1, k60, u'gate-01').
1795959992: Client auto-499A714A-06ED-FE46-21F7-E96DB483F1C2 disconnected.
1795960009: New connection from 172.28.10.3:38864 on port 8883.
1795960009: New client connected from 172.28.10.3:38864 as auto-C0C12C85-FA66-A352-B4CB-0EFD9E661297 (p2, c1, k60, u'gate-01').
1795960009: Client auto-C0C12C85-FA66-A352-B4CB-0EFD9E661297 disconnected.
1795960009: New connection from 172.28.10.3:38878 on port 8883.
1795960009: OpenSSL Error[0]: error:0A0000C7:SSL routines::peer did not return a certificate
1795960009: Client <unknown> disconnected: Protocol error.
1795960010: New connection from 172.28.10.3:38886 on port 8883.
1795960010: New client connected from 172.28.10.3:38886 as auto-967CC87D-FE86-3590-795F-B125BC2592AC (p2, c1, k60, u'gate-01').
1795960010: Client auto-967CC87D-FE86-3590-795F-B125BC2592AC disconnected.
```
