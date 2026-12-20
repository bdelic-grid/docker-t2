FROM docker.io/library/python:3.15-slim as builder

WORKDIR /app

COPY requirements.txt .

RUN pip install --prefix="/install" -r requirements.txt


FROM docker.io/library/python:3.15-slim

WORKDIR /app

COPY --from=builder /install /usr/local
COPY locustfile.py .

ENTRYPOINT locust --host="http://${FRONTEND_ADDR}" --headless -u "${USERS:-10}" -r "${RATE:-1}" 2>&1