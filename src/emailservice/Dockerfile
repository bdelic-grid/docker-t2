FROM --platform=$BUILDPLATFORM python:alpine3.23 AS build

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

RUN apk add --no-cache g++ linux-headers

COPY requirements.txt .
RUN pip install -r requirements.txt



FROM python:alpine3.23

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

RUN apk add --no-cache libstdc++

WORKDIR /emailservice

COPY --from=build /usr/local/lib/python3.14/ /usr/local/lib/python3.14/
COPY . .

EXPOSE 8080
ENTRYPOINT [ "python", "email_server.py" ]
