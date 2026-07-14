# homelab-ansible-infra

Infrastructure-as-code for a small Ansible/GitLab lab running on Proxmox VE
(node `pve`, cluster reachable at `192.168.15.7`).

## Topology

| VM                  | VMID | vCPU | RAM   | Disk  | Role                                              |
|----------------------|------|------|-------|-------|----------------------------------------------------|
| `awx`                | 1010 | 4    | 12 GB | 80 GB | Ansible control node (static IP `192.168.15.60`)   |
| `gitlab`              | 1011 | 6    | 18 GB | 120 GB| GitLab CE + Runner (Docker Compose)                |
| `ansible-containers`  | 1012 | 6    | 18 GB | 80 GB | Ansible-managed target running containerized apps  |
| `ansible-simple`      | 1013 | 6    | 18 GB | 80 GB | Ansible-managed target, bare host                  |

All four guests are full clones of the `ubuntu-template` VM (VMID 1001),
which is cloud-init enabled.

## Layout

```
terraform/   Proxmox VE guests (provider: bpg/proxmox)
ansible/     Inventory + smoke-test playbook for the guests above
```

## Usage

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars   # fill in your API token
terraform init
terraform plan
terraform apply
```

The Proxmox API token needs create/clone/config permissions on VMs 1010-1013
and read access to the `ubuntu-template` (1001) source.

After `terraform apply`, update `ansible/inventory/hosts.ini` with the
DHCP-leased addresses for `gitlab`, `ansible-containers` and `ansible-simple`
(only `awx` gets a static IP via cloud-init). Then:

```bash
cd ansible
ansible-playbook playbooks/site.yml
```

## Known gotcha

VMs cloned from `ubuntu-template` can leak a second, stray DHCP-assigned IP
alongside any static address configured via cloud-init, because the
template's netplan doesn't disable DHCP on the interface. If you add a
static `ip_config` block to `gitlab` / `ansible-containers` / `ansible-simple`
the way `awx` has one, also set `dhcp4: false` on that interface in the
guest's netplan (e.g. via a cloud-init `user_data` snippet or a day-1 Ansible
task) to avoid ending up with two addresses.
