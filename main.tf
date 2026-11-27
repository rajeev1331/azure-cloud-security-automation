terraform {
  required_version = ">= 1.4.0"
}

variable "public_access" {
  type    = bool
  default = false
}

variable "encryption" {
  type    = bool
  default = true
}

resource "terraform_data" "storage" {
  input = {
    public_access = var.public_access
    encryption    = var.encryption
  }
}