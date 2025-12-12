# modules/network/outputs.tf

output "vpc_id" {
	description = "输出VPC ID给其他模块使用"
	value		= tencentcloud_vpc.this.id
}

output "subnet_id" {
  description = "输出 子网 ID 给其他模块使用"
  value       = tencentcloud_subnet.this.id
}