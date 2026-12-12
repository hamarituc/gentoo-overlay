# Copyright 1999-2022 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )

inherit cmake python-single-r1

DESCRIPTION="GNU Radio decoder for various scientific and academic sattelites"
HOMEPAGE="https://gitlab.com/librespacefoundation/satnogs/gr-satnogs"

if [[ ${PV} == "9999" ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://gitlab.com/librespacefoundation/satnogs/gr-satnogs.git"
else
	CRCPP_COMMIT="62d4791877a636fa4b51acc9181c65ac89364372"

	MY_P="${PN}-v${PV}"
	SRC_URI="https://gitlab.com/librespacefoundation/satnogs/gr-satnogs/-/archive/v${PV}/${MY_P}.tar.bz2 -> ${P}.tar.bz2"
	SRC_URI+=" https://github.com/d-bahr/CRCpp/archive/${CRCPP_COMMIT}.tar.gz -> CRCpp-${CRCPP_COMMIT}.tar.gz"
	S="${WORKDIR}/${MY_P}"
	KEYWORDS="amd64"
fi

LICENSE="GPL-3"
SLOT="0/${PV}"
IUSE="doc python"

REQUIRED_USE="python? ( ${PYTHON_REQUIRED_USE} )"

RDEPEND="
	>=dev-cpp/nlohmann_json-3.5:=
	dev-cpp/pngpp:=
	dev-libs/boost:=
	media-libs/hamlib:=
	media-libs/libogg:=
	media-libs/libpng:=
	media-libs/libvorbis:=
	>=net-wireless/gnuradio-3.10:=[${PYTHON_SINGLE_USEDEP}]
	sci-libs/gsl:=
	sci-libs/itpp:=
	sci-libs/volk:=
	python?
	(
		${PYTHON_DEPS}
		$(python_gen_cond_dep '
			>=dev-python/construct-2.9[${PYTHON_USEDEP}]
			dev-python/pybind11[${PYTHON_USEDEP}]
			dev-python/requests[${PYTHON_USEDEP}]
		')
	)
"
DEPEND="${RDEPEND}"
BDEPEND="
	doc? ( app-text/doxygen )
"

PATCHES=(
	"${FILESDIR}/${PN}-3.0.0.2-register_library.patch"
)

pkg_setup() {
	use python && python-single-r1_pkg_setup
}

src_prepare() {
	cmake_src_prepare

	if [[ ${PV} != "9999" ]]; then
		rm -r "${S}/CRCpp" || die
		mv "${WORKDIR}/CRCpp-${CRCPP_COMMIT}" "${S}/CRCpp" || die
	fi
}

src_configure() {
	local mycmakeargs=(
		-DENABLE_DOXYGEN=$(usex doc)
		-DENABLE_PYTHON=$(usex python)
		-DENABLE_TESTING=TRUE
		-DPYTHON_EXECUTABLE="${PYTHON}"
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	find "${ED}" -name '*.py[oc]' -delete || die
	python_optimize

	mv "${ED}/usr/share/doc/${PN}" "${ED}/usr/share/doc/${P}"
}
