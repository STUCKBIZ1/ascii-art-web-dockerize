FROM golang:1.22.2-alpine3.19

WORKDIR /ascii-art-web-dockerize

COPY . .

RUN go mod tidy

RUN go build -o ascii_dockerize main.go
CMD ["./ascii_dockerize"]