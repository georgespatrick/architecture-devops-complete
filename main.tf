terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = ">= 3.6.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "portfolio" {
  name = "nginx:alpine"
}

resource "docker_container" "web_portfolio" {
  image = docker_image.portfolio.image_id
  name  = "portfolio-devops-georges"
  ports {
    internal = 80
    external = 8080
  }
}
