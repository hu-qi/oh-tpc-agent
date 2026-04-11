# Copyright (c) 2026 Huawei Device Co., Ltd.
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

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
builddir={{builddir}}
packagename={{packagename}}
buildtools="cmake"

{{patch_section}}

prepare() {
    {{patch_apply}}
    mkdir -p "$ARCH-build"
}

build() {
    cd "$builddir"
    ${OHOS_SDK}/native/build-tools/cmake/bin/cmake "$@" \
        -DOHOS_ARCH=$ARCH \
        -B"$ARCH-build" -S./ \
        {{cmake_options}} \
        >> "$buildlog" 2>&1
    ret=$?
    if [ $ret -ne 0 ]; then
        cd "$OLDPWD"
        return $ret
    fi
    $MAKE -C "$ARCH-build" >> "$buildlog" 2>&1
    ret=$?
    cd "$OLDPWD"
    return $ret
}

package() {
    cd "$builddir"
    $MAKE -C "$ARCH-build" install >> "$buildlog" 2>&1
    ret=$?
    cd "$OLDPWD"
    return $ret
}

check() {
    pushd "$builddir/$ARCH-build" >/dev/null || return 1
    ${OHOS_SDK}/native/build-tools/cmake/bin/ctest -N >> "$buildlog" 2>&1
    ret=$?
    popd >/dev/null || true
    return $ret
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
    rm -rf "${PWD}/$builddir"
}
