# modules/standard_server/outputs.tf

output "public_ip" {
  description = "服务器公网 IP"
  value       = tencentcloud_instance.this.public_ip
}

output "instance_id" {
  value       = tencentcloud_instance.this.id
}