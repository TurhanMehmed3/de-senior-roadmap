# AWS Provider Execution Configuration
provider aws {
  region = "eu-west-2"
}

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

resource "aws_s3_bucket" "week_02_s3"{
    bucket_prefix = "week-02-s3"

    tags = {
        Project = "de-senior-roadmap"
        Env = "dev"
    }
}

# converts the lambda_function.py file into a zip archive for deployment automatically when we run terraform apply
data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "lambda_function.py"
  output_path = "lambda_function.zip"
}

# Lambda function resource definition
# source_code_hash is used to trigger updates to the Lambda function when the code changes
resource "aws_lambda_function" "hello_lambda" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "hello-lambda"
  role             = aws_iam_role.lambda_exec.arn
  handler          = "lambda_function.lambda_handler"
  runtime          = "python3.12"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  tags = {
    Project = "de-senior-roadmap"
    Env = "dev"
  }
}

# IAM role for Lambda execution
resource "aws_iam_role" "lambda_exec" {

    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Effect    = "Allow"
                Principal = { Service = "lambda.amazonaws.com" }
                Action    = "sts:AssumeRole"
            }
        ]
    })
}

# IAM Role Policy for Lambda execution
resource "aws_iam_role_policy" "lambda_policy" {
    name = "lambda_execution_policy"
    role = aws_iam_role.lambda_exec.id

    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Effect = "Allow"
                Action = [
                    "logs:CreateLogGroup",
                    "logs:CreateLogStream",
                    "logs:PutLogEvents"
                ]
                Resource = "arn:aws:logs:*:*:*"
            }
        ]
    })
}

resource "aws_lambda_permission" "allow_bucket" {
  statement_id  = "AllowS3Invoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.hello_lambda.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.week_02_s3.arn
}

resource "aws_s3_bucket_notification" "bucket_notification" {
  bucket = aws_s3_bucket.week_02_s3.id

  lambda_function {
    lambda_function_arn = aws_lambda_function.hello_lambda.arn
    events              = ["s3:ObjectCreated:*"]
  }

  depends_on = [aws_lambda_permission.allow_bucket]
}