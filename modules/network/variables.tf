# modules/network/variables.tf

# --- VPC配置 ---
variable "vpc_name" {
	description = "VPC的名称"
	type		= string
	default		= "baoyou_VPC"
}

variable "vpc_cidr" {
	description = "vpc的网段（例如： 10.0.0.0.16）"
	type		= string
	}

variable "vpc_id" {
	description = "用于启动资源的vpc id"
	default 	= ""
}

# --- 子网配置 ---
variable "subnet_name" {
	description = "子网名称"
	type		= string
	}
	
variable "subnet_cidr" {
	description = "子网网段"
	type		= string
	}
	
	
variable "availability_zone" {
	description = "可用区（如：apa-guangzhou-3）"
	type		= string
	}
	
variable "tags" {
	description = "资源标签"
	type		= map(string)
	default		= {}
	}
