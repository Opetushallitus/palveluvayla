FROM public.ecr.aws/amazonlinux/amazonlinux:2023@sha256:fac8d9a44a3e7aa9bdff0457e32af541b2b317fe9673bf6cca3f0fc61f4670db

RUN dnf install -y findutils \
    && dnf clean all

COPY scripts/log-cleanup.sh /usr/local/bin/log-cleanup
RUN chmod 755 /usr/local/bin/log-cleanup

ENTRYPOINT ["/usr/local/bin/log-cleanup"]
