terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.120.0"
    }

    google = {
      source  = "hashicorp/google"
      version = "~> 8.10.0"
    }

    onepassword = {
      source  = "1Password/onepassword"
      version = "~> 3.5.0"
    }
  }

  backend "gcs" {
    bucket = var.stateBucketName
    prefix = "terraform/state"
  }

  required_version = "~> 1.11.5"
}

provider "onepassword" {
  account = var.onePasswordAccount
}

data "onepassword_vault" "luke-infrastructure" {
  name = var.onePasswordVaultName
}

data "onepassword_item" "proxmox_login" {
  vault = data.onepassword_vault.luke-infrastructure.uuid
  title = var.onePasswordProxmoxLoginItemTitle
}

provider "google" {
  project = var.gcpProject
}

resource "google_storage_bucket" "stateBucket" {
  name     = var.stateBucketName
  location = var.bucketLocation

  force_destroy               = false
  public_access_prevention    = "enforced"
  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }
}

provider "proxmox" {
  endpoint  = data.onepassword_item.proxmox_login.url
  api_token = "${data.onepassword_item.proxmox_login.username}=${data.onepassword_item.proxmox_login.password}"
  insecure  = false
}
