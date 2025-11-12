terraform {
    required_providers {
        kubernetes = {
            source = "hashicorp/kubernetes"
            version = ">=2.0.3"
        }
    }
}

provider "kuberenetes" {
    config_path = "~/.kube/config"
}