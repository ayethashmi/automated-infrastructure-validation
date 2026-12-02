terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.2"
    }
  }
}

provider "docker" {}

# Create a shared Docker network
resource "docker_network" "validation_net" {
  name = "validation-net"
}

# Build the custom Nginx image
resource "docker_image" "nginx" {
  name         = "validation-nginx:1.0"
  keep_locally = false

  build {
    context = abspath(path.module)
  }
}

# Download the Alpine image
resource "docker_image" "alpine" {
  name         = "alpine:3.22"
  keep_locally = false
}

# Create the Nginx web server
resource "docker_container" "web" {
  name  = "web"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.validation_net.name
  }

  ports {
    internal = 80
    external = 8080
    ip       = "127.0.0.1"
  }

  volumes {
    host_path      = abspath("${path.module}/index.html")
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }
}

# Create the Alpine test client
resource "docker_container" "test_client" {
  name  = "test-client"
  image = docker_image.alpine.image_id

  command = ["tail", "-f", "/dev/null"]

  networks_advanced {
    name = docker_network.validation_net.name
  }

  depends_on = [docker_container.web]
}
