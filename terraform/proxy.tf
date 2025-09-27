resource "docker_container" "proxy" {
  name  = "proxy-${terraform.workspace}"
  image = "nginx:stable-alpine3.21-perl"

  volumes {
    host_path      = abspath("${path.module}/../ansible/nginx.conf")
    container_path = "/etc/nginx/nginx.conf"
  }

  ports {
    internal = 80
    external = var.proxy_external_port[terraform.workspace]
  }

  networks_advanced {
    name = docker_network.app_net.name
  }

  depends_on = [
    docker_container.app1,
    docker_container.app2,
    docker_container.app3
  ]
}