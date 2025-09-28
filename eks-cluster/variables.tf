variable "vpc_id" {
  description = "Id of the existing vpcs to deploy eks"
  type        = string
}
variable "public_subnet_ids" {
  description = "Id of the existing subnets to deploy eks"
  type        = list(string)
}
variable "cluster_name" {
  description = "Name of the cluster"
  type        = string
}
variable "cluster_version" {
  description = "Name of the cluster_version"
  type        = string
}
variable "region" {
  description = "Name of the region"
  type        = string
}