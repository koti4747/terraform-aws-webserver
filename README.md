# Terraform AWS Web Server — Infrastructure as Code

Provisions a complete, working web server on AWS **from code** with Terraform:
a VPC, a public subnet, an internet gateway, routing, a security group, and an
EC2 instance that installs Apache and serves a page on first boot. One command
builds it, one command destroys it.

## Architecture

```
            Internet
               │
        ┌──────▼───────┐   Internet Gateway
        │     VPC       │   10.0.0.0/16
        │  ┌─────────┐  │
        │  │ public  │  │   subnet 10.0.1.0/24
        │  │ subnet  │  │
        │  │  ┌────┐ │  │   Security Group: allow HTTP (80)
        │  │  │EC2 │ │  │   t3.micro, Amazon Linux 2023
        │  │  └────┘ │  │   installs Apache + web page via user_data
        │  └─────────┘  │
        └───────────────┘
```

## What it shows (DevOps skills)

- **Infrastructure as Code** with Terraform — the whole environment is declared
  in `.tf` files, versioned, and reproducible.
- **AWS core services** — VPC, subnet, internet gateway, route table, security
  group, and EC2 compute.
- **Provisioning automation** — `user_data` configures the server on boot (no
  manual SSH).
- **Clean structure** — split into `versions`, `providers`, `variables`,
  `main`, `outputs`, and a templated boot script.

## Usage

```bash
terraform init      # download the AWS provider
terraform plan      # preview what will be created (changes nothing)
terraform apply     # build it on AWS  (type: yes)
# ...open the website_url it prints (wait ~1-2 min for the server to boot)
terraform destroy   # delete everything (type: yes)
```

## 💸 Cost note

Everything here is within the AWS Free Tier (t3.micro, default EBS; no NAT
gateway or Elastic IP). **Always run `terraform destroy` when you're done** so
nothing keeps running. A short create → screenshot → destroy cycle costs
effectively nothing.

## Files

| File | Purpose |
|---|---|
| `versions.tf` | required Terraform + AWS provider versions |
| `providers.tf` | AWS provider + region |
| `variables.tf` | region, project name, instance size |
| `main.tf` | VPC, subnet, gateway, routing, security group, EC2 |
| `user_data.sh` | boot script: install Apache + write the page |
| `outputs.tf` | prints the website URL and server details |
