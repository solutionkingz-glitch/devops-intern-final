
variable "image_tag" {
  type    = string
  default = "ghcr.io/solutionkingz-glitch/devops-intern-final:34c89632add5be8f52e03f9c5ffef6ca579b9a6d"
}

job "nginx-assessment" {
  datacenters = ["dc1"]
  type        = "service"

  group "nginx" {
    count = 1

    network {
      port "http" {
        to = 8080
      }
    }

    restart {
      attempts = 2
      interval = "30m"
      delay    = "15s"
      mode     = "fail"
    }

    reschedule {
      attempts      = 3
      interval      = "1h"
      delay         = "30s"
      delay_function = "exponential"
      max_delay     = "5m"
      unlimited     = false
    }

    update {
      max_parallel      = 1
      min_healthy_time  = "10s"
      healthy_deadline  = "3m"
      progress_deadline = "10m"
      auto_revert       = true
    }

    task "nginx" {
      driver = "docker"

      shutdown_delay = "5s"

      config {
        image = var.image_tag
        ports = ["http"]
      }

      resources {
        cpu    = 100
        memory = 64
      }

      service {
        provider = "consul"
        name     = "nginx-assessment"
        port     = "http"

        check {
          name     = "nginx-http-health"
          type     = "http"
          path     = "/healthz"
          interval = "10s"
          timeout  = "2s"
        }
      }
    }
  }
}
