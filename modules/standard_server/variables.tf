# modules/standard_server/variables.tf

variable "availability_zone" {
  description = "可用区 (必须与 Subnet 所在区一致)"
  type        = string
}

# 服务器配置
variable "server_name" {
  description = "服务器名称"
  type        = string
}

variable "instance_charge_type" {
	description = "实例计费方式,默认按量"
	type		= string
	default		= "POSTPAID_BY_HOUR"
}

variable "prepaid_period" {
	description = "购买几个月"
	type		= number
	default		= 1
}

variable "cpu" {
  description = "CPU 核数 (默认2核)"
  type        = number
  default     = 2
}

variable "mem" {
  description = "内存大小 GB (默认4G)"
  type        = number
  default     = 4
}

variable "instance_family" {
  description = "机型族 (例如 SA5, S5, SA2)"
  type        = string
  default     = "SA5" # 默认只买最新的星星海 V5
}

variable "os_name" {
  description = "操作系统名称 (参考腾讯云镜像列表)"
  type        = string
  default     = "CentOS 7.9 64bit"
}

variable "system_disk_size" {
  description = "系统盘大小 (GB)"
  type        = number
  default     = 50
}

variable "data_disks" {
  description = "数据盘列表，例如: [{ disk_size=100, disk_type='CLOUD_PREMIUM' }]"
  type = list(object({
    disk_size = number
    disk_type = string
  }))
  default = [] # 默认不挂数据盘
}

variable "internet_charge_type" {
  description = "计费模式: TRAFFIC_POSTPAID_BY_HOUR (按流量) 或 BANDWIDTH_POSTPAID_BY_HOUR (按带宽)"
  type        = string
  default     = "TRAFFIC_POSTPAID_BY_HOUR" # 默认按流量计费
}
variable "bandwidth" {
  description = "公网带宽 (Mbps)，设为 0 则不分配公网IP"
  type        = number
  default     = 100 # 默认给足 100M (反正按流量扣费)
}

# --- 下面这三个 ID 必须由其他模块传进来 ---
variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "subnet_id" {
  description = "子网 ID"
  type        = string
}

variable "sg_ids" {
  description = "安全组 ID 列表"
  type        = list(string)
}

variable "tags" {
  description = "标签"
  type        = map(string)
  default     = {}
}