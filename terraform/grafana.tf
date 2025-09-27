resource "docker_network" "monitor_net" {
  name = "monitor_net_${terraform.workspace}"
}

resource "docker_container" "grafana" {
  name  = "grafana-${terraform.workspace}"
  image = "grafana/grafana:12.3.0-17718666199"

  networks_advanced {
    name = docker_network.monitor_net.name
  }

  ports {
    internal = 3000
    external = var.grafana_external_port[terraform.workspace]
  }
}