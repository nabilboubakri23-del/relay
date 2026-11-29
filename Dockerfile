FROM alpine:3.20
RUN apk add --no-cache ca-certificates unzip wget gettext \
 && wget -qO /tmp/x.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
 && unzip -o /tmp/x.zip xray geoip.dat geosite.dat -d /usr/local/bin \
 && chmod +x /usr/local/bin/xray && rm /tmp/x.zip
COPY config.template.json /etc/xray/config.template.json
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 7860
CMD ["/entrypoint.sh"]
