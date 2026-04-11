# {{pkgname}} 三方库说明

本文档与 **`README_zh.md`** 配套；**openharmony-tpc-hpk** 要求的中文适配说明以 **`README_zh.md`** 为准。

## 简介

[{{pkgname}}]({{upstream_url}}) — {{pkgdesc}}。本目录通过 **lycium** 对 OpenHarmony 做 **{{archs_comma}}** 交叉编译。

## 版本与源码

- **当前适配版本**：`v{{pkgver}}`（见 **`HPKBUILD`** 中 **`pkgver`**）
- **上游**：<{{upstream_url}}>
- **运行时依赖（lycium `depends`）**：{{depends_str}}

## 环境要求

- 已设置 **`OHOS_SDK`**（指向含 **`native`** 子目录的 SDK 根路径）
- 已按仓库要求配置 **lycium** 构建环境
- 可选：命令行 **hdc** 已加入 **`PATH`**，便于在真机/模拟器上验证

## 编译（lycium）

在 **`lycium`** 目录执行：

```bash
export OHOS_SDK=<你的SDK路径>
./build.sh {{pkgname}}
```

## 产物路径（lycium 安装后）

- **`lycium/usr/{{pkgname}}/<ARCH>/include/`**（头文件）
- **`lycium/usr/{{pkgname}}/<ARCH>/lib/`**（库文件）
- **`lycium/usr/{{pkgname}}/<ARCH>/bin/`**（可执行文件，如有）

## 在 OpenHarmony 设备上跑测试

测试程序为**目标机 ELF**，须在设备上执行。

```bash
hdc file send <test_binary> /data/local/tmp/
hdc shell "cd /data/local/tmp && chmod +x <test_binary> && ./<test_binary>"
```

## 使用约束与参考环境

- SDK：Command Line Tools 5.0.5 及以上（API 12+）
- IDE：DevEco Studio 5.0.5 Release 及以上
- 推荐构建主机：Ubuntu 20.04 及以上

## 许可协议

{{license_spdx}}
