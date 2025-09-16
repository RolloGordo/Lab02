resource "docker_container" "postgres" {
  name  = "postgres-${terraform.workspace}"
  image = "postgres:13-trixie"

  env = [
    "POSTGRES_USER=admin",
    "POSTGRES_PASSWORD=admin123",
    "POSTGRES_DB=appdb"
  ]

  networks_advanced {
    name = docker_network.persistence_net.name
  }

  ports {
    internal = 5432
    external = var.postgres_external_port[terraform.workspace]
  }
}
