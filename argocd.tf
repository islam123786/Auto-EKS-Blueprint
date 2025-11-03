# Create ArgoCD namespace
resource "kubernetes_namespace" "argocd" {
  metadata {
    name = var.argocd_namespace
  }
  depends_on = [module.eks]
}

# Install Argo CD via Helm
resource "helm_release" "argocd" {
    name             = "argocd"
    namespace        = kubernetes_namespace.argocd.metadata[0].name
    create_namespace = false

    repository = "https://argoproj.github.io/argo-helm"
    chart      = "argo-cd"
    version    = "5.51.6"

    # ArgoCD configuration values
    values = [
        yamlencode({
        # Server configuration
        server = {
            service = {
            type = "ClusterIP"
            }
            ingress = {
            enabled = false
            }
            # Enable insecure mode and configure for ingress
            extraArgs = [
            "--insecure",
            "--rootpath=/argocd"
            ]
        }
        
        # Configure server for /argocd path
        configs = {
            params = {
                "server.basehref" = "/argocd"
                "server.rootpath" = "/argocd"
                "server.insecure" = "true"
            }
        }
        
        # Controller configuration
        controller = {
            resources = {
            requests = {
                cpu    = "100m"
                memory = "128Mi"
            }
            limits = {
                cpu    = "500m"
                memory = "512Mi"
            }
            }
        }
        
        # Repo server configuration
        repoServer = {
            resources = {
            requests = {
                cpu    = "50m"
                memory = "64Mi"
            }
            limits = {
                cpu    = "200m"
                memory = "256Mi"
            }
            }
        }
        
        # Redis configuration
        redis = {
            resources = {
            requests = {
                cpu    = "50m"
                memory = "64Mi"
            }
            limits = {
                cpu    = "200m"
                memory = "128Mi"
            }
            }
        }
        })
    ]
}
