terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "4.77.0"
        }
    }

    backend "azurerm" {
        resource_group_name = "arun_rj"
        storage_account_name = "arunst12345"
        container_name = "mycontiner123"
        key = "terraform.statefile"
      
    }
}