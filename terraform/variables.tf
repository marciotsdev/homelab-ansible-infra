variable "proxmox_api_url" {
  description = "Proxmox VE API endpoint, e.g. https://192.168.15.7:8006/api2/json"
  type        = string
}

variable "proxmox_api_token" {
  description = "Proxmox API token in the form 'user@realm!token-id=uuid'"
  type        = string
  sensitive   = true
}

variable "proxmox_insecure_tls" {
  description = "Skip TLS certificate verification against the Proxmox API"
  type        = bool
  default     = true
}

variable "node" {
  description = "Proxmox node hosting the guests"
  type        = string
  default     = "pve"
}

variable "template_vmid" {
  description = "VMID of the cloud-init enabled source template (ubuntu-template) that gitlab, ansible-containers, ansible-simple and awx are cloned from"
  type        = number
  default     = 1001
}

variable "vm_datastore_id" {
  description = "Datastore backing the VM disks"
  type        = string
  default     = "DATA"
}

variable "network_bridge" {
  description = "Linux bridge the guests attach to"
  type        = string
  default     = "vmbr0"
}

variable "awx_ip_cidr" {
  description = "Static IPv4/CIDR assigned to the awx VM"
  type        = string
  default     = "192.168.15.60/24"
}

variable "network_gateway" {
  description = "IPv4 gateway for statically addressed guests"
  type        = string
  default     = "192.168.15.1"
}

variable "ci_user" {
  description = "Cloud-init default user provisioned on the guests"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  description = "SSH public key injected into guests via cloud-init"
  type        = string
}
