#!/usr/bin/env bash
# EOS: upstream build.func source removed — eos-agent injects misc/eos-build.func
# Copyright (c) 2021-2026 community-scripts ORG
# License: MIT | https://github.com/community-scripts/ProxmoxVE/raw/main/LICENSE

APP="MinIO"

header_info "$APP"
variables
color

msg_error "This script is no longer available in community-scripts."
msg_error "Repository is archived. Minio is gone"
msg_warn "More info: https://community-scripts.org/scripts/minio"
exit 1
