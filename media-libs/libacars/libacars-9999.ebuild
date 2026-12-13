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
	KEYWORDS="~amd64 ~x86"
fi

LICENSE="MIT"
SLOT="0"
IUSE="+json +xml +zlib"

DEPEND="
	json? ( dev-libs/jansson:= )
	xml? ( dev-libs/libxml2:= )
	zlib? ( virtual/zlib:= )
"
RDEPEND="${DEPEND}"

PATCHES=(
	"${FILESDIR}/${P}-static.patch"
)

src_configure() {
	local mycmakeargs=(
		-DJANSSON=$(usex json ON OFF)
		-DLIBXML2=$(usex xml ON OFF)
		-DZLIB=$(usex zlib ON OFF)
	)

	cmake_src_configure
}
