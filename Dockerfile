FROM nodered/node-red:latest-minimal

USER root

RUN apk add --no-cache \
    bash \
    ca-certificates \
    mariadb-client \
    tzdata \
 && mkdir -p /opt/custom

WORKDIR /data

RUN npm install --unsafe-perm --no-update-notifier --no-fund --omit=dev \
    node-red-contrib-cron-plus

COPY docker/settings.js /data/settings.js
COPY docker/entrypoint.sh /opt/custom/entrypoint.sh

RUN chmod +x /opt/custom/entrypoint.sh \
 && chown -R node-red:node-red /data /opt/custom

USER node-red

EXPOSE 1880

ENTRYPOINT ["/opt/custom/entrypoint.sh"]
