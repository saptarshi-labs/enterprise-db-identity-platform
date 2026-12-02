provider "azurerm" {
    features{}

    subcription_id = var.subcription_id
    resource_provider_registrations = "none"
}
