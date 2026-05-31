Week 1 - Terraform Fundamentals:

- Day 1: HashiCorp Learn "Get Started — AWS" tutorial, section 1. Get Terraform installed, AWS CLI configured, write your first .tf file.
- Day 2: Deploy an S3 bucket via Terraform. terraform init, terraform plan, terraform apply. Read the state file it creates — understand what it is.
- Day 3: Add an IAM role to your Terraform. Attach a policy to it. terraform apply again. Read the AWS console to verify it exists.
- Day 4: terraform destroy everything. Rebuild it from scratch without looking at your previous file. This is where you find out what you actually understand.
- Day 5: Break your IAM config deliberately — remove a permission, see what fails. Fix it. Write up what the error message told you.

Week 2 - 
- Day 1:
    - Docs: https://docs.aws.amazon.com/lambda/latest/dg/monitoring-cloudwatchlogs.html
    - Docs: https://docs.aws.amazon.com/lambda/latest/dg/service_code_examples.html
    - Docs: registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lambda_function — the Terraform resource reference
    - Docs: http://oneuptime.com/blog/post/2026-02-23-package-lambda-code-with-terraform/view#:~:text=There%20are%20multiple%20ways%20to,deployment%20for%20CI%2FCD%20pipelines.