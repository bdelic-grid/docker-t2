FROM --platform=$BUILDPLATFORM python:alpine3.23 AS build

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

RUN apk add --no-cache g++ linux-headers

COPY requirements.txt .

RUN pip install --prefix="/install" -r requirements.txt



FROM python:alpine3.23

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV USERS=10
ENV RATE=1

RUN apk add --no-cache libstdc++

WORKDIR /loadgenerator

COPY --from=build /install /usr/local
COPY locustfile.py .

ENTRYPOINT ["sh", "-c", "locust --host=\"http://${FRONTEND_ADDR}\" --headless -u \"${USERS}\" -r \"${RATE}\" 2>&1"]
