ARG BUILD_FROM
FROM $BUILD_FROM

# PiPower 5 standalone add-on image: the pironman5 v1 software with the pipower5 persona
# (install.sh --variant pipower5 --container -> /opt/pipower5, pipower5 service/command).
RUN apt-get update && apt-get install -y curl sudo util-linux git ca-certificates

RUN mkdir -p /root
ENV USER=root
ENV HOME=/root

RUN git clone -b v1 --depth=1 https://github.com/sunfounder/pironman5.git /tmp/pm5src \
    && mkdir -p /root/pironman5/bin /root/pironman5/overlays /root/pironman5/scripts \
    && cp -r /tmp/pm5src/bin/. /root/pironman5/bin/ \
    && cp -r /tmp/pm5src/overlays/. /root/pironman5/overlays/ \
    && cp -r /tmp/pm5src/scripts/. /root/pironman5/scripts/ \
    && cp /tmp/pm5src/install.sh /tmp/install.sh \
    && bash /tmp/install.sh --variant pipower5 --container \
    && mkdir -p /opt/sunfounder-ha \
    && cp -r /tmp/pm5src/custom_components/sunfounder_pipower5 /opt/sunfounder-ha/ \
    && rm -rf /tmp/pm5src /tmp/install.sh

COPY ha-bootstrap.sh /ha-bootstrap.sh
RUN chmod +x /ha-bootstrap.sh

EXPOSE 34001
CMD ["/ha-bootstrap.sh"]
