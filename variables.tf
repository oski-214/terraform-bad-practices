# BAD PRACTICE: Empty variables file
# Should define variables for reusability but hardcoded everything in main.tf instead

# BAD: Variable without validation
variable "environment" {
  type    = string
  default = "prod"  # BAD: Default to prod is dangerous
  # Missing: description, validation
}

# BAD: Sensitive variable without sensitive flag
variable "admin_password" {
  type    = string
  default = "default123"  # BAD: Default password
  # Missing: sensitive = true
}

# BAD: No type constraint
variable "tags" {
  default = null
  # Missing: type, description
}
