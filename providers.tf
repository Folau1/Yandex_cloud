terraform {
  required_version = ">= 1.5.0, < 2.0.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.130.0, < 1.0.0"
    }
  }
}

# YC_TOKEN, YC_CLOUD_ID и YC_FOLDER_ID задаются в текущем терминале.
provider "yandex" {
  zone = var.zone
}
