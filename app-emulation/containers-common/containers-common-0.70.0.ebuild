# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7

DESCRIPTION="Common configuration files for OCI container tools"
HOMEPAGE="https://github.com/podman-container-tools/container-libs"
SRC_URI="
https://github.com/podman-container-tools/container-libs/archive/refs/tags/common/v0.70.0.tar.gz -> containers-common-0.70.0.tar.gz
https://github.com/podman-container-tools/container-libs/archive/refs/tags/storage/v1.65.1.tar.gz -> containers-storage-1.65.1.tar.gz
https://github.com/containers/shortnames/archive/refs/tags/v2025.03.19.tar.gz -> containers-shortnames-2025.03.19.tar.gz"
LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="*"
RDEPEND="app-misc/ca-certificates
	
"
S="${WORKDIR}"
COMMON_S="${WORKDIR}/container-libs-common-v0.70.0"
STORAGE_S="${WORKDIR}/container-libs-storage-v1.65.1"
SHORTNAMES_S="${WORKDIR}/shortnames-2025.03.19"

src_compile() {
	:
}

src_install() {
	insinto /usr/share/containers

	doins "${COMMON_S}"/common/pkg/config/containers.conf
	doins "${COMMON_S}"/common/pkg/seccomp/seccomp.json
	doins "${COMMON_S}"/common/pkg/subscriptions/mounts.conf
	doins "${STORAGE_S}"/storage/storage.conf

	insinto /etc/containers

	doins "${FILESDIR}"/registries.conf
	doins "${FILESDIR}"/policy.json

	insinto /etc/containers/registries.conf.d
	newins "${SHORTNAMES_S}"/shortnames.conf 000-shortnames.conf

	keepdir /etc/containers/certs.d
	keepdir /etc/containers/containers.conf.d
	keepdir /etc/containers/networks
	keepdir /etc/containers/oci/hooks.d
	keepdir /etc/containers/registries.conf.d
	keepdir /etc/containers/registries.d

	keepdir /usr/share/containers/containers.conf.d
	keepdir /usr/share/containers/oci/hooks.d

	keepdir /var/lib/containers/sigstore
}


# vim: filetype=ebuild
