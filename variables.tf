variable "bucket_name" {
  type = string
  description = "name of the bucket to be created"
  default = "revathy-bucket-12345"
}

variable "env" {
  type = string
  description = "environment name"
  default = null
}

variable "file_name" {
  type = string
  description = "file name that is referred from s3 module"
  default = "not defined"
}

