resource "aws_lambda_function" "stock_ticker" {
    function_name = var.lambda_function_name
    handler       = var.lambda_handler
    runtime       = var.lambda_runtime
    role          = aws_iam_role.lambda_exec.arn
    filename      = var.lambda_zip_file

    environment {
        variables = {
            STREAM_NAME = var.stream_name
        }
    }
}

resource "aws_iam_role" "lambda_exec" {
    name = var.lambda_role_name

    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Action    = "sts:AssumeRole"
                Principal = {
                    Service = "lambda.amazonaws.com"
                }
                Effect    = "Allow"
                Sid       = ""
            },
        ]
    })
}

resource "aws_iam_policy_attachment" "lambda_kinesis" {
    name       = var.lambda_policy_name
    roles      = [aws_iam_role.lambda_exec.name]
    policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaKinesisExecutionRole"
}

resource "aws_lambda_event_source_mapping" "stock_ticker" {
    event_source_arn  = aws_kinesis_stream.stock_ticker.arn
    function_name     = aws_lambda_function.stock_ticker.function_name
    starting_position = "LATEST"
    batch_size        = 100
    
    depends_on = [aws_iam_policy_attachment.lambda_kinesis]
}