# Scheduled Query Alert to New Email Action Group

- Deploy an email based action group
- Deploy a scheduled query (log search) based alert, used to query application insights
- Uses the action group deployed in the alert

```hcl
data "azurerm_application_insights" "ai" {
  name                = "ws-dv-example-ai"
  resource_group_name = "dv-dv-example-rg"
}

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

  scheduled_query_alerts = [
    {
      name        = "cc-dv-dv-example-alert"
      description = "example scheduled query alert"
      scopes      = [data.azurerm_application_insights.ai.id]
      criterias = [{
        query                   = <<-QUERY
            requests
              | summarize CountByCountry=count() by client_CountryOrRegion
          QUERY
        time_aggregation_method = "Maximum"
        threshold               = 17.5
        operator                = "LessThan"
        resource_id_column      = "client_CountryOrRegion"
        metric_measure_column   = "CountByCountry"
        dimensions = [
          {
            name     = "client_CountryOrRegion"
            operator = "Exclude"
            values   = ["123"]
          }
        ]
        failing_periods = {
          minimum_failing_periods_to_trigger_alert = 1
          number_of_evaluation_periods             = 1
        }
      }]
      actions = [
        {
          name = "cc-dv-dv-example-action"
        }
      ]
    }
  ]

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
