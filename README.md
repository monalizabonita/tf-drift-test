# tf-drift-test

A tiny, self-contained Terraform project used to test the `tf-drift-agent` tool
(https://github.com/monalizabonita/tf-drift-agent) against real drift — no cloud
account or credentials needed. Uses the `local_file` resource so "drift" just means
someone edited a generated file by hand instead of through Terraform.

```
terraform init
terraform apply
# then manually edit a file in generated/ to simulate drift
terraform plan
```
