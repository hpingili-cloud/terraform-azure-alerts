<!-- BEGIN_TF_DOCS -->
## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (~> 1.9)

- <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) (~> 4.0)

## Providers

The following providers are used by this module:

- <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) (~> 4.0)

## Modules

No modules.

## Resources

The following resources are used by this module:

- [azurerm_monitor_action_group.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/monitor_action_group) (resource)
- [azurerm_monitor_metric_alert.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/monitor_metric_alert) (resource)
- [azurerm_monitor_scheduled_query_rules_alert_v2.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/monitor_scheduled_query_rules_alert_v2) (resource)
- [azurerm_monitor_action_group.metric_alert_actions](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/monitor_action_group) (data source)
- [azurerm_monitor_action_group.scheduled_query_alert_actions](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/monitor_action_group) (data source)

## Required Inputs

The following input variables are required:

### <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name)

Description: (Required) The resource group where the resources will be deployed.

Type: `string`

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_action_groups"></a> [action\_groups](#input\_action\_groups)

Description: (Optional) A list of action groups to create

- `name` - (Required) The name of the Action Group. Changing this forces a new resource to be created.
- `short_name` - (Required) The short name of the action group. This will be used in SMS messages.
- `enabled` - (Optional) Whether this action group is enabled. If an action group is not enabled, then none of its receivers will receive communications. Defaults to true.
- `location` - (Optional) The Azure Region where the Action Group should exist. Changing this forces a new Action Group to be created. Defaults to global.
- `arm_role_receivers` - (Optional) A receiver definition
    - `name` - (Required) The name of the ARM role receiver.
    - `role_id` - (Required) The arm role id.
    - `use_common_alert_schema` - (Optional) Enables or disables the common alert schema.
- `automation_runbook_receivers` - (Optional) A receiver definition
    - `name` - (Required) The name of the automation runbook receiver.
    - `automation_account_id` - (Required) The automation account ID which holds this runbook and authenticates to Azure resources.
    - `runbook_name` - (Required) The name for this runbook.
    - `webhook_resource_id` - (Required) The resource id for webhook linked to this runbook.
    - `is_global_runbook` - (Required) Indicates whether this instance is global runbook.
    - `service_uri` - (Required) The URI where webhooks should be sent.
    - `use_common_alert_schema` - (Optional) Enables or disables the common alert schema.
- `azure_app_push_receivers` - (Optional) A receiver definition
    - `name` - (Required) The name of the Azure app push receiver.
    - `email_address` - (Required) The email address of the user signed into the mobile app who will receive push notifications from this receiver.
- `azure_function_receivers` - (Optional) A receiver definition
    - `name` - (Required) The name of the Azure Function receiver.
    - `function_app_resource_id` - (Required) The Azure resource ID of the function app.
    - `function_name` - (Required) The function name in the function app.
    - `http_trigger_url` - (Required) The HTTP trigger url where HTTP request sent to.
    - `use_common_alert_schema` - (Optional) Enables or disables the common alert schema.
- `email_receivers` - (Optional) A receiver definition
    - `name` - (Required) The name of the email receiver. Names must be unique (case-insensitive) across all receivers within an action group.
    - `email_address` - (Required) The email address of this receiver.
    - `use_common_alert_schema` - (Optional) Enables or disables the common alert schema.
- `event_hub_receivers` - (Optional) A receiver definition
    - `name` - (Required) The name of the EventHub Receiver, must be unique within action group.
    - `event_hub_name` - (Optional) The name of the specific Event Hub queue.
    - `event_hub_namespace` - (Optional) The namespace name of the Event Hub.
    - `subscription_id` - (Optional) The ID for the subscription containing this Event Hub. Default to the subscription ID of the Action Group.
    - `tenant_id` - (Optional) The Tenant ID for the subscription containing this Event Hub.
    - `use_common_alert_schema` - (Optional) Indicates whether to use common alert schema.
