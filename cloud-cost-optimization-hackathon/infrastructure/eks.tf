# Static example of over-provisioned workload configuration.
locals {
  eks_workload_requests = {
    development_cpu    = "4000m"
    development_memory = "8Gi"
    production_cpu     = "8000m"
    production_memory  = "16Gi"
  }
}

locals {
  fixed_capacity = true
  autoscaling_enabled = false
}
