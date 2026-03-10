# ─── ETAPA 1: COMPILAR ───────────────────────────────────────────────────────
# Usamos Go 1.24 con Alpine solo para compilar el código
FROM golang:1.24-alpine AS builder

WORKDIR /app

# Copiamos los archivos del proyecto
COPY go.mod .
COPY main.go .

# Compilamos el binario estático (sin dependencias del sistema operativo)
RUN CGO_ENABLED=0 GOOS=linux go build -o servidor main.go


# ─── ETAPA 2: EJECUTAR ───────────────────────────────────────────────────────
# Imagen ultra-ligera: sin shell, sin herramientas, solo lo mínimo para correr
FROM gcr.io/distroless/static:nonroot

WORKDIR /app

# Solo copiamos el binario compilado en la etapa anterior
COPY --from=builder /app/servidor .

# Puerto que expone la aplicación
EXPOSE 8080

# Comando que arranca la aplicación
CMD ["/app/servidor"]
