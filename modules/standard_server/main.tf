# modules/standard_server/main.tf


# 2. 自动查询镜像 (使用变量 var.os_name)
data "tencentcloud_images" "default" {
  image_type = ["PUBLIC_IMAGE"]
  os_name    = var.os_name 
}

# 3. 自动匹配机型
data "tencentcloud_instance_types" "default" {
  cpu_core_count = var.cpu
  memory_size    = var.mem
  
  exclude_sold_out  = true
  
  # 改用 filter 1：过滤可用区
  filter {
    name   = "zone"
    values = [var.availability_zone]
  }
  
  # 使用变量 var.instance_family 进行机型筛选
  filter {
    name   = "instance-family"
    values = [var.instance_family]
  }
}

# 4. 创建实例
resource "tencentcloud_instance" "this" {
  instance_name     	= var.server_name
  availability_zone 	= var.availability_zone
  image_id          	= data.tencentcloud_images.default.images.0.image_id
  instance_type     	= data.tencentcloud_instance_types.default.instance_types.0.instance_type
  
  # 实例计费方式
  instance_charge_type  					= var.instance_charge_type
  # 包月 月数，默认1
  instance_charge_type_prepaid_period		= var.prepaid_period
  
  # --- 硬盘配置 ---
  system_disk_type = "CLOUD_BSSD"     # 强制使用通用型SSD云盘(保持底线)
  system_disk_size = var.system_disk_size

  # 动态挂载数据盘
  dynamic "data_disks" {
    for_each = var.data_disks
    content {
      data_disk_type       = data_disks.value.disk_type
      data_disk_size       = data_disks.value.disk_size
      delete_with_instance = true
    }
  }

  # --- 网络与安全 ---
  vpc_id          = var.vpc_id
  subnet_id       = var.subnet_id
  orderly_security_groups = var.sg_ids

  # --- 带宽配置 ---
  internet_charge_type       = var.internet_charge_type
  internet_max_bandwidth_out = var.bandwidth
  allocate_public_ip         = var.bandwidth > 0 ? true : false

  # --- 登录配置 ---
  password = "Baoyou@2025" # 演示用

  # --- 标签管理 ---
  tags = merge(
    var.tags,
    {
      Module    = "StandardServer"
      CreatedBy = "Terraform"
    }
  )
}