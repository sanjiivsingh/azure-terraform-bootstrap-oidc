# Azure Terraform Bootstrap & OIDC — Operational Runbook

## 1. Overview
Bootstraps remote Terraform state storage (blob lease locking) and passwordless GitHub Actions Workload Identity Federation (OIDC).

## 2. Pre-Flight Validation
```bash
terraform init -backend=false
terraform fmt -check -recursive
terraform validate
checkov -d .
```

## 3. Bootstrap Sequence
1. Authenticate with `az login` using an account with Owner / User Access Administrator + Application Developer permissions.
2. Run `.github/workflows/bootstrap-deploy.yml` or local `terraform apply` to provision the state Storage Account and Entra ID Federated Identity Credential.
3. Store `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, and `AZURE_SUBSCRIPTION_ID` in GitHub Actions Secrets/Variables.

## 4. Troubleshooting
- **AADSTS70021 (No matching federated identity record):** Verify the GitHub OIDC `subject` claim (`repo:owner/repo:ref:refs/heads/main` or `environment:<env>`) matches the Entra ID federated credential exactly.
