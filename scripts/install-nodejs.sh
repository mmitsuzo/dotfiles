#!/bin/sh

#VERSION="26.13.1"
VERSION="26.14.0"
SRCDIR="${HOME}/.local/src"

OS=""
ARCH="x64"
EXT=""

case "$(uname -s)" in
  Linux*)  OS="linux" ;;
  Darwin*) OS="darwin" ;;
  *)       OS="win" ;;
esac

if [ "${OS}" = "win" ]; then
	EXT="zip"
elif [ "${OS}" = "linux" ]; then
	EXT="tar.xz"
else
	echo "OS: ${OS} is not supported."
	exit 1
fi

TARGET="node-v${VERSION}-${OS}-${ARCH}"
TARGETFILE="${TARGET}.${EXT}"
ZIPURL="https://nodejs.org/dist/v${VERSION}/${TARGETFILE}"
ZIPFILE="${SRCDIR}/${TARGETFILE}"

if [ "${EXT}" = "zip" ]; then
	curl --create-dirs -L -o "${ZIPFILE}" "${ZIPURL}" && unzip -d "${SRCDIR}" "${ZIPFILE}"
elif [ "${EXT}" = "tar.xz" ]; then
	curl --create-dirs -L -o "${ZIPFILE}" "${ZIPURL}" && tar -xavf "${ZIPFILE}" -C "${SRCDIR}"
	if [ -L "${SRCDIR}/node" ]; then
		rm "${SRCDIR}/node"
	fi
	ln -s "${SRCDIR}/${TARGET}" "${SRCDIR}/node"
fi

