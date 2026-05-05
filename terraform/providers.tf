terraform {
  backend "s3" {
    bucket         = "cboloz-terraform"
    key            = "lab/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    profile        = "default"
  }
}
