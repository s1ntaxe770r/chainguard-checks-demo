FROM cgr.dev/chainguard/go AS build
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -o /app .

FROM cgr.dev/chainguard/static
COPY --from=build /app /app
ENTRYPOINT ["/app"]
