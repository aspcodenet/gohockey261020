FROM golang:alpine AS builder

COPY . /go/src/gohockey261020
WORKDIR /go/src/gohockey261020
RUN go build -o /go/bin/gohockey261020 .

FROM alpine:latest
RUN apk --no-cache add ca-certificates
WORKDIR /root/
COPY --from=builder /go/bin/gohockey261020 .
COPY config.yml ./config.yml
COPY config.yml ./configProduction.yml
EXPOSE 8080
ENTRYPOINT ["./gohockey261020"]
