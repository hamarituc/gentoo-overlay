# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic

DESCRIPTION="compiler/assembler and monitor for the Z80 CPU"
HOMEPAGE="https://wwwhomes.uni-bielefeld.de/achim/z80-asm.html"
SRC_URI="https://wwwhomes.uni-bielefeld.de/achim/z80-asm/z80-asm-current.tar.gz"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="amd64"
IUSE="doc"

PATCHES=(
	"${FILESDIR}/${P}-flags.patch"
	"${FILESDIR}/${P}-posix.patch"
	"${FILESDIR}/${P}-sort.patch"
)

src_install()
{
	dobin z80-asm
	dobin z80-mon
	doman doc/man/z80-*.{1,3,5}

	if use doc; then
		rm -r doc/man || die
		dodoc -r doc
	fi
}

src_compile()
{
	append-cflags -std=c11

	default
}
