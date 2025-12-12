# modules/security_group/variables.tf

variable "sg_name" {
  description = "安全组名称"
  type        = string
  default     = "enterprise-base-sg"
}


variable "tags" {
  description = "资源标签"
  type        = map(string)
  default     = {}
}

variable "ingress_ports" {
  description = "开放端口列表"
  type        = list(number)
  default     = [22]
}