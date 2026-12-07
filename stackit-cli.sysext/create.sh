#!/usr/bin/env bash
# vim: et ts=2 syn=bash
#
# STACKIT CLI system extension.
#

RELOAD_SERVICES_ON_MERGE="false"

function list_available_versions() {
  list_github_releases "stackitcloud" "stackit-cli"
}

function populate_sysext_root() {
  local sysextroot="$1"
  local arch="$2"
  local version="$3"

  local rel_arch="$(arch_transform "x86-64" "amd64" "$arch")"
  local archive=stackit-cli_${version#v}_linux_${rel_arch}.tar.gz
  
  curl --parallel --fail --silent --show-error --location \
       --remote-name \
       https://github.com/stackitcloud/stackit-cli/releases/download/"${version}"/stackit-cli_"${version#v}"_linux_"${rel_arch}".tar.gz
  
  tar --force-local -xf "${archive}"

  install -Dm755 stackit "${sysextroot}/usr/bin/stackit"
}

