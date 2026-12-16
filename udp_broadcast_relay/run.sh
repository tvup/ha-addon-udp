#!/usr/bin/with-contenv bashio
set -e

PORT=$(bashio::config 'port')
ARGS=(--id 1 --port "${PORT}")

if bashio::config.true 'debug'; then
    ARGS+=(-d)
fi

COUNT=0
for IFACE in $(bashio::config 'interfaces'); do
    if [ ! -e "/sys/class/net/${IFACE}" ]; then
        bashio::log.fatal "Interface '${IFACE}' findes ikke. Tilgængelige: $(ls /sys/class/net | tr '\n' ' ')"
        exit 1
    fi
    if ! ip -4 addr show dev "${IFACE}" | grep -q 'inet '; then
        bashio::log.warning "Interface '${IFACE}' har ingen IPv4-adresse - relayet kan ikke sende broadcasts dér."
    fi
    ARGS+=(--dev "${IFACE}")
    COUNT=$((COUNT + 1))
done

if [ "${COUNT}" -lt 2 ]; then
    bashio::log.fatal "Angiv mindst to interfaces i konfigurationen."
    exit 1
fi

bashio::log.info "Starter: udp-broadcast-relay-redux ${ARGS[*]}"
exec /usr/bin/udp-broadcast-relay-redux "${ARGS[@]}"
