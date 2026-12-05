locals {
  tags = {
    owner  = var.owner
    course = var.course
    lab    = var.lab
  }
}

resource "docker_network" "lab" {
  name = "net-${var.prefix}"

  dynamic "labels" {
    for_each = local.tags
    content {
      label = labels.key
      value = labels.value
    }
  }
}

resource "docker_image" "api" {
  name         = "${var.image}:${var.image_tag}"
  keep_locally = true
}

resource "docker_container" "api" {
  count = var.replicas

  name    = "ca-${var.prefix}-${count.index}"
  image   = docker_image.api.image_id
  restart = "unless-stopped"

  networks_advanced {
    name = docker_network.lab.name
  }

  ports {
    internal = var.container_port
    external = var.host_port + count.index
  }

  dynamic "labels" {
    for_each = local.tags
    content {
      label = labels.key
      value = labels.value
    }
  }
}