FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends git curl ca-certificates libxml2 libxslt1.1 && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir scrapling curl_cffi lxml cssselect || pip install --no-cache-dir scrapling || true
RUN git clone --depth 1 https://github.com/D4Vinci/Scrapling /opt/Scrapling || true
COPY . /app
ENV PORT=8787
EXPOSE 8787
CMD ["sh", "-c", "python3 cloud_mcp_server.py --host 0.0.0.0 --port ${PORT:-8787}"]
