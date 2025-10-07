output "container_id" {
  description = "ID do contêiner Redis."
  value       = docker_container.redis_server.id
}

output "container_url" {
  description = "URL para acessar o servidor Redis."
  value       = "http://localhost:${var.redis_external_port}"
}
