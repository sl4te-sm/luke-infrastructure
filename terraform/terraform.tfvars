stateBucketName = "luke-infrastructure-state"
gcpProject      = "neural-orbit-361620"
bucketLocation  = "us-central1"

proxmoxNodes = [
  "proxmox-1",
  "proxmox-2",
  "proxmox-3"
]

proxyContainerHosts = [
  "proxmox-2",
  "proxmox-3"
]

proxyContainerMacAddresses = ["BC:24:11:13:EA:57", "BC:24:11:B7:58:67"]

domainName  = "house.luke-domain.com"
dnsServerIp = ["172.16.20.254"]
gatewayIp   = "172.16.20.254"

controlNodes = [
  "kubecontrol-1",
  "kubecontrol-2",
  "kubecontrol-3"
]

controlNodeIps = [
  "172.16.20.20/24",
  "172.16.20.21/24",
  "172.16.20.22/24"
]

workerNodeIps = [
  "172.16.20.30/24",
  "172.16.20.31/24",
  "172.16.20.32/24"
]

workerNodes = [
  "kuberunner-1",
  "kuberunner-2",
  "kuberunner-3"
]

controlNodeMacs = [
  "bc:24:11:23:45:42",
  "bc:24:11:1c:d5:10",
  "bc:24:11:84:d9:3c"
]

workerNodeMacs = [
  "bc:24:11:a6:41:2f",
  "bc:24:11:31:52:b7",
  "bc:24:11:fa:34:15"
]

controlNodeIds = [
  "102",
  "103",
  "104"
]

workerNodeIds = [
  "105",
  "106",
  "107"
]

proxyContainerIps = [
  "172.16.20.40/24",
  "172.16.20.41/24"
]

proxyContainerVmIds = ["101", "100"]

proxyContainerImageUrl  = "http://download.proxmox.com/images/system/alpine-3.21-default_20241217_amd64.tar.xz"
proxyContainerImageType = "alpine"