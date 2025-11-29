resource "kubernetes_ingress_v1" "ingress" {
  metadata {
    name = "notes-ingress"
    annotations = {
      "kubernetes.io/ingress.class" = "nginx"
    }
  }

  spec {
    rule {
      host = "notes.192.168.58.2.nip.io"

      http {
        path {
          path      = "/"
          path_type = "Prefix"

          backend {
            service {
              name = "notes-frontend"
              port {
                number = 80
              }
            }
          }
        }

        path {
          path      = "/api"
          path_type = "Prefix"

          backend {
            service {
              name = "notes-api"
              port {
                number = 5000
              }
            }
          }
        }
      }
    }
  }
}
