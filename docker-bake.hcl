variable "IMAGE_TAG" {
  default = "dev"
}

variable "REGISTRY" {
  default = "ghcr.io"
}

variable "OWNER" {
  # Will be overridden in CI with $GITHUB_REPOSITORY_OWNER
  default = "local"
}

group "default" {
  targets = [
    "currency-service",
    "ranking-service",
    "history-service",
    "data-ingestor",
    "frontend",
  ]
}

target "currency-service" {
  # Use repo root as context so Dockerfile can COPY ./services/shared and service files
  context    = "."
  dockerfile = "services/currency-service/Dockerfile"
  tags = [
    "${REGISTRY}/${OWNER}/trip-currency-currency:${IMAGE_TAG}",
  ]
}

target "ranking-service" {
  # Use repo root as context so Dockerfile can COPY ./services/shared and service files
  context    = "."
  dockerfile = "services/ranking-service/Dockerfile"
  tags = [
    "${REGISTRY}/${OWNER}/trip-currency-ranking:${IMAGE_TAG}",
  ]
}

target "history-service" {
  # Use repo root as context so Dockerfile can COPY ./services/shared and service files
  context    = "."
  dockerfile = "services/history-service/Dockerfile"
  tags = [
    "${REGISTRY}/${OWNER}/trip-currency-history:${IMAGE_TAG}",
  ]
}

target "data-ingestor" {
  # Use repo root as context so Dockerfile can COPY ./services/shared and service files
  context    = "."
  dockerfile = "services/data-ingestor/Dockerfile"
  tags = [
    "${REGISTRY}/${OWNER}/trip-currency-ingestor:${IMAGE_TAG}",
  ]
}

target "frontend" {
  # Build frontend from its subfolder; keep context at frontend for correct COPY paths
  context    = "frontend"
  dockerfile = "Dockerfile"
  tags = [
    "${REGISTRY}/${OWNER}/trip-currency-frontend:${IMAGE_TAG}",
  ]
}
