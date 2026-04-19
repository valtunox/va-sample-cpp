FROM alpine:3.19 AS builder

RUN apk add --no-cache g++ make curl

WORKDIR /build

RUN curl -fsSL -o httplib.h \
    https://raw.githubusercontent.com/yhirose/cpp-httplib/master/httplib.h

COPY main.cpp .

RUN g++ -std=c++17 -O2 -pthread -o server main.cpp

FROM alpine:3.19

RUN apk add --no-cache libstdc++ curl

WORKDIR /app

COPY --from=builder /build/server ./server
COPY index.html ./index.html

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f "http://localhost:${app_port:-8080}/health" || exit 1

CMD ["./server"]
