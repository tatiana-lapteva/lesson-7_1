data "terraform_remote_state" "eks" {
    backend = "s3"
    config = {
        bucket = var.eks_state_bucket
        key = var.eks_state_key
        region = var.eks_state_region
        profile = "default"
    }
}

data "aws_eks_cluster" "cluster" {
    name = data.terraform_remote_state.eks.outputs.cluster_name
}

data "aws_eks_cluster_auth" "cluster" {
    name = data.terraform_remote_state.eks.outputs.cluster_name
}


resource "kubernetes_namespace" "argo" {
    metadata {
        name = var.argocd_namespace
    }
}

resource "helm_release" "argo" {
    name      = "argocd"
    namespace = kubernetes_namespace.argo.metadata[0].name

    repository = "https://argoproj.github.io/argo-helm"
    chart      = "argo-cd"
    version    = var.argocd_chart_version

    recreate_pods = true
    replace       = true

    values = [file("${path.module}/values/argocd-values.yaml")]
}