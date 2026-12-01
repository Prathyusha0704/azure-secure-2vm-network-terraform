variable "subscription_id" {
  description = "Your Azure for Students subscription ID (az account show --query id -o tsv)"
  type        = string
}

variable "location" {
  description = "Single Azure region for everything. Azure for Students limits allowed regions - check the portal if deployment is refused."
  type        = string
  default     = "centralindia"
}

variable "my_public_ip" {
  description = "Your laptop's public IPv4 address WITHOUT /32 (e.g. 49.37.12.34). Used to lock RDP on VM1."
  type        = string
}

variable "admin_username" {
  description = "Admin username for both VMs (not 'admin' or 'administrator')"
  type        = string
  default     = "azureadmin"
}

variable "admin_password" {
  description = "Admin password for both VMs (12+ chars, upper, lower, number, symbol)"
  type        = string
  sensitive   = true
}

variable "vm1_size" {
  description = "Windows jump box size"
  type        = string
  default     = "Standard_D2s_v5"
}

variable "vm2_size" {
  description = "Linux private server size"
  type        = string
  default     = "Standard_D2s_v5"
}
