output "endpoint" {
  value = "https://s3.${var.region_name}.io.cloud.ovh.net"
}

output "region_name" {
  value = var.region_name
}

output "bucket_name" {
  value = ovh_cloud_storage_object_bucket.storage.name
}

output "access_key_id" {
  value = ovh_cloud_project_user_s3_credential.s3_credential.access_key_id
}

output "secret_access_key" {
  value     = ovh_cloud_project_user_s3_credential.s3_credential.secret_access_key
  sensitive = true
}
