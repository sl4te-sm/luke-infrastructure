locals {
  talos = {
    version = "v1.14.7"
  }
}

resource "proxmox_download_file" "talos_nocloud_image" {
  count        = length(var.proxmoxNodes)
  content_type = "iso"
  datastore_id = "local"
  node_name    = var.proxmoxNodes[count.index]

  file_name               = "talos-${local.talos.version}-nocloud-amd64.img"
  url                     = "https://factory.talos.dev/image/95d432d6bb450a67e801a6ae77c96a67e38820b62ba4159ae7e997e1695207f7/${local.talos.version}/nocloud-amd64.raw.xz"
  decompression_algorithm = "zst"
  overwrite               = false
}

data "proxmox_file" "alpine_lxc_image" {
  count        = length(var.proxyContainerHosts)
  content_type = "vztmpl"
  datastore_id = "local"
  file_name    = "alpine-3.22-default_20250617_amd64.tar.xz"
  node_name    = var.proxyContainerHosts[count.index]
}