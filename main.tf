resource "aws_observabilityadmin_telemetry_evaluation" "observabilityadmin_telemetry_evaluations" {
  for_each = var.observabilityadmin_telemetry_evaluations

  region = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }
}

