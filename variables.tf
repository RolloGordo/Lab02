variable "nginx_external_ports" {
  description = "Puertos externos para apps NGINX"
  type        = map(map(number))
}

variable "redis_external_port" {
  description = "Puerto externo de Redis"
  type        = map(number)
}