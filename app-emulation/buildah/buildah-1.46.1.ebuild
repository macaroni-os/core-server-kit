# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7
inherit go-module toolchain-funcs

DESCRIPTION="A tool that facilitates building OCI images"
HOMEPAGE="https://github.com/podman-container-tools/buildah"
SRC_URI="https://api.github.com/repos/podman-container-tools/buildah/tarball/v1.46.1 -> buildah-1.46.1-2560f60.tar.gz"
LICENSE="Apache-2.0 BSD BSD-2 CC-BY-SA-4.0 ISC MIT MPL-2.0"
SLOT="0"
KEYWORDS="*"
DOCS=(
	CHANGELOG.md
	troubleshooting.md
	docs/tutorials
)
IUSE="apparmor btrfs"
BDEPEND="dev-go/go-md2man
	virtual/pkgconfig
	
"
RDEPEND="app-crypt/gpgme:=
	app-emulation/aardvark-dns
	app-emulation/containers-common
	app-emulation/crun
	app-emulation/fuse-overlayfs
	app-emulation/netavark
	app-emulation/passt
	apparmor? ( sys-libs/libapparmor:= )
	btrfs? ( sys-fs/btrfs-progs )
	dev-db/sqlite:3
	dev-libs/libassuan:=
	dev-libs/libgpg-error:=
	sys-apps/shadow:=
	sys-libs/libseccomp
	
"
DEPEND="${RDEPEND}
"

post_src_unpack() {
	mv podman-container-tools-buildah-* ${S}
}
src_prepare() {
	go-module_src_prepare

	cat > hack/libsubid_tag.sh <<-EOF || die
	#!/usr/bin/env bash
	echo libsubid
	EOF

	cat > hack/apparmor_tag.sh <<-EOF || die
	#!/usr/bin/env bash
	$(usex apparmor "echo apparmor" echo)
	EOF

	cat > hack/systemd_tag.sh <<-EOF || die
	#!/usr/bin/env bash
	echo
	EOF

	cat > btrfs_installed_tag.sh <<-EOF || die
	#!/usr/bin/env bash
	$(usex btrfs echo 'echo exclude_graphdriver_btrfs')
	EOF

	cat > hack/sqlite_tag.sh <<-EOF || die
	#!/usr/bin/env bash
	echo libsqlite3
	EOF
}
src_compile() {
	export COMMIT_NO="" GIT_COMMIT=""
	export GOMD2MAN="$(command -v go-md2man)"
	export GOFLAGS="-v -x -mod=vendor"
	tc-export AS LD STRIP
	emake SELINUXOPT= binaries
	emake -C docs
}
src_install() {
	emake DESTDIR="${D}" PREFIX="/usr" SELINUXOPT= \
		install.nobuild install.completions
	einstalldocs
}


# vim: filetype=ebuild
