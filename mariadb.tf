resource "kubernetes_pod" "mariadb" {
  metadata {
    name = "mariadb-pod"
    labels = {
      app = "mariadb"
    }
  }

  spec {
    container {
      name  = "mariadb"
      image = "mariadb:latest" # Gunakan tag spesifik

      port {
        container_port = 3306
      }

      env {
        name = "MARIADB_ROOT_PASSWORD"
        value_from {
          secret_key_ref {
            name = "mariadb-secret"
            key  = "mariadb-password"
          }
        }
      }
      
      env {
        name  = "MARIADB_DATABASE"
        value = "agus"
      }

      volume_mount {
        name       = "mariadb-storage"
        mount_path = "/var/lib/mysql"
      }
    }

    volume {
      name = "mariadb-storage"
      persistent_volume_claim {
        claim_name = "mariadb-pvc"
      }
    }
  }
}

# Service (MariaDB)
resource "kubernetes_service" "mariadb" {
  metadata {
    name = "mariadb-service"
  }

  spec {
    selector = {
      app = "mariadb"
    }

    port {
      port        = 3306
      target_port = 3306
      node_port   = 30036
    }

    type = "NodePort"
  }
}