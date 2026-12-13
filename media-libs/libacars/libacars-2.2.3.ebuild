# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="A library for decoding ACARS message payloads"
HOMEPAGE="https://github.com/szpajder/libacars"

if [[ ${PV} == "9999" ]] ; then
	EGIT_REPO_URI="https://github.com/szpajder/libacars.git"
	inherit git-r3
else
	SRC_URI="https://github.com/szpajder/libacars/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="amd64 x86"
fi

LICENSE="MIT"
SLOT="0"

DEPEND="
	dev-libs/jansson:=
	dev-libs/libxml2:=
	virtual/zlib:=
"
RDEPEND="${DEPEND}"

PATCHES=(
	"${FILESDIR}/${P}-static.patch"
)
