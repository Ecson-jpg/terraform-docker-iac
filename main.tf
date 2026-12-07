terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.2"
    }
  }
}
provider "docker" {}

resource "docker_image" "nginx" {
  name         = "ecsons-custom-web:latest"
  keep_locally = true
  build {
    context = path.module
  }
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "web"
  ports {
    internal = 80
    external = 8080
  }
  networks_advanced {
    name = docker_network.app_net.name
  }
  volumes {
    host_path      = abspath("${path.module}/site")
    container_path = "/usr/share/nginx/html"
  }
}

resource "docker_network" "app_net" {
  name = "usf-app-net"
}

resource "docker_image" "alpine" {
  name = "alpine:latest"
}

resource "docker_container" "test_client" {
  name    = "test-client"
  image   = docker_image.alpine.image_id
  command = ["sleep", "infinity"]
  networks_advanced {
    name = docker_network.app_net.name
  }
}