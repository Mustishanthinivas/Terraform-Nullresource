terraform {
  backend "s3" {
    bucket = "terraformfilelist"
    key    = "myfunctions.terraform"
    region = "us-east-1"

  }
}