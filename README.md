# Rootly Account Setup Automation — Terraform

> Production-quality Terraform project for automating the full Grafana → Rootly → Incident → Playbook workflow.

---

## Architecture

```
Grafana Alerts (CPU / Memory / Disk)
         │
         ▼
Grafana Contact Point  ──►  Rootly Grafana Webhook Source
                                      │
                                      ▼
                             Alert Created Trigger
                                      │
                            [Alert-to-Incident Workflow]
                             Condition: source = grafana
                                      │
                                      ▼
                             Create Incident Task
                             ┌─────────────────────┐
                             │  SEV3               │
                             │  Team: Playbook Automation   │
                             │  Service: Monitoring - Service Resources │
                             │  Summary: Auto-created from Grafana alert │
                             └─────────────────────┘
                                      │
                                      ▼
                             Playbook Attachment
                             Monitoring Service Playbook
                                      │
                             (Future Phase)
                                      ▼
                              Lambda → AWS DevOps Agent
```

---

## Project Structure

```
rootly-automation/
├── environments/
│   ├── dev/
│   │   ├── main.tf             # Environment entry point (calls root module)
│   │   ├── variables.tf
│   │   ├── terraform.tfvars    # Dev-specific values
│   │   └── backend.tf          # Dev state backend config
│   └── prod/
│       ├── main.tf
│       ├── variables.tf
│       ├── terraform.tfvars    # Prod-specific values
│       └── backend.tf
│
├── modules/
│   ├── team/                   # Rootly Team resource
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── service/                # Rootly Service resource
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── playbook/               # Rootly Playbook resource
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── workflow_alert/         # Alert-to-Incident Workflow + Task
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── main.tf                     # Root module — wires everything together
├── provider.tf                 # Provider configuration
├── variables.tf                # Root-level input variables
├── outputs.tf                  # Root-level outputs
├── versions.tf                 # Terraform & provider version constraints
├── locals.tf                   # Local values & computed expressions
├── data.tf                     # Shared data sources (severity lookup)
├── imports.tf                  # Import blocks for pre-existing resources
├── terraform.tfvars.example    # Example variable values
└── README.md
```

---

## Prerequisites

| Tool      | Minimum Version |
|-----------|----------------|
| Terraform | >= 1.6.0       |
| Rootly Provider | >= 1.0.0 |

### Rootly API Token

Export your Rootly API token before running any Terraform commands:

```bash
export ROOTLY_API_TOKEN="your-rootly-api-token-here"
```

Or store it in a `.env` file (never commit to VCS):

```bash
echo 'export ROOTLY_API_TOKEN="your-token"' >> ~/.bashrc
source ~/.bashrc
```

---

## Quick Start

### 1. Clone / copy the project

```bash
cd rootly-automation
```

### 2. Configure your environment

```bash
cp terraform.tfvars.example environments/dev/terraform.tfvars
# Edit environments/dev/terraform.tfvars with your values
```

### 3. Initialize Terraform

```bash
cd environments/dev
terraform init
```

### 4. Review the plan

```bash
terraform plan -var-file="terraform.tfvars"
```

### 5. Apply

```bash
terraform apply -var-file="terraform.tfvars"
```

---

## Import Existing Resources

If you already have resources in Rootly (team, service, playbook, workflow), use the import blocks defined in `imports.tf`.

Run the import plan first:

```bash
terraform plan -generate-config-out=generated.tf
```

Then apply the import:

```bash
terraform apply
```

See [Import Commands](#import-commands) below for manual import options.

---

## Import Commands

Use these if you prefer `terraform import` CLI over import blocks:

```bash
# Import the team
terraform import module.team.rootly_team.this <TEAM_ID>

# Import the service
terraform import module.service.rootly_service.this <SERVICE_ID>

# Import the playbook
terraform import module.playbook["monitoring"].rootly_playbook.this <PLAYBOOK_ID>

# Import the alert workflow
terraform import module.workflow_alert.rootly_workflow_alert.alert_to_incident <WORKFLOW_ID>

# Import the workflow task
terraform import module.workflow_alert.rootly_workflow_task_create_incident.create_incident <TASK_ID>
```

> **Tip**: Find IDs via the Rootly UI → Settings → each resource → copy the ID from the URL or API.

---

## Environment Management

| Environment | State Backend | Purpose |
|-------------|--------------|---------|
| `dev`       | Local or S3  | Testing new resources / changes |
| `prod`      | S3 + DynamoDB lock | Live incident management |

Switch environments by changing into the respective directory:

```bash
cd environments/prod
terraform init
terraform plan
```

---

## State Management Recommendations

### Remote State (Recommended for Production)

Use an S3 backend with DynamoDB locking:

```hcl
terraform {
  backend "s3" {
    bucket         = "your-tf-state-bucket"
    key            = "rootly/prod/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}
```

### State Isolation

- Each environment (`dev`, `prod`) has its own state file.
- Never share state between environments.
- Enable S3 versioning on the state bucket for rollback capability.

---

## Future Expansion

The project is designed to accommodate the next phases without major refactoring:

### Phase 2 — Additional Playbooks

Add entries to the `playbooks` variable map in `terraform.tfvars`:

```hcl
playbooks = {
  monitoring  = { title = "Monitoring Service Playbook" }
  cpu         = { title = "CPU Investigation" }
  memory      = { title = "Memory Investigation" }
  disk        = { title = "Disk Investigation" }
}
```

### Phase 3 — Lambda + AWS DevOps Agent

Add a new module `modules/lambda_integration/` and a new workflow task that triggers the Lambda ARN. The existing workflow module exposes `workflow_id` as an output, making it easy to chain tasks.

---

## Naming Conventions

| Resource        | Convention            | Example                     |
|-----------------|-----------------------|-----------------------------|
| Terraform IDs   | snake_case            | `playbook_automation`       |
| Rootly slugs    | kebab-case            | `playbook-automation`       |
| Module names    | snake_case            | `module.team`               |
| Variable names  | snake_case            | `team_name`                 |
| Local values    | snake_case            | `local.common_tags`         |
| Files           | snake_case.tf         | `workflow_alert/main.tf`    |

---

## Security Notes

- **Never** commit `terraform.tfvars` containing real API tokens to version control.
- Add `*.tfvars` and `.terraform/` to `.gitignore`.
- Use environment variables or a secrets manager (AWS Secrets Manager, HashiCorp Vault) for tokens in CI/CD.
- Enable state encryption for S3 backends.

---

## Contributing

1. Create a feature branch.
2. Run `terraform fmt -recursive` before committing.
3. Run `terraform validate` in each environment.
4. Open a pull request with `terraform plan` output attached.

---

## License

Internal use — IamOps.
