#!/bin/sh

SRCDIR="${HOME}/.local/src"
TARGET="Ctrl2Cap.zip"
ZIPURL="https://download.sysinternals.com/files/${TARGET}"

DIR="Ctrl2Cap"
BINARY="ctrl2cap.exe"

curl --create-dirs -L -o "${ZIPFILE}" "${ZIPURL}" && unzip -d "${SRCDIR}" "${ZIPFILE}"

echo ""
echo "Please run `${SRCDIR}/${DIR}/${BINARY}` in a terminal with administrator privileges."
echo ""

