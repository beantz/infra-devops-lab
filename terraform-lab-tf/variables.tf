variable "aws_region" {
  type        = string
  default     = "us-east-2"
  description = "Região AWS do laboratório"
}

variable "ami_id" {
  type        = string
  description = "AMI limpa do Amazon Linux 2023 em us-east-1"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Tipo de instância (ajuste para t3a.large se precisar de mais RAM)"
}

variable "key_name" {
  type        = string
  description = "Nome do Key Pair EC2 em us-east-1"
}

variable "domain" {
  type        = string
  description = "Domínio base, ex.: dev-ops-ninja.com"
}

variable "ssh_allowed_cidrs" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "CIDRs permitidos para SSH (restrinja ao seu IP público após validar)"
}
