output "awx_ip" {
  description = "Static IP of the AWX / Ansible controller"
  value       = split("/", var.awx_ip_cidr)[0]
}

output "vm_ids" {
  description = "VMIDs of the managed guests, by role"
  value = {
    awx                = proxmox_virtual_environment_vm.awx.vm_id
    gitlab             = proxmox_virtual_environment_vm.gitlab.vm_id
    ansible_containers = proxmox_virtual_environment_vm.ansible_containers.vm_id
    ansible_simple     = proxmox_virtual_environment_vm.ansible_simple.vm_id
  }
}
