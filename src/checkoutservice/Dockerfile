FROM golang:1.28-rc-alpine as builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download
COPY . .

RUN CGO_ENABLED=0 go build -o /app/checkoutservice .

FROM gcr.io/distroless/static-debian12:nonroot

WORKDIR /app

COPY --from=builder /app/checkoutservice ./

EXPOSE 5050

ENTRYPOINT ["/app/checkoutservice"]