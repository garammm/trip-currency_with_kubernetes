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
  context    = "services/currency-service"
  dockerfile = "Dockerfile"
  tags = [
    "${REGISTRY}/${OWNER}/trip-currency-currency:${IMAGE_TAG}",
  ]
}

target "ranking-service" {
  context    = "services/ranking-service"
  dockerfile = "Dockerfile"
  tags = [
    "${REGISTRY}/${OWNER}/trip-currency-ranking:${IMAGE_TAG}",
  ]
}

target "history-service" {
  context    = "services/history-service"
  dockerfile = "Dockerfile"
  tags = [
    "${REGISTRY}/${OWNER}/trip-currency-history:${IMAGE_TAG}",
  ]
}

target "data-ingestor" {
  context    = "services/data-ingestor"
  dockerfile = "Dockerfile"
  tags = [
    "${REGISTRY}/${OWNER}/trip-currency-ingestor:${IMAGE_TAG}",
  ]
}

target "frontend" {
  context    = "frontend"
  dockerfile = "Dockerfile"
  tags = [
    "${REGISTRY}/${OWNER}/trip-currency-frontend:${IMAGE_TAG}",
  ]
}
