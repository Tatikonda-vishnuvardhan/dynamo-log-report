# Pin the base image to a specific digest for reproducibility.
# python:3.12-slim as of 2026-07-14 (amd64 digest)
FROM python:3.12-slim@sha256:cab2dbf575e971934a81e4622f5aba17aa7929719bd7e31033a3a83b97fd0464

# Install pytest and the CTRF JSON reporter used by the verifier.
RUN pip install --no-cache-dir pytest==8.4.1 pytest-json-ctrf==0.3.5 pytest-json-report==1.5.0

WORKDIR /app

# Copy only the access log into the agent environment.
# Do NOT copy any solution or hint files — that would leak the answer.
COPY access.log /app/access.log
