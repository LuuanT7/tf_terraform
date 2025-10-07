terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_image" "redis_server" {
  name = "redis:tf-terraform"
  build {
    context    = path.root
    dockerfile = "Dockerfile"
  }
}


resource "docker_container" "redis_server" {
  name  = var.redis_container_name
  image = "redis:alpine"
  ports {
    internal = 6379
    external = var.redis_external_port
  }
}
