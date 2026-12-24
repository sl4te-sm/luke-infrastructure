resource "proxmox_virtual_environment_vm" "control_nodes" {
  count       = length(var.controlNodes)
  name        = var.controlNodes[count.index]
  description = "Managed by Terraform"
  tags        = ["terraform"]
  node_name   = var.proxmoxNodes[count.index]
  on_boot     = true
  bios        = "ovmf"
  vm_id       = var.controlNodeIds[count.index]
  machine     = "q35"

  cpu {
    cores = 4
    type  = "host"
  }

  memory {
    dedicated = 4096
  }

  agent {
    enabled = true
  }

  network_device {
    bridge      = "vmbr0"
    mac_address = var.controlNodeMacs[count.index]
  }

  efi_disk {
    datastore_id      = "local-lvm"
    type              = "4m"
    pre_enrolled_keys = false
    file_format       = "raw"
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_download_file.talos_nocloud_image[count.index].id
    file_format  = "raw"
    interface    = "virtio0"
    size         = 20
    cache        = "none"
    discard      = "on"
    ssd          = false
  }

  operating_system {
    type = "l26" # Linux Kernel 2.6 - 5.X.
  }

}

resource "proxmox_virtual_environment_vm" "worker_nodes" {
  count       = length(var.workerNodes)
  depends_on  = [proxmox_virtual_environment_vm.control_nodes[0]]
  name        = var.workerNodes[count.index]
  description = "Managed by Terraform"
  tags        = ["terraform"]
  node_name   = var.proxmoxNodes[count.index]
  on_boot     = true
  machine     = "q35"
  bios        = "ovmf"
  vm_id       = var.workerNodeIds[count.index]

  cpu {
    cores = 4
    type  = "host"
    numa  = true
    flags = ["+pdpe1gb"]
  }

  memory {
    dedicated      = 24576
    hugepages      = 1024
    keep_hugepages = true
  }

  agent {
    enabled = true
  }

  network_device {
    bridge      = "vmbr0"
    mac_address = var.workerNodeMacs[count.index]
  }

  efi_disk {
    datastore_id      = "local-lvm"
    type              = "4m"
    pre_enrolled_keys = false
    file_format       = "raw"
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_download_file.talos_nocloud_image[count.index].id
    file_format  = "raw"
    interface    = "virtio0"
    size         = 20
    cache        = "none"
    discard      = "on"
    ssd          = false
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "virtio1"
    file_format  = "raw"
    size         = 20
    cache        = "none"
    discard      = "on"
    ssd          = false
  }

  operating_system {
    type = "l26" # Linux Kernel 2.6 - 5.X.
  }

  hostpci {
    device = "hostpci0"
    id     = "0000:00:02"
    pcie   = true
    xvga   = true
    rombar = true
  }

}