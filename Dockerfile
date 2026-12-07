FROM registry.access.redhat.com/ubi10/ubi-minimal:10.3-1796634896@sha256:d878ee3be25356c51a51cbd88de279a541de4ca75e4549d1e8cb22a63f7db23c

ADD *.txt /acme_wedos/

RUN microdnf install -y python3-pip && microdnf clean all && \
    pip3 install -r /acme_wedos/requirements.txt && \
    rm -rf /root/.cache

ADD *.py /acme_wedos/
ADD *.yml /acme_wedos/

EXPOSE 8000

ENV WAPI_USER=user
ENV WAPI_PASS=pass

CMD python3 -m acme_wedos.acme_wedos
