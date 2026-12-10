FROM python:3.10-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    g++ \
    curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY django_mempalace/mempalace /app/mempalace
RUN pip install --no-cache-dir /app/mempalace

COPY django_mempalace/requirements.txt /app/
RUN pip install --no-cache-dir -r /app/requirements.txt

COPY django_mempalace /app/

RUN mkdir -p /data && chmod 777 /data

ENV HOME=/data
ENV MEMPALACE_PALACE_PATH=/data/.mempalace/palace

EXPOSE 8000

RUN chmod +x /app/start.sh

CMD ["/app/start.sh"]
