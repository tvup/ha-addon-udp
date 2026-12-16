ARG BUILD_FROM
FROM $BUILD_FROM AS builder

# udp-broadcast-relay-redux, låst til et bestemt commit og tjekket med SHA-256
ARG RELAY_COMMIT=5a5cd384bc944f40ebda3658b08ce0c1c9f00182
ARG RELAY_SHA256=4ae552728645ac1922e0393fdd66ec685c95dcbafbea3ddf6c428a24ae8c0342

WORKDIR /build
RUN apk add --no-cache gcc musl-dev linux-headers curl \
 && curl -fsSL -o main.c \
      "https://raw.githubusercontent.com/udp-redux/udp-broadcast-relay-redux/${RELAY_COMMIT}/main.c" \
 && echo "${RELAY_SHA256}  main.c" | sha256sum -c - \
 && gcc -O2 main.c -o udp-broadcast-relay-redux

FROM $BUILD_FROM
COPY --from=builder /build/udp-broadcast-relay-redux /usr/bin/udp-broadcast-relay-redux
COPY run.sh /run.sh
RUN chmod a+x /run.sh
CMD ["/run.sh"]
