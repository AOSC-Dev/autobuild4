#!/bin/bash
##filter/retro_drop_locales.sh: Limit Retro architectures to UN Official Languages and CJK.
##@copyright GPL-2.0+

# To keep system size and locale memory map in check for Afterglow,
# support only the United Nations' Official Languages and CJK.
#
# Keep locales by the language types (en, ru, zh, etc.), instead of
# specific locales (zh_CN, zh_TW, etc.), as Gettext uses categorical
# fallbacks for specific locales.
filter_retro_drop_locales() {
	if ab_match_archgroup retro; then
		shopt -s extglob

		if [ -d "$PKGDIR"/usr/share/locale ] && \
		   [[ ! -z $(ls -A "$PKGDIR"/usr/share/locale) ]]; then
			abinfo "Stripping down Gettext messages ..."
			rm -r "$PKGDIR"/usr/share/locale/!(ar*|en*|es*|fr*|ja*|ko*|ru*|zh*|locale.alias)
		fi
	else
		abinfo "Non-Retro architectures detected, skipping retro_drop_locales ..."
	fi
}

ab_register_filter retro_drop_locales
