# UDP Broadcast Relay

Videresender UDP-broadcasts på én port mellem flere netværksinterfaces, så fx
LIFX-appen på ét VLAN kan finde pærer på et andet.

Bygger [udp-broadcast-relay-redux](https://github.com/udp-redux/udp-broadcast-relay-redux)
(GPL-2.0) fra kildekoden, låst til et bestemt commit og tjekket med SHA-256.

## Konfiguration

- `port`: UDP-porten der skal relayes. LIFX bruger 56700.
- `interfaces`: mindst to interfaces. Find navnene med `ha network info`.
- `debug`: logger hver pakke der videresendes.

Pakkerne sendes videre med den oprindelige afsenders IP-adresse, så pærerne
svarer direkte til telefonen via routeren.
