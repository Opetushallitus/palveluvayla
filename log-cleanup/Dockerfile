FROM public.ecr.aws/amazonlinux/amazonlinux:2023@sha256:9285a494aa14d4abba53a79af576ac2662b2a13a103beba224293707a8fd253d

RUN dnf install -y findutils \
    && dnf clean all

COPY scripts/log-cleanup.sh /usr/local/bin/log-cleanup
RUN chmod 755 /usr/local/bin/log-cleanup

ENTRYPOINT ["/usr/local/bin/log-cleanup"]
