# Tell Terraform to talk to AWS in the chosen region.
provider "aws" {
  region = var.aws_region
}
