variable "redis_container_name" {
  description = "O nome do contêiner Redis."
  type        = string
  default     = "aula-terraform-redis"
}

variable "redis_external_port" {
  description = "A porta externa para acessar o servidor Redis."
  type        = number
  default     = 6379
}
