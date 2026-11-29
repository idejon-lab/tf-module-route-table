variable "name" {
  type        = string
  description = "Caller-selected resource name; never silently truncated."
  validation {
    condition     = length(var.name) >= 2 && length(var.name) <= 64 && can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]+$", var.name))
    error_message = "Use 2–64 letters, numbers, or hyphens, starting with a letter or number."
  }
}
variable "context" {
  type        = object({ resource_group_name = string, location = string, tags = map(string) })
  description = "Existing resource group placement and caller-owned tags."
  validation {
    condition     = try(var.context.tags.managed_by == "terraform" && length(var.context.tags.environment) > 0 && length(var.context.tags.repo) > 0, false)
    error_message = "Tags must include environment, managed_by=terraform, and repo."
  }
}
variable "next_hop_ip" {
  type        = string
  description = "Existing NVA IPv4 address."
  validation {
    condition     = can(cidrnetmask("${var.next_hop_ip}/32"))
    error_message = "Supply an IPv4 next hop."
  }
}
variable "routes" {
  type        = map(object({ prefix = string }))
  description = "Routes keyed by stable names."
  validation {
    condition     = alltrue([for r in values(var.routes) : can(cidrnetmask(r.prefix))])
    error_message = "Routes must use IPv4 CIDRs."
  }
}
