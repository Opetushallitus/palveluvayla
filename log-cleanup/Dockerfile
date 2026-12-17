FROM public.ecr.aws/amazonlinux/amazonlinux:2023@sha256:e21d9648cbc2158506b0f7568656266afcdc76d9cc2d122b4161ac5f3c549f89

RUN dnf install -y findutils \
    && dnf clean all

COPY scripts/log-cleanup.sh /usr/local/bin/log-cleanup
RUN chmod 755 /usr/local/bin/log-cleanup

ENTRYPOINT ["/usr/local/bin/log-cleanup"]
