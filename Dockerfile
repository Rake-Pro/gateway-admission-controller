# syntax=docker/dockerfile:1@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183
# docker/dockerfile 1.29.0
# Build (vendored modules, tests run as part of the image build)
FROM golang:1.27.5-alpine@sha256:e721a25341dede69b3663852da9a94e5e0fba7441ec4408b562b50aff5a41523 AS build

ARG TAG

WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -mod=vendor -trimpath -ldflags "-s -w" -o /out/app ./cmd
RUN CGO_ENABLED=0 go test -mod=vendor ./...

# Runtime
FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

# Pull distro security fixes newer than the tagged base.
RUN apk upgrade --no-cache

COPY --from=build /out/app /app/app

# Non-root, numeric so runAsNonRoot can be enforced by the pod securityContext.
# Same uid/gid as the upstream distroless nonroot image (65532).
USER 65532:65532

EXPOSE 8080/tcp

ENTRYPOINT ["/app/app"]