- `itsm_receivers` - (Optional) A receiver definition
    - `name` - (Required) The name of the ITSM receiver.
    - `workspace_id` - (Required) The Azure Log Analytics workspace ID where this connection is defined. Format is <subscription id>|<workspace id>, for example 00000000-0000-0000-0000-000000000000|00000000-0000-0000-0000-000000000000.
    - `connection_id` - (Required) The unique connection identifier of the ITSM connection.
    - `ticket_configuration` - (Required) A JSON blob for the configurations of the ITSM action. CreateMultipleWorkItems option will be part of this blob as well. JSON blob with PayloadRevision and WorkItemType keys (e.g., ticket\_configuration="{\"PayloadRevision\":0,\"WorkItemType\":\"Incident\"}"), and ticket\_configuration="{}" will return an error, see more at this [REST API issue](https://github.com/Azure/azure-rest-api-specs/issues/20488)
    - `region` - (Required) The region of the workspace.
- `logic_app_receivers` - (Optional) A receiver definition
    - `name` - (Required) The name of the logic app receiver.
    - `resource_id` - (Required) The Azure resource ID of the logic app.
    - `callback_url` - (Required) The callback url where HTTP request sent to.
    - `use_common_alert_schema` - (Optional) Enables or disables the common alert schema.
- `sms_receivers` - (Optional) A receiver definition
    - `name` - (Required) The name of the SMS receiver. Names must be unique (case-insensitive) across all receivers within an action group.
    - `country_code` - (Required) The country code of the SMS receiver.
    - `phone_number` - (Required) The phone number of the SMS receiver.
- `voice_receivers` - (Optional) A receiver definition
    - `name` - (Required) The name of the voice receiver.
    - `country_code` - (Required) The country code of the voice receiver.
    - `phone_number` - (Required) The phone number of the voice receiver.
- `webhook_receivers` - (Optional) A receiver definition. Before adding a secure webhook receiver by setting aad\_auth, please read the [configuration instruction of the AAD application](https://docs.microsoft.com/azure/azure-monitor/platform/action-groups#secure-webhook).
    - `name` - (Required) The name of the webhook receiver. Names must be unique (case-insensitive) across all receivers within an action group.
    - `service_uri` - (Required) The URI where webhooks should be sent.
    - `use_common_alert_schema` - (Optional) Enables or disables the common alert schema.
    - `aad_auth` - (Optional) An aad auth block
        - `object_id` - (Required) The webhook application object Id for AAD auth.
        - `identifier_uri` - (Optional) The identifier URI for AAD auth.
        - `tenant_id` - (Optional) The tenant id for AAD auth.

Type:

```hcl
list(object({
    name       = string
    short_name = string
    enabled    = optional(bool, true)
    location   = optional(string, "global")
    arm_role_receivers = optional(list(object({
      name                    = string
      role_id                 = string
      use_common_alert_schema = optional(bool, false)
    })), [])
    automation_runbook_receivers = optional(list(object({
      name                    = string
      automation_account_id   = string
      runbook_name            = string
      webhook_resource_id     = string
      is_global_runbook       = string
      service_uri             = string
      use_common_alert_schema = optional(bool, false)
    })), [])
    azure_app_push_receivers = optional(list(object({
      name          = string
      email_address = string
    })), [])
    azure_function_receivers = optional(list(object({
      name                     = string
      function_app_resource_id = string
      function_name            = string
      http_trigger_url         = string
      use_common_alert_schema  = optional(bool, false)
    })), [])
    email_receivers = optional(list(object({
      name                    = string
      email_address           = string
      use_common_alert_schema = optional(bool, false)
    })), [])
    event_hub_receivers = optional(list(object({
      name                    = string
      event_hub_name          = optional(string)
      event_hub_namespace     = optional(string)
      subscription_id         = optional(string)
      tenant_id               = optional(string)
      use_common_alert_schema = optional(bool, false)
    })), [])
    itsm_receivers = optional(list(object({
      name                 = string
      workspace_id         = string
      connection_id        = string
      ticket_configuration = string
      region               = string
    })), [])
    logic_app_receivers = optional(list(object({
      name                    = string
      resource_id             = string
      callback_url            = string
      use_common_alert_schema = optional(bool, false)
    })), [])
    sms_receivers = optional(list(object({
      name         = string
      country_code = string
      phone_number = string
    })), [])
    voice_receivers = optional(list(object({
      name         = string
      country_code = string
      phone_number = string
    })), [])
    webhook_receivers = optional(list(object({
      name                    = string
      service_uri             = string
      use_common_alert_schema = optional(bool, false)
      aad_auth = optional(object({
        object_id      = string
        identifier_uri = optional(string)
        tenant_id      = optional(string)
      }), null)
    })), [])
  }))
```

Default: `[]`

### <a name="input_metric_alerts"></a> [metric\_alerts](#input\_metric\_alerts)

Description: (Optional) A list of metric alerts to create

- `name` - (Required) The name of the Metric Alert. Changing this forces a new resource to be created.
- `description` - (Optional) The description of this Metric Alert.
- `scopes` - (Required) A set of strings of resource IDs at which the metric criteria should be applied.
- `enabled` - (Optional) Should this Metric Alert be enabled? Defaults to true.
- `auto_mitigate` - (Optional) Should the alerts in this Metric Alert be auto resolved? Defaults to true.
- `frequency` - (Optional) The evaluation frequency of this Metric Alert, represented in ISO 8601 duration format. Possible values are PT1M, PT5M, PT15M, PT30M and PT1H. Defaults to PT1M.
- `severity` - (Optional) The severity of this Metric Alert. Possible values are 0, 1, 2, 3 and 4. Defaults to 3.
- `target_resource_type` - (Optional) The resource type (e.g. Microsoft.Compute/virtualMachines) of the target resource. This is Required when using a Subscription as scope, a Resource Group as scope or Multiple Scopes.
- `target_resource_location` - (Optional) The location of the target resource. This is Required when using a Subscription as scope, a
- `window_size` - (Optional) The period of time that is used to monitor alert activity, represented in ISO 8601 duration format. This value must be greater than frequency. Possible values are PT1M, PT5M, PT15M, PT30M, PT1H, PT6H, PT12H and P1D. Defaults to PT5M.
- `criterias` - (Optional) One of either criteria, dynamic\_criteria or application\_insights\_web\_test\_location\_availability\_criteria must be specified.
    - `metric_namespace` - (Required) One of the metric namespaces to be monitored.
    - `metric_name` - (Required) One of the metric names to be monitored.
    - `aggregation` - (Required) The statistic that runs over the metric values. Possible values are Average, Count, Minimum, Maximum and Total.
    - `operator` - (Required) The criteria operator. Possible values are Equals, GreaterThan, GreaterThanOrEqual, LessThan and LessThanOrEqual.
    - `threshold` - (Required) The criteria threshold value that activates the alert.
    - `dimensions` - (Optional) A dimensions block as defined below.
        - `name` - (Required) One of the dimension names.
        - `operator` - (Required) The dimension operator. Possible values are Include, Exclude and StartsWith.
        - `values` - (Required) The list of dimension values.    
        - `skip_metric_validation` - (Optional) Skip the metric validation to allow creating an alert rule on a custom metric that isn't yet emitted? Defaults to false.
- `dynamic_criterias` - (Optional) One of either criteria, dynamic\_criteria or application\_insights\_web\_test\_location\_availability\_criteria must be specified.
    - `metric_namespace` - (Required) One of the metric namespaces to be monitored.
    - `metric_name` - (Required) One of the metric names to be monitored.
    - `aggregation` - (Required) The statistic that runs over the metric values. Possible values are Average, Count, Minimum, Maximum and Total.
    - `operator` - (Required) The criteria operator. Possible values are LessThan, GreaterThan and GreaterOrLessThan.
    - `alert_sensitivity` - (Required) The extent of deviation required to trigger an alert. Possible values are Low, Medium and High.
    - `dimensions` - (Optional) A dimensions block as defined below.
        - `name` - (Required) One of the dimension names.
        - `operator` - (Required) The dimension operator. Possible values are Include, Exclude and StartsWith.
        - `values` - (Required) The list of dimension values.
  - `evaluation_total_count` - (Optional) The number of aggregated lookback points. The lookback time window is calculated based on the aggregation granularity (window\_size) and the selected number of aggregated points. Defaults to 4.
  - `evaluation_failure_count` - (Optional) The number of violations to trigger an alert. Should be smaller or equal to evaluation\_total\_count. Defaults to 4.
  - `ignore_data_before` - (Optional) The ISO8601 date from which to start learning the metric historical data and calculate the dynamic thresholds.
  - `skip_metric_validation` - (Optional) Skip the metric validation to allow creating an alert rule on a custom metric that isn't yet emitted?
- `application_insights_web_test_location_availability_criterias` - (Optional) One of either criteria, dynamic\_criteria or application\_insights\_web\_test\_location\_availability\_criteria must be specified.
    - `web_test_id` - (Required) The ID of the Application Insights Web Test.
    - `component_id` - (Required) The ID of the Application Insights Resource.
    - `failed_location_count` - (Required) The number of failed locations.
- `actions` - (Optional) One or more action blocks as defined below.
    - `name` - (Required) The name of the Action Group.
    - `resource_group_name` - (Optional) If the Action Group is NOT specified in the module, specify the resource group where it does exists. Use to lookup an existing action group (data block).
    - `webhook_properties` - (Optional) The map of custom string properties to include with the post operation. These data are appended to the webhook payload.

Type:

```hcl
list(object({
    name                     = string
    description              = optional(string, null)
    scopes                   = list(string)
    enabled                  = optional(bool, true)
    auto_mitigate            = optional(bool, true)
    frequency                = optional(string, "PT1M")
    severity                 = optional(number, 3)
    target_resource_type     = optional(string, null)
    target_resource_location = optional(string, null)
    window_size              = optional(string, "PT5M")
    criterias = optional(list(object({
      metric_namespace = string
      metric_name      = string
      aggregation      = string
      operator         = string
      threshold        = number
      dimensions = optional(list(object({
        name     = string
        operator = string
        values   = list(string)
      })), null)
      skip_metric_validation = optional(bool, false)
    })), [])
    dynamic_criterias = optional(list(object({
      metric_namespace  = string
      metric_name       = string
      aggregation       = string
      operator          = string
      alert_sensitivity = string
      dimensions = optional(list(object({
        name     = string
        operator = string
        values   = list(string)
      })), null)
      evaluation_total_count   = optional(number, 4)
      evaluation_failure_count = optional(number, 4)
      ignore_data_before       = optional(string, null)
      skip_metric_validation   = optional(bool, false)
    })), [])
    application_insights_web_test_location_availability_criterias = optional(list(object({
      web_test_id           = string
      component_id          = string
      failed_location_count = number
    })), [])
    actions = optional(list(object({
      name                = string
      resource_group_name = optional(string)
      webhook_properties  = optional(map(string), {})
    })), [])
  }))
```

Default: `[]`

### <a name="input_scheduled_query_alerts"></a> [scheduled\_query\_alerts](#input\_scheduled\_query\_alerts)

Description: (Optional) A list of scheduled query alerts to create

- `name` - (Required) Specifies the name which should be used for this Monitor Scheduled Query Rule. Changing this forces a new resource to be created.
- `scopes` - (Required) Specifies the list of resource IDs that this scheduled query rule is scoped to. Changing this forces a new resource to be created. Currently, the API supports exactly 1 resource ID in the scopes list.
- `window_duration` - (Optional) Specifies the period of time in ISO 8601 duration format on which the Scheduled Query Rule will be executed (bin size). If evaluation\_frequency is PT1M, possible values are PT1M, PT5M, PT10M, PT15M, PT30M, PT45M, PT1H, PT2H, PT3H, PT4H, PT5H, and PT6H. Otherwise, possible values are PT5M, PT10M, PT15M, PT30M, PT45M, PT1H, PT2H, PT3H, PT4H, PT5H, PT6H, P1D, and P2D. Defaults to PT5M.
- `severity` - (Optional) Severity of the alert. Should be an integer between 0 and 4. Value of 0 is severest. Defaults to 3.
- `display_name` - (Optional) Specifies the display name of the alert rule.
- `description` - (Optional) Specifies the description of the scheduled query rule.
- `location` - (Optional) Specifies the Azure Region where the Monitor Scheduled Query Rule should exist. Changing this forces a new resource to be created.
- `enabled` - (Optional) Specifies the flag which indicates whether this scheduled query rule is enabled. Value should be true or false. Defaults to true.
- `auto_mitigation_enabled` - (Optional) Specifies the flag that indicates whether the alert should be automatically resolved or not. Value should be true or false. The default is false.
- `evaluation_frequency` - (Optional) How often the scheduled query rule is evaluated, represented in ISO 8601 duration format. Possible values are PT1M, PT5M, PT10M, PT15M, PT30M, PT45M, PT1H, PT2H, PT3H, PT4H, PT5H, PT6H, P1D. evaluation\_frequency cannot be greater than the query look back which is window\_duration*number\_of\_evaluation\_periods. evaluation\_frequency cannot be greater than the mute\_actions\_after\_alert\_duration. Defaults to PT1M.
- `target_resource_types` - (Optional) List of resource type of the target resource(s) on which the alert is created/updated. For example if the scope is a resource group and targetResourceTypes is Microsoft.Compute/virtualMachines, then a different alert will be fired for each virtual machine in the resource group which meet the alert criteria.
- `workspace_alerts_storage_enabled` - (Optional) Specifies the flag which indicates whether this scheduled query rule check if storage is configured. Value should be true or false. The default is false.
- `mute_actions_after_alert_duration` - (Optional) Mute actions for the chosen period of time in ISO 8601 duration format after the alert is fired. Possible values are PT5M, PT10M, PT15M, PT30M, PT45M, PT1H, PT2H, PT3H, PT4H, PT5H, PT6H, P1D and P2D. auto\_mitigation\_enabled and mute\_actions\_after\_alert\_duration are mutually exclusive and cannot both be set.
- `query_time_range_override` - (Optional) Set this if the alert evaluation period is different from the query time range. If not specified, the value is window\_duration*number\_of\_evaluation\_periods. Possible values are PT5M, PT10M, PT15M, PT20M, PT30M, PT45M, PT1H, PT2H, PT3H, PT4H, PT5H, PT6H, P1D and P2D. query\_time\_range\_override cannot be less than the query look back which is window\_duration*number\_of\_evaluation\_periods.
- `skip_query_validation` - (Optional) Specifies the flag which indicates whether the provided query should be validated or not. The default is false.
- `criterias` - (Required) A criteria block as defined below.
    - `operator` - (Required) Specifies the criteria operator. Possible values are Equal, GreaterThan, GreaterThanOrEqual, LessThan,and LessThanOrEqual.
    - `query` - (Required) The query to run on logs. The results returned by this query are used to populate the alert.
    - `threshold` - (Required) Specifies the criteria threshold value that activates the alert.
    - `time_aggregation_method` - (Required) The type of aggregation to apply to the data points in aggregation granularity. Possible values are Average, Count, Maximum, Minimum,and Total.
    - `metric_measure_column` - (Optional) Specifies the column containing the metric measure number. metric\_measure\_column is required if time\_aggregation\_method is Average, Maximum, Minimum, or Total. And metric\_measure\_column can not be specified if time\_aggregation\_method is Count.
    - `resource_id_column` - (Optional) Specifies the column containing the resource ID. The content of the column must be an uri formatted as resource ID.
    - `dimensions` - (Optional) A dimensions block as defined below.
        - `name` - (Required) Name of the dimension.
        - `operator` - (Required) Operator for dimension values. Possible values are Exclude,and Include.
        - `values` - (Required) List of dimension values. Use a wildcard * to collect all.
    - `failing_periods` - (Optional) A failing\_periods block as defined below.
        - `minimum_failing_periods_to_trigger_alert - (Required) Specifies the number of violations to trigger an alert. Should be smaller or equal to number_of_evaluation_periods. Possible value is integer between 1 and 6.
        - `number\_of\_evaluation\_periods - (Required) Specifies the number of aggregated look-back points. The look-back time window is calculated based on the aggregation granularity window\_duration and the selected number of aggregated points. Possible value is integer between 1 and 6. The query look back which is window\_duration*number\_of\_evaluation\_periods cannot exceed 48 hours. number\_of\_evaluation\_periods must be 1 for queries that do not project timestamp column
- `actions` - (Optional) One or more action blocks as defined below.
    - `name` - (Required) The name of the Action Group.
    - `resource_group_name` - (Optional) The resource group name where the existing Action Group resides.
- `action_custom_properties` - (Optional) The map of custom string properties to include with the post operation. These data are appended to the webhook payload.
- `identity` - (Optional) An identity block as defined below
    - `type` - (Required) Type of Managed Service Identity: SystemAssigned, UserAssigned, or both (SystemAssigned, UserAssigned).
    - `identity_ids` - (Optional) List of User Assigned Identity IDs.

Type:

```hcl
list(object({
    name                              = string
    scopes                            = list(string)
    window_duration                   = optional(string, "PT5M")
    severity                          = optional(number, 3)
    display_name                      = optional(string, null)
    description                       = optional(string, null)
    location                          = optional(string, "canadacentral")
    enabled                           = optional(bool, true)
    auto_mitigation_enabled           = optional(bool, false)
    evaluation_frequency              = optional(string, "PT5M")
    target_resource_types             = optional(list(string), [])
    workspace_alerts_storage_enabled  = optional(bool, false)
    mute_actions_after_alert_duration = optional(string, null)
    query_time_range_override         = optional(string, null)
    skip_query_validation             = optional(bool, false)
    criterias = list(object({
      operator                = string
      query                   = string
      threshold               = string
      time_aggregation_method = string
      metric_measure_column   = optional(string)
      resource_id_column      = optional(string)
      dimensions = optional(list(object({
        name     = string
        operator = string
        values   = list(string)
      })), null)
      failing_periods = optional(object({
        minimum_failing_periods_to_trigger_alert = number
        number_of_evaluation_periods             = number
      }), null)
    }))
    actions = optional(list(object({
      name                = string
      resource_group_name = optional(string)
    })), [])
    action_custom_properties = optional(map(string), {})
    identity = optional(object({
      type         = string
      identity_ids = optional(list(string))
    }), null)
  }))
```

Default: `[]`

### <a name="input_tags"></a> [tags](#input\_tags)

Description: (Optional) Map of tags to assign to the resource.

Type: `map(string)`

Default: `{}`

## Outputs

The following outputs are exported:

### <a name="output_action_groups"></a> [action\_groups](#output\_action\_groups)

Description: A map of action.name => action

### <a name="output_metric_alerts"></a> [metric\_alerts](#output\_metric\_alerts)

Description: A map of alert.name => alert

### <a name="output_scheduled_query_alerts"></a> [scheduled\_query\_alerts](#output\_scheduled\_query\_alerts)

Description: A map of alert.name => alert
<!-- END_TF_DOCS -->