#!/bin/bash
# bash compile/compile.sh file.c [more.c ...] [-- program arguments ...]
set -e
sources=()
while (( $# )); do
	if [[ $1 == -- ]]; then
		shift
		break
	fi
	sources+=("$1")
	shift
done
if (( ! ${#sources[@]} )); then
	echo "usage: bash compile/compile.sh file.c [more.c ...] [-- args ...]" >&2
	exit 2
fi

work=$(mktemp -d "${TMPDIR:-/tmp}/piscine.XXXXXX")
trap 'rm -f "$work/program"; rmdir "$work"' EXIT
"${CC:-cc}" -Wall -Wextra -Werror -o "$work/program" "${sources[@]}"
"$work/program" "$@"
