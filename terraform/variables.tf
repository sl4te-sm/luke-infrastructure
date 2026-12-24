variable "gcpProject" {
  type        = string
  description = "GCP Project name"
}

variable "stateBucketName" {
  type        = string
  description = "GCP bucket for remote state storage"
}

variable "bucketLocation" {
  type        = string
  description = "State bucket location"
}

variable "proxmoxNodes" {
  type        = list(string)
  description = "Proxmox nodes"
}

variable "controlNodes" {
  type        = list(string)
  description = "Kubernetes control nodes"
}

variable "controlNodeIps" {
  type        = list(string)
  description = "Kubernetes control node IP addresses"
}

variable "workerNodes" {
  type        = list(string)
  description = "Kubernetes worker nodes"
}

variable "workerNodeIps" {
  type        = list(string)
  description = "Kubernetes worker node IP addresses"
}

variable "gatewayIp" {
  type        = string
  description = "Gateway IP address"
}

variable "controlNodeMacs" {
  type        = list(string)
  description = "Kubernetes control node MAC addresses"
}

variable "workerNodeMacs" {
  type        = list(string)
  description = "Kubernetes worker node MAC addresses"
}

variable "controlNodeIds" {
  type        = list(string)
  description = "Kubernetes control node VM IDs"
}

variable "workerNodeIds" {
  type        = list(string)
  description = "Kubernetes worker node VM IDs"
}

variable "domainName" {
  type        = string
  description = "DNS search domain"
}

variable "dnsServerIp" {
  type        = list(string)
  description = "DNS Server IP addresses"
}

variable "proxyContainerHosts" {
  type        = list(string)
  description = "Proxy LXC Container Hosts"
}

variable "proxyContainerIps" {
  type        = list(string)
  description = "HAProxy Container IP Addresses"
}


variable "proxyContainerImageUrl" {
  type        = string
  description = "Download URL for load balancer container image"
}

variable "proxyContainerImageType" {
  type        = string
  description = "Load balancer container type"
  default     = "unmanaged"
}

variable "proxyContainerVmIds" {
  type        = list(string)
  description = "Proxy Container VM IDs"
}

variable "onePasswordAccount" {
  type        = string
  description = "1Password account name"
}

variable "onePasswordVaultName" {
  type        = string
  description = "1Password vault name"
}

variable "onePasswordProxmoxLoginItemTitle" {
  type        = string
  description = "1Password item title for Proxmox login"
}

variable "proxyContainerMacAddresses" {
  type        = list(string)
  description = "Proxy container MAC addresses"
}
