data "onepassword_item" "container_credential" {
  vault = data.onepassword_vault.luke-infrastructure.uuid
  title = "container_credential"
}

resource "proxmox_virtual_environment_container" "proxy_container" {
  count                 = length(var.proxyContainerHosts)
  environment_variables = {}
  node_name             = var.proxyContainerHosts[count.index]
  tags                  = []
  vm_id                 = var.proxyContainerVmIds[count.index]
  unprivileged          = true

  console {
    enabled   = true
    type      = "tty"
    tty_count = 2
  }

  cpu {
    architecture = "amd64"
    cores        = 1
    units        = 1024
  }

  disk {
    datastore_id  = "local-lvm"
    size          = 1
    mount_options = []
  }

  initialization {
    hostname = "proxy-${count.index + 1}"

    dns {
      domain  = var.domainName
      servers = var.dnsServerIp
    }

    ip_config {
      ipv4 {
        address = var.proxyContainerIps[count.index]
        gateway = var.gatewayIp
      }
    }
  }

  lifecycle {
    prevent_destroy = true

    ignore_changes = [
      operating_system[0].template_file_id
    ]
  }

  memory {
    dedicated = 512
  }

  network_interface {
    bridge       = "vmbr0"
    enabled      = true
    firewall     = false
    host_managed = false
    mac_address  = var.proxyContainerMacAddresses[count.index]
    mtu          = 0
    name         = "veth0"
    rate_limit   = 0
    vlan_id      = 0
  }

  operating_system {
    type             = "alpine"
    template_file_id = data.proxmox_file.alpine_lxc_image[count.index].id
  }
}