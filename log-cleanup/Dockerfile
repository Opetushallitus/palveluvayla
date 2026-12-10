FROM public.ecr.aws/amazonlinux/amazonlinux:2023@sha256:2a72550bb0fa21f562db34ad3ed2813f388a20a82cb38fafa9f040078f1cda76

RUN dnf install -y findutils \
    && dnf clean all

COPY scripts/log-cleanup.sh /usr/local/bin/log-cleanup
RUN chmod 755 /usr/local/bin/log-cleanup

ENTRYPOINT ["/usr/local/bin/log-cleanup"]
