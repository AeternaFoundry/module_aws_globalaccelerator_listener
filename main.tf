resource "aws_globalaccelerator_listener" "globalaccelerator_listeners" {
  for_each = var.globalaccelerator_listeners

  accelerator_arn = each.value.accelerator_arn
  protocol        = each.value.protocol
  client_affinity = each.value.client_affinity

  dynamic "port_range" {
    for_each = each.value.port_range
    content {
      from_port = port_range.value.from_port
      to_port   = port_range.value.to_port
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

