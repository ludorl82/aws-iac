# Values that stay out of the public repository. They have no default on
# purpose: `tofu validate` does not need them, and a plan without the private
# values file must stop instead of proposing example values to the account.
# terraform.tfvars.example shows their shape; the real file lives in
# aws-iac-private.

variable "alert_email" {
  description = "Mailbox subscribed to the dead-man switch topic."
  type        = string
}

variable "node_key_name" {
  description = "EC2 key pair of the cloud node."
  type        = string
}

variable "node_ipv6_address" {
  description = "Fixed IPv6 address of the cloud node, inside the subnet's /64."
  type        = string
}

variable "home_ipv4" {
  description = "Home WAN address as a /32, allowed to SSH to the node."
  type        = string
}

variable "home_ipv6" {
  description = "Home IPv6 prefixes (WAN, then LAN), allowed to SSH to the node."
  type        = list(string)
}

variable "router_backup_prefix" {
  description = "Key prefix of the router's configuration backups in the homelab backup bucket."
  type        = string
}

variable "vault_backup_prefix" {
  description = "Key prefix of the password-vault backups (the vault service's account name and an underscore)."
  type        = string
}

variable "numeriseur_routes" {
  description = "Scanner routing table: \"<sftp username>/<virtual dir>\" to the Drive accounts that receive the file and the folder key within each."
  type = map(object({
    accounts = list(string)
    folder   = string
  }))
}
