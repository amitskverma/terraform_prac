terraform {
    required_providers {
        azurerm = {
        source  = "hashicorp/azurerm"
        version = "~> 3.0"
        }
    }
    
    required_version = ">= 1.0"
}
provider "azurerm" {
  features {}
# Removed invalid attribute
}


resource "azurerm_resource_group" "rg" {
  name     = "test-rg"
  location = "Central India" # Specify the location for the resource group
  tags = {
    environment = "test"
  }
}

resource "azurerm_service_plan" "plan" {
  name = "test-app-service-plan"
    location = azurerm_resource_group.rg.location
    resource_group_name = azurerm_resource_group.rg.name
    sku_name = "S1" # Specify the SKU name directly
    os_type = "Linux" # Specify the OS type for the App Service Plan
    tags = {
        environment = "test"        

  }
}

resource "azurerm_linux_web_app" "app" {
    name = "test-app-servic1245e"
    location = azurerm_resource_group.rg.location
    resource_group_name = azurerm_resource_group.rg.name
    service_plan_id = azurerm_service_plan.plan.id
    site_config {
      application_stack {
      node_version = "18-lts"
    } 
     }
  https_only =  true
}