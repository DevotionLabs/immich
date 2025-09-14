FROM prom/prometheus

COPY prometheus.yml /etc/prometheus/prometheus.yml
COPY entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT [" entrypoint.sh" ]