variable "project_id" {
  description = "GCP project that owns the workload identity pool, provider, and service account."
  type        = string
}

variable "pool_id" {
  description = "Workload identity pool ID (4-32 chars, lowercase letters, numbers, hyphens)."
  type        = string
  default     = "github-pool"
}

variable "pool_display_name" {
  description = "Human-readable name for the workload identity pool (Cloud Console)."
  type        = string
  default     = "GitHub Actions"
}

variable "pool_description" {
  description = "Description shown in the Cloud Console for the pool."
  type        = string
  default     = "Workload Identity Federation pool for GitHub Actions"
}

variable "provider_id" {
  description = "Workload identity pool provider ID."
  type        = string
  default     = "github-provider"
}

variable "provider_display_name" {
  description = "Human-readable name for the OIDC provider (Cloud Console)."
  type        = string
  default     = "GitHub"
}

variable "github_repository" {
  description = "GitHub repository allowed to impersonate the service account, in owner/name form."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$", var.github_repository))
    error_message = "github_repository must be in owner/name form, e.g. prkpushp/animated."
  }
}

variable "attribute_condition" {
  description = "CEL condition restricting which GitHub tokens can use this provider. Defaults to the configured repository."
  type        = string
  default     = null
}

variable "service_account_id" {
  description = "Service account ID (not the email) that GitHub Actions will impersonate."
  type        = string
  default     = "github-actions"
}

variable "service_account_display_name" {
  description = "Display name for the GitHub Actions service account."
  type        = string
  default     = "GitHub Actions"
}

variable "service_account_roles" {
  description = "Project-level IAM roles granted to the GitHub Actions service account."
  type        = list(string)
  default     = []
}

variable "enable_required_apis" {
  description = "Enable IAM, STS, and Resource Manager APIs required for Workload Identity Federation."
  type        = bool
  default     = true
}
