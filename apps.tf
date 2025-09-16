resource "docker_network" "app_net" {
  name = "app_net${terraform.workspace}"
}

resource "docker_container" "app1" {
  name  = "app1-${terraform.workspace}"
  image = "nginx:stable-alpine3.21-perl"

  networks_advanced {
    name = docker_network.app_net.name
  }

  ports {
    internal = 80
    external = var.nginx_external_ports[terraform.workspace]["app1"]
  }
}

resource "docker_container" "app2" {
  name  = "app2-${terraform.workspace}"
  image = "nginx:stable-alpine3.21-perl"

  networks_advanced {
    name = docker_network.app_net.name
  }

  ports {
    internal = 80
    external = var.nginx_external_ports[terraform.workspace]["app2"]
  }
}

resource "docker_container" "app3" {
  name  = "app3-${terraform.workspace}"
  image = "nginx:stable-alpine3.21-perl"

  networks_advanced {
    name = docker_network.app_net.name
  }

  ports {
    internal = 80
    external = var.nginx_external_ports[terraform.workspace]["app3"]
  }
}