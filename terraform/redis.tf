resource "docker_network" "persistence_net" {
  name = "persistence_net_${terraform.workspace}"
}

resource "docker_container" "redis" {
  name  = "redis-${terraform.workspace}"
  image = "redis:8.2.1"

  networks_advanced {
    name = docker_network.persistence_net.name
  }

  ports {
    internal = 6379
    external = var.redis_external_port[terraform.workspace]
  }
}