# environments/dev/provider.tf

terraform {
	required_providers {
		tencentcloud = {
			source  = "tencentcloudstack/tencentcloud"
			version = ">= 1.81.5"
		}
	}
	
	backend "cos" {
	region = "ap-guangzhou"
	bucket = "YOUR_BUCKET_NAME_HERE"
	prefix = "terraform/dev/state/terraform.state"
}
}


provider "tencentcloud" {
	region = var.region
}

