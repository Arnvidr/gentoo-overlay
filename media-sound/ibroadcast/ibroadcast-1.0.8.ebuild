# Copyright 1999-2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker xdg

DESCRIPTION="iBroadcast Desktop App"
HOMEPAGE="https://www.ibroadcast.com/"
SRC_URI="https://project.ibroadcast.com/downloads/${PN}_${PV}_amd64.deb"

S="${WORKDIR}"

SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="strip"

src_unpack() {
	unpack_deb "${A}"
}

src_install() {
	mv "${S}/usr/share/doc/${PN}" "${S}/usr/share/doc/${P}"

	cp -r . "${ED}" || die

	dosym -r "/opt/iBroadcast/${PN}.bin" "/usr/bin/${PN}"
}

pkg_postinst() {
	xdg_icon_cache_update
}

pkg_postrm() {
	xdg_icon_cache_update
}

