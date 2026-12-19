FROM golang:1.28-rc-alpine as builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download
COPY . .

RUN CGO_ENABLED=0 go build -o /app/shippingservice .


FROM gcr.io/distroless/static-debian12:nonroot

COPY --from=builder /app/shippingservice /app/shippingservice

EXPOSE 50051

ENTRYPOINT ["/app/shippingservice"]
