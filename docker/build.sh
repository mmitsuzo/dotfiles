#!/bin/sh

WORKDIR=$(dirname $0)

cd "${WORKDIR}"

cp ~/.ssh/id_rsa ./
cp ~/.ssh/id_rsa.pub ./

NO_COLOR=1 docker image build -f Containerfile -t devcontainer-image . --no-cache --progress=plain 2>&1 | tee build.log

rm ./id_rsa
rm ./id_rsa.pub

