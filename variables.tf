
variable "resource_group_name" {
  description = "Azure Resource Group name"
  type        = string

  validation {
    condition     = length(var.resource_group_name) >= 1 && length(var.resource_group_name) <= 90
    error_message = "Resource Group name must contain between 1 and 90 characters."
  }
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition = contains(
      ["dev", "sit", "uat", "prod"],
      var.environment
    )
    error_message = "Environment must be dev, sit, uat, or prod."
  }
}

variable "application_name" {
  type = string
}

variable "cost_center" {
  type = string
}
