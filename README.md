## How to run with Docker:

Terraform init
```
docker run --rm -v "$(pwd)":/workspace -w /workspace hashicorp/terraform:latest init
```

Terraform plan
```
docker run --rm \
-v "$(pwd)":/workspace \
-w /workspace \
-e AWS_ACCESS_KEY_ID="..." \
-e AWS_SECRET_ACCESS_KEY="..." \
-e AWS_SESSION_TOKEN="..." \
-e AWS_DEFAULT_REGION=us-east-1 \
hashicorp/terraform:latest plan -var "key_name=vockey" -var "allowed_cidr=0.0.0.0/0"
```

Terraform apply
```
docker run --rm \
-v "$(pwd)":/workspace \
-w /workspace \
-e AWS_ACCESS_KEY_ID="..." \
-e AWS_SECRET_ACCESS_KEY="..." \
-e AWS_SESSION_TOKEN="..." \
-e AWS_DEFAULT_REGION=us-east-1 \
hashicorp/terraform:latest apply -auto-approve -var "key_name=vockey" -var "allowed_cidr=0.0.0.0/0"
```