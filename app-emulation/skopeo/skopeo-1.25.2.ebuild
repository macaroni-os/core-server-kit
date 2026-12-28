# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
inherit go-module

DESCRIPTION="Work with remote container images registries"
HOMEPAGE="https://github.com/podman-container-tools/skopeo"
SRC_URI="https://api.github.com/repos/podman-container-tools/skopeo/tarball/v1.25.2 -> skopeo-1.25.2-bd981d1.tar.gz"
LICENSE="Apache-2.0 BSD BSD-2 CC-BY-SA-4.0 ISC MIT"
SLOT="0"
KEYWORDS="*"
IUSE="btrfs"
BDEPEND="dev-go/go-md2man
	virtual/pkgconfig
	
"
RDEPEND="app-crypt/gpgme:=
	app-emulation/containers-common
	btrfs? ( sys-fs/btrfs-progs )
	dev-db/sqlite:3
	dev-libs/libassuan:=
	dev-libs/libgpg-error:=
	sys-apps/shadow:=
	
"
DEPEND="${RDEPEND}
"

post_src_unpack() {
	mv podman-container-tools-skopeo-* ${S}
}
src_prepare() {
	go-module_src_prepare
}
src_compile() {
	export GOFLAGS="-v -x -mod=vendor"
	export GOMD2MAN="$(command -v go-md2man)"
	emake PREFIX="/usr" \
		BTRFS_BUILD_TAG="$(usex btrfs '' 'exclude_graphdriver_btrfs')" \
		LIBSUBID_BUILD_TAG="libsubid" \
		SQLITE_BUILD_TAG="libsqlite3"
}
src_install() {
	emake DESTDIR="${D}" PREFIX="/usr" \
		BTRFS_BUILD_TAG="$(usex btrfs '' 'exclude_graphdriver_btrfs')" \
		LIBSUBID_BUILD_TAG="libsubid" \
		SQLITE_BUILD_TAG="libsqlite3" \
		GOMD2MAN="$(command -v go-md2man)" \
		install-binary install-docs install-completions
}


# vim: filetype=ebuild
