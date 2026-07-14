# AWX / Ansible controller — full clone of ubuntu-template with a static IP so
# it's always reachable at a known address for the ansible_clients group below.
resource "proxmox_virtual_environment_vm" "awx" {
  name      = "awx"
  node_name = var.node
  vm_id     = 1010
  on_boot   = true

  clone {
    vm_id = var.template_vmid
    full  = true
  }

  cpu {
    cores   = 2
    sockets = 2
  }

  memory {
    dedicated = 12288
  }

  disk {
    datastore_id = var.vm_datastore_id
    interface    = "sata0"
    size         = 80
  }

  network_device {
    bridge = var.network_bridge
  }

  agent {
    enabled = true
  }

  initialization {
    datastore_id = var.vm_datastore_id

    ip_config {
      ipv4 {
        address = var.awx_ip_cidr
        gateway = var.network_gateway
      }
    }

    dns {
      servers = ["8.8.8.8"]
    }

    user_account {
      username = var.ci_user
      keys     = [var.ssh_public_key]
    }
  }
}

# GitLab CE + Runner (docker-compose based, see docs/gitlab-setup.md)
resource "proxmox_virtual_environment_vm" "gitlab" {
  name      = "gitlab"
  node_name = var.node
  vm_id     = 1011
  on_boot   = true

  clone {
    vm_id = var.template_vmid
    full  = true
  }

  cpu {
    cores   = 2
    sockets = 3
  }

  memory {
    dedicated = 18432
  }

  disk {
    datastore_id = var.vm_datastore_id
    interface    = "sata0"
    size         = 120
  }

  network_device {
    bridge = var.network_bridge
  }

  agent {
    enabled = true
  }
}

# Docker host used as an Ansible-managed target running containerized workloads.
resource "proxmox_virtual_environment_vm" "ansible_containers" {
  name      = "ansible-containers"
  node_name = var.node
  vm_id     = 1012
  on_boot   = true

  clone {
    vm_id = var.template_vmid
    full  = true
  }

  cpu {
    cores   = 2
    sockets = 3
  }

  memory {
    dedicated = 18432
  }

  disk {
    datastore_id = var.vm_datastore_id
    interface    = "sata0"
    size         = 80
  }

  network_device {
    bridge = var.network_bridge
  }

  agent {
    enabled = true
  }
}

# Plain Ansible client target (no container runtime), used to validate
# baseline playbooks against a minimal host.
resource "proxmox_virtual_environment_vm" "ansible_simple" {
  name      = "ansible-simple"
  node_name = var.node
  vm_id     = 1013
  on_boot   = true

  clone {
    vm_id = var.template_vmid
    full  = true
  }

  cpu {
    cores   = 2
    sockets = 3
  }

  memory {
    dedicated = 18432
  }

  disk {
    datastore_id = var.vm_datastore_id
    interface    = "sata0"
    size         = 80
  }

  network_device {
    bridge = var.network_bridge
  }

  agent {
    enabled = true
  }
}
