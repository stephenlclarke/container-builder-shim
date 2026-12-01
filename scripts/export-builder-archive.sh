#!/usr/bin/env bash
# Copyright © 2026 Apple Inc. and the container-builder-shim project authors.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#   https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

set -euo pipefail

if [[ ${GITHUB_REPOSITORY:-} != stephenlclarke/container-builder-shim || ${RUNNER_ENVIRONMENT:-} != github-hosted ]]; then
    printf 'Builder release export requires the fork hosted runner.\n' >&2
    exit 2
fi
if [[ $# != 3 || ! $1 =~ ^sha256:[0-9a-f]{64}$ || ! $2 =~ ^current-[0-9]+-[0-9a-f]{12}$ || $3 != /* ]]; then
    printf 'usage: export-builder-archive.sh IMAGE_DIGEST CURRENT_TAG NEW_OUTPUT_DIRECTORY\n' >&2
    exit 2
fi

digest=$1
image="ghcr.io/stephenlclarke/container-builder-shim/builder"
output=$3
mkdir -m 700 "$output"
archive="$output/builder.oci.tar"
reference="$image:$2"
scratch="$(mktemp -d "${RUNNER_TEMP:?}/verify-builder-oci.XXXXXXXX")"
trap 'rm -rf -- "$scratch"' EXIT

# Preserve the published index, including provenance and SBOM manifests.
skopeo copy --all --preserve-digests "docker://$image@$digest" "oci-archive:$archive:$reference"
# Reopen from disk and read every referenced blob without using the registry.
skopeo copy --all --preserve-digests "oci-archive:$archive:$reference" "oci:$scratch/layout:verify"
skopeo inspect --raw "oci:$scratch/layout:verify" > "$scratch/root.json"
printf '%s  %s\n' "${digest#sha256:}" "$scratch/root.json" | sha256sum --check --status
jq -e '[.manifests[] | select(.platform.os == "linux" and .platform.architecture == "arm64")] | length == 1' "$scratch/root.json" >/dev/null
(cd "$output" && sha256sum builder.oci.tar > builder.oci.tar.sha256)
