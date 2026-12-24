data "onepassword_item" "proxmox-exporter" {
  vault = data.onepassword_vault.luke-infrastructure.uuid
  title = "proxmox-exporter"
}

resource "proxmox_virtual_environment_group" "read-only" {
  comment  = "Read-only access"
  group_id = "ReadOnly"
}

resource "proxmox_acl" "read-only" {
  path      = "/"
  role_id   = "PVEAuditor"
  group_id  = proxmox_virtual_environment_group.read-only.group_id
  propagate = true
}

resource "proxmox_virtual_environment_user" "proxmox-exporter-user" {
  user_id  = data.onepassword_item.proxmox-exporter.username
  password = data.onepassword_item.proxmox-exporter.password
  enabled  = true
  groups   = [proxmox_virtual_environment_group.read-only.group_id]
}

resource "proxmox_user_token" "proxmox-exporter-token" {
  token_name            = "proxmox-exporter-token"
  user_id               = proxmox_virtual_environment_user.proxmox-exporter-user.user_id
  privileges_separation = false
}