# SPDX-FileCopyrightText: Copyright © contributors to CNPG Extensions.
# SPDX-License-Identifier: Apache-2.0

ARG BUILDKIT_SBOM_SCAN_STAGE=builder
ARG BASE=ghcr.io/cloudnative-pg/postgresql:18-minimal-trixie
FROM ${BASE} AS builder

ARG PG_MAJOR
ARG EXT_VERSION
ARG TARGETARCH
ARG TARGETPLATFORM
ARG PGRX_EXTENSION
ARG PGRX_DISTRO

USER 0

COPY source-build/ /source-build/
WORKDIR /build
ADD https://gitlab.com/dalibo/postgresql_anonymizer/-/archive/${EXT_VERSION}/postgresql_anonymizer-${EXT_VERSION}.tar.gz /tmp/source.tar.gz
RUN tar -xzf /tmp/source.tar.gz --strip-components=1 -C /build
RUN /source-build/pgrx/install-pgrx-build-environment.sh "${PG_MAJOR}" /build/Cargo.lock
# The upstream extension target packages anon and installs its runtime CSV data:
# https://gitlab.com/dalibo/postgresql_anonymizer/-/blob/3.4.0/Makefile
RUN make extension PGVER=pg${PG_MAJOR} PG_CONFIG=/usr/lib/postgresql/${PG_MAJOR}/bin/pg_config

# Do not remove this line: the finalizer generates the SBOM material
# automatically.
ARG PGRX_BUILD_TIMESTAMP
RUN /source-build/pgrx/finalize-pgrx-evidence.sh

FROM scratch AS pgrx-sbom
COPY --from=builder /build/pgrx-sbom/ /pgrx-sbom/

FROM scratch
ARG PG_MAJOR

# Licenses
COPY --from=builder /build/pgrx-licenses/rust/ /licenses/rust/

# Libraries
COPY --from=builder /build/target/release/anon-pg${PG_MAJOR}/usr/lib/postgresql/${PG_MAJOR}/lib/anon.so /lib/

# Share
COPY --from=builder /build/target/release/anon-pg${PG_MAJOR}/usr/share/postgresql/${PG_MAJOR}/extension/anon.control /build/target/release/anon-pg${PG_MAJOR}/usr/share/postgresql/${PG_MAJOR}/extension/anon--*.sql /share/extension/

COPY --from=builder /build/target/release/anon-pg${PG_MAJOR}/usr/share/postgresql/${PG_MAJOR}/extension/anon/ /share/extension/anon/

USER 65532:65532
