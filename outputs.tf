output "lambda" {
  description = "Lambda arn"
  value = aws_lambda_function.stock_ticker.arn
}

output "kinesis_stream" {
  description = "Kinesis Data Stream name"
  value       = aws_kinesis_stream.stock_ticker.name
}
output "kinesis_stream_arn" {
  description = "Kinesis Data Stream ARN"
  value       = aws_kinesis_stream.stock_ticker.arn
}
output "lambda_role" {
  description = "IAM Role for Lambda"
  value       = aws_iam_role.lambda_exec.arn
}