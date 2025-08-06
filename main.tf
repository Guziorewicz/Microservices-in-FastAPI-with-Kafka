terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 2.21.0"
    }
  }
}

provider "docker" {}


# Docker Network 
resource "docker_network" "app_network" {
  name = "mc-svc"
}

# Image MongoDB
resource "docker_image" "mongo_image" {
  name         = "mongo:6.0"
}


# Container MongoDB
resource "docker_container" "mongo_container" {
  name  = "mongo_mc_svc"
  image = docker_image.mongo_image.name
  ports {
    internal = 27017
    external = 27099
  }
  volumes {
    host_path = abspath("${path.module}/db/init-scripts")
    container_path = "/docker-entrypoint-initdb.d"
  }
  env = [
    "MONGO_INITDB_ROOT_USERNAME=root",
    "MONGO_INITDB_ROOT_PASSWORD=paSwort"
  ]
  networks_advanced {
    name = docker_network.app_network.name
  }
}

# Image FastAPI - Store
resource "docker_image" "fastapi_store_image" {
  name = "fastapi_app_store"
  build {
    path       = "${path.module}/backend/store"
    dockerfile = "Dockerfile"
  }
}

# Container FastAPI - Store
resource "docker_container" "fastapi_store_container" {
  name  = "fastapi-store"
  image = docker_image.fastapi_store_image.name
  ports {
    internal = 8000
    external = 8020
  }
  volumes {
    host_path      = abspath("${path.module}/backend/store")
    container_path = "/app"
  }
  env = [
    "MONGO_URI=mongodb://root:paSwort@mongo_mc_svc:27017/admin"
  ]
  networks_advanced {
    name = docker_network.app_network.name
  }

  healthcheck {
    test     = ["CMD", "curl", "-f", "http://localhost:8020"]
    interval = "30s"
    timeout  = "10s"
    retries  = 3
  }
}
# Image FastAPI - Warehouse
resource "docker_image" "fastapi_warehouse_image" {
  name = "fastapi_app_warehouse"
  build {
    path       = "${path.module}/backend/warehouse"
    dockerfile = "Dockerfile"
  }
}

# Container FastAPI - Warehouse
resource "docker_container" "fastapi_warehouse_container" {
  name  = "fastapi-warehouse"
  image = docker_image.fastapi_warehouse_image.name
  ports {
    internal = 8000
    external = 8022
  }
  volumes {
    host_path      = abspath("${path.module}/backend/warehouse")
    container_path = "/app"
  }
  env = [
    "MONGO_URI=mongodb://root:paSwort@mongo_mc_svc:27017/admin"
  ]
  networks_advanced {
    name = docker_network.app_network.name
  }

  healthcheck {
    test     = ["CMD", "curl", "-f", "http://localhost:8022"]
    interval = "30s"
    timeout  = "10s"
    retries  = 3
  }
}