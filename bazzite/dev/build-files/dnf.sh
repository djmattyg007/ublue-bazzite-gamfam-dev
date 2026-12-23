#!/bin/bash

set -exuo pipefail

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# Use a COPR Example:
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

dnf5 config-manager setopt terra.enabled=1

dnf5 -y copr enable lizardbyte/beta
dnf5 -y copr enable rcannood/steamvr-room-setup-on-fedora

dnf5 -y install \
  atool \
  atuin \
  bat \
  cargo \
  cascadia-code-nf-fonts \
  cascadia-mono-nf-fonts \
  copyparty \
  copyparty-partyfuse \
  copyparty-u2c \
  dfc \
  dos2unix \
  exiv2 \
  fd-find \
  gh \
  git-delta \
  git-lfs \
  gitk \
  graphviz \
  hadolint \
  htop \
  jq \
  kde-partitionmanager \
  libheif \
  libvirt \
  lsd \
  mame-tools \
  micro \
  miller \
  mise \
  moreutils \
  ncdu \
  nerd-fonts \
  netcat \
  nethogs \
  pandoc \
  podlet \
  prismlauncher \
  python3-paramiko \
  python3-pyftpdlib \
  qemu-kvm \
  qv4l2 \
  ripgrep \
  rust \
  rustup \
  sad \
  shellcheck \
  sl \
  sqlite \
  starship \
  steamvr-room-setup-on-fedora \
  Sunshine \
  tmux \
  ugrep \
  uxplay \
  vim-nerdtree \
  xwayland-satellite \
  zsync \
