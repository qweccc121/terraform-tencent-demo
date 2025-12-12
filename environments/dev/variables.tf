# environments/dev/variables.tf

variable "region" {
  description = "部署地域"
  default     = "ap-guangzhou"
}

# --- 网络参数 ---
variable "vpc_cidr" {
  description = "开发环境 VPC 网段"
}

variable "subnet_cidr" {
  description = "开发环境 子网 网段"
}

variable "availability_zone" {
  description = "可用区"
}