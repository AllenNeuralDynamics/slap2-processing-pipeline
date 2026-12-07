# syntax=docker/dockerfile:1
ARG PYTHON_VERSION=3.12
FROM python:${PYTHON_VERSION}-slim-bookworm

ARG LIBRARY_REPO
ARG LIBRARY_REF
ARG UV_VERSION=0.10.2

ENV PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MPLBACKEND=Agg

# procps: Nextflow reads task metrics with ps. build-essential: slap2_utils compiles a Cython extension.
RUN apt-get update \
    && apt-get install -y --no-install-recommends bash build-essential ca-certificates git procps libgl1 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

RUN python -m pip install --no-cache-dir "uv==${UV_VERSION}"

# Install the library's locked dependencies, then the library itself.
RUN git clone --quiet "${LIBRARY_REPO}" /opt/library \
    && git -C /opt/library -c advice.detachedHead=false checkout --quiet "${LIBRARY_REF}" \
    && uv export --project /opt/library --frozen --no-dev --no-emit-project --no-hashes \
        -o /tmp/requirements.txt \
    && python -m pip install --no-cache-dir --no-deps -r /tmp/requirements.txt \
    && python -m pip install --no-cache-dir --no-deps /opt/library \
    && python -m pip check \
    && rm -rf /opt/library /tmp/requirements.txt

# Links the ghcr package to this repository, so the repository's workflows can push to it.
LABEL org.opencontainers.image.source="https://github.com/AllenNeuralDynamics/slap2-processing-pipeline"

CMD ["bash"]
