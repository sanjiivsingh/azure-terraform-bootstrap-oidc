variable "resource_group_name" {
  type        = string
  default     = "rg-terraform-bootstrap"
  description = "Resource group holding Terraform state and bootstrap identity resources."
}

variable "location" {
  type        = string
  default     = "centralindia"
  description = "Azure region for bootstrap resources."
}

variable "storage_account_name" {
  type        = string
  default     = null
  description = "Optional custom storage account name. If null, a deterministic prefix with a random suffix is used."

  validation {
    condition     = var.storage_account_name == null || can(regex("^[a-z0-9]{3,24}$", var.storage_account_name))
    error_message = "Storage account name must be 3-24 lowercase alphanumeric characters."
  }
}

variable "account_replication_type" {
  type        = string
  default     = "LRS"
  description = "Replication type for the state storage account (LRS, ZRS, GRS, GZRS)."

  validation {
    condition     = contains(["LRS", "ZRS", "GRS", "GZRS"], var.account_replication_type)
    error_message = "account_replication_type must be one of LRS, ZRS, GRS, or GZRS."
  }
}

variable "github_organization" {
  type        = string
  default     = "sanjiivsingh"
  description = "GitHub owner used in OIDC subject claims."
}

variable "github_repositories" {
  type = list(string)
  default = [
    "azure-enterprise-landing-zone-terraform",
    "azure-enterprise-ai-landing-zone-terraform",
    "azure-aks-devsecops-pipeline",
    "azure-landing-zone-governance"
  ]
  description = "Legacy repositories retained during OIDC identity migration."
}

variable "github_repository_bootstrap" {
  type        = string
  default     = "azure-terraform-bootstrap-oidc"
  description = "Bootstrap repository name for privileged environment OIDC."
}

variable "landing_zone_repository" {
  type        = string
  default     = "azure-enterprise-landing-zone-terraform"
  description = "Repository receiving environment-scoped ALZ OIDC identities."
}

variable "landing_zone_environments" {
  type        = set(string)
  default     = ["dev", "prod"]
  description = "GitHub deployment environments for which separate plan/apply identities are created."
}

variable "landing_zone_scope_ids" {
  type        = map(string)
  default     = {}
  description = "Optional Azure scope per environment. Defaults to the current subscription. Example: { dev = \"/subscriptions/<dev-sub-id>\", prod = \"/subscriptions/<prod-sub-id>\" }."
}

variable "create_environment_identities" {
  type        = bool
  default     = true
  description = "Whether to provision granular dev-plan, dev-apply, prod-plan, and prod-apply Entra applications."
}

variable "enable_legacy_branch_credentials" {
  type        = bool
  default     = true
  description = "Whether to retain backward-compatible federated credentials for refs/heads/main and pull_request directly on the primary identity."
}

variable "shared_access_key_enabled" {
  type        = bool
  default     = true
  description = "Keep enabled during migration. Disable after every backend consumer uses Entra ID auth."
}

variable "public_network_access_enabled" {
  type        = bool
  default     = true
  description = "Keep enabled until private runner connectivity and DNS have been verified."
}

variable "enable_private_endpoint" {
  type        = bool
  default     = false
  description = "Enable the Blob private endpoint only after providing the management VNet and PE subnet IDs."
}

variable "management_vnet_id" {
  type        = string
  default     = null
  description = "Management VNet ID linked to the Blob private DNS zone."
  nullable    = true
}

variable "management_vnet_name" {
  type        = string
  default     = "vnet-management"
  description = "Name used for the private DNS VNet link."
}

variable "private_endpoint_subnet_id" {
  type        = string
  default     = null
  description = "Dedicated subnet ID for the Blob private endpoint."
  nullable    = true
}

variable "private_dns_resource_group_name" {
  type        = string
  default     = null
  description = "Optional resource group for private DNS zone. Defaults to bootstrap RG."
  nullable    = true
}

variable "tags" {
  type = map(string)
  default = {
    ManagedBy   = "Terraform"
    Environment = "Bootstrap"
    Project     = "Azure-Platform-OIDC"
  }
  description = "Common resource tags."
}

variable "bootstrap_admin_environment" {
  type        = string
  default     = "bootstrap-admin"
  description = "GitHub Environment name for privileged bootstrap workflow federation."
}
