variable "openobserve_username" {
  type = string
}
variable "openobserve_password" {
  type = string
}

variable "backend_url" {
  type = string
  default = "https://tofu-http-worker.douman.workers.dev/openobserve"
}
variable "backend_username" {
  type = string
}
variable "backend_password" {
  type = string
}
