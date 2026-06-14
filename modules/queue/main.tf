resource "genesyscloud_routing_queue" "queue" {

  name        = var.queue_name
  description = var.description

  division_id = var.division_id

  media_settings_call {

    alerting_timeout_sec = 30

    service_level {

      duration_ms = 20000
      percentage  = 0.80
    }
  }

  acw_settings {

    wrapup_prompt = "OPTIONAL"
    timeout_ms    = 30000
  }
}