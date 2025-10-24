locals {
  data_metric_alert_actions = distinct(flatten([
    for alert in var.metric_alerts : [
      for action in alert.actions : {
        name                = action.name
        alert_name          = alert.name
        resource_group_name = action.resource_group_name
        webhook_properties  = action.webhook_properties
      } if action.resource_group_name != null
    ]
  ]))

  data_scheduled_query_alert_actions = distinct(flatten([
    for alert in var.scheduled_query_alerts : [
      for action in alert.actions : {
        name                = action.name
        alert_name          = alert.name
        resource_group_name = action.resource_group_name
      } if action.resource_group_name != null
    ]
  ]))

  tags = merge(var.tags, local.module_tags)
  module_tags = {
    tfc-module = "alert"
  }
}

resource "azurerm_monitor_metric_alert" "this" {
  for_each = { for alert in var.metric_alerts : alert.name => alert }

  name                     = each.value.name
  resource_group_name      = var.resource_group_name
  description              = each.value.description
  scopes                   = each.value.scopes
  enabled                  = each.value.enabled
  auto_mitigate            = each.value.auto_mitigate
  frequency                = each.value.frequency
  severity                 = each.value.severity
  target_resource_type     = each.value.target_resource_type
  target_resource_location = each.value.target_resource_location
  window_size              = each.value.window_size
  tags                     = local.tags

  dynamic "criteria" {
    for_each = each.value.criterias
    content {
      metric_namespace       = criteria.value.metric_namespace
      metric_name            = criteria.value.metric_name
      aggregation            = criteria.value.aggregation
      operator               = criteria.value.operator
      threshold              = criteria.value.threshold
      skip_metric_validation = criteria.value.skip_metric_validation

      dynamic "dimension" {
        for_each = criteria.value.dimensions != null ? tolist(criteria.value.dimensions) : []

        content {
          name     = dimension.value.name
          operator = dimension.value.operator
          values   = dimension.value.values
        }
      }
    }
  }

  dynamic "dynamic_criteria" {
    for_each = each.value.dynamic_criterias

    content {
      metric_namespace         = dynamic_criteria.value.metric_namespace
      metric_name              = dynamic_criteria.value.metric_name
      aggregation              = dynamic_criteria.value.aggregation
      operator                 = dynamic_criteria.value.operator
      alert_sensitivity        = dynamic_criteria.value.alert_sensitivity
      evaluation_total_count   = dynamic_criteria.value.evaluation_total_count
      evaluation_failure_count = dynamic_criteria.value.evaluation_failure_count
      ignore_data_before       = dynamic_criteria.value.ignore_data_before
      skip_metric_validation   = dynamic_criteria.value.skip_metric_validation

      dynamic "dimension" {
        for_each = dynamic_criteria.value.dimensions != null ? tolist(dynamic_criteria.value.dimensions) : []

        content {
          name     = dimension.value.name
          operator = dimension.value.operator
          values   = dimension.value.values
        }
      }
    }
  }

  dynamic "application_insights_web_test_location_availability_criteria" {
    for_each = each.value.application_insights_web_test_location_availability_criterias

    content {
      web_test_id           = application_insights_web_test_location_availability_criteria.value.web_test_id
      component_id          = application_insights_web_test_location_availability_criteria.value.component_id
      failed_location_count = application_insights_web_test_location_availability_criteria.value.failed_location_count
    }
  }

  dynamic "action" {
    for_each = each.value.actions

    content {
      action_group_id    = action.value.resource_group_name != null ? data.azurerm_monitor_action_group.metric_alert_actions["${each.value.name}-${action.value.name}"].id : azurerm_monitor_action_group.this[action.value.name].id
      webhook_properties = action.value.webhook_properties
    }
  }
}

