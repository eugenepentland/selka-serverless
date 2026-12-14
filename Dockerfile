FROM gcr.io/distroless/base-debian12:latest

ENV PORT=80 \
    BIND_ADDR=0.0.0.0 \
    VRAM_BUDGET_MIB=65536 \
    NVIDIA_VISIBLE_DEVICES=all \
    NVIDIA_DRIVER_CAPABILITIES=compute,utility

COPY selka_serverless /usr/local/bin/selka_serverless

EXPOSE 80

ENTRYPOINT ["/usr/local/bin/selka_serverless"]
