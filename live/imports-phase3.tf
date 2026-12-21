# Import blocks for phase 3: S3 buckets and the pipeline IAM users.
#
# Sub-resources of a bucket are imported by BUCKET NAME, not by any composite
# id — aws_s3_bucket_versioning, _public_access_block, _lifecycle_configuration
# and friends all take the bare bucket name.

# --- buckets ---------------------------------------------------------------

import {
  to = aws_s3_bucket.backups_portecles
  id = "backups-portecles-telepitpit-com"
}

import {
  to = aws_s3_bucket_server_side_encryption_configuration.backups_portecles
  id = "backups-portecles-telepitpit-com"
}

import {
  to = aws_s3_bucket_public_access_block.backups_portecles
  id = "backups-portecles-telepitpit-com"
}

import {
  to = aws_s3_bucket_lifecycle_configuration.backups_portecles
  id = "backups-portecles-telepitpit-com"
}

import {
  to = aws_s3_bucket.frigate_snapshots
  id = "frigate-snapshots-telepitpit-com"
}

import {
  to = aws_s3_bucket_server_side_encryption_configuration.frigate_snapshots
  id = "frigate-snapshots-telepitpit-com"
}

import {
  to = aws_s3_bucket_public_access_block.frigate_snapshots
  id = "frigate-snapshots-telepitpit-com"
}

import {
  to = aws_s3_bucket_ownership_controls.frigate_snapshots
  id = "frigate-snapshots-telepitpit-com"
}

import {
  to = aws_s3_bucket_lifecycle_configuration.frigate_snapshots
  id = "frigate-snapshots-telepitpit-com"
}

import {
  to = aws_s3_bucket.homelab_backups
  id = "homelab-backups-telepitpit-com"
}

import {
  to = aws_s3_bucket_versioning.homelab_backups
  id = "homelab-backups-telepitpit-com"
}

import {
  to = aws_s3_bucket_server_side_encryption_configuration.homelab_backups
  id = "homelab-backups-telepitpit-com"
}

import {
  to = aws_s3_bucket_public_access_block.homelab_backups
  id = "homelab-backups-telepitpit-com"
}

import {
  to = aws_s3_bucket_ownership_controls.homelab_backups
  id = "homelab-backups-telepitpit-com"
}

import {
  to = aws_s3_bucket_lifecycle_configuration.homelab_backups
  id = "homelab-backups-telepitpit-com"
}

import {
  to = aws_s3_bucket.loki_logs
  id = "loki-logs-telepitpit-com"
}

import {
  to = aws_s3_bucket_versioning.loki_logs
  id = "loki-logs-telepitpit-com"
}

import {
  to = aws_s3_bucket_server_side_encryption_configuration.loki_logs
  id = "loki-logs-telepitpit-com"
}

import {
  to = aws_s3_bucket_public_access_block.loki_logs
  id = "loki-logs-telepitpit-com"
}

import {
  to = aws_s3_bucket_ownership_controls.loki_logs
  id = "loki-logs-telepitpit-com"
}

import {
  to = aws_s3_bucket.lrl_io
  id = "lrl.io"
}

import {
  to = aws_s3_bucket_server_side_encryption_configuration.lrl_io
  id = "lrl.io"
}

import {
  to = aws_s3_bucket_website_configuration.lrl_io
  id = "lrl.io"
}

import {
  to = aws_s3_bucket.mkv_plex
  id = "mkv.plex.tptpt.in"
}

import {
  to = aws_s3_bucket_server_side_encryption_configuration.mkv_plex
  id = "mkv.plex.tptpt.in"
}

import {
  to = aws_s3_bucket_public_access_block.mkv_plex
  id = "mkv.plex.tptpt.in"
}

import {
  to = aws_s3_bucket_ownership_controls.mkv_plex
  id = "mkv.plex.tptpt.in"
}

# us-east-1 — the import block inherits the provider from the target resource,
# so no extra plumbing is needed here beyond the alias on the resource itself.
import {
  to = aws_s3_bucket.numeriseur_scans
  id = "numeriseur-scans-telepitpit-com"
}

import {
  to = aws_s3_bucket_server_side_encryption_configuration.numeriseur_scans
  id = "numeriseur-scans-telepitpit-com"
}

import {
  to = aws_s3_bucket_public_access_block.numeriseur_scans
  id = "numeriseur-scans-telepitpit-com"
}

import {
  to = aws_s3_bucket_ownership_controls.numeriseur_scans
  id = "numeriseur-scans-telepitpit-com"
}

# --- IAM -------------------------------------------------------------------
#
# aws_iam_user_policy imports as "user:policy-name".
# aws_iam_user_policy_attachment imports as "user/policy-arn".

import {
  to = aws_iam_user.loki_s3
  id = "loki-s3"
}

import {
  to = aws_iam_user_policy.loki_s3
  id = "loki-s3:loki-s3-bucket-only"
}

import {
  to = aws_iam_user.svc_numeriseur
  id = "svc-numeriseur"
}

import {
  to = aws_iam_user_policy.svc_numeriseur
  id = "svc-numeriseur:numeriseur-scans-bucket"
}

import {
  to = aws_iam_user.docker_homelab_backup
  id = "docker-homelab-backup"
}

import {
  to = aws_iam_policy.homelab_backup_docker_write
  id = "arn:aws:iam::376513993906:policy/homelab-backup-docker-write"
}

import {
  to = aws_iam_user_policy_attachment.docker_homelab_backup
  id = "docker-homelab-backup/arn:aws:iam::376513993906:policy/homelab-backup-docker-write"
}

import {
  to = aws_iam_user.worker2_homelab_backup
  id = "worker2-homelab-backup"
}

import {
  to = aws_iam_policy.homelab_backup_worker2_write
  id = "arn:aws:iam::376513993906:policy/homelab-backup-worker2-write"
}

import {
  to = aws_iam_user_policy_attachment.worker2_homelab_backup
  id = "worker2-homelab-backup/arn:aws:iam::376513993906:policy/homelab-backup-worker2-write"
}
