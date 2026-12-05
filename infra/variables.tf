variable "owner" {
  description = "My GitHub username (owner tag)"
  type        = string
}

variable "course" {
  description = "Course tag"
  type        = string
  default     = "AI381"
}

variable "lab" {
  description = "Lab tag"
  type        = string
  default     = "lab4"
}

variable "prefix" {
  description = "Start of every resource name, lowercase"
  type        = string
}

variable "image" {
  description = "My Lab 3 image without the tag"
  type        = string
}

variable "image_tag" {
  description = "Short commit SHA of my Lab 3 image"
  type        = string
}

variable "container_port" {
  description = "Port the app listens on inside the container"
  type        = number
  default     = 8000
}

variable "host_port" {
  description = "Port on my machine for the first replica"
  type        = number
  default     = 8000
}

variable "replicas" {
  description = "How many copies of the app to run"
  type        = number
  default     = 2
}