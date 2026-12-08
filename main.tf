terraform {
  required_version = ">= 1.3"

  required_providers {
    aws = {
       source = "hashicorp/aws"
       version = ">= 5.0"
    }
  }
}

provider "aws" {
   region = "ca-central-1"
   assume_role {
    role_arn = "arn:aws:iam::145026616949:role/ddlf"
    session_name = "ddlf_assume_session"
   }
}

variable "datadog_api_key" {
   type      = string
   sensitive = true
}

module "datadog_forwarder" {
  source = "DataDog/log-lambda-forwarder-datadog/aws"

  dd_api_key = var.datadog_api_key
  dd_site    = "datadoghq.com"

  function_name = "ddlf"
}