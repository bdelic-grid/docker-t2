FROM golang:1.28-rc-alpine as builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download
COPY . .

RUN CGO_ENABLED=0 go build -o /app/productcatalogservice .


FROM gcr.io/distroless/static-debian12:nonroot

WORKDIR /app

COPY --from=builder /app/productcatalogservice ./
COPY products.json ./

EXPOSE 3550

ENTRYPOINT ["/app/productcatalogservice"]

