variable "nginx_external_ports" {
  description = "Puertos externos para apps NGINX"
  type        = map(map(number))
}

variable "redis_external_port" {
  description = "Puerto externo de Redis"
  type        = map(number)
}

variable "postgres_external_port" {
  description = "Puerto externo de PostgreSQL"
  type        = map(number)
}

variable "grafana_external_port" {
  description = "Puerto externo de Grafana"
  type        = map(number)
}