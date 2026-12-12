terraform {
  required_version = ">= 1.12.0"
  backend "http" {
    address        = var.backend_url
    lock_address   = var.backend_url
    unlock_address = var.backend_url
    lock_method    = "LOCK"
    unlock_method  = "UNLOCK"
    username       = var.backend_username
    password       = var.backend_password
    headers        = {
      user-agent = "opentofu/1.12.0"
    }
  }
  required_providers {
    openobserve = {
      source  = "openobserve/openobserve"
      version = "~> 1.3"
    }
  }
}

provider "openobserve" {
  endpoint = "https://roseline.servebeer.com/_observe/"
  username = var.openobserve_username
  password = var.openobserve_password

  # Used by every resource that does not set org_id itself.
  org_id = "default"
}
