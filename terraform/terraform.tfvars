nginx_external_ports = {
  dev = { app1 = 3001, app2 = 3002, app3 = 3003 }
  qa  = { app1 = 4001, app2 = 4002, app3 = 4003 }
  prod = { app1 = 81, app2 = 82, app3 = 83 }
}

redis_external_port = {
  dev  = 6379
  qa   = 6380
  prod = 6381
}

postgres_external_port = {
  dev  = 5432
  qa   = 5433
  prod = 5434
}

grafana_external_port = {
  dev  = 3000
  qa   = 4000
  prod = 8080
}

proxy_external_port = {
  dev  = 3001
  qa   = 4001
  prod = 5001
}

environment = "dev"