#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

dnf -y remove logitech-trueforce

OPENIOV_RELEASE_TAG=$(curl https://api.github.com/repos/arthurrasmusson/open-iov/releases/latest | jq -r '.tag_name')
curl -fsSL "https://github.com/arthurrasmusson/open-iov/releases/download/${OPENIOV_RELEASE_TAG}/vgsp-dkms-${OPENIOV_RELEASE_TAG}-1.el10.noarch.rpm" \
  -o /tmp/vgsp-dkms.rpm && \
dnf -y install /tmp/vgsp-dkms.rpm
