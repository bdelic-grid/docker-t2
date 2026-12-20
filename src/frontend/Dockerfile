FROM golang:1.28-rc-alpine as builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download
COPY . .

RUN CGO_ENABLED=0 go build -o /app/frontend .


FROM gcr.io/distroless/static-debian12:nonroot

WORKDIR /app

COPY --from=builder /app/frontend ./
COPY ./templates ./templates
COPY ./static ./static

EXPOSE 8080

ENTRYPOINT ["/app/frontend"]