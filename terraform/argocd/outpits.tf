output "argocd_namespace" {
  description = "Namespace куди встановлено ArgoCD"
  value       = kubernetes_namespace.argo.metadata[0].name
}

output "argocd_version" {
  description = "Версія встановленого Helm чарту ArgoCD"
  value       = helm_release.argo.version
}

output "argocd_status" {
  description = "Статус Helm release"
  value       = helm_release.argo.status
}