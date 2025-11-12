terraform {
    required_providers {
        kuberenetes = {
            source = "hashicorp/kubernetes"
            version = ">=2.0.3"
        }
    }
}

provider "kuberenetes" {
    config_path = "~/.kube/config"
}