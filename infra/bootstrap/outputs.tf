output "storage_account_name" {
  description = "Globally unique storage account name for the state backend."
  value       = azurerm_storage_account.state.name
}

output "backend_tf_snippet" {
  description = "AzureRM backend block for use in future Terraform projects."
  value       = <<-EOT
    terraform {
      backend "azurerm" {
        resource_group_name  = "rg-tfstate-lab"
        storage_account_name = "${azurerm_storage_account.state.name}"
        container_name       = "tfstate"
        key                  = "terraform.tfstate"
        use_azuread_auth     = true
      }
    }
  EOT
}
