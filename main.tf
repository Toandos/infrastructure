terraform {
    required_version = ">= 1.13.0"

    required_providers {
        kind = {
            source  = "tehcyx/kind"
            version = "~> 0.8"
        }
    }
}

resource "kind_cluster" "mgmt" {
  name           = "mgmt"
  wait_for_ready = true

  kind_config {
    kind        = "Cluster"
    api_version = "kind.x-k8s.io/v1alpha4"

    networking {
      api_server_address = "127.0.0.1"
      api_server_port    = 6443
    }

    node {
      role = "control-plane"
    }
  }
}