# environments/dev/main.tf

# 调用modules/network 创建VPC 子网
module "dev_network" {
  source = "../../modules/network"

  # 传入环境特定的参数 (来自 variables.tf)
  vpc_name          = "dev-vpc"
  vpc_cidr          = var.vpc_cidr
  subnet_name       = "dev-subnet-1"
  subnet_cidr       = var.subnet_cidr
  availability_zone = var.availability_zone

  tags = {
    Environment = "Development"
    Owner       = "Baoyou"
  }
}


# 调用modules/security_group 创建安全组
module "sg_harbor" {
  source = "../../modules/security_group"
  sg_name = "dev-base-sg"
  ingress_ports = [80,443,22,5000]
  

  tags = {
    Environment = "Development"
	Role		= "Harbor"
  }
}


# 实例一： harbor镜像仓库...
module "harbor_server" {
  source = "../../modules/standard_server"

  # --- 必填参数:名称，可用区
  server_name = "dev-harbor"
  availability_zone = var.availability_zone
  
  #计费方式（不填按量）
  instance_charge_type = "PREPAID"
  prepaid_period       = 1
  
  # 接线：同时依赖网络和安全模块
  vpc_id      = module.dev_network.vpc_id
  subnet_id   = module.dev_network.subnet_id
  sg_ids      = [module.sg_harbor.sg_id]

  # --- 选填参数 ---
  # 这里什么都不填，全部自动使用 variables.tf 里的 default 值
  # 结果：2核4G, SA5, 50G盘, 100M带宽,SA5机型
   cpu = 2
   mem = 8
  # 机型，默认"SA5"
  #instance_family = "SA5"
  
  # 镜像,默认"CentOS 7.9 64bit"
  #os_name = "CentOS 7.9 64bit"
  
  # 系统盘,默认50G
   system_disk_size = 50
   
  # 数据盘列表,默认不挂载
   data_disks = [{disk_size=200,disk_type="CLOUD_BSSD"}]
   
  # 公网计费模式，默认按流量
  #internet_charge_type = "TRAFFIC_POSTPAID_BY_HOUR"
  
  # 公网带宽，设为0则不分配公网IP，默认100M（流量扣费）
   bandwidth = 100
   
  tags = {
    Service 	= "harbor"
	Environment = "Development"
	Owner		= "Baoyou"
	Test 		= "dev_plan"
	Test		= "NEW_TAG"
  }
}
