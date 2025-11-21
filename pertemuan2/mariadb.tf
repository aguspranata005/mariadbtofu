resource "kubernetes_deployment" "mariadb" {
    metadata {
        name = "mariadb"
    }

    spec {
        replicas = 1

        selector {
            match_labels = {
                app = "mariadb"
            }
        }

        template {
            metadata {
                labels = {
                    app = "mariadb" 
                }
            }

            spec {
                container {
                    name = "mariadb"
                    image = "mariadb:latest"

                    port {
                        container_port = 3306
                    }

                    env {
                        name = "MARIADB_ROOT_PASSWORD"
                        value_from {
                            secret_key_ref {
                                name = "mariadb-secret"
                                key = "mariadb-password"
                            }
                        }
                    }

                    volume_mount {
                        name = "mariadb-storage"
                        mount_path = "/var/lib/mysql"
                    }
                }

                volume {
                    name = "mariadb-storage"
                    persistent_volume_claim {
                    claim_name = "mariadb-pvc"
                    }
                }

                container {
                    name  = "mariadb-client"
                    image = "mariadb:10.6"
                    command = ["sleep", "infinity"]
                }
            }
        }
    }
}