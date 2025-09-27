resource "docker_network" "app_net" {
  name = "app_net${terraform.workspace}"
}

resource "docker_container" "app1" {
  name  = "app1-${terraform.workspace}"
  image = "nginx:stable-alpine3.21-perl"

  networks_advanced {
    name = docker_network.app_net.name
  }

  volumes {
    host_path      = abspath("${path.module}/../ansible/files/app1.html")
    container_path = "/usr/share/nginx/html/index.html"
  }
}

resource "docker_container" "app2" {
  name  = "app2-${terraform.workspace}"
  image = "nginx:stable-alpine3.21-perl"

  networks_advanced {
    name = docker_network.app_net.name
  }

  volumes {
    host_path      = abspath("${path.module}/../ansible/files/app2.html")
    container_path = "/usr/share/nginx/html/index.html"
  }
}

resource "docker_container" "app3" {
  name  = "app3-${terraform.workspace}"
  image = "nginx:stable-alpine3.21-perl"

  networks_advanced {
    name = docker_network.app_net.name
  }

  volumes {
    host_path      = abspath("${path.module}/../ansible/files/app3.html")
    container_path = "/usr/share/nginx/html/index.html"
  }
}