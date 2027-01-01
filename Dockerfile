# LS-MCPP (TRO 2025): multi-robot coverage path planning with path deconfliction.
# Build:  docker build -t osrr/reso1__ls-mcpp:demo .
# Demo:   docker run --rm --init osrr/reso1__ls-mcpp:demo
# Figure: docker run --rm --init -e OUT_DIR=/out -v "$PWD/out:/out" --user "$(id -u)" osrr/reso1__ls-mcpp:demo
# gurobipy is listed in setup.py but no released module imports it, so it is not installed.
FROM python:3.11-slim-bookworm
RUN apt-get update \
 && apt-get install -y --no-install-recommends ffmpeg \
 && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir "numpy==1.26.4" "networkx==3.3" "scipy==1.13.1" \
      "matplotlib==3.9.2" "PyYAML==6.0.2" "psutil==6.0.0" "nbconvert==7.16.4" "ipykernel==6.29.5"
WORKDIR /work
COPY . /work
RUN pip install --no-cache-dir --no-deps . \
 && useradd --create-home demo && chown -R demo /work/data/videos
ENV MPLBACKEND=Agg MPLCONFIGDIR=/tmp/mpl PYTHONUNBUFFERED=1 HOME=/tmp OMP_NUM_THREADS=1
USER demo
CMD ["python", "docker/demo.py"]
