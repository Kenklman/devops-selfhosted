# Stage 1: Installeer dependencies in een virtual environment
FROM python:3.13-alpine AS builder
WORKDIR /build
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Stage 2: Schone runtime image met non-root gebruiker
FROM python:3.13-alpine
RUN adduser -D -u 10001 appuser && mkdir -p /data && chown -R 10001:10001 /data
WORKDIR /app
COPY --from=builder /opt/venv /opt/venv
COPY app.py .
COPY templates ./templates
ENV PATH="/opt/venv/bin:$PATH"
USER 10001:10001
EXPOSE 5000
CMD ["python", "app.py"]
