# modules/security_group/outputs.tf

output "sg_id" {
  description = "输出安全组 ID"
  value       = tencentcloud_security_group.this.id
}