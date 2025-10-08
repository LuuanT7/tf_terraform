terraform {
  required_providers {
    redis = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_container" "redis_server" {
  name  = var.redis_container_name
  image = "redis:alpine"
  ports {
    internal = 6379
    external = var.redis_external_port
  }
}

