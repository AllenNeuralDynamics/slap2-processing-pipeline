# syntax=docker/dockerfile:1
# Image for one pipeline step: a Python processing library installed at a pinned
# ref. When the library has a uv.lock, its locked dependencies are installed
# exactly (slap2-processing brings giant-python this way).
# Build arguments come from environment/images.json; see environment/build.sh.
ARG PYTHON_VERSION=3.12
FROM python:${PYTHON_VERSION}-slim-bookworm

ARG LIBRARY_REPO
ARG LIBRARY_REF
ARG UV_VERSION=0.10.2

ENV PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MPLBACKEND=Agg

# procps provides `ps`, which Nextflow uses for task metrics.
RUN apt-get update \
    && apt-get install -y --no-install-recommends bash ca-certificates git procps libgl1 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

RUN python -m pip install --no-cache-dir "uv==${UV_VERSION}"

RUN test -n "${LIBRARY_REPO}" && test -n "${LIBRARY_REF}" \
    && git clone --quiet "${LIBRARY_REPO}" /opt/library \
    && git -C /opt/library -c advice.detachedHead=false checkout --quiet "${LIBRARY_REF}" \
    && if [ -f /opt/library/uv.lock ]; then \
        uv export --project /opt/library --frozen --no-dev --no-emit-project \
            --no-hashes -o /tmp/requirements.txt \
        && python -m pip install --no-cache-dir -r /tmp/requirements.txt \
        && python -m pip install --no-cache-dir --no-deps /opt/library; \
    else \
        python -m pip install --no-cache-dir /opt/library; \
    fi \
    && python -m pip check \
    && git -C /opt/library rev-parse HEAD > /opt/library-commit \
    && rm -rf /opt/library /tmp/requirements.txt

LABEL org.opencontainers.image.source="https://github.com/AllenNeuralDynamics/slap2-processing-pipeline" \
      org.aind.library-repo="${LIBRARY_REPO}" \
      org.aind.library-ref="${LIBRARY_REF}"

CMD ["bash"]
