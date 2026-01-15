#This backend is created just to show the best practices when using terraform state
#If the bucket is created you can uncomment and you as the backend

# terraform {
#   backend "s3" {
#     bucket = "terraform-state-cloudsolutions" #This bucket need to be create in AWS Console ou AWS CLI first
#     key    = "terraform.tfstate"
#     region = "us-east-1"
#     use_lockfile = true
#   }
# }

