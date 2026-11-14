# Terraform state bootstrap

This configuration uses local Terraform state. Keep its state file private and
back it up before making future changes.

Set `TF_VAR_subscription_id` to the subscription to use, then run `terraform
init`, `terraform plan`, and—only after reviewing and approving the plan—apply
it. The `backend_tf_snippet` output provides the AzureRM backend configuration
for future projects after the storage account has been created.
