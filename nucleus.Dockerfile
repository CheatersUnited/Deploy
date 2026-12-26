FROM golang:1.27-alpine AS build
WORKDIR /source
COPY Hexolium Hexolium
COPY Nucleus Nucleus
WORKDIR /source/Nucleus
RUN CGO_ENABLED=0 go build -trimpath -buildvcs=false -ldflags "-s -w" -o /nucleus ./cmd/nucleus

FROM alpine:3.23
RUN apk add --no-cache ca-certificates && adduser -D -H nucleus
COPY --from=build /nucleus /usr/local/bin/nucleus
USER nucleus
ENV NUCLEUS_ADDRESS=0.0.0.0:8080
EXPOSE 8080
CMD ["nucleus"]
