# Copyright (c) 2026 Huawei Device Co., Ltd.
# Licensed under the Apache License, Version 2.0 (the "License");

# Contributor: {{contributor}}
# Maintainer: {{contributor}}

pkgname={{pkgname}}
pkgver={{pkgver}}
pkgrel=0
pkgdesc="{{pkgdesc}}"
url="{{upstream_url}}"
archs=({{archs_bash}})
license=({{license_bash}})
depends=({{depends_bash}})
makedepends=()
source="{{source_url}}"

autounpack=true
downloadpackage=true
buildtools="make"

source envset.sh

builddir={{builddir}}
packagename={{packagename}}

{{patch_section}}

prepare() {
    {{patch_apply}}
    rm -rf ${builddir}-${ARCH}
    cp -r ${builddir} ${builddir}-${ARCH}

    if [ $ARCH == "armeabi-v7a" ]; then
        setarm32ENV
        host=arm-linux-ohos
    elif [ $ARCH == "arm64-v8a" ]; then
        setarm64ENV
        host=aarch64-linux-ohos
    elif [ $ARCH == "x86_64" ]; then
        setx86_64ENV
        host=x86_64-linux-ohos
    else
        echo "${ARCH} not support"
        return -1
    fi
}

build() {
    cd ${builddir}-${ARCH}
    ./configure --host=${host} {{configure_options}} >> "$buildlog" 2>&1
    ret=$?
    if [ $ret -ne 0 ]; then
        cd "$OLDPWD"
        return $ret
    fi
    $MAKE >> "$buildlog" 2>&1
    ret=$?
    cd "$OLDPWD"
    return $ret
}

package() {
    install_prefix=${LYCIUM_ROOT}/usr/${pkgname}/${ARCH}
    mkdir -p ${install_prefix}/include ${install_prefix}/lib ${install_prefix}/bin
    cd ${builddir}-${ARCH}
    $MAKE install DESTDIR=${install_prefix} >> "$buildlog" 2>&1
    ret=$?
    cd "$OLDPWD"
    return $ret
}

check() {
    echo "The test must be on an OpenHarmony device!"
}

archive() {
    mkdir -p ${LYCIUM_ROOT}/output/$ARCH
    pushd ${LYCIUM_ROOT}/usr/$pkgname/$ARCH
        tar -zvcf ${LYCIUM_ROOT}/output/$ARCH/${pkgname}_${pkgver}.tar.gz *
    popd
    if [ -f "${PWD}/hnp.json" ]; then
        cp ${PWD}/hnp.json ${LYCIUM_ROOT}/usr/$pkgname/$ARCH/
        ${OHOS_SDK}/toolchains/hnpcli pack \
            -i ${LYCIUM_ROOT}/usr/$pkgname/$ARCH \
            -o ${LYCIUM_ROOT}/output/$ARCH/ \
            -n $pkgname -v $pkgver
    fi
}

cleanbuild() {
    rm -rf "${PWD}/$builddir" "${PWD}/${builddir}-${ARCH}"
}
