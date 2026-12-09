resource "azurerm_servicebus_namespace_authorization_rule" "servicebus_namespace_authorization_rules" {
  for_each = var.servicebus_namespace_authorization_rules

  name         = each.value.name
  namespace_id = each.value.namespace_id
  listen       = each.value.listen
  manage       = each.value.manage
  send         = each.value.send

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

