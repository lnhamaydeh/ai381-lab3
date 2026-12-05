output "app_url" {
  value = "http://localhost:${var.host_port}"
}

output "container_names" {
  value = docker_container.api[*].name
}