FROM registry.access.redhat.com/ubi10/ubi-minimal:10.3-1797228972@sha256:5d4c239582d5bb9e080ccc7f766330852edd66c3dc43dcb0f7c1d4ab39055b51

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