data "azurerm_monitor_action_group" "metric_alert_actions" {
  for_each = { for action in local.data_metric_alert_actions : "${action.alert_name}-${action.name}" => action }

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_monitor_action_group" "this" {
  for_each = { for action in var.action_groups : action.name => action }

  name                = each.value.name
  resource_group_name = var.resource_group_name
  short_name          = each.value.short_name
  enabled             = each.value.enabled
  location            = each.value.location
  tags                = local.tags

  dynamic "arm_role_receiver" {
    for_each = each.value.arm_role_receivers

    content {
      name                    = arm_role_receiver.value.name
      role_id                 = arm_role_receiver.value.role_id
      use_common_alert_schema = arm_role_receiver.value.use_common_alert_schema
    }
  }

  dynamic "automation_runbook_receiver" {
    for_each = each.value.automation_runbook_receivers

    content {
      name                    = automation_runbook_receiver.value.name
      automation_account_id   = automation_runbook_receiver.value.automation_account_id
      runbook_name            = automation_runbook_receiver.value.runbook_name
      webhook_resource_id     = automation_runbook_receiver.value.webhook_resource_id
      is_global_runbook       = automation_runbook_receiver.value.is_global_runbook
      service_uri             = automation_runbook_receiver.value.service_uri
      use_common_alert_schema = automation_runbook_receiver.value.use_common_alert_schema
    }
  }

  dynamic "azure_app_push_receiver" {
    for_each = each.value.azure_app_push_receivers

    content {
      name          = azure_app_push_receiver.value.name
      email_address = azure_app_push_receiver.value.email_address
    }
  }

  dynamic "azure_function_receiver" {
    for_each = each.value.azure_function_receivers

    content {
      name                     = azure_function_receiver.value.name
      function_app_resource_id = azure_function_receiver.value.function_app_resource_id
      function_name            = azure_function_receiver.value.function_name
      http_trigger_url         = azure_function_receiver.value.http_trigger_url
      use_common_alert_schema  = azure_function_receiver.value.use_common_alert_schema
    }
  }

  dynamic "email_receiver" {
    for_each = each.value.email_receivers

    content {
      name                    = email_receiver.value.name
      email_address           = email_receiver.value.email_address
      use_common_alert_schema = email_receiver.value.use_common_alert_schema
    }
  }

  dynamic "event_hub_receiver" {
    for_each = each.value.event_hub_receivers

    content {
      name                    = event_hub_receiver.value.name
      event_hub_name          = event_hub_receiver.value.event_hub_name
      event_hub_namespace     = event_hub_receiver.value.event_hub_namespace
      subscription_id         = event_hub_receiver.value.subscription_id
      tenant_id               = event_hub_receiver.value.tenant_id
      use_common_alert_schema = event_hub_receiver.value.use_common_alert_schema
    }
  }

  dynamic "itsm_receiver" {
    for_each = each.value.itsm_receivers

    content {
      name                 = itsm_receiver.value.name
      workspace_id         = itsm_receiver.value.workspace_id
      connection_id        = itsm_receiver.value.connection_id
      ticket_configuration = itsm_receiver.value.ticket_configuration
      region               = itsm_receiver.value.region
    }
  }

  dynamic "logic_app_receiver" {
    for_each = each.value.logic_app_receivers

    content {
      name                    = logic_app_receiver.value.name
      resource_id             = logic_app_receiver.value.resource_id
      callback_url            = logic_app_receiver.value.callback_url
      use_common_alert_schema = logic_app_receiver.value.use_common_alert_schema
    }
  }

  dynamic "sms_receiver" {
    for_each = each.value.sms_receivers

    content {
      name         = sms_receiver.value.name
      country_code = sms_receiver.value.country_code
      phone_number = sms_receiver.value.phone_number
    }
  }

  dynamic "voice_receiver" {
    for_each = each.value.voice_receivers

    content {
      name         = voice_receiver.value.name
      country_code = voice_receiver.value.country_code
      phone_number = voice_receiver.value.phone_number
    }
  }

  dynamic "webhook_receiver" {
    for_each = each.value.webhook_receivers

    content {
      name                    = webhook_receiver.value.name
      service_uri             = webhook_receiver.value.service_uri
      use_common_alert_schema = webhook_receiver.value.use_common_alert_schema

      dynamic "aad_auth" {
        for_each = webhook_receiver.value.aad_auth != null ? [webhook_receiver.value.aad_auth] : []

        content {
          object_id      = aad_auth.value.object_id
          identifier_uri = aad_auth.value.identifier_uri
          tenant_id      = aad_auth.value.tenant_id
        }
      }
    }
  }
}

resource "azurerm_monitor_scheduled_query_rules_alert_v2" "this" {
  for_each = { for alert in var.scheduled_query_alerts : alert.name => alert }

  name                              = each.value.name
  resource_group_name               = var.resource_group_name
  scopes                            = each.value.scopes
  window_duration                   = each.value.window_duration
  severity                          = each.value.severity
  display_name                      = each.value.display_name
  description                       = each.value.description
  location                          = each.value.location
  enabled                           = each.value.enabled
  auto_mitigation_enabled           = each.value.auto_mitigation_enabled
  evaluation_frequency              = each.value.evaluation_frequency
  target_resource_types             = each.value.target_resource_types
  workspace_alerts_storage_enabled  = each.value.workspace_alerts_storage_enabled
  mute_actions_after_alert_duration = each.value.mute_actions_after_alert_duration
  query_time_range_override         = each.value.query_time_range_override
  skip_query_validation             = each.value.skip_query_validation
  tags                              = local.tags

  dynamic "criteria" {
    for_each = each.value.criterias

    content {
      operator                = criteria.value.operator
      query                   = criteria.value.query
      threshold               = criteria.value.threshold
      time_aggregation_method = criteria.value.time_aggregation_method
      metric_measure_column   = criteria.value.metric_measure_column
      resource_id_column      = criteria.value.resource_id_column

      dynamic "dimension" {
        for_each = criteria.value.dimensions != null ? tolist(criteria.value.dimensions) : []

        content {
          name     = dimension.value.name
          operator = dimension.value.operator
          values   = dimension.value.values
        }
      }

      dynamic "failing_periods" {
        for_each = criteria.value.failing_periods != null ? [criteria.value.failing_periods] : []

        content {
          minimum_failing_periods_to_trigger_alert = failing_periods.value.minimum_failing_periods_to_trigger_alert
          number_of_evaluation_periods             = failing_periods.value.number_of_evaluation_periods
        }
      }
    }
  }

  action {
    action_groups = [
      for action_item in each.value.actions : (
        action_item.resource_group_name != null ? data.azurerm_monitor_action_group.scheduled_query_alert_actions["${each.value.name}-${action_item.name}"].id : azurerm_monitor_action_group.this[action_item.name].id
      )
    ]
    custom_properties = each.value.action_custom_properties
  }

  dynamic "identity" {
    for_each = each.value.identity != null ? [each.value.identity] : []

    content {
      type         = identity.value.type
      identity_ids = identity.value.identity_ids
    }
  }
}

data "azurerm_monitor_action_group" "scheduled_query_alert_actions" {
  for_each = { for action in local.data_scheduled_query_alert_actions : "${action.alert_name}-${action.name}" => action }

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}
