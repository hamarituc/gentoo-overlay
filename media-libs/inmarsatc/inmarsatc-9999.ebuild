# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Inmarsat-C decoder lib"
HOMEPAGE="https://github.com/cropinghigh/inmarsatc"

if [[ ${PV} == "9999" ]] ; then
	EGIT_REPO_URI="https://github.com/cropinghigh/inmarsatc.git"
	inherit git-r3
else
	INMARSATC_COMMIT="cda1242e79981d71cd8608e971c8dbc691942b10"

	SRC_URI="https://github.com/cropinghigh/inmarsatc/archive/${INMARSATC_COMMIT}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64 ~x86"

	S="${WORKDIR}/${PN}-${INMARSATC_COMMIT}"
fi

LICENSE="GPL-3+"
SLOT="0"
