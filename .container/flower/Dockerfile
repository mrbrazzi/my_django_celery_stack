FROM mher/flower:2.2.0

USER root

# Default port
ARG FLOWER_PORT=5555
ENV FLOWER_PORT ${FLOWER_PORT}

ARG TZ=UTC
ENV TZ ${TZ}

RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && \
    echo $TZ > /etc/timezone

# Celery settings needed by RabbitMQ 4.x
COPY celeryconfig.py /etc/flower/celeryconfig.py
ENV PYTHONPATH /etc/flower
ENV CELERY_CONFIG_MODULE celeryconfig

# Run as a non-root user by default, run as user with least privileges.
USER nobody

ENTRYPOINT ["celery", "flower"]

EXPOSE $FLOWER_PORT