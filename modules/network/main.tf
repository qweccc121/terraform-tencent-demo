# modules/network/main.tf

# 1.创建VPC
resource "tencentcloud_vpc" "this" {
	name		= var.vpc_name
	cidr_block	= var.vpc_cidr
	
	#标签
	tags = merge(
		var.tags,
		{
			Module		= "network"
			CreatedBy 	= "Terraform"
		}
		)
}
	
	
# 2.创建子网
resource "tencentcloud_subnet" "this" {
	vpc_id		= tencentcloud_vpc.this.id
	
	name			  = var.subnet_name
	cidr_block  	  = var.subnet_cidr
	availability_zone = var.availability_zone
	
	tags = merge(
		var.tags,
		{
			Module = "Network"
		}
	)
}