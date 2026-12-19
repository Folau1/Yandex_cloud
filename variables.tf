variable "zone" {
  description = "Зона для обеих подсетей и трёх ВМ"
  type        = string
  default     = "ru-central1-a"
}

variable "ssh_public_key" {
  description = "Одна строка из открытого ключа .pub"
  type        = string

  validation {
    condition     = can(regex("^(ssh-ed25519|ssh-rsa|ecdsa-sha2-nistp[0-9]+) [A-Za-z0-9+/=]+( |$)", trimspace(var.ssh_public_key)))
    error_message = "Укажите содержимое открытого ключа OpenSSH из файла .pub."
  }
}

variable "admin_ipv4" {
  description = "Внешний IPv4 компьютера администратора без маски"
  type        = string

  validation {
    condition     = can(cidrnetmask("${var.admin_ipv4}/32"))
    error_message = "Введите один адрес IPv4 без /32."
  }
}
