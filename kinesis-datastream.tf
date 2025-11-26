resource "aws_kinesis_stream" "stock_ticker" {
    name             = "${var.stream_name}"
    shard_count      = var.shard_count
    retention_period = var.retention_period

    stream_mode_details {
        stream_mode = "PROVISIONED"
    }

    tags = {
        Environment = var.environment
    }
}