# Create namespace
resource "kubernetes_namespace" "monitoring" {
  metadata {
    name = var.prometheus_namespace
  }
  depends_on = [module.eks]
}

# Deploy Prometheus using Helm
resource "helm_release" "kube_prometheus_stack" {
  name       = "prometheus"
  chart      = "kube-prometheus-stack"
  repository = "https://prometheus-community.github.io/helm-charts"
  namespace  = kubernetes_namespace.monitoring.metadata[0].name
  version    = "79.0.0"

  values = [
    file("prometheus-values.yml")
  ]
}
