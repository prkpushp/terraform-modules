output "workload_identity_pool_id" {
  description = "Workload identity pool ID."
  value       = google_iam_workload_identity_pool.this.workload_identity_pool_id
}

output "workload_identity_pool_name" {
  description = "Full resource name of the workload identity pool."
  value       = google_iam_workload_identity_pool.this.name
}

output "workload_identity_provider_name" {
  description = "Full resource name of the GitHub OIDC provider. Use as workload_identity_provider in google-github-actions/auth."
  value       = google_iam_workload_identity_pool_provider.github.name
}

output "service_account_email" {
  description = "Email of the service account GitHub Actions should impersonate."
  value       = google_service_account.github.email
}

output "service_account_id" {
  description = "Fully qualified service account ID."
  value       = google_service_account.github.id
}

output "github_repository" {
  description = "GitHub repository allowed to impersonate the service account."
  value       = var.github_repository
}
