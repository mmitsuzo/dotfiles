#!/bin/sh

OS=""
case "$(uname -s)" in
  Linux*)  OS="linux" ;;
  Darwin*) OS="darwin" ;;
  *)       OS="windows" ;;
esac

ARCH=""
case "$(uname -m)" in
  x86_64*)  ARCH="amd64" ;;
  AMD64*) ARCH="amd64" ;;
  arm64*) ARCH="arm64" ;;
  aarch64*) ARCH="arm64" ;;
  *)       ARCH="" ;;
esac

EXT=""
if [ "${OS}" == "windows" ]; then
	EXT="zip"
elif [ "${OS}" == "linux" ]; then
	EXT="tar.gz"
else
	echo "OS: ${OS} is not supported."
	exit 1
fi

if [ "${ARCH}" != "amd64" ]; then
	echo "ARCH: ${ARCH} is not supported."
	exit 1
fi

SRCDIR="${HOME}/.local/src"
VERSION="1.27.4"
TARGET="go${VERSION}.${OS}-${ARCH}.${EXT}"
ZIPURL="https://go.dev/dl/${TARGET}"
ZIPFILE="${SRCDIR}/${TARGET}"

if [ "${EXT}" == "zip" ]; then
	curl --create-dirs -L -o "${ZIPFILE}" "${ZIPURL}" && unzip -d "${SRCDIR}" "${ZIPFILE}"
elif [ "${EXT}" == "tar.gz" ]; then
	curl --create-dirs -L -o "${ZIPFILE}" "${ZIPURL}" && tar -xavf "${ZIPFILE}" -C "${SRCDIR}"
else
	echo "EXT: ${EXT} is not supported."
	exit 1
fi

