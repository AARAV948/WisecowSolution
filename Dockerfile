FROM ubuntu:22.04


ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        fortune-mod \
        cowsay \
        netcat-openbsd \
        ca-certificates && \
    rm -rf /var/lib/apt/lists/*


ENV PATH="/usr/games:${PATH}"

WORKDIR /app


COPY wisecow.sh /app/wisecow.sh
RUN sed -i 's/\r$//' /app/wisecow.sh && chmod +x /app/wisecow.sh

EXPOSE 4499

CMD ["/app/wisecow.sh"]