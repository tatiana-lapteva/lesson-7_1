variable "aws_profile" {
  type        = string
  description = "AWS CLI profile"
  default     = "default"
}

variable "aws_region" {
  type        = string
  description = "Default region"
  default     = "us-east-1"
}

variable "eks_state_bucket" {
    description = "S3 bucket з remote state EKS"
    type        = string
    default     = "mlops-tfstate-pikachu-2026"
}

variable "eks_state_key" {
    description = "S3 key для remote state EKS"
    type        = string
    default     = "eks-vpc-cluster/terraform.tfstate"
}

variable "eks_state_region" {
    description = "Регіон бакета з remote state EKS"
    type        = string
    default     = "us-east-1"
}

variable "argocd_namespace" {
    description = "Namespace для Argo CD"
    type        = string
    default     = "infra-tools"
}

variable "argocd_chart_version" {
    description = "Версія Helm-чарту Argo CD"
    type        = string
    default     = "7.7.0"
}