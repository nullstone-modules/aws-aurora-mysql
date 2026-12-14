# 0.2.0 (Dec 14, 2026)
* Added metrics support: `metrics_provider`, `metrics_reader`, `metrics_mappings` and `region` outputs. Metrics use the `DBClusterIdentifier` dimension.
* Added a `log-reader-*` IAM role, assumable by the Nullstone agent, that can read the cluster's logs and metrics.
* Fixed log groups: the module now manages `/aws/rds/cluster/<cluster>/error` and `/slowquery` (90-day retention, KMS-encrypted), where Aurora actually writes.
* Replaced the `db_log_group` and `db_upgrade_log_group` outputs with `db_log_groups` (map keyed by log type).
* Pinned `aws-mysql-db-admin` to `~> 0.3.6`.
* Upgrading destroys the unused `/aws/rds/instance/<cluster>/mysql` and `/upgrade` log groups.
* Upgrading fails with `ResourceAlreadyExistsException` if RDS already created the cluster log groups. Import them into `aws_cloudwatch_log_group.this["error"]` and `["slowquery"]` first; the apply then sets retention and encryption.
* Switched to OpenTofu.

# 0.1.5 (Sep 21, 2026)
* Enabled `copy_tags_to_snapshot` on the cluster so automated and final cluster snapshots carry the workspace tags.

# 0.1.4 (Aug 19, 2025)
* Updated lockfile with missing checksums.

# 0.1.3 (Aug 19, 2025)
* Disabled secret recovery on admin password when not in a production environment.

# 0.1.2 (Jun 12, 2025)
* Added `var.allow_private_access` to allow private network access to the cluster from anywhere in the VPC.

# 0.1.1 (Jun 11, 2025)
* Set `apply_method` in db params to 'pending-reboot' for static parameters.

# 0.1.0 (Jun 05, 2025)
* Initial draft
