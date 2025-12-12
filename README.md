# 基于Terraform & Github Ations实现基础设施自动化管理

![Terraform](https://img.shields.io/badge/Terraform-1.5.7-purple?logo=terraform)
![Provider](https://img.shields.io/badge/TencentCloud-Provider-blue)
![CI/CD](https://img.shields.io/badge/GitHub-Actions-green?logo=github-actions)

## 🏗️ 项目简介
#### 本项目基于 **Terraform** 和 **GitHub Actions** 构建了一套自动化的腾讯云基础设施管理流程 (GitOps)，具有非常可观的可拓展性以及复用性。
### 项目亮点
- **🛡️GitOps最佳实践**：严格遵循Plan-Review-Apply流程。提交PR触发Plan审查，合并后才执行Apply。
- **🧩模块化设计**：基础模块高度可复用，拒绝硬编码，支持通过变量灵活调整配置。
- **☁️状态云端托管**: 使用腾讯云cos对象存储托管.tfstate文件,确保团队协作

### 目录结构
```hcl
.
├── .github/workflows/   # GitHub Actions 流水线定义
├── environments/        # 环境配置层
│   └── dev/             # 开发环境入口 (main.tf, provider.tf)
└── modules/             # 通用模块层 (模具)
    ├── network/         # VPC & 子网模块
    ├── security_group/  # 安全组模块
    └── standard_server/ # 标准 CVM 服务器模块

```
## 🚀 快速开始

###  前置准备
在运行代码前，请确保您已完成以下准备：
* **腾讯云账号**：获取 API 访问密钥（AK/SK）。
* **COS 存储桶**：创建一个对象存储桶（Bucket），用于存放 Terraform 状态文件。
* **工具安装**：本地安装 [Terraform CLI](https://developer.hashicorp.com/terraform/downloads) (推荐 v1.5.7+)。

### 一、本地调试运行
请修改 `environments/dev/main.tf` 文件，**注释掉** `backend "cos"` 配置块：

```hcl
terraform {
  required_providers {
    tencentcloud = {
      source  = "tencentcloudstack/tencentcloud"
      version = ">= 1.81.5"
    }
  }

  # ⚠️ 本地调试时，请注释掉以下 backend 配置块
  # backend "cos" {
  #   region = "ap-guangzhou"
  #   bucket = "baoyou-terraform-1320587500"
  #   prefix = "terraform/dev/state/terraform.state"
  # }
}
```

#### 1.配置环境变量
Linux / Mac (Bash/Zsh)
```bash
export TENCENTCLOUD_SECRET_ID="您的SecretId"
export TENCENTCLOUD_SECRET_KEY="您的SecretKey"
```
Windows (PowerShell)
```bash
$env:TENCENTCLOUD_SECRET_ID="您的AKID..."
$env:TENCENTCLOUD_SECRET_KEY="您的SecretKey..."
```
Windows (CMD)
```bash
set TENCENTCLOUD_SECRET_ID=您的AKID...
set TENCENTCLOUD_SECRET_KEY=您的SecretKey...
```
#### 2.执行三部曲
确保您已进入代码目录 (environments/dev)，然后按顺序执行以下命令。资源生成清单在dev/main.tf。
```bash
 # 1. 进入开发环境目录
cd environments/dev

# 2. 初始化 (加载插件)
terraform init

# 3. 预览变更 (生成执行计划，检查资源变动)
terraform plan

# 4. 应用变更 (仅在确认无误后执行，部署到云端)
terraform apply
```

### 二、结合GitHub Action 云端运行
**在本地调试运行成功的基础上添加tag进行测试**

#### 1.将本地运行成功后的状态文件上传到cos桶
<img width="1498" height="609" alt="image" src="https://github.com/user-attachments/assets/1bd21796-9155-45bd-b9ae-3a284cbfd463" />


#### 2.配置GitHub密钥
进入仓库 Settings -> Secrets and variables -> Actions -> New repository secret，将腾讯云的密钥上传上去
<img width="1498" height="609" alt="image" src="https://github.com/user-attachments/assets/3a3f5e7a-0926-4271-96f4-17ac5131c5bb" />

#### 3.标准操作流程
严格遵循 “提单即计划，合并即部署” 的原则

```bash
# 切换到非main分支
git checkout ckc
# ... 修改 main.tf ...,这里以修改标签为例子
git add .
git commit -m "feat: 修改NEW_TAG"
git push origin ckc
```
发起 Pull Request (PR)
<img width="1498" height="609" alt="image" src="https://github.com/user-attachments/assets/076330de-10b9-4c33-a549-a9ffe5da9e24" />
审查Plan（变更计划）
<img width="1498" height="609" alt="image" src="https://github.com/user-attachments/assets/efacac2b-a0da-446d-bea8-46193af60960" />
合并代码后自动部署，查看部署结果
<img width="1498" height="609" alt="image" src="https://github.com/user-attachments/assets/46f4c7a0-a120-4d48-a948-8078b2ee92df" />

在 Terraform Apply 步骤中，查看日志输出：
✅ Apply complete! Resources: 0 added, 1 changed, 0 destroyed. 代表成功。
<img width="1498" height="609" alt="image" src="https://github.com/user-attachments/assets/6dd61e73-7a36-4c93-80b9-c001c71fa27f" />

















