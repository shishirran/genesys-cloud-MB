module "customer_service_queue" {

  source = "../../modules/queue"

  queue_name = "PROD_Customer_Service"

  description = "Production Queue"

  division_id = var.division_id
}

module "agent1" {

  source = "../../modules/user"

  user_name = "John Smith"

  email = "john.smith@company.com"

  division_id = var.division_id

  queue_id = module.customer_service_queue.queue_id
}