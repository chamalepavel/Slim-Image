# Slim Image - Docker Optimization

Curso: CI/CD - Universidad Galileo

## Descripcion

Servidor HTTP simple en Go que responde "Hello, World!" en el puerto 8080.
Usa multi-stage build y imagen distroless para reducir el tamano y las vulnerabilidades.

## Archivos

- main.go: codigo de la aplicacion
- go.mod: modulo de Go
- Dockerfile: imagen optimizada con multi-stage build
- Dockerfile.standard: imagen sin optimizar (solo para comparar tamano)

## Como construir

```
docker build -t app-optimized .
docker build -f Dockerfile.standard -t app-standard .
```

## Como correr

```
docker run -p 8080:8080 app-optimized
```

Abrir en el navegador: http://localhost:8080

## Escaneo de seguridad

```
trivy image app-optimized:latest
```

Resultado: CRITICAL: 0, HIGH: 0, MEDIUM: 0

## Comparacion de tamanos

- app-standard (golang:1.22 sin multi-stage): 1.31 GB
- app-optimized (golang:1.24-alpine + distroless): 17 MB
