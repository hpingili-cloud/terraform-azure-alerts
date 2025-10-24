# Metric Alert to Existing Email Action Group

- Deploy a metric based alert for a storage account (storage account transactions)
- Uses an already deployed action group in a different resource group

This deploys just the alert and uses an action group NOT deployed with this module

```hcl
module "resource_group" {
  source  = "app.terraform.io/wcbbc/resource_group/azurerm"
  version = "~> 0.0.3"

  name     = "cc-dv-example-rg"
  location = "canadacentral"
}

module "storage_account" {
  source  = "app.terraform.io/wcbbc/storage_account/azurerm"
  version = "~> 0.0.15"

  name                = "wsexample00"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
}

module "alert" {
  source  = "app.terraform.io/wcbbc/alert/azurerm"
  version = "~> 0.0.5"

  resource_group_name = module.resource_group.name

  metric_alerts = [
    {
      name        = "cc-dv-dv-example-alert"
      description = "example alert"
      scopes      = [run.storage_account.id]

      criterias = [
        {
          metric_namespace = "Microsoft.Storage/storageAccounts"
          metric_name      = "Transactions"
          aggregation      = "Total"
          operator         = "GreaterThan"
          threshold        = 50

          dimensions = [
            {
              name     = "ApiName"
              operator = "Include"
              values   = ["*"]
            }
          ]
        }
      ]

      actions = [
        {
          name                = "cc-dv-dv-different-action"
          resource_group_name = "cc-dv-dv-different-rg"
        }
      ]
    }
  ]
}
```
