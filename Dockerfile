FROM python:3.11-slim-bookworm

WORKDIR /app

# Lighter than the official "openbb[all]" install (default providers,
# incl. free Yahoo Finance) to keep image size and build time reasonable
# on a free hosting tier. Add more provider extras later if you need them,
# e.g.: pip install openbb-fmp openbb-polygon
RUN pip install --no-cache-dir openbb openbb-platform-api

EXPOSE 8000

# Render (and most PaaS free tiers) inject a PORT env var and expect the
# server to bind to it, hence the shell-form CMD instead of a fixed port.
CMD ["sh", "-c", "openbb-api --host 0.0.0.0 --port ${PORT:-8000}"]
