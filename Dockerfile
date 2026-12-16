# syntax=docker/dockerfile:1
# Build (vendored modules, tests run as part of the image build)
FROM golang:1.27.5-alpine@sha256:e721a25341dede69b3663852da9a94e5e0fba7441ec4408b562b50aff5a41523 AS build

ARG TAG

WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -mod=vendor -trimpath -ldflags "-s -w" -o /out/app ./cmd
RUN CGO_ENABLED=0 go test -mod=vendor ./...

# Runtime
FROM alpine:3.25.0@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

# Pull distro security fixes newer than the tagged base.
RUN apk upgrade --no-cache

COPY --from=build /out/app /app/app

# Non-root, numeric so runAsNonRoot can be enforced by the pod securityContext.
# Same uid/gid as the upstream distroless nonroot image (65532).
USER 65532:65532

EXPOSE 8080/tcp

ENTRYPOINT ["/app/app"]
