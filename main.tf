terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
      version = "~> 3.6.2"
    }
  }
}

# Force Terraform to use API version 1.44 (required for Docker 1.52)
provider "docker" {
}

resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_container" "nginx_container" {
  name  = "my-nginx"
  image = docker_image.nginx.name   # FIXED: use .name instead of .latest

  ports {
    internal = 80
    external = 8080
  }
}
