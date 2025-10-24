# Action Group: Email

Deploy a single email action group with no alerting

```hcl
module "resource_group" {
  source  = "app.terraform.io/wcbbc/resource_group/azurerm"
  version = "~> 0.0.3"

  name     = "cc-dv-example-rg"
  location = "canadacentral"
}

module "alert" {
  source  = "app.terraform.io/wcbbc/alert/azurerm"
  version = "~> 0.0.5"

  resource_group_name = module.resource_group.name

  action_groups = [
    {
      name       = "cc-dv-dv-example-action"
      short_name = "example"

      email_receivers = [
        {
          name          = "SRE Alerts",
          email_address = "ITDevOpsSREAlerts@worksafebc.com",
        }
      ]
    }
  ]
}
```
