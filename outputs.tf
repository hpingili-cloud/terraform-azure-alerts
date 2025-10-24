output "metric_alerts" {
  description = "A map of alert.name => alert"
  value = { for k, v in azurerm_monitor_metric_alert.this : k => {
    id   = v.id
    name = v.name
  } }
}

output "scheduled_query_alerts" {
  description = "A map of alert.name => alert"
  value = { for k, v in azurerm_monitor_scheduled_query_rules_alert_v2.this : k => {
    id   = v.id
    name = v.name
  } }
}

output "action_groups" {
  description = "A map of action.name => action"
  value = { for k, v in azurerm_monitor_action_group.this : k => {
    id   = v.id
    name = v.name
  } }
}
