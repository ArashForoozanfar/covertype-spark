FROM spark:3.5.7-python3@sha256:8ca5526e00dbbe4b360245ced4ac2da6f60d195e05d9e088b9eb1426259d93a6

USER root
COPY requirements.txt /tmp/covertype-requirements.txt
RUN python3 -m pip install --no-cache-dir -r /tmp/covertype-requirements.txt \
    && mkdir -p /workspace /opt/spark/work /tmp/spark-events /home/spark \
    && chown -R 185:0 /workspace /opt/spark/work /tmp/spark-events /home/spark

ENV PYTHONPATH=/opt/spark/python:/opt/spark/python/lib/py4j-0.10.9.7-src.zip \
    HOME=/home/spark \
    PYSPARK_PYTHON=python3 \
    PYTHONUNBUFFERED=1 \
    MPLBACKEND=Agg \
    OPENBLAS_NUM_THREADS=1 \
    OMP_NUM_THREADS=1

WORKDIR /workspace
USER 185
ENTRYPOINT []
