FROM python:3.13-slim-bookworm

ENV DEBIAN_FRONTEND=noninteractive

# Java is required by the Spark JVM driver/executors.
RUN apt-get update && apt-get install -y --no-install-recommends \
        openjdk-17-jdk-headless \
    && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
ENV PATH="${JAVA_HOME}/bin:${PATH}"

# pyyaml/pyarrow/pandas/numpy/grpcio*/protobuf/zstandard are runtime deps of
# pyspark's Declarative Pipelines (spark-pipelines) module, not pulled in by
# `pip install pyspark` alone.
RUN pip install --no-cache-dir \
        pyspark==4.1.2 \
        pyyaml \
        pyarrow \
        pandas \
        numpy \
        grpcio \
        grpcio-status \
        protobuf \
        googleapis-common-protos \
        zstandard

ENV PYSPARK_PYTHON=python3 \
    PYSPARK_DRIVER_PYTHON=python3

# Match the host user so files written into the mounted volume (spark-warehouse,
# pipeline-storage, etc.) aren't owned by root.
ARG UID=1000
ARG GID=1000
RUN groupadd -g "${GID}" spark && useradd -m -u "${UID}" -g "${GID}" spark
USER spark

WORKDIR /workspace

CMD ["bash"]
