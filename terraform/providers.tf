
terraform {
  required_providers {
    kind = {
      source  = "tehcyx/kind"
      version = "0.13.0"
    }

    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.2.0"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 3.0"
    }
  }
}

provider "kind" {}

provider "docker" {}

provider "kubernetes" {
  config_path    = pathexpand("~/.kube/config")
  config_context = "kind-test-cluster"
}
