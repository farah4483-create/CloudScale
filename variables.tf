variable "dockerhub_token" {
  description = "Docker Hub access token"
  type        = string
  sensitive   = true
}

variable "docker_image" {
  description = "Docker image to deploy"
  type        = string
  default     = "farah4483/cloudscale:ab7b7fd246a9f427f03cf35cb624326346ca0355"
}

variable "azure_subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}