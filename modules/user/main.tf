resource "genesyscloud_user" "agent" {

  name  = var.user_name

  email = var.email

  division_id = var.division_id
}
resource "genesyscloud_routing_queue_members" "membership" {

  queue_id = var.queue_id

  member {

    user_id = genesyscloud_user.agent.id
  }
}