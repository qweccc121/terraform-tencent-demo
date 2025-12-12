# modules/security_group/main.tf

# 1. 创建安全组壳子
resource "tencentcloud_security_group" "this" {
  name        = var.sg_name
  description = "企业级基础安全组-Terraform管理"


  tags = merge(
    var.tags,
    {
      Module = "SecurityGroup"
    }
  )
}

# 2. 动态创建规则，入方向
# 逻辑：外部传入几个端口，就循环创建几条规则
resource "tencentcloud_security_group_rule" "ingress" {
  # count 决定要循环几次
  count = length(var.ingress_ports) # 统计列表长度，比如传入[80, 443]，长度为2

  security_group_id = tencentcloud_security_group.this.id
  type              = "ingress"		  # 入站规则
  cidr_ip           = "0.0.0.0/0"     # 允许访问的IP/来源
  ip_protocol       = "TCP"           # 协议
  policy            = "ACCEPT"		  # 策略
  
  #取出第 count.index 个端口
  port_range        = var.ingress_ports[count.index]
}
# 出站规则
resource "tencentcloud_security_group_rule" "egress" {
  security_group_id = tencentcloud_security_group.this.id
  
  # 关键点 1：类型是 egress (出站)
  type              = "egress"
  
  # 关键点 2：允许访问全网
  cidr_ip           = "0.0.0.0/0"
  
  # 关键点 3：协议不限制)
  ip_protocol       = "ALL"
  
  policy            = "ACCEPT"
}

# 3. 必须保留：ICMP (Ping)
resource "tencentcloud_security_group_rule" "icmp" {
  security_group_id = tencentcloud_security_group.this.id
  type              = "ingress"
  cidr_ip           = "0.0.0.0/0"
  ip_protocol       = "ICMP"
  policy            = "ACCEPT"
}