# Reboots the k3s control plane when it freezes for lack of memory.
#
# Twice in three days (2026-12-24, 2026-12-27) the node ran out of memory,
# evicted its own program text and re-read it from disk forever: SSH and the
# API mute, no OOM kill, EC2 status checks GREEN. A StatusCheckFailed alarm
# would never have fired. What did move was the disk: 7.9 GB read per minute,
# the volume's ceiling (125 MB/s), against 0.9 at the highest otherwise.
#
# Replayed over the twelve days to 2026-12-27, this rule fires twice, 5 to 10
# minutes into each freeze, and at no other time. An alarm acts on the change
# to ALARM only: a reboot that does not help is not repeated until the metric
# has come back to normal.
#
# The cause is dealt with in nixos-iac (zram, and no evaluation on the node);
# this is for the next one.

# CloudWatch needs this role to act on an instance. The console creates it
# silently; the API does not, and the account had none.
resource "aws_iam_service_linked_role" "cloudwatch_events" {
  aws_service_name = "events.amazonaws.com"
}

resource "aws_cloudwatch_metric_alarm" "node_freeze" {
  alarm_name          = "aws-node-disk-thrash-reboot"
  alarm_description   = "The k3s control plane read more than 6 GB per minute from its disk for 10 minutes: frozen for lack of memory. CloudWatch reboots it; it should answer again within about 10 minutes."
  namespace           = "AWS/EC2"
  metric_name         = "EBSReadBytes"
  dimensions          = { InstanceId = aws_instance.aws_node.id }
  statistic           = "Average" # of one-minute samples
  period              = 300
  evaluation_periods  = 2
  threshold           = 6000000000
  comparison_operator = "GreaterThanThreshold"
  treat_missing_data  = "notBreaching"

  alarm_actions = [
    "arn:aws:automate:ca-central-1:ec2:reboot",
    aws_sns_topic.deadman.arn,
  ]
  ok_actions = [aws_sns_topic.deadman.arn]

  depends_on = [aws_iam_service_linked_role.cloudwatch_events]
}
