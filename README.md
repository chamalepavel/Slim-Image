# Slim Image - Docker Optimization

**Curso:** CI/CD - Universidad Galileo  
**Fecha:** 23-03-2026

## Descripción

Servidor HTTP simple en Go que responde "Hello, World!" en el puerto 8080.
Implementa **multi-stage build** y usa imagen base **distroless** para máxima seguridad y mínimo tamaño.

## Estructura del proyecto

```
slim-image/
├── main.go              ← App Go (servidor HTTP)
├── go.mod               ← Módulo Go
├── Dockerfile           ← Multi-stage build (OPTIMIZADO)
├── Dockerfile.standard  ← Sin optimizar (solo para comparar tamaño)
└── README.md
```

## Comparación de tamaños

| Imagen | Base | Tamaño |
|--------|------|--------|
| `app-standard` | `golang:1.22` (sin multi-stage) | ~1.31 GB |
| `app-optimized` | `golang:1.24-alpine` + `distroless/static` | ~17 MB |

**Reducción: 98.7%** gracias al multi-stage build y la imagen distroless.

## Cómo construir

```bash
# Imagen optimizada (la del proyecto)
docker build -t app-optimized .

# Imagen estándar (solo para comparar)
docker build -f Dockerfile.standard -t app-standard .

# Comparar tamaños
docker images --filter "reference=app-standard" --filter "reference=app-optimized"
```

## Cómo ejecutar

```bash
docker run -p 8080:8080 app-optimized
# Visitar: http://localhost:8080
```

## Escaneo de seguridad (Trivy)

```bash
trivy image app-optimized:latest
```

**Resultado:** `CRITICAL: 0 | HIGH: 0 | MEDIUM: 0`

## Técnicas aplicadas

- ✅ **Multi-stage build**: Etapa 1 compila (golang:1.24-alpine), Etapa 2 ejecuta (distroless/static)
- ✅ **Imagen ligera**: `gcr.io/distroless/static:nonroot` — sin shell, sin herramientas innecesarias
- ✅ **Binario estático**: `CGO_ENABLED=0` para compilar sin dependencias del SO
- ✅ **Sin vulnerabilidades críticas ni altas**: verificado con Trivy
