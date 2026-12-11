FROM public.ecr.aws/amazonlinux/amazonlinux:2023@sha256:1c4790c50f55b2e7b1640de5c0f064f76065d52f81182763b54f968853fc34a3

RUN dnf install -y findutils \
    && dnf clean all

COPY scripts/log-cleanup.sh /usr/local/bin/log-cleanup
RUN chmod 755 /usr/local/bin/log-cleanup

ENTRYPOINT ["/usr/local/bin/log-cleanup"]
