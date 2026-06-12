terraform {
  required_version = ">= 1.5"
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

variable "prefix" {
  description = "Prefix for the generated pet name"
  type        = string
  default     = "lace"
}

variable "length" {
  description = "Number of words in the pet name"
  type        = number
  default     = 2
}

resource "random_pet" "this" {
  prefix = var.prefix
  length = var.length
}

output "pet_name" {
  description = "The generated pet name"
  value       = random_pet.this.id
}
