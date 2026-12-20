FROM docker.io/library/python:3.15-slim as builder

WORKDIR /app

COPY requirements.txt .

RUN pip install -r requirements.txt


FROM docker.io/library/python:3.15-slim

WORKDIR /app

COPY --from=builder /usr/local/lib/python3.15/ /usr/local/lib/python3.15/site-package
COPY . .

EXPOSE 8080

ENTRYPOINT ["python", "shoppingassistantservice.py"]