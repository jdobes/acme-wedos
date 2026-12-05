FROM registry.access.redhat.com/ubi10/ubi-minimal:10.3-1796161733@sha256:aebb7daff686a9f738ef94f0727a933de3280ecece334b0c235bbeffe8824332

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
