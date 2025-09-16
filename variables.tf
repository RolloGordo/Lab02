variable "nginx_external_ports" {
  description = "Puertos externos para apps NGINX"
  type        = map(map(number))
}